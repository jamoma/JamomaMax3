# JamomaMax3 Milestone 11 (the video models, on the GPU) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 23 video models of the old package plus a new `texture2matrix%` run in Max 9, processing and passing `jit_gl_texture`, with their old addresses, parameters and presets.

**Architecture:** The models are imported patchers whose Jitter matrix processing is replaced by GPU objects. The parameters `video/mute`, `video/freeze` and `video/bypass` are made by a core class that mirrors `jamoma::audio::AudioAmenities`; what they do to the picture is done once, in an abstraction that every model puts in front of its `j.out`. Max tests read pixels back through one JavaScript helper.

**Tech Stack:** As before (C++20, CMake presets, Catch2, Min-API, max-test, the Python tools), plus Jitter: `jit.fx.*`, `jit.gl.pix`, `jit.gl.texture`, `jit.gl.asyncread`.

**Spec:** `docs/superpowers/specs/2026-12-17-milestone-11-jitter-design.md` (approved 17 December 2026). Read it first; its section 4.2 is the table of the models.

## Global Constraints

- **Branch `milestone-11-jitter`** (exists). Commit at the end of each task. Merge, tag and push **only when the author asks**.
- Old behaviour only from `~/Developer/Jamoma/JamomaMax` (models in `Jamoma/patchers/models/video/`, with `JamomaCore`). Where the old source and the spec disagree about old behaviour, the source wins.
- Models go in `package/Jamoma/patchers/models/video/{sources,output,fx}/<name>/`, file names as the old ones (with `%`), no `.html`.
- Imported patchers go through `tools/package/clean_patcher.py` **once, at import**. A patcher the author has saved is never run through it again, laid out by a tool or overwritten.
- Parameter, message and return addresses and preset files do not change. Attributes are addressed `name:attribute`.
- Models pass `jit_gl_texture`. No matrix processing chain inside an effect. No third-party externals.
- Every deliberate difference goes in `docs/changes.md`, every new feature in `CHANGELOG.md` (Unreleased), in the same commit.
- C++: core without Max headers, Doxygen on everything with no warnings, BSD-3-Clause SPDX headers. After adding files `cmake --preset macos`; build `cmake --build --preset macos`; unit tests `ctest --test-dir build/macos -C Debug -j8`.
- Max tests follow `tests/integration/README.md`, built with `tools/maxtest/make_test.py`, in `Modular/<model>/`, run with `scripts/run-maxtests.sh --dir <folder> --out build/<name>`. Every test is seen failing first. No sound. **Announce before launching Max; never launch it, or rebuild externals, while the author has it open.**
- All existing tests stay green. Audio and data models behave as before.
- **Author stops.** Stop and wait for the author after Task 1 if a finding contradicts the spec, and always after Tasks 9, 10, 12, 16 and 17. At a stop, say which patchers to open and what to look for. Between stops, work on without asking.

## Review Focus

1. **No OpenGL context, or it goes away** (no `window%` in the patch; the window closed, deleted or renamed while frames run): no crash, no console flood, frames come back when a context does. Tasks 1, 7.
2. **One output feeding two models** (`movie%` into both `brcosa%` and `xfade%`): neither branch sees the other's processing through a reused texture. Task 6.
3. **Two instances of the same model**, and one of them deleted: internal textures are named with `#0`, settings and pictures do not leak between them. Task 6.
4. **The size changes while running** (another movie loaded) with `video/freeze` on, or in a model with memory (`wake%`, `mblur%`): no stretched or stale frame after freeze is released. Tasks 6, 13, 15.
5. **A second input that has never received a frame, or has another size** (`xfade%`, `alphablend%`, `chromakey%`, `keyscreen%`, `op%`): defined output, no error per frame. Tasks 11, 12, 14.

## File Structure

```
core/include/jamoma/video/amenities.hpp, core/src/video/amenities.cpp     new: the video/* parameters
core/tests/video_amenities_test.cpp                                       new
core/include/jamoma/ui_header.hpp                                         a freeze button
externals/j.model/j.model.cpp, externals/j.ui/j.ui.cpp                    wiring
package/Jamoma/patchers/components/j.video_controls.maxpat                new: what mute, freeze, bypass do to the picture
package/Jamoma/patchers/models/video/{sources,output,fx}/<name>/          24 models
package/Jamoma/docs/refpages/{models,components}/                         reference pages
tests/integration/JamomaIntegrationTests/javascript/video_pixels.js       new: pixel read-back
tests/integration/JamomaIntegrationTests/patchers/tests/Modular/<model>/  Max tests
docs/inventory/video.md                                                   new: old behaviour and spike findings
docs/conformance/m11-results.md                                           new
```

