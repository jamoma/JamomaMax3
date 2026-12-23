# Setting up a Windows computer for testing JamomaMax3

Written 4 December 2026, from the build files and scripts of the repository. **Tried on Windows: steps 3 to 7, and step 9** (see step 10). CI
builds the package on Windows and runs the unit tests, the tool tests and the Doxygen check. The Max tests have been run on Windows once (6 December
2026). Correct this file as you go.

All commands are for PowerShell.

## 1. What the computer needs

- Windows 10 or 11, x64
- Max 9, authorized (check that the licence covers this computer)
- Visual Studio with the workload "Desktop development with C++" (CI uses Visual Studio 2026)
- CMake 3.25 or later; Visual Studio 2026 needs CMake 4.2 or later
- Git
- Python 3
- Doxygen (only for the documentation check)

## 2. Install the tools with winget

winget is Microsoft's package manager and comes with Windows.

```powershell
winget install --id Git.Git -e
winget install --id Python.Python.3.13 -e
winget install --id Kitware.CMake -e
winget install --id DimitriVanHeesch.Doxygen -e
winget install --id Microsoft.VisualStudio.Community -e --override "--add Microsoft.VisualStudio.Workload.NativeDesktop --includeRecommended --passive"
```

If an ID is not found, search for it (`winget search visualstudio`). Then open a **new** PowerShell window and check:

```powershell
git --version
python --version
cmake --version
doxygen --version
```

- A tool that is not found may need its folder added to `PATH`.
- If `python` opens the Microsoft Store, switch off its "app execution alias" in Windows Settings.
- `winget upgrade --all` updates everything winget knows, not only these tools.

## 3. Get the source

Some test files have very long paths: switch on long paths and clone into a short folder.

```powershell
git config --global core.longpaths true
git clone --recurse-submodules https://github.com/jamoma/JamomaMax3.git C:\dev\JamomaMax3
cd C:\dev\JamomaMax3
```

## 4. Build and run the unit tests

```powershell
cmake --preset windows
cmake --build --preset windows
ctest --preset windows
python -m unittest discover -s tools/inventory
python -m unittest discover -s tools/package
python -m unittest discover -s tools/conformance
cmake --build --preset windows --target docs
```

The build is a Debug build. It needs the debug runtime that comes with Visual Studio, so it is not a build to give to others.

## 5. Smoke test in Max

Do this **before** step 6: the script stops if a `Jamoma` link already exists. Max must have been started once (so that `Documents\Max 9\Packages`
exists) and be closed.

```powershell
powershell -File scripts\max-smoke.ps1 -PatcherDir tests\smoke\quit_live_objects -Expected "live objects loaded"
```

The script expects Max at `C:\Program Files\Cycling '74\Max 9\Max.exe`. If PowerShell refuses to run it because of the execution policy, allow it
for that one run. `-OddPath` and `-NoLoader` give two more cases. If Max does not quit by itself, the script leaves it running and says what to remove
by hand afterwards.

`PASS` only says that the patcher loaded and that Max quit cleanly, not that every object was created: search the log of the run for ` error]` too
(`%APPDATA%\Cycling '74\Max 9\Logs\Max.log`). With `-NoLoader`, one error saying that `j.loader` is not attached is expected.

## 6. Install the package in Max

A junction needs no administrator rights. The first line also finds a Documents folder that is in OneDrive.

```powershell
$packages = Join-Path ([Environment]::GetFolderPath("MyDocuments")) "Max 9\Packages"
New-Item -ItemType Junction -Path (Join-Path $packages "Jamoma") -Target C:\dev\JamomaMax3\package\Jamoma
```

Restart Max.

## 7. First checks by hand

