# Milestone 9: things for the author to review at the end

A list that is added to during the milestone and read before it is finished. Each item says what was seen, what has been tried, and what is left.

## `echo~`: the message `clear` cannot be reached by address

**Seen.** In the model `echo~` the message `clear` (`j.message clear @type none`, which empties the delay lines, the filter and the limiter) does nothing when it is
sent to its address from outside: `j.send /ec/clear` reports an error on its dump outlet (nothing was reached), where `ec` is the name of an `echo~.model ec`.
Found while writing the Max test of `echo~` (Task 5, 2 December 2026).

**What works, so the fault is narrow.**
- The same message in the inner models of `echo~` (`/ec/filter/clear`, `/ec/limiter/clear`) is reached.
- A stand-alone `j.message zzcl @type none` is reached by `j.send /zzcl` and outputs `bang`.
- The `echo~` message renamed to `cleared` is reached (`/ec/cleared`), so the model patcher itself is sound.
- The core is not the cause: the unit test "a message named clear under a model is reached by a sender" (`core/tests/model_test.cpp`) passes.
- Removing the commas from the description of the message made no difference (they were removed anyway).

**What was not tried.** Looking at the node tree of a loaded `echo~` (does `/ec/clear` exist at all, or is it something else?), the `j.namespace` or `j.model` dump
of the model, and whether the name `clear` is taken at the top of a model by something in the Max objects.

**Effect.** `clear` cannot be used from a patch, a cue script or a view. The Max test of `echo~` therefore does not cover it (30 assertions otherwise). Written in
`docs/changes.md` under "Audio models (milestone 9)".

**To decide.** Find the cause, or keep the model as imported and rename the message (a change from the old model).

**Solved** (3 December 2026): the cause was that `j.message clear` in `echo~` kept the instance number `clear.2`, which it got while a submodel's `clear` held the plain name; a value object now takes the plain name again (see `docs/changes.md`). Checked once with `j.send /ec/clear`.

## Capital letters in the names of enumerated values (`j.xfade~` `shape`, `mode`)

**Seen.** The attributes `shape` and `mode` of `j.xfade~` are set by name or by number: `EqualPower`, `Linear`, `SquareRoot` and `LookupTable`, `Calculate`
(Task 10, 2 December 2026). The names start with a capital letter, as the values of the old attribute did, and the match is by case: `shape linear` is not
recognised, and a name that is not found counts as 0 (`EqualPower`).

**To decide.** Should the names be written without a capital (`linear`, `equalPower`, `squareRoot`, `lookupTable`, `calculate`), as the attribute values of
`j.stereo_balance~` are (`equalPower`, `squareRoot`, `linear`, `lookup`, `calculate`)? Or should either spelling be accepted (match without regard to case)?
The models are not affected: `crossfade~` sends the numbers 0 and 1, and its parameters have their own names (`EqualPowerFade`, `LinearPowerFade`, `FastMode`).
Where it is written: `externals/j.xfade~/j.xfade~.cpp` (`enum_index` and the two `enum_map`s), the reference page of `j.xfade~` and its Max test.

**Decided** (3 December 2026): the names start with a small letter: `equalPower`, `linear`, `squareRoot`, `lookupTable`, `calculate`. Done in `j.xfade~`.

**Done also** (3 December 2026): the values of `balance~`, `panning~` and `crossfade~` start with a small letter too (see `docs/changes.md`).

## Look at the `hipnoscope` view

**To do.** Open `package/Jamoma/patchers/models/data/hipnoscope/hipnoscope.view.maxpat` as it is used (`hipnoscope.view hipnoscope 250` in a patcher; the help patcher shows it) and look at it: the eight blobs, the puck and the pictures, in Max 9. It loads without a message, and the
numbers of the model are tested for every preset, but no test can judge the drawing (`jsui` with `mgraphics`, Jitter) (Task 14, 2 December 2026).

**Done** (4 December 2026): the author finds that the view looks good.

## The `soundfile~` view is not very elegant

**Seen.** After the slider over the waveform and the fonts and colours of the play and loop buttons were restored, the author finds the view not very elegant yet (3 December 2026).

**To do (in the future).** Give `soundfile~.view` a better design.