## The model recipe

Tasks 6 to 17 each import models by this recipe. A task lists only what is particular to it.

1. Write `docs/inventory/video.md` § *model*: its parameters, messages, returns, ranges, defaults and presets, and how the old patcher drives its Jitter objects, with file references. Anything that looks like a fault in the old model is put to the author at the next stop.
2. Write the Max tests named in the task, see them fail.
3. Copy the old model folder, run `clean_patcher.py` once, replace the matrix processing with GPU objects, put `j.video_controls` in front of each `j.out`, add `@tags video` to each `j.in` and `j.out`. Internal texture and object names start with `#0`.
4. Every such model also has the tests `<model>_loads` (no console errors; the namespace holds exactly the old parameters, messages and returns plus `video/*`) and `<model>_presets` (each preset in the old presets file recalls; one named value checked).
5. Help patcher (header rules of `CLAUDE.md`; a source, the model, a `window%`) and `docs/refpages/models/<name>.model.maxref.xml`.
6. `python3 tools/package/check_references.py`, `scripts/check-help.sh <the model's patchers>`, `scripts/run-maxtests.sh --dir <model> --out build/maxtests-<model>`. Expected: no missing files, every patcher opens, all tests pass, no ` error]` line in the Max log that the tests do not expect.
7. `docs/changes.md` for differences. Commit: `<model>: port to the GPU`.

---

### Task 1: Spike, and the inventory of what it shows

**Files:** Create `docs/inventory/video.md`. Spike patchers live in a scratch folder outside the repository and are thrown away.

**Interfaces:** Produces § *Jitter in Max 9* of `docs/inventory/video.md`, ending in **Rulings** that Tasks 2 to 17 follow. It must state: the objects and arguments that attach a model's GPU objects to a context; how a test gets a context; how to read a texture back deterministically in a test.

- [ ] **Step 1: Ask Max the questions**, each with a scratch patcher, and record question, patch, observation:
  1. Do `jit_gl_texture` and `jit_matrix` messages pass `j.in`, `j.out`, `j.send`, `j.receive` and `j.remote` unchanged?
  2. Where does a `jit.fx.brcosa` inside a model render: with no context in the patch, with one `jit.window`/`jit.world` elsewhere, with two? Does a texture made in one context display in the other?
  3. Does a matrix sent into `jit.fx.brcosa` come out as a processed texture?
  4. Fan-out: with one texture into two `jit.fx` objects with different settings, are both outputs right?
  5. What happens to running frames when the window is closed, deleted, renamed, and opened again?
  6. In a max-test patcher with no visible window, can a known colour go matrix → `jit.gl.pix` → readback → JavaScript and come back within 3/255, ten times out of ten? How many frames or `deferlow`s does it take?
- [ ] **Step 2: Write the Rulings.** If any answer contradicts the spec (sections 4.1, 4.3, 4.4), **stop and put it to the author** with the options.
- [ ] **Step 3: Commit** `docs/inventory/video.md`: `Inventory: Jitter textures in Max 9 models`.

---

### Task 2: The parameters `video/mute`, `video/freeze`, `video/bypass`

**Files:** Create `core/include/jamoma/video/amenities.hpp`, `core/src/video/amenities.cpp`, `core/tests/video_amenities_test.cpp`; modify `core/CMakeLists.txt`, `externals/j.model/j.model.cpp`, `CHANGELOG.md`.

**Interfaces:** Consumes the pattern of `core/include/jamoma/audio/amenities.hpp` and its tests. Produces:

```cpp
namespace jamoma::video {
/** While a model has a data/in.N or data/out.N node tagged `video`, makes video/mute, video/freeze and (with an input) video/bypass. Main thread. */
class JAMOMA_API VideoAmenities {
public:
    using Levels = std::array<std::optional<jamoma::Value>, 3>;   // mute, freeze, bypass
    VideoAmenities(jamoma::Namespace& ns, const jamoma::Address& model, const Levels& kept = {});
    ~VideoAmenities();
    Levels levels() const;
};
}
```

