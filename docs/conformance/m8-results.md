# Milestone 8 results

**Headline:** cue scripts work again. The `cue_script` model runs the old script format, now through the object `j.cue_script`, and all cues of
the old demo script run in a Max test. The author has tried the checks below on 1 December 2026 and reported no problem. **The final full run
is still to be made:** the last one was made early that day, before the changes that followed it.

## Full run of 1 December 2026

macOS 27.2 arm64, Max 9, on commit `15d3489`.

| What | Result |
|---|---|
| Every Max test, one test per Max launch | **267 of 267 pass** |
| Core unit tests, with the tool checks; also under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 598 pass in each |
| Tool tests (`python3 -m unittest discover` in each folder of `tools`) | 150 pass |
| Reference pages and package references | no differences |
| Help, model, module and view patchers, the inspector and the namespace components (`j.namespace.maxhelp` left out) | 113 opened, no missing object or load error |
| Doxygen | **failed**: 20 test cases and one declaration in `j.cue_script` had no comment |

**The Doxygen fault was repaired afterwards:** comments were added, and the new test cases were renamed to the style of the other tests (a comma
in a name made Doxygen read it as two parameters). Only comments and test names changed. Build, the 598 unit tests under all three builds and
Doxygen then passed; the Max tests and load checks were not repeated.

Console errors in the Max tests are those the tests provoke on purpose (new here: `j.cue_script` told to save or edit without a script, and to
read a file that does not exist), and "Node for Max process manager quit" at each quit.

## Saving a patch crashed Max (found by the author, 1 December 2026)

Saving `cue_script.model.maxpat` crashed Max once and froze it once. Max calls a method named `save` on every object of a patcher it saves, and
`j.cue_script` had a message of that name: it read what Max passed as a number of arguments and allocated memory without end. No test of the
full run above had saved a patcher holding the object.

Repaired: the object's message is `write`, as in `j.cue` (the model still takes `script/save`). New tests:

- `tools/package/test_message_names.py` fails if an external gives a message the name of such a method.
- `cue_script_save`: Max saves a patcher that holds every external of the package.

In the model test, each save step now first puts other content in the file, so that a file left by an earlier run cannot pass.

Run after the repair, same machine: the 598 unit tests, Doxygen, the reference pages, the tool tests of `tools/package` and the package
references pass; the 6 Max tests of `cue_script` pass; its 4 patchers load without errors. The rest of the full run was not repeated.

## Changes after the author began testing

All on 1 December 2026. Each row says what ran for that change, on macOS 27.2 arm64, Max 9.

| Change | What ran | Result |
|---|---|---|
| An editor bundle and package "Jamoma" for TextMate and Sublime Text; the demo script is `cue_script.demo.cuescript.txt` | Tool tests of `tools/package`, package references; the demo Max test and the 4 load checks after the rename; tried in both editors | pass |
| An attribute is written `name:attribute`; the slash after the colon is deprecated and reported. A model takes `<name>:<attribute>` at its inlet (it did not) | 602 unit tests, Doxygen, tool tests; 47 Max tests of cue scripts, `j.model`, `j.send`, `j.receive` and `j.remote`; 5 patchers loaded | pass |
| The five older message names of the model are removed; `get_state` leaves an empty line after each model | 602 unit tests, Doxygen, tool tests; the 6 Max tests of `cue_script`; 2 patchers loaded | pass |
| The message at start names the commit | Unit tests, Doxygen, tool tests; the message seen in the Max console | pass |
| The `qmetro` help patcher no longer changes the unit of `time` | Tool tests, package references; the help patcher loaded | pass |
| Comments of the demo script; `scripts/install-editors.sh` | Tool tests (70 in `tools/package`); the author ran the script | pass |
| The settings of ramp functions are attributes, so cue scripts set them; their editor snippets | 606 unit tests, also under both sanitizers, Doxygen, tool tests; the 6 earlier Max tests of `cue_script` and the new one | pass |

## Tried by the author

1 December 2026, all reported as working:

