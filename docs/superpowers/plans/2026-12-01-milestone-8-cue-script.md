# Milestone 8: cue scripts, implementation plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Existing cue scripts and the patches that use them run in Max 9 with the same results and timing, without editing the script.

**Architecture:** A Max-free script reader and player in `core/`, a thin external `j.cue_script` (files, watcher, text windows, clock), and the old
`cue_script` model and view imported around it, with their script-handling subpatches replaced by the object.

**Tech Stack:** C++20 core (`jamoma::`), Min-API external, Catch2, max-test patchers from `tools/maxtest/make_test.py`.

**Spec:** `docs/superpowers/specs/2026-12-01-milestone-8-cue-script-design.md`

## Global Constraints

- Branch `milestone-8`. Commit per task; push, merge and tag only when the author asks. Commit messages end with
  `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`.
- The old demo script is the main acceptance example (author: it shows almost all features that may be used). Its package copy changes only
  addresses that cannot work, each listed.
- Old behaviour is read only from `~/Developer/Jamoma/JamomaMax`; the old files are never changed.
- Before building into the package or running Max: `pgrep -x Max` finds nothing. Announce before launching Max; never close the author's Max.
- Max tests are readable (chains of named steps) and quiet (only silence reaches `dac~`). Never regenerate a patcher the author has saved.
- Imported patchers go through `tools/package/clean_patcher.py` once, on import.
- `CUE` and `WAIT` in capitals. Messages `script/read`, `script/view`, `script/edit_with`, `script/save`, `get_state`, `cue`; older names
  `loadScript`, `view`, `editWith`, `saveScript`, `getState`. No dialog when a patch loads.
- Every new file has the SPDX header (BSD-3-Clause) and Doxygen comments on every item; the `docs` target has no warnings.
- New features in `CHANGELOG.md` under Unreleased, deliberate differences in `docs/changes.md`.

## Review Focus

1. A script saved by an editor that writes a new file and renames it: the watcher still sees the next save (Task 6, test and author check).
2. Saving the file or closing the view window **without a change** while a cue waits: the cue keeps running (Tasks 3 and 6).
3. A line that reads another script or deletes the cue_script model while its cue runs: no crash, nothing more is sent (Task 3).
4. A file with Windows line endings, a byte order mark, tabs, or non-ASCII names: read as written (Task 2).
5. `cue` sent from the scheduler thread (a `metro`, a `delay`): lines go out on the main thread, in order (Task 5).

---

### Task 1: Check early what the demo script needs

**Files:**
- Create: `docs/inventory/cue_script.md`, `build/gen/gen_cue_demo_check.py` (git-ignored),
  `tests/integration/JamomaIntegrationTests/patchers/tests/Modular/cue_script/cue_script_demo_constructs.maxtest.maxpat`

**Interfaces:**
- Produces: the inventory (old behaviour: reading, running, `WAIT`, `get_state`, view) and a table "demo address → works / no such node / differs",
  used by Task 8 to correct the demo copy.

- [ ] **Step 1:** Write the inventory from the old patchers (the subpatchers named in the spec's patch: `find_cues`, `trigger_cue`, `cue_gate`,
  `WAIT_or_pass_on`, `get_state`, `view`, `edit_with`) and the help page.
- [ ] **Step 2:** Generate a Max test that loads `input~`, `output~` and `filter~` models named as in the demo, and sends with `j.send` (address
  per message), asserting the stored value: a float; `linear` unit on `audio/gain` (1. reads back 0 dB); `0.5 linear ramp 200` (reads about
  -6 dB after the ramp); `:/ramp/function easeInOutSine` (attribute reads back); `/…/record/filetype aiff`; `/…/limiter/mode exponential`.
- [ ] **Step 3:** List every address of the demo that no node answers (a throwaway patcher with `j.namespace`, or `explore` output), into the table.
- [ ] **Step 4:** Units fault: read in the old `JamomaCore` what setting `dataspace/unit/native` does to a value. Record it. If the old library
  converted the value and any script construct depends on it: a failing unit test in `core/tests/data_test.cpp`, then the fix in
  `core/src/data.cpp`. Otherwise it stays in `docs/later.md`; say which in the inventory.
- [ ] **Step 5:** Run: `scripts/run-maxtests.sh --dir tests/integration/JamomaIntegrationTests/patchers/tests/Modular/cue_script --per-launch 1 --out build/maxtests-m8-t1`.
  Expected: every assertion passes, or each failure is a ledgered finding with its fix as a step before Task 5.
- [ ] **Step 6:** Commit.

### Task 2: Core, the script reader

**Files:**
- Create: `core/include/jamoma/cue_script.hpp`, `core/src/cue_script.cpp`, `core/src/words.hpp`, `core/src/words.cpp`, `core/tests/cue_script_test.cpp`
- Modify: `core/src/cue.cpp` (its `Word`, `words_of`, `atom_of`, `word_of` move to `words.*`), `core/CMakeLists.txt`