The parameters are booleans, default 0, tagged `generic`, without ramps. They do not touch the ports: the patcher reads them. `j.in` and `j.out` publish their existing `tags` attribute on their node so the class can see it.

- [ ] **Step 1: Failing tests** in `video_amenities_test.cpp`: `follow_the_ports` (none without a tagged port; all three with tagged in and out; gone when the last tagged port goes), `a_source_has_no_bypass` (tagged out only: mute and freeze), `untagged_ports_make_nothing` (a data model with plain `j.in`/`j.out`), `ports_there_already`, `presets_store_and_recall` (mute 1, freeze 1, store, change, recall), `keep_values_when_made_again`, `reach_their_model_only`.
- [ ] **Step 2:** `ctest --test-dir build/macos -C Debug -R video_amenities`. Expected: FAIL to build, then FAIL.
- [ ] **Step 3:** Implement, and own the object in `j.model` beside `audio_`, carried over in the same place when a model is made again. `window%` gets no bypass because its `j.in` is not tagged.
- [ ] **Step 4:** All unit tests pass, Doxygen target clean. Commit: `j.model: video/mute, video/freeze and video/bypass`.

---

### Task 3: The video controls in the module header

**Files:** Modify `core/include/jamoma/ui_header.hpp`, `core/tests/ui_header_test.cpp`, `externals/j.ui/j.ui.cpp`, `CHANGELOG.md`; test `Modular/j.ui/video/j_ui_video.maxtest.maxpat`.

**Interfaces:** Consumes Task 2's addresses. Produces `HeaderPart::Freeze` and `HeaderControls::freeze`; order from the right end: active, panel, bypass, freeze, mute, mix, gain. `j.ui` gains the message `freeze [0|1]`; its `mute` and `bypass` act on `audio/*` where that exists and on `video/*` otherwise.

- [ ] **Step 1: Failing unit test** `the video controls of the header`: with `{mute, freeze, bypass}` shown and width 300, `control_x` is 288 for bypass, 272 for freeze, 256 for mute, and `header_part` returns each at its middle; with freeze off, every existing assertion of the file is unchanged.
- [ ] **Step 2: Failing Max test**: a test model with tagged ports and a `j.ui`; `mute`, `freeze`, `bypass` sent to the `j.ui` set the three parameters, and again clears them; a model with `j.in~`/`j.out~` still has `mute` on `audio/mute`.
- [ ] **Step 3:** Implement (freeze is a round button with the letter `f`, blue when on). Unit tests and `--dir j.ui` pass. Commit: `j.ui: mute, freeze and bypass for video models`.

---

### Task 4: Pixel read-back for tests

**Files:** Create `tests/integration/JamomaIntegrationTests/javascript/video_pixels.js`, `Modular/texture2matrix%/texture2matrix_harness.maxtest.maxpat`; modify `tests/integration/README.md`.

**Interfaces:** Consumes Task 1's Rulings on context and read-back. Produces, for every later Max test:
- `js video_pixels.js <name>`: message `solid r g b` (0–255) outputs a 16 × 16 texture of that colour from outlet 0; `halves r g b r2 g2 b2` the same with a left and a right half; a `jit_gl_texture` or `jit_matrix` into inlet 0 is held; `expect x y r g b` outputs 1 from outlet 1 if that pixel of what is held is within 3 of the colour, else 0; `size w h` outputs 1 if the held picture has that size; `clear` forgets it, after which `expect` gives 0.
- A section "Video" in the README: how a test gets a context and waits for a frame.

- [ ] **Step 1: Failing test**: `solid 255 0 0` through `jit.fx.brcosa @brightness 0.` gives `expect 8 8 0 0 0` → 1; through `@brightness 1.` gives `expect 8 8 255 0 0` → 1; after `clear`, → 0.
- [ ] **Step 2:** Implement; run the test ten times. Expected: ten passes. A helper that is not reliable is fixed now, as all later tasks rest on it. Commit: `Tests: read back pixels of textures`.

---

### Task 5: `texture2matrix%`