- Their own cue scripts, in the patches that used them. To be repeated as more models are ported: many patches use models not yet there.
- **Edit with**; saving twice in quick succession from the editor.
- **View** while a cue waits, closed with and without a change; **Get State** while View is open keeps the edits, and ends each model's lines
  with an empty line.
- **Save Script As**; the tick of the cue menu; no patch needed one of the removed message names.
- The console warning for the slash form; the commit id in the message at start.
- The install script; snippets, cue and preset lists in Sublime Text and TextMate, and the preset syntax in TextMate.

Not tried, as the author does not do it in performance: a cue with a line that deletes the model.

## Build server

Build, unit tests, Python tool tests and the Doxygen check on macOS and Windows, 1 December 2026. The server now also runs the tool tests of
`tools/package`. The latest finished run when this was written passed on both: commit `f64874d` (run 46711973824).

## The Max tests of cue scripts

| Test | Covers |
|---|---|
| `cue_script_demo_constructs` | Each kind of line in the demo script against the real objects, checked before the object was built |
| `cue_script_run` | Order, waits, ramps, a cue that starts another, unknown names and addresses |
| `cue_script_files` | Reading, saving, the file watcher |
| `cue_script_model` | The model's messages (and that the older names do nothing), the cue menu, saving to a bare file name |
| `cue_script_demo` | All seven cues of the demo script, with the output muted and a copy of the script that keeps it silent |
| `cue_script_save` | Saving a patcher that holds every external (added after the full run) |
| `cue_script_ramp_settings` | A script that sets a ramp function and its settings; the ramp has that shape (added after the full run) |

## Differences from the old model

In `docs/changes.md`, "Cue scripts (milestone 8)".

## Choices made while building

Not discussed beforehand; any can be changed.

- A file is looked at once more 1.1 s after it is watched, because Max's file watcher missed a save made within a second of a read.
- If the file changes but its content does not, a script edited in the View window stays in use.
- The older message names (`loadScript` and the like) were kept at first; the author had them removed on 1 December 2026.
- `j.cue` now writes quotes around a text that would otherwise read back as a number.
- Left as they are: `1A`-style hexadecimal numbers, backslashes inside quotes (an escape, as in Max), `,` and `;` kept inside words, **Edit
  with** given the path of a program instead of an application's name, and the order of cues sent from the scheduler thread and the main thread.

## Found on the way

- Saving to a file name without a folder had never worked in `j.cue`, `j.model` or `j.cue_script`; it now saves beside the top-level patcher.
- A `j.model` in the same patcher as `cue_script.module` makes the module's model its child, so addresses change.
- Saving a patch that held `j.cue_script` crashed Max (above).
- A model did not take `<name>:<attribute>` at its inlet: it sent the words to the parameter as a value.
- **Older, not changed:** setting a unit or dataspace does not convert the stored value, and the patch below receives numbers in the new unit.
  The old library did not convert it either. One unit for each parameter is the author's design.

## Final review

A fresh Opus reviewer read the code, the scripts and the documents. No critical fault. Fixed:

- **Get State** closed the View window and lost its edits (no automated test: checked by the author).
- `script/save` with a bare file name failed.
- A cue named by a number (`CUE 01`) was not found by `cue 01`.
- A script with carriage-return line ends was read as empty, without a message.
- **Edit with** set to `none` tried to open an application of that name.
- An include order that could break the Windows build.

Left, minor:

- If a watched file is gone for more than a second, it is no longer watched.
- Windows: paths with non-ASCII characters may fail to open (as in `j.cue` and `j.model`).
- `script/save` writes straight into the file; a full disk could leave it cut short.
- An editor that adds a byte order mark counts as a change.
- Max waits while the external editor is being started.
- No Max test for an editor that saves by renaming, a line that deletes the model, or closing the text window.

## Not covered

- Windows with Max.
- Max crashed once while closing a patcher (1 December 2026, on its timer thread, with no Jamoma code on any thread). 25 automated runs with the
  cue script help patcher did not reproduce it; the cause is unknown.
- `cue_manager`, the older `j.cue` text format, a command that stops a cue, and a graphical cue tool (all in `docs/later.md`).
