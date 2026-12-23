# Milestone 11: the video models, on the GPU (design)

Status: **draft for the author's approval**, 17 December 2026. Parent spec: `2026-11-21-jamomamax3-modular-design.md`; the closest earlier milestone is
`2026-12-01-milestone-9-audio-models-design.md`, whose way of importing and testing models applies here. Decisions marked **(author)** were made by the
author; those marked **(builder's call)** were not discussed, or only proposed to the author, and may be changed.

## 1. Intent

The old package had models for video with Jitter. None of them are in JamomaMax3 yet. This milestone brings back 23 of them, so that other users can
build video patches with Jamoma and the author's older patches can run again.

The author's two criteria for every choice in it **(author)**:

1. **Will existing patchers still work?**
2. **What is the most forward-looking?** There is no reason to keep an outdated way of working for its own sake.

So the models are rebuilt on Jitter's GPU objects and pass textures, while their addresses, parameters and presets stay what they were.

**Success:** each of the models loads in Max 9, shows its module and view, recalls its old presets and does on textures what the old one did on
matrices. A patch of Jamoma video models ending in `window` works as it did. A patch that needs pixels on the CPU works after inserting
`texture2matrix`.

## 2. Goals

1. **The 23 models (author)**, in `package/Jamoma/patchers/models/video/`, in the old folders:

| Folder | Models |
|---|---|
| `sources` | `input%`, `movie%`, `grab%`, `noise%` |
| `output` | `window%`, `preview%`, `record%` |
| `fx`, mixing and keying | `xfade%`, `yfade%`, `alphablend%`, `chromakey%`, `keyscreen%` |
| `fx`, image processing | `brcosa%`, `blur%`, `mblur%`, `orsize%`, `op%`, `rgb2gray%`, `posterize%` |
| `fx`, effects | `emboss%`, `fluoride%`, `television%`, `wake%` |

2. **One new model, `texture2matrix%`** (section 4.3) **(author)**.
3. **Video support in the model controls**: `mute`, `freeze` and `bypass` (section 4.4).
4. **For each model:** module, view where the old one had one, presets, help patcher, reference page and Max tests. Also the abstractions they load
   that are still needed (`tools/package/check_references.py` finds them; `j.passmatrixinfo%` is one the old `record%` loads).

## 3. Non-goals and anti-goals

- Not the other video models: `avg4%`, `edge%`, `plur%`, `fft%`, `ifft%`, `slitscan%` **(author: not selected)**.
- Not the models of the Musical Gestures Toolbox (`motion%`, `motion2%`, `motiongram%`, `foreground_mask%`, and probably `similarity%` and
  `background%`), which continues as MGT-python **(author: not selected)**.
- Not `gl_videoplane` or the other OpenGL models. They belong in a later milestone together.
- No third-party externals.
- No matrix processing chain inside the effects (section 6).

**Anti-goals:** a video chain that silently drops to the CPU between two models; a parameter address or preset that changed because the processing
did; a change in how audio or data models behave. All existing tests stay green.

## 4. How it behaves

### 4.1 Textures throughout **(author)**

- Sources output `jit_gl_texture`. Effects take textures, process on the GPU and output textures. `window%` displays them.
- A matrix sent into an effect or into `window%` is uploaded and processed. This is expected from how Jitter's GPU objects work and is verified in the
  spike (section 5).
- (Changed 21 December 2026: the parameter is removed.) `movie%` and `grab%` were to keep their parameter `output_texture`, so that old presets and patches that set it load. It no longer switches anything: the
  output is always a texture **(builder's call)**.
- What breaks, by decision: an old patch with its own `jit.*` matrix objects after a video model. The fix is one `texture2matrix` box. This goes in
  `docs/changes.md` and in the release notes, with a picture of the fix.
- Old matrix-only attributes of a parameter (a plane count, a matrix dimension) are mapped to their texture equivalent where there is one. Where there
  is none, the parameter stays, does nothing, and is listed in `docs/changes.md` **(builder's call)**.

### 4.2 The models

The old parameters, messages and returns are the contract. What does the processing is the builder's choice, preferring Max 9's own `jit.fx.*`
objects, then `jit.gl.pix`, then a shader. Read from the old patchers, with what is expected:

| Model | Old processing | Expected on the GPU / what to watch |
|---|---|---|
| `movie%`, `grab%` | `jit.movie`, `jit.grab` | Both output textures themselves |
| `noise%` | `jit.noise` | `jit.gl.pix`; `planes` needs a decision (grey or colour) |
| `input%` | a choice between cam, file and noise | Unchanged in structure; follows the three above |
| `window%` | `jit.window` with OpenGL parameters | Largely as is. Owns a named context (`name`); how the other models attach to it is the first question of the spike |
| `preview%` | a module that monitors another model, `jit.matrix` and `jit.window` | Must receive a texture by address and show it |
| `record%` | `jit.record`, `j.passmatrixinfo%` | Needs readback; uses the same patching as `texture2matrix%`. Codecs and QuickTime-era options checked against Max 9. The most uncertain, so it is last |
| `brcosa%` | `jit.brcosa`, `jit.rgb2luma` | `jit.fx.brcosa`, `jit.fx.rgb2luma` |
| `blur%` | `jit.fastblur` | `jit.fx.blur` or a `cf` effect; `center`, `ring`, `ripple` are kernel weights and must keep their meaning, so perhaps `jit.gl.pix` |
| `mblur%` | `jit.slide` | `jit.fx.slide` |
| `orsize%` | `jit.rota`, `jit.dimmap` | `jit.fx.rota`, `jit.fx.dimmap` |
| `op%` | `jit.op`, any operator | `jit.gl.pix`. **Image textures only**; math on data matrices is done with `jit.op` directly. Operators without a sensible GPU form are listed |
| `rgb2gray%` | `jit.rgb2hsl`, one channel by `trackChannel` | `jit.gl.pix` |
| `posterize%` | `jit.op` chain | `jit.gl.pix` |
| `xfade%`, `yfade%` | `jit.xfade`, `jit.op` | `jit.fx.tr.xfade`; `yfade%` has two outputs |
| `alphablend%` | `jit.alphablend` | `jit.fx.co.alphablend`. It works in the old package; its description "This module doesn't do much yet" is replaced **(author)** |
| `chromakey%` | `jit.chromakey` | `jit.fx.co.chromakey`; parameters may need scaling to keep their meaning |
| `keyscreen%` | `jit.keyscreen`, three inputs | No obvious counterpart; probably `jit.gl.pix` |
| `emboss%` | `jit.brass` | `jit.fx.brass` |
| `fluoride%` | `jit.fluoride` | No obvious counterpart; probably `jit.gl.pix` |
| `television%` | a long matrix chain, with `jit.poke~` | The largest rebuild. `jit.fx.vhs` and `jit.fx.crt` exist and may be useful, but its six parameters decide |
| `wake%` | `jit.wake` | `jit.fx.wake`; feedback needs a texture kept from the previous frame |

Views with a `jit.pwindow` (`chromakey%`, `keyscreen%`) keep a preview that works with what they now receive.

### 4.3 `texture2matrix%` **(author)**

Takes a texture, outputs a `jit_matrix`. Two parameters:

| Parameter | Values | Default | |
|---|---|---|---|
| `dim` | width height | `0 0`: the size of the input | Scaled on the GPU before readback |
| `async` | 0 / 1 | 0 | Off: the current frame, Max waits for the GPU. On: no waiting, the matrix arrives a frame or so late |

No colour mode, plane count or data type: the matrix follows the texture, and a `jit.matrix` after it converts. With the defaults, an old patch that
gets this box inserted receives the same size and the same frame as before.

### 4.4 Mute, freeze and bypass

Today `j.in` and `j.out` pass messages as they are, `j.out` freezes by repeating the last message, `j.in` stores `bypass` without acting on it, and the
header of `j.ui` shows its buttons only for `audio/*` parameters. For video:

- A model with video ports has the parameters `video/mute`, `video/freeze` and `video/bypass`, and the module header shows them, as it does for
  `audio/*` **(builder's call: the addresses)**.
- **mute:** the output becomes one black frame, so that nothing is left hanging further down (asked for in old issue 127) **(builder's call)**.
- **freeze:** the output keeps the frame it had. A texture message is only a name, and what it names keeps changing, so freezing holds a copy.
- **bypass:** input 1 goes to output 1 unprocessed (in `yfade%`, to both outputs). Sources have no bypass, `window%` neither **(builder's call)**.
- Whether this is built into `j.in`/`j.out` or as a shared abstraction the models load is the builder's choice after the spike. Audio and data models
  must not notice.

## 5. Order

1. **Spike, thrown away.** `movie%` → `brcosa%` → `window%`, and the same into a `texture2matrix`. It answers: do texture and matrix messages pass
   `j.in`, `j.out`, `j.send`, `j.receive` and `preview%` untouched; how models find a shared OpenGL context, with and without a `window%` open and with
   two; does a matrix into a GPU effect work; can a Max test read back pixels reliably. **If an answer contradicts this document, the builder stops
   and goes back to the author before building.**
2. **One vertical slice, finished:** `movie%`, `brcosa%`, `window%`, `preview%`, `texture2matrix%`, with the model controls and the test routine.
   **The author tries it before the rest is built.**
3. **The rest in batches**, each tried by the author for how it looks: sources; mixing and keying; image processing; effects. `record%` last.

## 6. Approaches

| Question | Considered | Chosen and why |
|---|---|---|
| Where the pixels live | A. Matrices as before: faithful, but ports to the old way and would be redone. **B. Textures throughout.** C. Two chains in each model, the output following the input: old patches untouched, but everything is built and tested twice | **B (author)**: one chain per model and the forward-looking one. The cost, old patches with matrix objects after a model, is met by `texture2matrix%` |
| How to get a matrix back | **1. A converter model.** 2. An `output` parameter on every model. 3. Nothing, leave users to `jit.gl.asyncread` | **1 (author)**: effects stay purely GPU, the cost of readback is visible in the patch, the fix is one box. 2 would put the option and its tests in all models for good; 3 is too fiddly for someone whose patch just stopped working |

## 7. Constraints

As in milestone 9, section 4: old behaviour read from `~/Developer/Jamoma/JamomaMax` only, and where this document and the old source disagree about
old behaviour, the source wins; the import rules for patchers; patchers the author has saved are never overwritten; deliberate differences in
`docs/changes.md`, new features in `CHANGELOG.md`; Doxygen without warnings; the server run passes on the branch before it is merged.

## 8. Testing

- **Max tests**, per model: it loads, a parameter value set by address changes the pixels as stated (read back and compared with a tolerance, on small
  solid-colour or pattern inputs: `brightness` 0 gives black, `xfade` 0 and 1 give the two inputs), an old preset recalls, and mute, freeze and bypass
  do what 4.4 says.
- Tests do not need a camera or a visible fullscreen window. `grab%` is tested as far as loading and parameters, then tried by the author. Movies for
  tests are made by the test or are small files in the repository. Tests make no sound, and the author is told before Max is launched.
- How an effect *looks* is judged by the author, batch by batch. Pixel-identity with the old matrix objects is not a goal.
- **Windows:** the server run builds as usual. Video has to be tried in Max on Windows by the author before it is called supported there.

## 9. Left to the builder

The GPU object for each model, within 4.2; how context handling is solved, within what the spike shows; how mute, freeze and bypass are implemented,
within 4.4; the test harness for reading pixels; what goes on each help patcher.
