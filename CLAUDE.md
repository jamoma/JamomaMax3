# JamomaMax3: notes for Claude Code

JamomaMax3 is a clean-room rewrite of Jamoma for Max as a Max 9 package: a Max-free C++20 core (`core/`), thin Min-API externals (`externals/`)
and the package (`package/Jamoma`). The goal is that old patchers keep working. The design is in
`docs/superpowers/specs/2026-11-21-jamomamax3-modular-design.md` and the later specs beside it.

The author works on this project on macOS and (from later on) on Windows. This file and the repository are what the two machines share: notes that a
session keeps locally do not travel. Put anything a later session must know here or in `docs/`.

## Working with the author

- Commit only when asked. Push only when asked.
- Ask before merging into `main`, tagging a milestone, or pushing `main`.
- Never discard, overwrite or commit the author's uncommitted edits without being asked. Patchers the author has arranged and saved in Max are only
  changed by small text edits: no generator, layout or cleaning tool over them.
- Never kill a Max that the author has open, and do not rebuild the externals or run Max tests while it is open.
- Never kill Max during a test run: it saves a recovery workspace and runs those patchers again at the next start.
- Warn the author before a run that crashes Max on purpose: the crash dialog stays on screen and later runs report "did not start".
- Work on both machines through Git: pull before starting, push (when asked) before switching. Keep untested platform fixes on a branch.

## Patchers follow the style guide

Every patcher file you create or change follows `docs/patching-style.md`: a `.maxpat` (this includes every test, helper and abstraction) or a `.maxhelp`,
whether you edit it by hand, with a script or with a generator. Before the first edit, read the rules that apply (help patchers: rule 37; flow and cords:
rules 1 to 13; the constants table); never place objects at coordinates you made up. When you are done, run
`python3 tools/package/check_layout_changed.py` and fix what it reports, and say in your report that you ran it. The pre-commit hook
(`git config core.hooksPath .githooks`, once per clone) and the `patcher_layout_changed` test run the same check: a new patcher must have no overlap, crossing or
upward cord, a changed one must not get worse.

## Priorities and settled decisions

- Priorities: (1) give Jamoma to other users with at least the most critical features restored; (2) get the author's own older patches running.
- Old behaviour is read **only** from the old repository `github.com/jamoma/JamomaMax` (with its `JamomaCore`), never from an older Jamoma release such
  as 0.5.7, which differs substantially.
- One unit per `j.parameter` is the design. Do not propose a separate entry or "native" unit.
- Values of enumerated attributes start with a small letter (`equalPower`, `linear`).
- `j.panorama~` is now `j.stereo_balance~` (alias in `package/Jamoma/init/jamoma-objectmappings.txt`; further aliases go there). The old `j.balance~`
  matches the level of a signal to a reference; when ported it is `j.level_balance~`.
- `jmod.<name>` in old material means `<name>.module`.
- `record~` and the like never open a file dialog on load, only when the user chooses.
- Versions become 3.0.0 alpha when release preparation starts; do not change the version before the author asks. The number is in
  `core/src/version.cpp`, the CMake project version and `package/Jamoma/package-info.json`.
- Decided, not yet done (3 December 2026): `j.parameter`, `j.message` and `j.return` should stop registering at the root in their constructor
  (`externals/common/data_object.hpp`) and register only in the deferred call, once their model is known. As a separate change: check that the retry for
  the plain name can then go, note in `docs/changes.md` (after testing it) that a `j.send` fired directly by `loadbang` can miss, and do a full Max run.

## Build and test

See `README.md` (presets `macos` and `windows`), `tests/integration/README.md` and `docs/conformance/README.md`. Windows has only been built by CI:
see `docs/windows-setup.md`.

- Sanitizer builds must not write into the package Max uses: set `-DJAMOMA_PACKAGE_DIR` to a folder of their own.
- Max tests are read from top to bottom: steps ordered with triggers, as few timed `delay` objects as possible (`deferlow` for put-off work), heavy
  logic in a subpatcher. Build new ones with `tools/maxtest/make_test.py`.
- A model is initialised some time after the patch has loaded. A test that sends values to a model must wait for that, or the defaults overwrite them.
- A test that starts audio waits for `dspstate~` (its left outlet sends 1 once audio runs; then `sel 1` and `onebang 1`, as the chain can be rebuilt), never for a `delay`: `; dsp start` blocks the main thread for about 0.7 s on Windows, and with Overdrive on a delay runs out on the scheduler thread before the messages that go through the main thread have been handled. See "Audio" in `tests/integration/README.md`. The Windows runs of the Max tests have Overdrive on.
- Max writes console errors to its log (`Logs/Max.log` in the Max 9 application support folder) as `[time error] ...`, without the object name. Search
  the log of a run for ` error]` before reporting it. To see which `print` posted a line, put a `prepend TAG` before it.
- If audio level checks fail at random, check the audio device first: Bluetooth headphones change sample rate and stall mid-run.
- Every `attribute<numbers>` in an external needs a setter returning `jamoma_max::values_or_default` (`externals/common/max_attributes.hpp`), and a
  custom getter returns at least one atom: an empty value kills Max. Add an `<object>_attributes` Max test (`tests/integration/JamomaIntegrationTests/javascript/attribute_reads.js`) for each new
  object with list attributes.

## Importing patchers from the old repository

`tools/package/clean_patcher.py <files>` does most of it (`tools/refpages/migrate_help.py` calls it); for a patcher imported another way, run it by
hand.

- Remove custom colours from boxes and patcher backgrounds. Jamoma objects keep theirs, except `j.textslider` and `j.ui`, which use their default
  colours. `filtergraph~` keeps its colours (stacked graphs need them); check other overlaid objects.
- Fonts are Arial (bold as the bold face); size 13 becomes 12; in help patchers a default font size of 10 becomes 12.
- Help patchers: no `bpatcher j.maxhelpui.maxpat`. The first tab has `jsui helpdetails.js`, every other tab `jsui helpname.js`, with the object or model
  name as argument; the header is at least 77 high.
- Every imported model needs `package/Jamoma/docs/refpages/models/<name>.model.maxref.xml` (digest = description, text from the old repository), and
  components with help files one in `docs/refpages/components/`. Remove a comment under the header that only repeats the description.
- By hand, not by the tool: in help patchers with audio, replace `dac~` and its `startwindow`/`stop` messages with a local `ezdac~`, unless the `dac~`
  has more than two inlets or uses other outputs than 1 and 2. Model patchers keep their `dac~`.

## Documentation

- `CHANGELOG.md`: anything new compared with the old Jamoma (an attribute, a message, a behaviour), under "Unreleased", in the same commit.
- `docs/changes.md`: deliberate differences from the old behaviour.
- `docs/later.md`: wanted ideas that belong to no milestone.
- `docs/conformance/`: the results of each milestone.
- Doxygen warnings are errors (`cmake --build --preset <preset> --target docs`).
