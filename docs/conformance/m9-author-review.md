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