- [ ] The Max window shows no errors at start.
- [ ] Help patchers open without missing objects (`j.model`, `j.parameter`, `j.ui`, `j.send`, `j.receive`).
- [ ] A model with a view works: `j.receive` and `j.send` reach its parameters.
- [ ] `j.ui` is drawn correctly and its menus work.
- [ ] Presets can be recalled, stored and written to file.
- [ ] Some audio models make sound; `soundfile~` plays a file.
- [ ] The `hipnoscope` view is drawn correctly.
- [ ] Max quits without a crash.

The full list of what to check by hand is in [windows-manual-checklist.md](windows-manual-checklist.md).

## 8. If objects do not see each other

All externals must share one copy of `jamoma_core.dll`. The build copies it next to every external and **assumes that Windows loads it only once**.
This is not verified. [decisions/0001-shared-state.md](decisions/0001-shared-state.md) says to try first with the DLL only in
`package\Jamoma\support`, and to keep the copies only if that fails; it also names the fallbacks. A sign of split state: `j.receive` gets nothing
from a model that is there.

## 9. The Max tests

### One-time setup: max-test

Cycling '74's [max-test](https://github.com/Cycling74/max-test) is not part of this repository and has to be built on the computer. The tests were run
with commit `8c5d833d4b1e454238ced7c866c34acedb69cc07`. The runner expects it in `C:\dev\max-test` (`--max-test` changes that).

```powershell
git clone --recurse-submodules https://github.com/Cycling74/max-test.git C:\dev\max-test
git -C C:\dev\max-test checkout 8c5d833d4b1e454238ced7c866c34acedb69cc07
cmake -S C:\dev\max-test -B C:\dev\max-test\build -DCMAKE_POLICY_VERSION_MINIMUM=3.5
cmake --build C:\dev\max-test\build --config Release
```

The configure step writes `C:\dev\max-test\package-info.json`, which names the package `sampler`. max-test looks up its folder as the package
`max-test` to write its results there; with the other name it posts `sqlite: error opening db` and records nothing. Correct the name, and do it again
after every new configure step (the runner stops with a message if it is wrong):

```powershell
$info = "C:\dev\max-test\package-info.json"
[IO.File]::WriteAllText($info, (Get-Content $info -Raw).Replace('"name" : "sampler"', '"name" : "max-test"'))
```

The results database is `C:\dev\max-test\C--Program Files-Cycling '74-Max 9--maxtestresults.db3` (named after the folder of Max).

### Before a run

- Get the commit to test and build it, with Max closed:

```powershell
git fetch
git switch milestone-11-jitter
git pull
git submodule update --init --recursive
cmake --preset windows
cmake --build --preset windows
```

- Switch **Overdrive on** (Options menu in Max), then quit Max. Many tests depend on it, and the runner does not check it.
- Create `C:\tmp`: several tests write their files to `/tmp`.
- Switch off sleep, **display sleep**, the lock screen and automatic updates for the night: OpenGL may stop drawing when the screen is off or locked.
- For a run nobody watches, add `--end-hung-max`: a Max that does not quit is then ended and the run goes on. Only the Max that the runner started
  is ended. Without the option the run stops at the first such Max.

### Running

Max must be closed, and must stay closed until the run is over: the runner starts and quits it for each test, so windows come and go, and audio tests
may be heard. Python 3.12 or later.

```powershell
python tools\maxtest\run_maxtests.py --all --out build\maxtests
```

```powershell
python tools\maxtest\run_maxtests.py --dir j.model --dir j.ui --out build\maxtests
```

The options are the same as on macOS ([conformance/README.md](conformance/README.md)). `open_help.py` opens help patchers and reports missing objects:

```powershell
python tools\maxtest\open_help.py package\Jamoma\help\j.send.maxhelp
```

What differs from macOS:

- The packages are linked into `Documents\Max 9\Packages` with junctions. A link that is already there (such as `Jamoma` from step 6) is used as it
  is; the runner says so if it leads to another folder than the one of the runner's own repository, for example when it is run from a second worktree.
- Max is asked to quit only when its RNBO server has connected (or after 2 minutes): a quit while that server was still starting left a Max
  without a window that did not end.
- A Max that does not quit is **not** ended, unless `--end-hung-max` is given. The runner stops, leaves Max and its links, and says which to remove.
  Quit Max by hand.
- Max keeps a recovery workspace also after it quits cleanly, and opens its patchers again at the next start. The runner removes it after each quit.
  What Max had left before a run is moved to `recovery-before-run` in the `--out` folder (`open_help.py`: `%TEMP%\jamoma-max-recovery`); to have
  Max open those patchers after all, move the files back to `%APPDATA%\Cycling '74\Max 9\Crash Recovery`.
- Opening a further file in a running Max (`Max.exe <file>`, as `open_help.py` does) begins `Max.log` anew.

Max writes its log to `%APPDATA%\Cycling '74\Max 9\Logs\Max.log`; earlier runs are in `Max.1.log` and so on.

## 10. Notes from the runs

Write down here what failed and what was changed: Windows, Max, Visual Studio and CMake versions first.

### 5 December 2026: build and unit tests (steps 3 and 4)

Versions: Windows 11 Pro 26H2 (10.0.26300), Max 9.2.2, Visual Studio Community 2026 (MSVC 19.52.37029, Windows SDK 10.0.26100), CMake 4.4.4,
Git 2.56.1, Python 3.13.17, Doxygen 1.18.0 (without Graphviz).

**Nothing failed, and nothing had to be changed**, at commit 9551321:

| Step | Result |
|---|---|
| `cmake --preset windows` | succeeded, no warnings |
| `cmake --build --preset windows` | succeeded, no errors or warnings; all 41 externals built |
| `ctest --preset windows` | 635 of 635 passed (97 s) |
| `tools/inventory` tests | 9 run, 1 skipped (`JAMOMA_OLD` not set: no old package) |
| `tools/package` tests | 71 run, 9 skipped (`install_editors` is for macOS) |
| `tools/conformance` tests | 7 passed |
| `--target docs` | succeeded |

The repository was already cloned, with its submodules and `core.longpaths` on, in a folder under `Documents\Development` (62 characters); the long
path caused no trouble. It was then copied, without `build`, to `C:\dev\JamomaMax3`, where all of the above gave the same results.

### 5 December 2026: smoke test in Max (step 5)

| Case | Result | Errors in the Max log |
|---|---|---|
| plain | passed | none |
| `-OddPath` | passed | none |
| `-NoLoader` | passed | one, as expected: `j.loader` is not attached |

In all cases Max quit by itself with exit code 0, and no Max crash was found in the Windows event log or in `CrashDumps`. Runs after the first logged
`crash recovery: patcher no longer exists` for the temporary patcher of an earlier run; why Max looks for it is not known.

Changes to `scripts/max-smoke.ps1`:

- It no longer kills a Max that does not quit (see the working rules in `CLAUDE.md`). No run has gone that way yet.
- `-OddPath` used a garbled folder name, because Windows PowerShell 5.1 reads a script without a byte order mark as ANSI. The non-ASCII letter is now
  built from its number.

On section 8: without the warning in the plain case, and with it exactly once in the `-NoLoader` case, the externals seem to share one registry with
each other and with `j.loader`. Whether `j.receive` and `j.send` reach a model has not been checked.

### 5 December 2026: install and first checks by hand (steps 6 and 7)

The package was linked into Max as in step 6; Max started with no errors. Max quit without a crash. The other checks of step 7 are not finished.

Two faults were found and fixed:

- **Integers left the data objects as lists.** Opening the help patcher of `j.model` posted `doesn't understand "list"` from the `degrade~` objects.
  Min's `send()` has no overload for `t_atom_long`, which is `long` on macOS but `long long` on Windows, so an integer went out as a list of one.
  `print` shows both alike. The data objects now send through `jamoma_max::output_value`. After the rebuild the help patcher opened without errors.
  Do not pass a `t_atom_long` to Min's `send()`.
- **`registry_outlives_static_destruction` could not find `jamoma_core.dll`** (a Windows dialog, exit code `0xc0000135`) in a `ctest` run that did not
  also discover the other tests anew; it had passed only after fresh builds. The test now gets the DLL folder in its own `PATH`.

No sound at first had nothing to do with Jamoma: the laptop's speakers were muted in Windows. Max plays through `ad_portaudio Windows WASAPI` at
48000 Hz.

### 5 December 2026: checks by hand (step 7)

Passed: no errors at start, help patchers without missing objects, reference pages, `j.send` and `j.receive` reaching a model's parameters, a model
view following them, the drawing and menus of `j.ui`, `soundfile~` and other audio models, the `hipnoscope` view, and quitting without a crash.

Failed at first: `preset:new`, `preset:write` and `preset:read` sent into the leftmost inlet of `degrade~.model` did nothing. Not a Windows fault:
`j.in~` passed on only the names of parameters and messages, and dropped the messages of `j.model`, which the old `j.in~` passed on. Fixed in `j.in~`;
the preset messages then worked in Max. The data `j.in` passed such messages out of its outlet instead; it now passes
them on in the same way. The Max tests `j_in_model_messages` and `j_in~_model_messages` cover both. Without max-test (step 9) they were run here with
stand-ins for `test.assert` and `test.terminate`: every assertion passed, and with the objects as they were before the two fixes the assertions about
the faults failed. They have not been run with max-test.

Section 8: `j.send` and `j.receive` reach a model, so the copies of `jamoma_core.dll` next to the externals work as one in this install.

### 5 and 6 December 2026: the Max tests (step 9)

Versions as above (Windows 11 Pro 26H2, Max 9.2.2, Visual Studio 2026, Python 3.13.17); max-test at commit 8c5d833d. Externals and tests from
branch `j-in-model-messages` (fded78c), the runner from branch `windows-maxtests`. `tools/maxtest` tests: 117 pass (the three that failed on
Windows because of `\` in paths now pass).

A trial run (`j.pass`, `j.in`, `j.in~`, `qmetro`) passed 8 of 8. `open_help.py` found a missing object in a help patcher, and opened `j.send` and
`j.parameter` without errors.

**All 300 Max tests, in three runs** (a run stops when Max does not quit, and the next one takes what is left): 278 passed, 21 failed, 1 timed out.
After the reruns below: 287 passed, 13 failed; with Overdrive on (see the end of this section): 296 passed, 4 failed.

| Failed | Cause |
|---|---|
| `cue_script_files`, `cue_script_model`, `cue_script_save`, `j_cue_files`, `j_model_preset_files`, `j_model_preset_unsaved`, `j_ui_menu_files`, `record~_basic` (8) | The tests write to `/tmp/...`, which is `C:\tmp` on Windows, and it did not exist. **Passed when `C:\tmp` was created.** A test fault, not a Jamoma fault: they could use a folder that exists everywhere. |
| `j_model_open` (1) | Same path, but `and_its_file_is_answered` still fails with `C:\tmp` present: the model answers with the **native path** (`C:\tmp\jamoma_m7_zzop.html`, from `target_file`), and the test waits for the path as it sent it (`/tmp/...`). The page itself is written (checked). A test fault: it should compare the file name only. | **Fixed:** the test now compares the file name only (`regexp`), and passes (9 of 9, three runs).
| `j_parameter_type_{array,decimal,integer}_ramp_and_clipmode`, `_ramp_correct_value_and_timing`, `_ramp_and_dataspace` (9) | No console errors. **Passed with Overdrive on**, except `type_array/ramp_and_dataspace`, which failed until `test.list.equals` was fixed (see the end of this section). |
| `j_receive_scheduler` (3 assertions) | Its patcher says it needs Overdrive on. **Still fails with Overdrive on**: the model is not initialised after the test's fixed 800 ms; passes with 3000 ms (see below). |
| `j_initialized_basic` (`bangs_when_it_comes_after_the_init`) | Fails alone with Overdrive off; **passed with it on**. |
| `equalizer~_bands` | The model is not initialised after the test's fixed 1500 ms; passes (13 of 13) with 4000 ms (see below). |
| `j_send~_recreate` (timeout: "Max exited before the test finished") | Passed when run alone. Cause unknown. |

**Overdrive.** In this Max `overdrive` and `dsp_overdrive` were 0 in `maxpreferences.maxpref` (Max's Options menu). Many tests depend on the scheduler
thread, so **switch Overdrive on before running the Max tests** (the runner does not check it). With it on (the author set it), the 13 tests that
still failed were run again: 9 passed (the 8 ramp tests and `j_initialized_basic`), 4 failed: `equalizer~_bands` (fewer assertions fail than
before), `j_model_open`, `j_receive_scheduler`, and `j_parameter_type_array_ramp_and_dataspace` (`overriding_unit`, which passed in the full run:
perhaps timing). Whether these pass on macOS has not been compared.

**The four that still fail, looked into on 8 December** (each run three times; probes used a copy of the tests in the scratchpad):

- `j_model_open`: see the table. The file is written; the answer is the native path. Fixed in the test: it compares the file name only and passes.
- `equalizer~_bands`: five assertions fail in every run, among them those that look at the gains of the later bands after `band/insert` and
  `band/remove`; the number of bands is right. **Cause: the model is not initialised when the test starts to send, and the test waits only 1500 ms
  for that** (`delay 1500`, "the model finishes loading"; CLAUDE.md: a test that sends values to a model must wait for its initialisation). Found
  with `error` objects that post the values in a copy of the test (which stands outside the repository):
  - The gains the test sends (1, 2, 3) never arrive; they stay 0. It is **not the resize** of the arrays: a control that does not change `bands`
    shows the same loss, and `bands` then goes to 4 by itself, which is the initialisation. A gain sent 1.0 s after a 1.5 s wait arrived, and one
    sent up to 0.5 s after it did not, also for band 1, which existed from the start. (An earlier version of this note blamed the resize and
    instances that were not there yet; that was wrong.)
  - Not the delays of 300 and 500 ms (made 1500 ms: same failures), not the integers the test sends as gains (floats: same failures).
  - With the first wait at **4000 ms the test passes, 13 of 13**. At 2500 ms it still fails. So on this computer the initialisation takes between
    2.5 and 4 s from the load of the patcher, longer than the 1.5 s that is enough on the author's Mac. Why it takes that long here has not been
    looked into.
  - **Changed:** the test now starts when `j.initialized /zzeq` bangs, not after a fixed time (the `loadbang` and the `delay 1500` are gone). It
    passed 13 of 13 in two of three runs; the third run reported "did not start" (Max did not start the test; not seen again, cause unknown).
- `j_receive_scheduler`: the same cause. It started after `delay 800` ("the model registers"); with `delay 3000` it passes (4 of 4). **Changed in
  the same way:** it starts when `j.initialized /zzvs` bangs; it passed 4 of 4 in three runs. The failures had been at every assertion that sends
  to the model.
- `j_parameter_type_array_ramp_and_dataspace` (`overriding_unit`): failed in every run with Overdrive on (with it off, `overriding_unit` passed and
  `default_unit` failed instead); the decimal and integer versions pass. **Cause found, and fixed in the helper `test.list.equals`, not in Jamoma.**
  Looked into with taps (`error` objects) in copies of the test and of `test.list.equals`, never in the real files:
  - The two lists that are compared (test.2 through `j.unit`, and test.3) have the same 36 values, differing only by round-off of about 1e-16
    (the pair with the value 0.71 by 6.7e-16, the largest of all 8.9e-16).
  - `test.equals` allows `tolerance * epsilon * max(1, |value|)`. Its defaults on a 64-bit Max are double precision and tolerance 2, which is
    4.4e-16 for 0.71: that pair is the only one of 48 over the limit, and the one that failed. With `@tolerance 20 @single_precision 1` (about
    2.4e-6) all 48 pass: a second `test.equals` with those attributes, fed the same values, said 1 for every pair.
  - In the runner the attributes of the helper had not reached `test.equals` when the comparison ran: `patcherargs` sent `tolerance 2`,
    `single_precision 1` and `tolerance 20` through `j.pass` 1.28 s **after** the 48 comparisons (log of the probe). `patcherargs` sends its
    attributes after the `loadbang` of the patcher that holds it (a known behaviour of Max; in a repro with stock objects only, a `loadbang` at the
    top asks the abstraction for the tolerance and gets 0, and the attribute arrives 30 ms later). By hand the test passes: the attributes are
    there first.
  - **The fix:** `test.list.equals` sends a bang to its `patcherargs` (through a `t l b` in front of each list inlet of the comparison) just before
    the lists go in, which makes it send the attributes again, at once (checked in the repro; a `patcherargs` with no attributes sends `done` only,
    so helpers without attributes are not affected). A comment in the helper says why. New test:
    `test_list_equals/test_list_equals_attributes` (two lists that differ by 7e-16, `@single_precision 1 @tolerance 20`): it failed before the
    fix and passes now. The ramp test passed in three runs after it (it failed in every one of five before). The 21 test patchers that use
    `test.list.equals` pass.
  - The earlier explanations given here (the comparison depends on the thread, `proxy_getinlet`, a `deferlow` in front of the inlet) were not the
    cause. `deferlow` only happened to give the attributes time to arrive.
  - A related change since: an array parameter in a vector dataspace now starts as a vector, so the lone `0.` that the two parameters posted at the
    start is gone (see `docs/changes.md`). It was not the cause of this failure.

Max did not quit in two of the three runs of these four tests either (ended by hand, as allowed).

**Audio tests and Overdrive.** With Overdrive on, 12 tests (`10harmonics~`, `amogwai~`, `brita~`, `delay~`, `echo~`, `equalizer~_basic`, `hilbert_modulator~`, `j.in~_address`, the three `cue_script` tests and `hipnoscope`, as found in a full run of 9 December) failed that passed with it off. Measured in `j_in~_address` (`Max.log`, taps): `; dsp start` blocks the main thread of Max for about 0.7 s while the audio driver opens; with Overdrive on the `delay 300` after it ran out on the scheduler thread meanwhile, and the gain sent through `j.send` (handled on the main thread) arrived after the test had read its measurements (`DSPSTATE 1` and both gain messages came within 0.2 ms of each other, after the snapshot). With Overdrive off the delay waited behind the blocked main thread. **Fix:** the 52 tests that start audio wait for `dspstate~` (`sel 1`, `onebang 1`) instead of `delay 300`; all 52 pass with Overdrive on. `onebang` is needed because tests that make and delete signal objects while audio runs (`j_in~_recreate`, `j_receive~_recreate`) rebuild the chain, and `dspstate~` then sends 1 again many times. The three `cue_script` tests failed with Overdrive on for the same kind of reason: they waited a fixed 1500 or 2000 ms for the models to load, and with Overdrive on the delay runs out on the scheduler thread while the main thread is still busy loading them (the first value sent, `a_number`, was lost). They now start when `j.initialized` of their models bangs (a `counter`/`sel` barrier for the three models of the demos); all three pass, three runs each. `hipnoscope_basic` waited a fixed 3000 ms for the model and the view; it now starts when `j.initialized /hn` bangs and passes with Overdrive on (112 assertions, three runs). The 600 ms delays between its steps ("the preset is recalled") were not changed and did not cause failures. Also seen twice: the first launch after changing test files posted `test.master: no such object` and the test did not start; the next launch was fine.

**Max did not quit at the end of three of the four runs of the runner** (a Max that stayed without a window, with a `node.exe` child):

- The first two came when Max was asked to quit before its RNBO server had connected (in the second the server needed 34 s, after an mdns error that
  Max logs and recovers from). The runner now waits for `Max received node ws port` in the log, for up to 2 minutes.
- The third came **after** the server had connected (the quit followed 3 s later), so this wait does not remove the cause, which is not known. The run
  of the remaining 33 tests ended without a hang. A Max that has not quit is never ended by the runner; in these runs the author had allowed it
  to be ended by hand.

Before the first run Max had a recovery workspace from earlier runs; the runner moves such files aside (`recovery-before-run`).

### 9 December 2026: checks by hand ([windows-manual-checklist.md](windows-manual-checklist.md))

At commit 2b33fc1 with the fixes below, Max 9.2.2, Overdrive on. `tools/maxtest/open_help.py` opened all 43 help patchers without missing
objects or errors. By hand the author went through the list: **25 of 27 items done, no problems found**. The two items about the author's own
old patchers (section 6 of the list) were left for later.

Found and fixed on the way:
- The embedded models in the help patchers of `j.in~`, `j.out~`, `j.message_array`, `j.receive~`, `j.remote_array` and `j.send~` were drawn
  on white; they now use the standard colours with a frame (`bgmode` 0, `border` 1).
- `j.namespace.maxhelp` always asked whether to save: the `jit.cellblock` objects and the `umenu` that `j.namespace` fills after loading mark
  the patcher as changed (`neverdirty` on the cellblocks does not help). A `clean` to `thispatcher` 6 s after loading removes the question;
  closing it within those 6 s still asks.
- In `j.unit.maxhelp` the panels behind the labels of the two unit bpatchers covered the menus; they are now in the background layer.
- Saving `echo~.model.maxhelp` in Max 9.2.2 stored a selection in every clip of its `playlist~`, so all clips were selected (orange) at
  load. The `selection` entries were removed; check for them after saving a patcher with a `playlist~`.

### 10 December 2026: the full Max test suite

At commit 8084167, Max 9.2.2, Overdrive on, one test per launch of Max. **300 of 303 passed** (in five runs of the runner: a run stops when Max
does not quit, and the next takes what is left). On macOS all 303 passed at the same commit, one at a time.

**The three that failed** waited a fixed time for their models to load (`delay 800`, `delay 1500` in `mapper_thresholds`), like the
`cue_script` tests before: `mapper/mapper_thresholds` and `j.reference_interface/j_reference_interface_shows` failed in each of three runs
alone, `j.send/j_send_dynamic` in one of three. They now start when `j.initialized` of their models bangs (two models, with a
`counter`/`sel` barrier, in `mapper_thresholds`); the first two passed three runs each, `j_send_dynamic` eight. In the run of 9 December all
three had passed: Max may now have been busier at the start of each launch (see the database update below).

**Max did not quit** after 51, 135, 3, 3 and 33 tests (about one launch in 40). Each time Max stayed without a window, used no CPU and still
responded; it was ended by hand (as allowed) and the rest was run. What was looked at:
- The test before it differed each time, and those tests pass alone. The hung launches had been asked to quit 1.4 and 1.8 s after the RNBO
  server connected, which many launches that quit had too (some after 0.8 s).
- Ending the `node.exe` child (the RNBO server) of a hung Max did not make it quit: Max is not waiting for that server.
- Every launch starts an update of Max's file database (`Max: starting maxdb update` in `Max.log`); in all but the first launch of a run the
  quit interrupted it (`Max: aborting maxdb update`), in hung and clean launches alike. After two hangs at the third test in a row, Max was
  started once on its own and left until `Max: maxdb update complete` (18 s); the next hang came after 33 tests. Not shown to be the cause.

The log of a launch ends at the quit request, also when Max hangs, so it says nothing more; the next step would be a dump of a hung Max. The
results do not depend on it: each test has reported before Max is asked to quit.
