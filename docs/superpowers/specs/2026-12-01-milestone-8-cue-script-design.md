# Milestone 8: cue scripts

Design, 1 December 2026. **Approved by the author.** Decisions marked **(author)** were made by the author; those marked **(builder's call)** were not
discussed and may be changed.

## Intent

The author wrote the cues of pieces by hand in text files, shaping each change with ramps, easing functions and units, and ran them with the
`cue_script` model **(author)**. Milestone 8 brings `cue_script` back so that older patches work again **(author)**. The reference for how it was
used is the old help page `cue_script.model.html` and the demo script **(author)**. Where the help page and the latest patch differ, the patch
says how it behaves (`JamomaMax/Jamoma/patchers/models/data/cue_script`).

**Success:** an existing cue script and the patch that used it run in Max 9 with the same results and the same timing, without editing the script.

**Not now:** a mostly graphical cue tool, perhaps close to how QLab works, may come later **(author)**; it goes into `docs/later.md`. This
milestone should not stand in its way.

## Approaches

| | For | Against |
|---|---|---|
| **A. A new C++ core** that reads and runs scripts, inside the imported model and view (chosen, author) | Waiting and cancelling can be tested with a simulated clock; errors can name the line; a base for later tools | More work; small differences from the old patch must be caught by tests |
| B. Import the old patch and repair it | Quickest, closest | Needs its workarounds for `uzi`; hard to test; weak base |
| C. Teach `j.cue` the format and `WAIT` | One cue object | A `j.cue` cue is a stored state, not a timed script |

## The script

```
##############################
CUE sweep # (fold)
##############################
    /filter/frequency 3000 ramp 3000
    /output/audio/gain:/ramp/function easeInOutSine
    WAIT 6000                                   # milliseconds
    /output/audio/gain 0.5 linear ramp 2000
# (end)
```

- `CUE <name>` starts a cue; the name is the first word. The cue ends at the next `CUE` or the end of the file. `# (end)` is a comment.
- `#` starts a comment, anywhere on a line. Inside double quotes it is kept **(builder's call;** the old patch cut there too**)**.
- `WAIT <ms>` pauses the cue. `CUE` and `WAIT` are written in capitals, as the old patch required.
- Every other line is an address followed by its value. It is sent as `j.send` sends it: the target handles units, `ramp`, ramp functions,
  attributes (`x:/ramp/function`) and aliases. A quoted value is one word. A line with an address alone sends the message without a value
  **(builder's call;** what the old patch did here could not be told from reading it**)**.
- Lines before the first cue are ignored. A second cue with a name already used is ignored. A line that is not understood, and a `WAIT` without
  a number, are skipped. Each of these is reported with its line number when the script is read **(builder's call;** the old patch was silent**)**.

## Running a cue

- `cue <name>` runs the lines in order. The cue starts on the main thread after the current event, as before; lines up to the next `WAIT` are
  sent in one go.
- After a `WAIT`, the time is measured by Max's scheduler and the lines are sent on the main thread, as the old patch did.
- Starting a cue ends the one that is running, with its pending `WAIT`. Ramps already started in the targets go on.
- A line may start another cue (or the same one). The rest of the first cue is not run, and the new one starts after the current event, so a
  script that calls itself cannot lock Max up.
- A name that is not in the script is reported and changes nothing **(builder's call;** reading the old patch, it stopped the running cue**)**.
- Reading a script, also by the file watcher, ends a running cue, as before. So does deleting the model.
- Lines to `view/freeze` and `view/highlight` are skipped without a word: they are in old scripts and neither is built **(author accepted the
  proposal for `view/freeze`; `view/highlight` is the builder's call)**. Any other address that nothing answers to is reported once per run, with
  its line **(builder's call)**.

## The model

Messages, as in the latest patch:

| Message | What it does | Older name, also accepted **(author)** |
|---|---|---|
| `script/read [file]` | Reads a script (without a file: a dialog) and watches the file | `loadScript` |
| `cue <name>` | Runs a cue | |
| `script/view` | Opens the script in Max's text window | `view` |
| `script/edit_with [application]` | Opens the file in an external editor (default TextEdit, Notepad on Windows) | `editWith` |
| `script/save [file]` | Writes the script (without a file: to the file in use, else a dialog) and watches that file | `saveScript` |
| `get_state` | Opens a text window with the present values | `getState` |

- Return `cues`: the names, in the order of the script, sent when a script has been read.
- A file that cannot be read, or has no cue, leaves the script in use as it is and is reported **(builder's call)**.
- Nothing opens a dialog when a patch loads **(author's rule)**.
- Closing the text window of `script/view` takes the edited text into use. The file changes only with `script/save`; if the file changes on disk,
  it replaces the text in use **(builder's call)**.
- `get_state` writes, for each top-level model in priority order, `# Module <name>` and one line `<address> <value...>` per parameter, in a form
  that can be pasted into a script.
- The view keeps its controls: the cue menu (ticking the last cue), **Load Cue Script**, **View**, **Save Script As**, **Edit with**,
  **Get State** and a file dropped on it.

## Parts

- **Core (no Max):** the script reader (text to cues, each a list of sends and waits with line numbers, and the problems found) and the player
  (given a clock, a way to send and a way to run something after the current event). Word splitting is shared with the `j.cue` reader.
- **External `j.cue_script`** **(builder's call for the name):** the files, the watcher, the text windows and the clock. Messages `read`, `save`,
  `edit_with`, `view`, `cue`, `get_state`; its dump outlet reports `cues <names...>`, `cue <name>` when one starts and `done <name>` when its
  last line has been sent.
- **Package:** `cue_script.{model,module,view}.maxpat`, the presets file, the help patcher and the demo script, imported under the usual rules.
  Inside the model the old script-handling subpatches give way to `j.cue_script`. A reference page for the object.

## The demo script and help patcher

The demo script is the acceptance example: it shows almost all features that may be used **(author)**. All of its cues are run. Addresses in it that no model has (at least `/input_help/balance`) are corrected or removed in the
package's copy, each listed in `docs/changes.md`; the old files stay as they are. The help patcher keeps its three audio models and is silent
until the user turns it up.

## Testing

- Unit tests of the reader and the player, with a simulated clock: order, waits, cancelling, a cue that calls another or itself, re-reading and
  removal during a wait, every kind of faulty line. The old demo script is one of the test texts.
- Max tests, quiet: a script with ramps, units, an easing function and waits against parameters; file reading, the watcher, `get_state`, the old
  message names, the view's menu.
- **Check early:** each construct of the demo script against the real models, before the object is finished. This includes the known fault that
  setting a unit or dataspace does not convert the stored value: if scripts depend on it and the old library converted, it is fixed here.
- The author tries one or more of their own scripts, the external editor and the text window.

## Left out

`cue_manager`; making `j.cue` read the old `- cue` text format (a gap found while reading for this design); a way to stop a cue other than
starting another; the graphical cue tool. All are listed in `docs/later.md`.

## Risks

- The author's own scripts may use something that neither the demo nor the patch shows.
- `script/edit_with` relied on a message of Max's text object; how the new object starts an editor must be tried on macOS. Windows cannot be
  tried.
