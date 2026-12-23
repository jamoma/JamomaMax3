# Patching style: worked examples

Examples of `docs/patching-style.md` applied to existing models (18 December 2026). They are
sketches; no patcher was changed.

## Worked example: `keyscreen%.model`

Laid out by the rules as a sketch (no patcher was changed); the structure became much easier to
grasp, with two crossings accepted. Before: 1643 x 743 px in a 1038 px window, 24 crossings, 8 cords running up or
sideways, parameters spread over 1100 px, ports not in rows. After: 737 x 305 px, 2 crossings.
What was done: `j.in` and inlets in a row at the top in number order, outlets and `j.out`
in a row at the bottom (rule 8); `t l l` widened (rule 13); `jit.gl.pix` widened so the cords
from `j.in 2` and `j.in 3` are straight (rule 5); the eight parameter chains in one
`p parameters` (rules 6, 7, 20, 23); the two crossings come from one cord, from the second
outlet of `t l l` to `j.video_controls`, drawn as a segmented cord around `jit.gl.pix`.
Also found: the comment of the third inlet repeats "video input 2 (background)".

## Worked example: `brcosa%.model` and `tremolo~.model`

Sketched (no patcher changed). `brcosa%.model`: 1011 x 564 px with
about 9 crossings and 3 upward cords becomes 482 x 418 px with 0 crossings by putting the
parameters and their loop into `p parameters` and the monochrome switch into
`p to_monochrome`, widening `t l l`, `p to_monochrome` and `j.video_controls` for straight
cords; one cord (`t l l` to `j.video_controls`) stays 5 rows long, straight in its own lane.
`tremolo~.model`: the LFO in `p stereo_lfo` (long audio cords otherwise), `p parameters` and
`p stereo_lfo` 84 px wide and aligned so every cord of the main patcher is straight
(0 crossings); the right `*~` gets the audio in its right inlet and the gain in its left (same
product) so the two cords do not cross. Inside `p stereo_lfo` the best found has 1 crossing
and 6 diagonal cords (depth fan-out): still to be improved. Port names are shown above
inlets and below outlets in the sketches so that they never overlap objects.
