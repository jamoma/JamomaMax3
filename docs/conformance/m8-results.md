# Milestone 8 results

**Headline:** cue scripts work again. The `cue_script` model runs the old script format, now through the object `j.cue_script`, and all cues of
the old demo script run in a Max test. A full local run passed apart from a documentation check, repaired since (run of 1 December 2026,
below). The author then found that saving a patch crashed Max; that is repaired too (below). The build passes on macOS and Windows. The author
has not yet reported on their own cue scripts.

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

## Build server

1 December 2026, commit `ddca3a6` of branch `milestone-8`: build, unit tests, Python tool tests and the Doxygen check **pass on macOS and
Windows** (run 46588979733). The server now also runs the tool tests of `tools/package`.

## The Max tests of cue scripts

| Test | Covers |
|---|---|
| `cue_script_demo_constructs` | Each kind of line in the demo script against the real objects, checked before the object was built |
| `cue_script_run` | Order, waits, ramps, a cue that starts another, unknown names and addresses |
| `cue_script_files` | Reading, saving, the file watcher |
| `cue_script_model` | The model's messages, the older names, the cue menu, saving to a bare file name |
| `cue_script_demo` | All seven cues of the demo script, with the output muted and a copy of the script that keeps it silent |
| `cue_script_save` | Saving a patcher that holds every external (added after the full run) |

## For the author to try

No test can do these.

1. **Your own cue scripts**, in the patches that used them. This is the real test of the milestone.
2. **Edit with**, using TextEdit and then your own editor.
3. Save from that editor: the script should be taken up, also a second time soon after the first.
4. **View** while a cue is waiting: edit and close the window (the edit takes effect and ends the cue), and close it without changes (the cue
   goes on).
5. **Get State** while the View window is open: the edits in View must survive.
6. The cue menu ticks the cue that was run last.
7. A cue with a line that deletes the model, if any of your patches does such a thing.

## Differences from the old model

In `docs/changes.md`, "Cue scripts (milestone 8)".

## Choices made while building

Not discussed beforehand; any can be changed.

- A file is looked at once more 1.1 s after it is watched, because Max's file watcher missed a save made within a second of a read.
- If the file changes but its content does not, a script edited in the View window stays in use.
- The older message names (`loadScript`, `view`, `editWith`, `saveScript`, `getState`) are `j.message` objects, so they show in a namespace
  browser beside the present names.
- `j.cue` now writes quotes around a text that would otherwise read back as a number.
- Left as they are: `1A`-style hexadecimal numbers, backslashes inside quotes (an escape, as in Max), `,` and `;` kept inside words, **Edit
  with** given the path of a program instead of an application's name, and the order of cues sent from the scheduler thread and the main thread.

## Found on the way

- Saving to a file name without a folder had never worked in `j.cue`, `j.model` or `j.cue_script`; it now saves beside the top-level patcher.
- A `j.model` in the same patcher as `cue_script.module` makes the module's model its child, so addresses change.
- **Older, not changed:** setting a unit or dataspace does not convert the stored value. The old library did not convert it either.

## Final review

A fresh Opus reviewer read the code, the scripts and the documents. No critical fault. Fixed:

- **Get State** closed the View window and lost its edits (no automated test: see the author's list).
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
- `cue_manager`, the older `j.cue` text format, a command that stops a cue, and a graphical cue tool (all in `docs/later.md`).
