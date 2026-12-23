# Inventory: video models (milestone 11)

## Jitter in Max 9

Asked in Max 9 on macOS on 17 December 2026, with a throwaway max-test patcher that script-created the objects and read results back with JavaScript.
Input: a 16 x 16 4-plane char matrix of one colour (ARGB 255 200 100 50); "effect" is `jit.fx.brcosa`.

| Question | Observation |
|---|---|
| Matrix into an effect, no `jit.world` or `jit.gl.render` in Max | Nothing comes out. No error, no crash |
| The same with a `jit.world @visible 0 @enable 1` anywhere, no `drawto` | `jit_gl_texture` out; read back 255 100 50 25 at brightness 0.5. Matrices are uploaded by the effect |
| The world is inside an abstraction only | Works |
| The world has `@enable 0` | Nothing comes out |
| `jit.window @visible 0` alone, no render object | Nothing comes out: a window is not a context |
| `jit.window` plus `jit.gl.render` | Works |
| Two worlds | Works. A texture from an effect with `@drawto` world 1 into one with `@drawto` world 2 reads back right: textures are shared |
| A world is deleted, renamed, or made after the effect | Works; an existing effect keeps outputting after its world is deleted and another is made |
| One texture into two effects with different brightness | Both outputs are right |
| Texture through `j.in` and `j.out` in a model; effect inside a model, world outside | Unchanged `jit_gl_texture`; works |
| Matrix through `j.in` and `j.out` | Unchanged `jit_matrix` |
| `j.receive /<model>/video/out.1` | Receives the texture message |
| `j.send` or `j.remote` to `/<model>/video/in.1` | Nothing comes out of the `j.in`, **also for a plain integer**: not about video. Not needed by this milestone |
| Texture into `jit.matrix @adapt 1` | Synchronous read-back, exact values; ten different frames in one scheduler tick came back right, in order |
| Texture into `jit.gl.asyncread <world>` | Outputs on every frame the world renders, not once per input: first the framebuffer, then after the texture arrives a black 16 x 16 frame, then the texture, repeatedly |

## Rulings

1. **Context.** GPU objects in a model take no `drawto`: they attach to whatever context exists. The models that start or end a chain bring one: each source
   (`movie%`, `grab%`, `noise%`) and `texture2matrix%` contains a `jit.world #0_context @visible 0 @enable 1`, and `window%` pairs its `jit.window` with a
   `jit.gl.render`. Effects bring none.
2. **Tests** make their own `jit.world @visible 0 @enable 1`, and read back synchronously through `jit.matrix @adapt 1`: no waiting for frames.
3. **`async`** of `texture2matrix%` uses `jit.gl.asyncread` on the model's own world, gated so that frames come out only in answer to input, without the
   framebuffer and black frames that precede the first texture.
4. **`preview%`** can monitor a model with `j.receive`.

## brcosa%

Old: `fx/brcosa%/brcosa%.model.maxpat`. Parameters `brightness` (decimal, default 1), `contrast` (decimal, 0-4, default 1), `saturation` (decimal, 0-4, default 1), all with
`@clipmode none`, and `monochrome` (boolean). `j.in 1` into `jit.brcosa`; `monochrome` routes its output through `jit.rgb2luma` (which gave a one-plane matrix) or straight to `j.out 1`.
Presets: `default`, `chateau de preset`, `top`, `contrast`; the first two have absolute addresses under `/brcosa%/`.

New: `jit.fx.brcosa`, `jit.fx.rgb2luma`. The attributes of a `jit.fx` object exist only after its first picture: `j.fx_ready` sends the parameters again at that moment.

## xfade%

Old: `fx/xfade%/xfade%.model.maxpat`. Parameter `xfade` (decimal, 0-1). Two inputs into `jit.xfade`; at exactly 0 and 1 the input in question was passed on as it was. Preset `default`: `xfade 0`.

New: `jit.fx.tr.xfade`. With nothing at input 2, that side is black.

## yfade%

Old: `fx/yfade%/yfade%.model.maxpat`. Parameter `yfade` (decimal, 0-1). Output 1 is the input times `1 - yfade`, output 2 the input times `yfade`, by two `jit.op`; at 0 and at 1 only the output that had the picture got a frame. Preset `default`: `yfade 0.`.

