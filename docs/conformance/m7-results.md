# Milestone 7 results

**Headline:** every item of the two `j.ui` menus does something, unsaved and altered presets are marked, the namespace browser is a native menu,
and the large `mapper` view works again. The author has checked the changes of all review rounds. Every local test passes on the final code
(run of 30 November 2026, below).

## Review by the author, 30 November 2026

**First round.** Passed: all listening checks of milestone 6, **Open Model Internal**, **Edit Current State**, closing and reopening the inspector,
the unsaved mark in both themes. Changed afterwards:
- The help patcher opens without the reference sidebar; views ignore the panel's menu messages.
- The inspector only shows. The reference page is a generated HTML page. The state editor sends only the edited lines.
- An altered current preset is marked in the menu. The panels of the model views follow the theme.
- **Add Band** and **Remove Band** work: `j.send` ignored `:inc` and `:dec` addresses. `preset:recall` is accepted again.

**Second round.** **Add Band** and **Remove Band** act at the band shown; the inspector became the object `j.inspector`; the reference page became a
short table that opens for details; **Open Model Help Patch** showed nothing and was repaired; the small `mapper` view lost its second **+** button.
The author confirmed these, and that the inspector and state editor close when the `equalizer~.model` box itself is deleted.

**Third round and after.**
- Numbers are written out (`100.0`, not `1e+02`); both `j.ui` menus begin with the model class; the reference page keeps a readable width;
  the description of `limiter/active` was corrected.
- The namespace browser. Repairs to its window did not give it the behaviour of a pop-up (a click elsewhere was not reported to it), so the author
  chose a native menu: `j.namespace_menu` ([design](../superpowers/specs/2026-11-30-namespace-menu-design.md)). The window and its search are gone.
- The `mapper`: choosing an address fetches its range; input and output can be cleared; the large view shows the curve and position lines again and
  has numbers for the thresholds; the output up threshold takes effect; actions are sent only when a threshold is crossed.
- `j.send` without an address sends each message to the address it names (it kept the first one).
- `j.ui`: a lit bypass button is amber, a lit mute button a stronger red, and the active and **+** buttons keep their ring.

The author approved these in Max, among them the numbers, the menus, the reference page, the namespace menu (second click, Esc, tick, light
theme, mapping), the button colours, and the `mapper` position lines and thresholds.

## Full run of 30 November 2026, final code

macOS 27.2 arm64, Max 9, on commit `3117022`.

| What | Result |
|---|---|
| Every Max test, one test per Max launch | **262 of 262 pass** (1277 assertions) |
| Core unit tests, with the tool checks; also under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 577 pass in each |
| Tool tests (`python3 -m unittest discover` in each folder of `tools`) | 150 pass |
| Reference pages and package references | no differences |
| Help, model, module and view patchers, the inspector and the namespace components (`j.namespace.maxhelp` left out) | 109 opened, no missing object or load error |
| Doxygen | no warnings |

Console errors in this run are those the tests provoke on purpose (in `j.reference_interface/shows` a `set` that the inspector must ignore, and
the test's own `int` objects receiving its string value), and "Node for Max process manager quit" at each quit. `j.ui/audio_controls`, which
failed once in an earlier targeted run, passed.

## Tests run after the second and third rounds

Only tests of what was changed, on macOS 27.2 arm64, Max 9. Each row is the run at the time of the change.

| Change | What ran | Result |
|---|---|---|
| Round 2 | Local checks and both sanitizers; load check of patchers | pass; the load check was stopped after 88 of 106, all fine |
| Namespace menu | Its unit tests, package references, test layout, Doxygen; the menu, address field and three `mapper` Max tests; two help patchers | pass |
| Mapper view and thresholds, `j.send` | All `j.send`, `mapper` and `j.map` Max tests; two help patchers; package references and reference pages | pass |
| Actions only on crossing | All `mapper`, `j.map` and `j.ui` Max tests | 22 of 23; `j.ui/audio_controls` failed its gain and mix levels once and passed twice when run again |
| Button colours and rings | none (drawing only) | |

The new help patchers of `j.namespace_menu` and `j.inspector` opened without errors and were looked at in Max.

## Full run of 30 November 2026, after the first review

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

In `docs/changes.md`, "The menus of `j.ui` (milestone 7)", which also holds the changes to the namespace browser and the `mapper`.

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

- Windows with Max.
- An independent review of what was changed after the second review round.