**Files:** Create `package/Jamoma/patchers/models/video/output/texture2matrix/` (model, module, view, help, presets), its reference page; tests in `Modular/texture2matrix%/`.

**Interfaces:** Consumes `video_pixels.js`. Produces the model: `j.in 1 @tags video` takes a texture, `j.out 1` gives `jit_matrix` (not tagged: it has no `video/*`); parameters `dim` (two integers, default `0 0`) and `async` (boolean, default 0). Its read-back subpatcher is saved as `components/j.texture_readback.maxpat` (inlet texture, outlet matrix, attributes `dim`, `async`), which Task 17 reuses.

- [ ] **Step 1: Failing tests**: `solid 10 200 30` in gives a `jit_matrix`, 4 plane char, 16 × 16, `expect 8 8 10 200 30`; `dim 4 2` gives size 4 2; `dim 0 0` follows a changed input size; `async 1` delivers the same colour within ten frames; `halves` comes out with the same left, right and vertical orientation (guards against a flipped read-back).
- [ ] **Step 2:** Build it, follow recipe steps 4–6, `CHANGELOG.md`. Commit: `texture2matrix%: a texture as a Jitter matrix`.

---

### Task 6: `brcosa%` and `j.video_controls`

**Files:** Create `package/Jamoma/patchers/components/j.video_controls.maxpat`, its reference page, `models/video/fx/brcosa%/`; tests in `Modular/brcosa%/`.

**Interfaces:** Consumes Tasks 2, 4. Produces `j.video_controls`, which all later models with a `j.out` use:

```
inlet 1: the processed texture        inlet 2: the unprocessed input 1 (unconnected in a source)
outlet 1: to j.out
follows video/mute, video/freeze, video/bypass of its model
precedence: mute (one black frame of the last size) > freeze (a copy of the last frame sent out) > bypass (inlet 2) > inlet 1
```

- [ ] **Step 1: Failing tests** (recipe, plus):
  - `brightness 0` → black; `brightness 1, contrast 1, saturation 1` → the input within 3; `monochrome 1` on `solid 255 0 0` → r, g and b equal.
  - `video/bypass 1` with `brightness 0` → the input. `video/mute 1` → black, once.
  - `video/freeze 1` on red, then green in → red; then a 32 × 8 input → still red, 16 × 16; freeze off → green.
  - Review focus 2: one `solid` into two `brcosa%` with `brightness` 0 and 1 → black and the input.
  - Review focus 3: as above, then delete the first model → the second still passes the input.
- [ ] **Step 2:** Recipe. `jit.fx.brcosa`, `jit.fx.rgb2luma`. Commit.

---

### Task 7: `window%`

**Files:** Create `models/video/output/window%/`; tests in `Modular/window%/`.

**Interfaces:** Consumes Task 1's Rulings on contexts. `j.in` is **not** tagged (no `video/*`). Produces the way a patch chooses its context (parameter `name`), documented in `docs/inventory/video.md` for Task 9.

- [ ] **Step 1: Failing tests** (recipe): `size 320 240` and `position 10 50` reach the window object; a texture and a matrix into it give no error; `fullscreen` exists and is **not** switched on by the test. Review focus 1: frames keep being sent while the model is deleted and created again → no crash, fewer than 5 console lines, a readback passes afterwards.
- [ ] **Step 2:** Recipe. Commit.

---

### Task 8: `movie%`

**Files:** Create `models/video/sources/movie%/`, a test movie (under 100 kB, two solid seconds, red then green) next to its tests; tests in `Modular/movie%/`.

**Interfaces:** Consumes Tasks 4, 6. `output_texture` stays as a parameter and switches nothing.

- [ ] **Step 1: Failing tests** (recipe): `file/path <test movie>` and `frame 0` output a texture, red; a frame of the second second is green; `output_texture 0` still outputs a texture; `vol` defaults and tests play silent (`vol 0` before the file is read); `video/freeze`, `video/mute` as in Task 6; no `video/bypass`.
- [ ] **Step 2:** Recipe. Commit.

---

### Task 9: `preview%`, and the slice to the author

**Files:** Create `models/video/output/preview%/`; tests in `Modular/preview%/`.