New: two `jit.fx.brcosa`, by their brightness. Both outputs give a frame for every frame in, so at 0 and at 1 the other output is black.

## alphablend%

Old: `fx/alphablend%/alphablend%.model.maxpat`. Parameter `alpha/mode` (string): `inverse` sets `jit.alphablend` to mode 1, anything else to mode 0. Preset `default`: `alpha/mode inverse`. Measured: with `a` the alpha of input 1,
mode 0 gives `input1 * a + input2 * (1 - a)`, mode 1 gives `input1 * (1 - a) + input2 * a`, and the output is opaque.

New: the same formula in a `jit.gl.pix`. Note that `jit.gl.pix` does not pass alpha on (its output is opaque, whatever its settings), while `jit.fx` objects, `jit.gl.slab` and `jit.gl.texture` do: models that must keep transparency use those.

## chromakey%

Old: `fx/chromakey%/chromakey%.model.maxpat`. Parameters `key/color` (RGB, 0-1), `tolerance`, `fade`, `key/min`, `key/max`, `alphaignore`; return `key/image` (input 1, for the view's colour picker); two inputs into `jit.chromakey`.
Measured: with `d` the sum of the absolute differences between input 1 and `key/color` over red, green and blue, `r = clamp(1 - (d - tolerance) / fade, 0, 1)` and the output is input 1 mixed with input 2 by `key/min + (key/max - key/min) * r`.

New: the same formula in a `jit.gl.pix`; the output is opaque. `jit.chromakey` computes in 8 bits, so on a short fade the old values differ by a few steps. `jit.fx.co.chromakey` has no `key/min` or `key/max` and is not used.

## keyscreen%

Old: `fx/keyscreen%/keyscreen%.model.maxpat`. Parameters `key/red`, `key/green`, `key/blue`, `tolerance` (all four tolerances of `jit.keyscreen`), `mode`, and `key`, `mask`, `target` (1-3, an input each); three inputs.
Measured, and not what the names or the reference page suggest: the input chosen by `target` is compared with the key colour (alpha against 0); where it is within `tolerance` the output is the input chosen by `mask`, elsewhere the input
chosen by `key`. With `mode` 0 all four planes must match, with `mode` 1 each plane is decided by itself. An opaque target never matches in mode 0 unless `tolerance` is 1.

New: the same in a `jit.gl.pix`; the output is opaque.

## window%

Old: `output/window%/window%.model.maxpat`. `j.in 1` straight into a `jit.window @visible 0`, shown at `j.init`. Parameters `name` (default `my_context`; a second argument of the
model replaces it), `border`, `floating`, `fsmenubar`, `grow`, `size`, `position`, `interpolate`, `fullscreen`, `fullscreen/shortcut`, `depthbuffer`, `sync`, `doublebuffer`, `shared`, `fsaa`,
`mousewheel/active`, `pickray/active`, `idlemouse/active`; message `front`; returns `mouse`, `mousewheel`, `pickray`, `idlemouse`. The preset `default` has `interp`, which is no parameter
(the parameter is `interpolate`), so it sets nothing.

New: the same `jit.window`, with a `jit.gl.render` and a `jit.gl.videoplane` that follow the parameter `name`. A patch chooses its context by that name: GPU objects with
`@drawto <name>` render in this window, and objects without `drawto` take whatever context exists. The window is redrawn for each frame that comes in.

## movie%

Old: `sources/movie%/movie%.model.maxpat`. A `jit.movie` driven by a `qmetro` (`framemotor`, `framemotor/fps`); `j.in 1` passes messages on to it. Parameters also for the file
(`file/path`, `file/play`, `rate`, `loop/*`), `vol`, `dim`, `adapt`, `unique`, `colormode` and `output_texture`; message `frame` sends `time $1`, which is in the time units of the file
and not a frame number. Presets: `default` opens `countdown.mov` of Max.

New: the same, with `jit.movie @output_texture 1` and a `jit.world` of its own as context. The parameter `output_texture` is removed: the model always outputs a texture.
## noise%

Old: `sources/noise%/noise%.model.maxpat`. A `jit.noise 4 char 640 480` driven by a `qmetro` (`framemotor`, `framemotor/fps`), with the parameters `dim` and `planes` (1 to 4). `j.in` goes into the `jit.noise`, so a bang makes a frame.

New: the same, with a `jit.gl.pix` that uploads the matrix, and a `jit.world` of its own as context.

## grab%

Old: `sources/grab%/grab%.model.maxpat`. A `jit.grab 640 480 @unique 1` driven by a `qmetro`, with the parameters `device`, `input`, `dim`, `status` (`open` or `close`) and `output_texture`, the messages `direct` and `settings`, and
the returns `devicelist` and `inputlist`. The preset `default` has `status open`: the camera is switched on when the model loads.

New: the same, with `jit.grab @output_texture 1` and a `jit.world` of its own as context. The test runs a copy of the model with the `jit.grab` replaced, so that no camera is opened.

## input%

Old: `sources/input%/input%.model.maxpat`. Holds `grab%` as `cam`, `movie%` as `movie` and `noise%` as `noise`, all with `@amenities none`. `source` (`cam`, `file`, `noise`) chooses through an embedded `coll` which of them gets the bangs of the
frame motor, and `dim` is sent on to all three. The preset `default` selects `file` with `wheel.mov` and stops the frame motors of the three, which also holds for the camera: it is opened by the default of `grab%`.

New: the same, with a texture out. In texture mode `jit.movie` and `jit.grab` output by themselves while a `jit.world` runs, so both have `@automatic 0`: otherwise a source that is not chosen still sends pictures. A Max test cannot close
a patcher with an embedded `coll`, so the tests run a copy that maps the source with a `sel`.

## preview%

New: model, view and module, with the single parameter `monitored_port` (see `docs/changes.md`).

Old: `output/preview%/preview%.module.maxpat`; it has no model patcher, the `j.model` is in the module. Parameters `monitoredModel`, `in|out`, `in|out_instance`, `window`, `window_size`,
`window_position`, `colormode`. It listened with `j.receive` to `<model>/data/<in|out>.<instance>:signal` and read the frames into a `jit.matrix @adapt 1`.

New: the same, listening to `<model>/data/<in|out>.<instance>`, where the texture message arrives. `j.model` is told the name of its presets file (`@presets`), since it would otherwise
look for one named after the module. An empty listing of the ports (the model has been deleted) no longer switches the preview off.

## rgb2gray%

Old: `fx/rgb2gray%/rgb2gray%.model.maxpat`. Parameter `trackChannel` (symbol): a `coll` maps `none` [0,0], `red` [1,1], `green` [2,1], `blue` [3,1], `hue` [1,2], `saturation` [2,2], `luminosity` [3,2], `alpha` [4,1] (plane, hsl flag);
the picture goes through `jit.rgb2hsl` when the flag is 2, then `jit.unpack`/`jit.pack`/a switch to one plane. Output: a one-plane grey matrix; `none` gave no output. Preset `default`: `trackChannel red`.
Measured (`jit.rgb2hsl`, char): (100,180,240) gives hue 146, saturation 208, luminosity 170; pure red hue 255 (wraps), saturation 255, luminosity 127.

New: `jit.gl.pix`, a codebox with the channel number as `channel`; the HSL values are computed by hand (hue 0 for pure red, the old gave 255). Output is grey in all colour planes, alpha 1 except for `alpha`, which shows the alpha itself.

## posterize%

Old: `fx/posterize%/posterize%.model.maxpat`. Parameter `levels` (decimal, default 3). Per colour plane `floor(x * (L - 0.00001)) / (L - 1)` with x in 0..1, by `jit.op`; the alpha plane was left alone. A `j.receive data/mix` fed a `jit.xfade` that mixed the result with the input.
Measured analytically from the old graph for (100,180,240): L 2 gives (0,255,255), L 3 (128,255,255), L 4 (85,170,255), L 15 (91,182,255). Preset `default`: `levels 3.000000`.

New: `jit.gl.pix`. The `data/mix` of the old is not built: video models have no `mix`.

## blur%

Old: `fx/blur%/blur%.model.maxpat`. Parameters `center`, `ring`, `ripple` (decimals). `jit.fastblur @range 3 @mode row` with these as `center`, `ring`, `ripple`. Measured on a halves picture: the kernel is seven taps with the weights
`[ring*ripple^2, ring*ripple, ring, center, ring, ring*ripple, ring*ripple^2]` divided by their sum; only the horizontal axis. Preset `default`: `center 0, ring 22, ripple 11`.

New: `jit.gl.pix` with the same seven-tap kernel (`jit.fx.blur` only has `amt`, not these weights). A tap beyond the edge of the texture takes the edge pixel.

## mblur%

Old: `fx/mblur%/mblur%.model.maxpat`. Parameters `slide/up`, `slide/down` (decimals), into `jit.slide`. Preset `default`: `slide/down 8`, `slide/up 6`.
Measured: `jit.slide` with up and down 10: black then white gives 25, then 47; slide 1 follows at once.

New: `jit.fx.slide`; the alpha slides along with the colour, as in the old.

## orsize%

Old: `fx/orsize%/orsize%.model.maxpat`. Parameters `angle` (degrees), `boundmode` (symbol: ignore, clear, wrap, clip, fold), `offset` (two decimals), `zoom` (two decimals), `mirror`, `rotate1`, `rotate2` (toggles). `jit.dimmap` for the flips, `jit.rota` for the rest.
`rotate1` (labelled "Flip horizontally") gave `map 1 0`, a transpose. A `pak invert 0 0` has the symbol as its hot left inlet and `mirror` and `rotate2` go to the cold inlets, so in the old patcher they never triggered an output.
Measured: `invert 1 0` mirrors left and right, `invert 0 1` leaves a horizontal pair alone; `jit.rota` 180 turns the picture round, +90 degrees turns it counter-clockwise; `map 1 0` is a transpose; boundmodes 0, 1, 3, 5 give 0 outside, wrap and fold as expected.
Preset `default`: `angle 0`, `boundmode fold`, `mirror 1`, `offset 0 57.9`, `rotate1 1`, `rotate2 1`, `zoom 0.2 0.2`.

New: `jit.fx.dimmap` (`invert`, `map`) and `jit.fx.rota` after a second `j.fx_ready`. The angle is turned into radians and the sign changed to keep the old direction, the vertical offset changes sign (the texture's y axis points up), the anchor is set to the middle.
The offset is a fraction of the picture, not pixels.

## op%

Old: `fx/op%/op%.model.maxpat`. Parameters `op` (string) and `opValue` (decimal). `jit.op` with input 1 at its left inlet, and input 2 or `opValue` at its right: whichever came last wins. Preset `default`: `op min`, `opValue 0.6`.
Measured on 8-bit pictures, with `a` the value of input 1 and `b` that of input 2, or `opValue` taken as `trunc(255 * opValue)`, limited to 0-255:

- `pass` a; `*` `(a * b) >> 8`; `/` whole `a / b`, 0 if `b` is 0; `+`, `-` limited to 0-255; `+m`, `-m` modulo 256; `%` `a mod b`, `a` if `b` is 0; `min`, `max`; `abs` a; `avg` `(a + b) >> 1`; `absdiff`.
- `!pass` b; `!/`, `!-`, `!%` the same with `a` and `b` exchanged.
- `&`, `|`, `^` by bit; `~` `255 - a`. `>>`, `<<` shift by `b` read as a signed byte: a negative amount shifts the other way, 8 or more gives 0.
- `&&`, `||`, `!` and the comparisons give 255 or 0; `>p`, `<p`, `>=p`, `<=p`, `==p`, `!=p` give `a` where the comparison holds, else 0.
- `sin` to `trunc` leave an 8-bit picture unchanged; `ignore` writes nothing, so the last picture stays.

New: one `jit.gl.pix`, on whole numbers 0-255, with the operator as a number; `p operator` in the model translates the name and chooses between the second picture and `opValue`.

## emboss%

Old: `fx/emboss%/emboss%.model.maxpat`. `jit.brass`; parameters `mask/red`, `mask/green`, `mask/blue`, `tint/red`, `tint/green`, `tint/blue` (decimals). Preset `default`: masks -25, tints 0.5.
Measured on 8-bit pictures (all pixels exact, borders repeat the edge pixel). The four mask values are -2 and `int()` of mask/red, green, blue, and weigh four directions d = (-1,-1), (0,-1), (1,-1), (-1,0), not three colours:

- per plane p (A, R, G, B) `e_p = floor(sum_d m_d * (I_p(x+d) - I_p(x-d)) / 16)`
- `base = clamp(floor(sum_p e_p / 4) + 128)`
- every output plane is `clamp(base + int(tint * 256) - 128)` of its own tint: the picture is grey before the tint.

## fluoride%

Old: `fx/fluoride%/fluoride%.model.maxpat`. `jit.fluoride`; parameters `mode` (boolean), `glow` (colour), `luminance`, `tolerance`. Preset `default`: glow 0.003922 1. 0.660161, luminance 0.63, mode 0, tolerance 0.4.
Measured: `L = floor(.299 r + .587 g + .114 b)`; `src` is the colour in mode 1, else `L`; `L = 0` gives `src`. With `lm`, `tl`, `g` = `floor(255 *` luminance, tolerance, glow`)`:

- `L <= lm`: `w = max(0, 1 - (lm - L) / tl)` (0 if `tl = 0`), out = `floor(src (1 - w)) + floor(g w)`
- `L > lm`: `m = min(tl, 255 - lm)`, `w = min(1, (255 - L) / m)` (1 if `m = 0`), out = `floor(g w)`

One pixel of 945 differed by 1. Alpha is kept by the old object.

## wake%

Old: `fx/wake%/wake%.model.maxpat`. `jit.wake`; parameters `normalize` (boolean), `bleed`, `gain`, `feedback`, `feedforward`. Preset `default`: bleed 0.15, feedback 0.6, feedforward 0.1, gain 1, normalize 0.
Measured: `state = ff * in + fb * (state + bleed * (left + right + up + down))`, computed in place in raster order (left and up are already those of the new frame), edges repeat the edge pixel; output `gain * state`, clipped at 255. The state itself runs on past 255, up to 4095. Negative values wrap around. With `normalize` the state is computed the same way and only the output changes: `gain * state * 255 / peak`, where `peak` is the largest colour value (one for all three, alpha not counted) of the frame before, if that is over 255. A picture within white is left as it is, so the effect shows only once feedback has built up.

## television%

Old: `fx/television%/television%.model.maxpat`. Parameters `noise/probability` (decimal, 0-1, default 0.1), `noise/granularity.x` and `.y` (integer, from 0 to 100, default 5), `fade` (decimal, 0-1, default 0.35),
`updaterate` (integer, from 1, default 33) and `stability` (integer, from 1, default 100). Chain: the picture drawn into a 320 x 240 matrix with a border of 4 cells; `jit.altern @yinterval 3 @rowheight 2`
(every third row black); `jit.repos` with an offset per row made by two `jit.poke~` from noise and a slow ramp; `jit.sprinkle` (the snow); `jit.xfade` with the frame shown before; `jit.brcosa @saturation 1.4`;
`jit.convolve` with a 3 x 3 kernel of 0.17. So `fade` is a feedback amount, the picture gains brightness (the kernel sums to 1.53) and washes out at high `fade`, and `stability` multiplies the offsets
(high is unstable; at 100 the picture rolls about 30 rows a second). The audio engine was started only to run the signals. Preset: `default`.

Measured: `jit.altern` leaves black with alpha 0 in the rows it covers; `jit.brcosa @saturation 1.4` gives 255/229/91/22 for 255/200/100/50; `jit.repos` in mode 1 reads from the cell at position plus offset, truncated
towards zero, and wraps with `@boundmode 2`; `jit.convolve` repeats the edge cells.

## record%

Old: `output/record%/record%.model.maxpat`. Parameters `codec` and `quality` (string), `framerate` (decimal), `realtime` and `interp` (boolean), `dim` (array); messages `write` (a path, or none for the file dialog) and `stop`;
returns `codeclist` and `dump`. `write` is sent to `jit.record` with framerate, codec and quality. `j.passmatrixinfo%` (planecount and dim on change) set the recorded size from the input. Preset: `default`
(photojpeg, 640 x 480, 25 fps, high).

Measured in Max 9 (engine `avf`): `jit.record` records at the size of its input whatever `@dim` says while `adapt` is 1; `h264`, `jpeg`, `prores422` and `prores4444` are recorded as named, every other codec name
(`photojpeg` too) as `prores4444`; `quality` makes no difference to file size; `getcodeclist` is refused with a console error; `realtime 1` times the frames by the clock. New: the picture is read back with
`j.texture_readback`, resized to `dim` by a `jit.matrix`, and recorded; `j.video_size` gives the size of the input.