**Interfaces:**
- Produces:

```cpp
// words.hpp (internal), namespace jamoma::text
struct Word { std::string text; bool quoted = false; };
enum class Comment { AtWordStart, Anywhere };   // '#' outside quotes
std::vector<Word> words_of(const std::string& line, Comment comment = Comment::AtWordStart);
Atom atom_of(const Word& word);                 // quoted: always a symbol
std::string written_word(const Atom& atom);     // quoted if a symbol is empty, has white space, '"' or '#', or reads as a number

// cue_script.hpp, namespace jamoma
struct ScriptStep { enum class Kind { Send, Wait }; Kind kind; int line; Address address; Value value; double wait_ms = 0.0; };
struct ScriptCue { std::string name; std::vector<ScriptStep> steps; };
struct CueScript {
    std::vector<ScriptCue> cues;
    std::vector<std::string> problems;          // "line N: ..." in file order
    const ScriptCue* find(std::string_view name) const;
    std::vector<std::string> names() const;
};
JAMOMA_API CueScript read_cue_script(std::string_view text);
```

- [ ] **Step 1: Write the failing tests** (`cue_script_test.cpp`), one `TEST_CASE` each:
  - "a cue starts at CUE and takes the first word as its name": `"CUE sweep # (fold)\n /f/x 3000 ramp 3000\n WAIT 6000 # c\n# (end)\nCUE two words\n"`
    gives names `sweep`, `two`; steps `Send /f/x [3000, "ramp", 3000]`, `Wait 6000`, with `line` 2 and 3.
  - "comments are cut anywhere but inside quotes": `/a 1#x` → `[1]`; `/a "b # c"` → one symbol `b # c`.
  - "numbers keep their kind": `/a 0. 1 -2.5 x "3"` → float, int, float, symbol, symbol `3`.
  - "an address alone sends no value"; "attribute addresses pass through" (`/o/audio/gain:/ramp/function easeInOutSine`).
  - "faulty lines are reported and skipped": a line before the first cue (ignored, not reported), `CUE` without a name (its lines skipped),
    a duplicate name (second skipped), `WAIT`, `WAIT x`, `WAIT -1`, `wait 100`, `hello 1` → each of the last six one problem with its line number.
  - "files from other systems": CRLF, a leading UTF-8 byte order mark, tab indentation, the cue name `forspill-æøå`.
  - "the old demo script is read": the text of the demo embedded in the test; names are `initialisation audio_on fade_in sweep dataspaceDemo
    fade_out audio_off`, no problems, `sweep` has two waits' worth of order `Send, Wait 6000, Send`.
- [ ] **Step 2:** `cmake --build --preset macos` fails (no header).
- [ ] **Step 3:** Implement. Non-absolute first words are "not understood". The existing cue tests must keep passing.
- [ ] **Step 4:** Run `ctest --test-dir build/macos -C Debug -R "cue" --output-on-failure`. Expected: all pass.
- [ ] **Step 5:** Commit.

### Task 3: Core, the player

**Files:**
- Modify: `core/include/jamoma/cue_script.hpp`, `core/src/cue_script.cpp`, `core/tests/cue_script_test.cpp`

**Interfaces:**
- Consumes: Task 2; `jamoma::Clock` (`ramp.hpp`), `ManualClock` (`core/tests/manual_clock.hpp`).
- Produces:

```cpp
class JAMOMA_API CueScriptPlayer {
public:
    struct Host {
        std::function<bool(const Address&, const Value&)> send;      // false: nothing answers
        std::function<void(std::function<void()>)> later;            // run after the current event, on the main thread; callable from any thread
        std::function<void(const std::string&)> report;
        std::function<void(const std::string& name)> started;
        std::function<void(const std::string& name)> finished;
    };
    CueScriptPlayer(Clock& clock, Host host);
    ~CueScriptPlayer();                       // nothing pending runs afterwards
    void set_script(CueScript script);        // ends the running cue
    const CueScript& script() const;
    bool cue(std::string_view name);          // false and a report if unknown; the running cue is then left alone
    void stop();
    bool running() const;
};
```

All methods are for the main thread. The clock's callback does nothing but call `later`; what is passed to `later` holds a weak reference and the
run's number, and does nothing if that run has ended. A run keeps the script it started with alive, and looks after every `send` whether it is
still the current one.