- [ ] **Step 1: Failing tests** (recipe): with a model named `src` sending `solid 0 0 255`, `monitoredModel src` gives preview a blue picture; renaming `monitoredModel` to another model switches; a monitored model that is deleted leaves no error per frame.
- [ ] **Step 2:** Recipe. Commit.
- [ ] **Step 3: Author stop.** Run all unit tests and all Max tests of Tasks 3–9. Give the author three things to try: `movie%` → `brcosa%` → `window%` with a movie of their own; `preview%` on `brcosa%`; `texture2matrix%` into a `jit.pwindow`. Continue on their go-ahead.

---

### Task 10: The other sources: `noise%`, `grab%`, `input%`

**Files:** Create the three folders under `models/video/sources/`; tests in `Modular/<model>/`.

- [ ] **Step 1: Failing tests** (recipe for each): `noise%`: `dim 32 8` gives size 32 8; two successive frames differ; the old values of `planes` give grey for 1 and colour for 4. `grab%`: loads and holds its parameters without opening a camera. `input%`: `source noise` outputs a texture; `source file` outputs what `movie%` does; `dim` reaches the chosen source.
- [ ] **Step 2:** Recipe, in that order (`input%` uses the other two and `movie%`). Commit per model.
- [ ] **Step 3: Author stop.** `grab%` with a real camera, and `input%` switching between the three.

---

### Task 11: Mixing: `xfade%`, `yfade%`, `alphablend%`

**Files:** Create the three folders under `models/video/fx/`; tests in `Modular/<model>/`.

- [ ] **Step 1: Failing tests** (recipe for each): `xfade%` with red and blue: `xfade 0` → 255 0 0, `1` → 0 0 255, `0.5` → 128 0 128. `yfade%` with red: `yfade 0` and `1` give input and black on the two outputs as the old `jit.op` chain does (values from the inventory); bypass gives red on both. `alphablend%`: one assertion for each value of `alpha/mode`, expected pixels measured once with the old `jit.alphablend` on the same inputs and written into the test. Review focus 5, each model with two inputs: input 2 never fed → no error per frame and a defined output; input 2 at 32 × 8 → output 16 × 16.
- [ ] **Step 2:** Recipe. `alphablend%` gets a description that says what it does, in `j.model` and the reference page. Commit per model.

---

### Task 12: Keying: `chromakey%`, `keyscreen%`

**Files:** Create the two folders under `models/video/fx/`; tests in `Modular/<model>/`.

- [ ] **Step 1: Failing tests** (recipe for each). `chromakey%`: green key, `halves 0 255 0 255 0 0` over blue → blue left, red right; `tolerance` at both ends of its range changes a pixel of `0 200 40`. `keyscreen%`: one assertion for each `mode`, expected pixels measured once with the old `jit.keyscreen` on the same three inputs. Review focus 5 for both. The views show their preview (`jit.pwindow`) from what they now receive.
- [ ] **Step 2:** Recipe. `keyscreen%` is expected to be a `jit.gl.pix`. Commit per model.
- [ ] **Step 3: Author stop.** The five models of Tasks 11 and 12, on their own material.

---

### Task 13: Image processing: `blur%`, `mblur%`, `orsize%`, `rgb2gray%`, `posterize%`

**Files:** Create the five folders under `models/video/fx/`; tests in `Modular/<model>/`.

- [ ] **Step 1: Failing tests** (recipe for each), expected values measured once with the old matrix objects on the same input unless given here:
  - `blur%`: a solid colour is unchanged with the default weights; `halves` black/white has a mid value at the seam; `center`, `ring`, `ripple` each change that value.
  - `mblur%`: `slide/up 1` follows at once; `slide/up 10`, black then white → below 128 on the first white frame. Review focus 4: a size change gives the new size, no error.
  - `orsize%`: `halves` red/blue with `mirror` on → blue left; `angle` 180 → blue left; defaults → unchanged; one assertion per `boundmode`.
  - `rgb2gray%`: `solid 255 0 0` gives r = g = b, the measured value for each `trackChannel`.
  - `posterize%`: `levels 2` maps `solid 100 180 240` to the measured old value; a high `levels` leaves it within 3.
- [ ] **Step 2:** Recipe, simplest first. Commit per model.

---

### Task 14: `op%`

