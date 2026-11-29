# Milestone 7 results

**Headline:** every item of the two `j.ui` menus does something: the model's reference page, help patcher and patcher open, **Edit Current State** shows
the values as text, and choosing a parameter, message or return opens an inspector that shows and edits its attributes. Unsaved presets are marked
and reported. The package has a `package-info.json` (version 0.7.0) and the README is current. All tests pass on macOS. **The new windows have not
been checked by eye by the author**, and the branch has not run on the server.

## Run of 29 November 2026

macOS 27.2 arm64, Max 9, on commit `0a20424`.

| What | Result |
|---|---|
| Every Max test (`run_maxtests.py --all`), one test per Max launch | **255 of 255 pass** (1228 assertions) |
| Core unit tests, with the tool checks | 553 of 553 pass |
| The same under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 553 pass |
| Tool tests (`python3 -m unittest discover` in each folder of `tools`) | 150 pass |
| Reference pages and package references | no differences |
| Help, model, module and view patchers and the inspector (`scripts/check-help.sh`; `j.namespace.maxhelp` left out) | 106 opened, no missing object or load error |
| Doxygen | no warnings |

Console errors in the full run are those the tests provoke on purpose, and "Node for Max process manager quit" at each quit.

## Differences from the old objects

In `docs/changes.md`, "The menus of `j.ui` (milestone 7)".

## Found on the way

- **Older bug, not fixed:** `preset <name>` sent to `j.model` through a patch cord recalls nothing; Max posts `extra arguments for message "preset"`
  and the model then asks for a name. `preset:recall`, the old name, is not a message of the new `j.model` either. Recall from the menu of `j.ui`
  and with `preset:interpolate` works.
- A question when a patch with unsaved presets closes: see `docs/later.md`. No way to offer **Cancel** was found; a question with Save and Don't
  Save was not tried. Not built.
- A first version of the inspector's unit menu, built with `coll`, made every inspector test hang. The cause was not found; a small script does it now.

## Final review

A fresh Opus reviewer read the C++, the scripts, the inspector's generator and the documents. Fixed, each with a test that failed first:
- Presets read from a file were reported as unsaved for a moment, at load and at every `preset:read`.
- `inf` and `nan` came back from state and presets texts as symbols.
- `state:edit/apply` used up the text the open state editor compares with.
- The inspector cut a string value at its first space.
- Inspector menus could show a value the node did not hold, and kept their choices when the node was gone.

Left, minor:
- A value that changes while it is being typed in the inspector is overwritten.
- Whether presets are unsaved is worked out by writing them all as text, also each time the panel is drawn.
- No console line when **Edit Current State** brings the open presets editor forward (a model has one editor window).
- To decide: an edited state text sends every line, also those not changed, as the design says.

## Not covered

- By eye: the final inspector in the light and dark themes, the unsaved mark, the state editor window, the reference page and help patcher windows.
- Closing an inspector window by hand with the mouse, and opening it again.
- Windows with Max.
- The listening checks of `m6-results.md`.

## Checks for the author

In Max 9, with `qmetro.model.maxhelp` and `equalizer~.model.maxhelp`:
1. Menu circle of `j.ui`: **Open Model Reference Page**, **Open Model Help Patch**, **Open Model Internal** each open the right window.
2. **Edit Current State:** a line can be copied; change a value, close the window, and the model follows; close without a change, nothing happens.
3. Click the address, choose a parameter, a message and a return: the inspector shows them; menus offer the right values; changing the dataspace
   changes the unit menu; an edit takes effect. Close the window by hand and choose the same item again: it opens.
4. Delete the model while an inspector and the state editor are open: the windows go, or closing them does no harm.
5. Create a preset: the dot appears on the menu circle; save the presets file: it goes.
6. Look at 3 and 5 in the light theme too.
7. The listening checks of `m6-results.md`.
