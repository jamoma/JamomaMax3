# Milestone 7 results

**Headline:** every item of the two `j.ui` menus does something: a reference page made from the running model opens in the browser, the help
patcher and the model's patcher open, **Edit Current State** shows the values as text, and choosing a parameter, message or return opens an
inspector that shows its attributes. Unsaved and altered presets are marked. The package has a `package-info.json` (version 0.7.0) and the README is
current. All tests pass on macOS. The changes made after the author's review have **not** been checked by the author, and the branch has not run on
the server.

## Review by the author, 30 November 2026

Passed: all listening checks of milestone 6, **Open Model Internal**, **Edit Current State**, closing and reopening the inspector, the unsaved mark
in both themes. Changed afterwards:
- The help patcher opens without the reference sidebar; views ignore the panel's menu messages.
- The inspector only shows. The reference page is a generated HTML page. The state editor sends only the edited lines.
- An altered current preset is marked in the menu. The panels of the model views follow the theme.
- **Add Band** and **Remove Band** work: `j.send` ignored `:inc` and `:dec` addresses. `preset:recall` is accepted again.
- The inspector and state editor staying open after a model was deleted could not be reproduced: deleting by script closed both. Not changed.

## Run of 30 November 2026, after the review

macOS 27.2 arm64, Max 9.

| What | Result |
|---|---|
| Every Max test, one test per Max launch (215 on commit `32fe644`; macOS then failed to launch Max once, and the other 42 ran on `f412e65`, which differs in two unit test names) | **257 of 257 pass** (1227 assertions) |
| Core unit tests, with the tool checks; also under both sanitizers (on `32fe644`) | 559 of 559 pass |
| Tool tests, reference pages, package references | pass, no differences |
| Help, model, module and view patchers and the inspector | 106 opened, no missing object or load error |
| Doxygen (on `f412e65`) | no warnings |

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

- Max's `send` and `receive` take the message `preset` as their own and drop what follows; through a patch cord `preset <name>` works. (First
  reported here as a fault of `j.model`; it is not.) Use `preset:recall` through them.
- **Older, not changed:** setting a node's dataspace keeps the old unit name, and setting the unit does not convert the stored value.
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
- Whether presets are unsaved is worked out by writing them all as text, also each time the panel is drawn.
- No console line when **Edit Current State** brings the open presets editor forward (a model has one editor window).

## Not covered

- By eye: the changes after the review.
- Windows with Max.

## Checks for the author

1. The views of `input~`, `output~` and the large `equalizer~` and `mapper` views in a light and a dark theme.
2. **Open Model Reference Page** (the browser opens the page) and **Open Model Help Patch** (no sidebar).
3. **Add Band** and **Remove Band**; the dot on an altered preset; the inspector.
4. Delete the `equalizer~.model` box itself, not its view, with the inspector and state editor open: both windows should close.