**Files:** Create `models/video/fx/op%/`; tests in `Modular/op%/`.

- [ ] **Step 1: List** in the inventory every value `op` offers in the old view, and for each: the GPU form, or that it has none.
- [ ] **Step 2: Failing tests** (recipe): for `+`, `-`, `*`, `absdiff`, `max`, `min` on `solid 100 150 200` and `opValue`, and again with a texture on input 2, the value the old `jit.op` gives; an operator without a GPU form passes input 1 and posts one console line naming it. Review focus 5.
- [ ] **Step 3:** Recipe; operators without a GPU form in `docs/changes.md`. Commit.

---

### Task 15: Effects: `emboss%`, `fluoride%`, `wake%`

**Files:** Create the three folders under `models/video/fx/`; tests in `Modular/<model>/`.

- [ ] **Step 1: Failing tests** (recipe for each): `emboss%`: a solid input and an edge (`halves`) differ at the seam, each `tint/*` changes its channel. `fluoride%`: each of `mode`, `glow`, `luminance`, `tolerance` changes at least one pixel of `halves` against the defaults. `wake%`: `feedback 0` follows the input; high `feedback`, white then black → not black on the first black frame; Review focus 4: after a size change the output has the new size.
- [ ] **Step 2:** Recipe. `jit.fx.brass`, `jit.fx.wake`; `fluoride%` probably `jit.gl.pix`. Commit per model.

---

### Task 16: `television%`

**Files:** Create `models/video/fx/television%/`; tests in `Modular/television%/`.

- [ ] **Step 1: Inventory first**: what each of the six parameters does in the old chain (`jit.altern`, `jit.convolve`, `jit.poke~`, `jit.repos`, `jit.sprinkle`, `jit.xfade`), stage by stage. Then choose the GPU form.
- [ ] **Step 2: Failing tests** (recipe): output has the input's size; `noise/probability 0` with `stability` at its stable end gives the same frame twice; `noise/probability 1` differs from 0; `fade` changes the mix of two successive frames. Nothing in the model needs audio to be on.
- [ ] **Step 3:** Recipe. Commit.
- [ ] **Step 4: Author stop.** The models of Tasks 13–16, for how they look next to the old ones. `television%` in particular.

---

### Task 17: `record%`

**Files:** Create `models/video/output/record%/`, and `j.passmatrixinfo%` where `check_references.py` still finds it needed; tests in `Modular/record%/`.

**Interfaces:** Consumes `components/j.texture_readback.maxpat` from Task 5.

- [ ] **Step 1: Inventory first**: which of `codec`, `codeclist`, `quality`, `framerate`, `realtime`, `interp` do something in Max 9's `jit.record` on macOS. A parameter that does nothing stays and is listed in `docs/changes.md`.
- [ ] **Step 2: Failing tests** (recipe): `write` to a path in the test's temporary folder, ten `solid 255 0 0` frames, `stop` → a file exists and reading it back gives a red frame at 16 × 16; `dim` sets the recorded size. No file dialog opens on load or in the test.
- [ ] **Step 3:** Recipe. Commit.
- [ ] **Step 4: Author stop.** Record a short clip and play it.

---

### Task 18: The whole milestone together

**Files:** Create `docs/conformance/m11-results.md`; modify `docs/changes.md`, `CHANGELOG.md`, `README.md`, `docs/windows-manual-checklist.md`, `docs/later.md`.

- [ ] **Step 1:** In `docs/changes.md`, a section "Video models pass textures": what breaks, and the one-box fix drawn as a text diagram. In `docs/later.md`: the models not selected, and the OpenGL models with `gl_videoplane`. In the Windows checklist: the video chain of Task 9, `grab%`, `record%`.
- [ ] **Step 2:** `ctest --test-dir build/macos -C Debug -j8`, the Doxygen target, `python3 -m unittest discover -s tools/maxtest`, `scripts/check-help.sh` on every video patcher. Expected: all pass.
- [ ] **Step 3:** Announce, then the full Max run: `scripts/run-maxtests.sh --all --out build/maxtests-m11`. Expected: all pass. Results, counts and anything only the author could check go in `m11-results.md`.
- [ ] **Step 4:** Commit. Report to the author; ask about pushing the branch for the server run on both systems, which must pass before a merge.
