# Noted for later

Ideas that are wanted but belong to no milestone yet. Nothing here is decided in detail or built.

## Unsaved presets (noted 26 November 2026)

When presets were created, renamed or deleted since the patch was opened, the changes are lost without a word if the patch is closed before the presets file is written. Neither the old `j.model` and `j.ui` (as far as their sources were searched) nor the new ones warn about this.

Steps 1 and 2 were built in milestone 7. Proposed, as its own small feature, in this order:

1. **Show unsaved changes:** a small mark in the header of `j.ui`, and a report from `j.model` that a patch can react to.
2. **Compare with the file:** "unsaved" means that the presets differ from what was last read or written (so Update Current Preset and reordering count, and undoing a change removes the mark).
3. **Then try a question at closing time:** find out by a short experiment whether Max allows it reliably. If it does, ask once per patch (Save, Don't Save, Cancel), with an attribute that switches it off for installations.

**Experiment for step 3 (29 November 2026, Max 9, macOS).** A throwaway `j.model` logged what it was told while a patcher closed with `wclose`
and while Max quit:

- The patcher calls an object's method `closebang` (not meant for externals in the SDK headers), then notifies `willfree` and `free`. This happened
  both on closing the window and on quitting.
- `okclose`, the method Max asks a text editor's owner, was not called. No call or notification was found whose answer could stop the close.

So a question with **Cancel** does not seem possible. A question with only Save and Don't Save, asked from `closebang`, might be: it was **not
tried** (whether a dialog can be shown there, closing by hand, several models, removing a bpatcher by script). **Recommendation:** do not build the
question; keep the mark. The author has not decided.

Things to keep in mind: an object learns that it goes away when it is freed and cannot stop the close from there; several models in one patch, quitting Max and scripts that remove a bpatcher must not give a row of dialogs; marking the patcher as changed would offer to save the patch, which does not write the presets file.

## Dataspaces and units (noted 30 November 2026, compared with the old library on 1 December 2026)

On a change of dataspace the old library replaced a unit that the new dataspace does not have by its neutral unit; the new objects keep the
name (`Data::set_dataspace`). Setting a unit converts the stored value in neither (see `docs/inventory/cue_script.md`).

## The namespace menu (noted 30 November 2026)

The menu that replaced the browser window has no search. If large patches make that a burden, a search could be added beside the menu. Not decided.

## Cues (noted 1 December 2026)

- **A graphical cue tool** (the author's idea): writing cues by hand is laborious and error prone when a patch changes, because every cue has to
  follow. A tool that works mostly through its interface, perhaps close to how QLab works, could be built on `jamoma::CueScript` and its player.
  Nothing is designed.
- **`cue_manager`** is not imported yet; it needs `j.namespace_selector` and `j.datetime`.
- **`j.cue` and the old text files:** the old `j.cue` wrote cues as `- cue <name>`; the new object reads and writes `CUE <name>`, so old
  `j.cue` files are not read.
- **Stopping a cue** is only possible by starting another.

## The `vst~` model (noted 1 December 2026)

Left out of milestone 9 at the author's wish: it may be more complex than the other audio models. The old model (`stereo/plugins/vst`) hosts a plug-in
through Max's `vst~`, with the parameters `vst/program` and `vst/plug`, the messages `vst/open`, `vst/title`, `vst/read`, `vst/write/bank`,
`vst/write/program`, `program`, `note`, `pitchbend`, `monoAftertouch` and `polyAftertouch`, the returns `vst/parameters`, `vst/programs` and
`vst/available_plugins`, one JavaScript file and the patcher `j.vst_bind_to_parameter`, which binds a plug-in's parameter to a model parameter. What can
be tested depends on a plug-in being installed on the machine.


## The other externals of the audio node structure (noted 2 December 2026)

Not part of milestone 9 (the builder's call, as the models do not need them): `j.array~`, `j.function~`, `j.ramp~`, `j.unit~` and `j~`. `j.send~` and `j.xfade~` are built.

## Preset lines that recall the preset of a model below (noted 2 December 2026)

A preset can now contain a line `<model>/preset <name or position>` that recalls a preset of a model below (`amogwai~` and `brita~` use it for their `hipnoscope`).
A preset that is stored again by `preset:new` or `preset:update` holds the values of the parameters only, so such a line is lost then: the 21 hipno presets are
safe as long as they are only recalled and read from their files. Whether storing should keep the line (or store the preset of the model below that is current) is open.

## `@description` on the ports (decided 18 December 2026, not built)

`j.in`, `j.in~`, `j.out` and `j.out~` get a `@description` attribute, like `j.parameter` and `j.model`, so that the ports of a model can be described
(descriptive names are asked for in `docs/patching-style.md`, rule 8). To do after the style guide is finished: the four externals, tests, reference pages,
CHANGELOG, and a look at what could use the text (auto-documentation of a model, tooltips).

## Review of all tests against the patching style guide (decided 18 December 2026, not started)

Every existing Max test (`tests/integration`, 398 patchers) is reviewed against `docs/patching-style.md`, after the guide is finished. The reason is
that the tests take very long and break on slow computers because of timed waits. A count on 18 December 2026: 1301 `delay` boxes in 143 test files
(about 561 s of fixed waiting; the largest are `cue_script`, `soundfile~`, `input%`, `spectral_gate~`, `risset_glissando~` and the `recreate` tests), 76 of them
`delay 1500` at the start of a step. Each delay is replaced by a ready signal (rules 26 to 30) or kept, with a comment and a derived time, when it asserts a process over time (rule 29).
Also reviewed: `patcherargs` (rule 31), layout, subpatcher names. Whether `test.script` is built depends on the pilot below (see the guide's test section). Run with Max closed; measure the run time before and after.

## `test.script` pilot (decided 18 December 2026, in progress)

After the patching style guide is accepted: build a `test.script` helper (a readable list of
steps that advances on ready signals, no `s`/`r`, no timed waits) and convert two or three tests as a
pilot: `alphablend%_blends` and one audio test. Run old and new versions (Max closed) and compare
run time and object count. Convert the rest, during the review of all tests against the
guide, only if the pilot shows a clear gain.

Status (18 December 2026): the guide is accepted. Baseline of the old `alphablend%` tests (all 5 pass): 1 min 14 s
for the folder (`scripts/run-maxtests.sh --dir 'alphablend%' --out build/maxtests-baseline`). Written, not yet run in Max:
`tests/integration/JamomaIntegrationTests/javascript/test_script.js` (reads comments `step <name> | <target> <message> | ...`
from its own patcher, plays one command per round of a two-`deferlow` loop, reports `<step> <0|1>` from the last number
it receives). Next: generate the converted `alphablend%_blends.maxtest.maxpat` (device under test in the same patcher,
cords instead of `s`/`r`, `loadbang` > `deferlow` > script, `route done` for `test.terminate`, `route 0 1 ...` > toggles >
`test.assert`; the old patcher is in git), run it, then pick one audio test, and compare run time and object count.
Open: whether the OpenGL context is ready without the old `delay 1500`; how to lay out nine wide `test.assert` boxes
without crossings.

## Windows of help patchers in tests (noted 20 December 2026)

`j_model_open` asserts that the help patcher of a model is **loaded** (its model appears in the namespace), no longer that it has a **visible
window**. Max's js has no list of windows: `max.frontpatcher.wind` and `next` reach only the windows behind the one with the focus, and on
Windows a window opened by `fileload` and `vis` does not take the focus (a `front` after `vis` did not change that; measured 20 December 2026,
10 runs each). A missing `vis` is therefore not caught by that test. A way to ask for the window of a given patcher, for instance an answer from
`j.model` that says whether the window it opened is visible, would bring the check back.

## Video models not ported (decided 17 December 2026)

Milestone 11 ported the video models the author selected. Not ported:

- `avg4%`, `edge%`, `plur%`, `fft%`, `ifft%`, `slitscan%`: not selected.
- The models of the Musical Gestures Toolbox (`motion%`, `motion2%`, `motiongram%`, `foreground_mask%`, and probably `similarity%` and `background%`),
  which continues as MGT-python.
- `gl_videoplane` and the other OpenGL models, which belong together in a later milestone.