- [ ] **Step 1: Write the failing tests**, with a `later` queue the test drains by hand:
  - nothing is sent before `later` runs; then all lines up to the `WAIT`, in order; `started` before the first, `finished` after the last.
  - after a wait: nothing at 5999 ms, the rest at 6000 ms and only after `later` runs.
  - a second `cue` during a wait: the first's rest is never sent, even if its deferred call was already queued.
  - a send that calls `cue` (another, and itself): the rest of the line list is not sent; the new cue starts on the next drain; a cue that calls
    itself without a wait sends once per drain (no recursion).
  - a send that calls `set_script`, `stop`, or destroys the player: nothing more is sent, no use after free (run under the sanitizers).
  - `set_script` during a wait ends the cue; an unknown name reports, returns false and leaves the waiting cue running.
  - `view/freeze` and `view/highlight` lines are not passed to `send` and not reported; an unanswered address is reported once per run with its
    line, and again in the next run.
- [ ] **Step 2:** Build; the tests fail to compile.
- [ ] **Step 3:** Implement.
- [ ] **Step 4:** `ctest --test-dir build/macos -C Debug -R "cue" --output-on-failure`; then the same in `build/asan`. Expected: all pass.
- [ ] **Step 5:** Commit.

### Task 4: Core, present values and the editor command

**Files:**
- Modify: `core/include/jamoma/cue_script.hpp`, `core/src/cue_script.cpp`, `core/tests/cue_script_test.cpp`

**Interfaces:**
- Produces:

```cpp
JAMOMA_API std::string write_models_state(const Namespace& ns);
enum class EditorSystem { Mac, Windows };
JAMOMA_API std::vector<std::string> editor_command(EditorSystem system, std::string_view application, std::string_view file);
```

- [ ] **Step 1: Write the failing tests:**
  - two top-level models (priorities 2 and none, one with a nested model): `# Module <name>` blocks, priority 2 first; each parameter
    `/<name>/<address> <value...>`; messages, returns and parameters without a value are not listed.
  - round trip: a string with spaces, `#`, and one that looks like a number are read back by `read_cue_script` (with a `CUE x` line in front) as
    the same values.
  - `editor_command(Mac, "", f)` = `{"/usr/bin/open", "-a", "TextEdit", f}`; `"TextMate.app"` is passed as given; `"textedit"` = `TextEdit`;
    `Windows, "", f` = `{"notepad.exe", f}`; a file with spaces and quotes stays one element.
- [ ] **Step 2:** Fails to compile. **Step 3:** Implement (`PresetManager::state()` of each model; `priority_before`, then name).
- [ ] **Step 4:** `ctest … -R "cue"`. Expected: pass. **Step 5:** Commit.

### Task 5: The external `j.cue_script`: reading and running

**Files:**
- Create: `externals/j.cue_script/{CMakeLists.txt,j.cue_script.cpp}`, `package/Jamoma/docs/refpages/modular/j.cue_script.maxref.xml`,
  `build/gen/gen_cue_script.py`, `…/tests/Modular/cue_script/cue_script_run.maxtest.maxpat`
- Modify: `externals/CMakeLists.txt`

**Interfaces:**
- Consumes: Tasks 2-4; `jamoma::Sender` (one made for each line, on `Registry::instance().names()`); `MaxClock`, `Alive`, `defer_call`,
  `run_on_main`, `find_file`, `ask_for_file`.
- Produces: `j.cue_script`: one inlet, one outlet (dump): `cues <names...>`, `cue <name>`, `done <name>`, `error`. Messages `read [file]`,
  `cue <name>`, and for patches and tests `script/apply <text>` (words joined by spaces, `\n` a line break, as `edit/apply` of `j.cue`).

- [ ] **Step 1:** Generate the failing Max test: `script/apply` a script with a float, a unit with a ramp, an easing function and `WAIT 300`;
  assert `cues` names; values before and after the wait; `done`; `cue` from a `delay` object (scheduler thread) runs; a second cue cancels the
  first; an unknown name leaves the running one; `read` of a missing file answers `error` and keeps the names; a script whose cue calls itself
  through `/…/cue` with `WAIT 100` runs twice and is ended by another cue.
- [ ] **Step 2:** Run it. Expected: FAIL (no such object).
- [ ] **Step 3:** Implement. `cue` goes through `run_on_main`; `later` is `defer_call`. A read with no cue, or a file that cannot be opened,
  keeps the script and sends `error`. Problems go to the console as warnings.
- [ ] **Step 4:** Build, run the test, `tools/refpages/check_refpages.py --package package/Jamoma --externals externals`. Expected: pass.
- [ ] **Step 5:** Commit.

### Task 6: `j.cue_script`: saving, watching, windows, editor

**Files:**
- Modify: `externals/j.cue_script/j.cue_script.cpp`, its reference page, `build/gen/gen_cue_script.py`
- Create: `…/tests/Modular/cue_script/cue_script_files.maxtest.maxpat`

**Interfaces:**
- Produces: messages `save [file]`, `view`, `edit_with [application]`, `get_state`, and for tests `get_state/dump` (outputs `state <line>` per
  line on the dump outlet). The Max method `filechanged` (A_CANT) with `filewatcher_new` / `filewatcher_start`; `edclose` as in `j.cue`.

- [ ] **Step 1:** Generate the failing test (files in `/tmp/jamoma_m8_*`): `save` then `read` gives the same names; the file rewritten by a Max
  `text` object is taken up without a message; a second rewrite too; a rewrite with the same text during a `WAIT` leaves the cue running, with a
  new text ends it; `script/apply` of the present text leaves it running; `get_state/dump` lists a parameter of a test model; `save` without a
  script or path answers `error` and opens no dialog.
- [ ] **Step 2:** Run. Expected: FAIL.
- [ ] **Step 3:** Implement. The watcher is freed and made again after every event and every `save`. A change is taken up only if the text differs
  from the one in use. One `TextEditor`: `view` and `get_state` share it (opening one closes the other without applying). Closing `view` applies
  only a changed text. The editor is started with `posix_spawn` (macOS) or `ShellExecuteW` (Windows) from `editor_command`; no shell.
- [ ] **Step 4:** Build, run both tests of the folder. Expected: pass.
- [ ] **Step 5:** Commit.

### Task 7: Import the model and the view

**Files:**
- Create: `package/Jamoma/patchers/models/data/cue_script/{cue_script.model.maxpat,cue_script.module.maxpat,cue_script.view.maxpat,cue_script.model.presets.txt}`,
  `build/gen/import_cue_script.py`, `…/tests/Modular/cue_script/cue_script_model.maxtest.maxpat`

**Interfaces:**
- Consumes: `j.cue_script` (Tasks 5, 6).
- Produces: the model's messages (current and older names, Global Constraints) and the return `cues`.

- [ ] **Step 1:** Generate the failing test: with `cue_script.module` named `zzcs`: `/zzcs/script/read` and `/zzcs/loadScript` both load;
  `/zzcs/cues` holds the names; `/zzcs/cue sweep` runs and `/zzcs/cue` reads `sweep`; the view's cue menu (`menu` read by scripting) lists the
  names and ticks the one run; `/zzcs/saveScript <path>` writes; `/zzcs/getState` is accepted without an error.
- [ ] **Step 2:** Run. Expected: FAIL (no module).
- [ ] **Step 3:** Import with the script: copy the four files, run `clean_patcher.py`, and in the model replace the subpatchers named in Task 1
  Step 1, `text`, `grab` and the script file watcher by one `j.cue_script`, each message box (`j.message`) wired to it; add the older names.
  The dump outlet's `cues` goes to `j.return cues`. The view's boxes are not changed.
- [ ] **Step 4:** `scripts/check-help.sh` on the three patchers (full paths), the test, `tools/package/check_references.py package/Jamoma`.
  Expected: no missing object, test passes.
- [ ] **Step 5:** Commit.

### Task 8: Help patcher, demo script, documents, full test run

**Files:**
- Create: `package/Jamoma/patchers/models/data/cue_script/{cue_script.model.maxhelp,cue_script.demoscript.txt}`,
  `…/tests/Modular/cue_script/cue_script_demo.maxtest.maxpat`, `docs/conformance/m8-results.md`
- Modify: `docs/changes.md`, `CHANGELOG.md`, `README.md`, `docs/later.md`

- [ ] **Step 1:** Import the help patcher (`migrate_help.py` / `clean_patcher.py`) and the demo script, correcting the addresses of Task 1's table;
  each correction is listed in `docs/changes.md`. The help patcher starts silent.
- [ ] **Step 2:** Max test: the package's demo script with the three models and silent output (the `dac~` of the test patcher gets only
  silence, whatever the cues set): run all seven cues in order, `initialisation`, `audio_on`, `fade_in`, `sweep`, `dataspaceDemo`, `fade_out`,
  `audio_off`, and after each assert the values it leaves; also the frequency during the wait of `sweep`, the gain after each unit line of
  `dataspaceDemo` and its ramp function. No console warning for any address of the script.
- [ ] **Step 3:** `docs/changes.md` (the differences marked builder's call in the spec); `CHANGELOG.md`; `docs/later.md`: the graphical cue tool
  (QLab-like), `cue_manager`, `j.cue` and the old `- cue` format, a stop command.
- [ ] **Step 4:** Full run: configure, build, unit, `docs` (no warnings), tool tests, reference pages, package references, both sanitizers, load
  check of all help, model, module and view patchers, every Max test with one test per launch (`bash build/gen/merge/all-r2.sh`, with the new
  folder added to its load check). Expected: all pass.
- [ ] **Step 5:** Write the results document with the author's checks: their own scripts, **Edit with** (TextEdit and their editor), a save from that
  editor being taken up twice, the **View** and **Get State** windows. Commit.
