# Milestone 9: the remaining audio models (design)

Status: **draft for the author's approval**, 1 December 2026; the author has answered the open questions (section 9). Parent spec: `2026-11-21-jamomamax3-modular-design.md`; the first audio milestone is
`2026-11-28-milestone-6-audio-design.md`, whose rules (section 4 and 5) apply here. Decisions marked **(author)** were made by the author; those
marked **(builder's call)** were not discussed and may be changed.

## 1. Intent

Milestone 6 brought the models that the imported help patchers use, and the audio objects they need. Of the old audio models in the `hipno` and
`stereo` folders, 17 are still missing. This milestone revives them all but `vst~` **(author)**, so that other users get the audio effects, sources and
meters they knew, and the author's older patches that use them can run again.

**The hipno models are the ones the author most wants back (author)**, and the most complex, so they come last.

**Success:** each of the 16 models loads in Max 9, shows its module and view, recalls its presets and behaves as the old one did, with a quiet test
for each.

## 2. Goals

1. **The 16 models**, each with its module, presets, help patcher and the views it has, in `package/Jamoma/patchers/models/audio/`:

| Folder | Models | Needs besides Max's own objects and what exists |
|---|---|---|
| `stereo/delay` | `delay~`, `echo~`, `multidelay~` | `filter~` and `limiter~` models (`echo~`, `multidelay~`) |
| `stereo/dynamics` | `noisegate~` | |
| `stereo/imaging` | `crossfade~`, `panning~` | `j.xfade~` (new); `panning~` has `j.panorama~`, now `j.stereo_balance~` |
| `stereo/modulation` | `hilbert_modulator~`, `tremolo~` | |
| `stereo/sources` | `sine~`, `10harmonics~`, `risset_glissando~`, `soundfile~` | |
| `stereo/metering` | `scope~` | |
| `stereo/spectral` | `spectral_gate~` | `j.xfade~` (four, inside `pfft~`), `limiter~` model |
| `hipno` | `amogwai~`, `brita~` | the data model `hipnoscope` (below); the models `spectral_shift~` (`amogwai~`) and `spectral_gate~` (`brita~`, so `j.xfade~`), each with its `limiter~` |

2. **Two new externals**, each in the core with unit tests and a thin Min wrapper: `j.xfade~`, a crossfade of two signals by a position (5.1), and
   **`j.send~`**, which sends an audio signal to a model's `j.in~` by address (5.2) **(author)**.
3. **The data model `hipnoscope`** (`patchers/models/data/hipnoscope`), which `amogwai~` and `brita~` show: its model, view, presets, two JavaScript files
   (`j.hipno8circles.js`, `j.hipnopuck.js`), a view generator patcher and a preset converter. Max's own objects only, Jitter and `jsui` among them.
4. **The patchers they load**: `j.spectral_gate~.lib`, `limiter~.panel.widget`, and anything else that
   `tools/package/check_references.py` finds.
5. **Help patchers, reference pages and tests** for all of it. Audio placeholders that imported help patchers still show for these models are replaced
   by the real thing.

## 3. Non-goals and anti-goals

- **The other externals of the node structure are not part of it** **(builder's call)**: `j.array~`, `j.function~`, `j.ramp~`, `j.unit~`, `j~`.
  No model of the old package uses them; only their own help patchers do. `j~` wraps any class of the old DSP library by name, which cannot exist
  without that library. They go into a small later milestone, if the author's patches need them (`docs/later.md`).
- **`vst~` waits** **(author)**: it hosts plug-ins, has the most messages and returns of the models, and may be more complex than the rest. It
  goes into `docs/later.md` with what was found (Max's `vst~`, one JavaScript file, the patcher `j.vst_bind_to_parameter`, the plug-in lists).
- No MC. No TapTools, no submodule. No models from other folders (`surround`, the `=` models, `openGL`, `physics`, `video`, the other data models).
- No run in Max on Windows. Nothing from `TrondJamomaModules`.

**Anti-goal:** the behaviour of an existing object or model changes. All existing tests stay green.

## 4. Constraints

As in milestone 6, section 4: the compatibility contract (every deliberate difference in `docs/changes.md`, every new feature in `CHANGELOG.md`); old
behaviour read from `~/Developer/Jamoma/JamomaMax` only (with `JamomaCore`) and recorded in `docs/inventory/audio.md`, **where this document and the source
disagree the source wins**; the core Max-free with a channel count for every signal; nothing in the audio thread allocates, locks, logs or touches files;
the import rules for patchers (default colours except in `j.` objects, Arial, size 13 becomes 12; patchers the author has saved are never overwritten);
Doxygen comments, no warnings.

Added in milestone 8: the preferred form of an attribute address is `name:attribute`; the slash form is deprecated and none of the imported
patchers or tests may use it (a package test checks).

**The server run (macOS and Windows) passes on the branch before it is merged.** Tests are quiet **(author)**: nothing but silence reaches `dac~`,
and the author is told before Max is launched.

## 5. How it behaves

### 5.1 `j.xfade~`

Read from `source/j.xfade~/j.xfade~.cpp` and the core class it wraps. The builder lists in the inventory every attribute and message, including those the
wrapper added. Expected, to be confirmed against the source:

- Two signal inputs, a control input (a signal or a float) and one signal output, for each of `numChannels` channels (argument; 2 without, the old limit 32).
- Attributes `position` (0 to 1), `shape` (`equalPower`, `squareRoot`, `linear`) and `mode` (`lookup`, `calculate`), with the old curves and tables.
- `mute` and `bypass` as for the other effect objects of milestone 6, ramped over 10 ms.
- Core class with unit tests against numbers worked out from the old formulas; it must be cheap enough to sit four times inside `pfft~` in
  `spectral_gate~`.

### 5.2 `j.send~`

The audio counterpart of `j.send`, as in `source/j.send/j.send.cpp` (built with `JCOM_SEND_TILDE`) and `TTInputAudio.cpp`. Read from there:

- One signal inlet, no signal outlet, a dump outlet. The argument is the address of the target (relative to the model, or absolute), with the `address`
  message, `#0` and `#1` and the `model:address` rule of `j.send`. Without an address it sends nothing. An address that ends in the node `in` means the
  signal of that `j.in~`. It follows targets that appear, move and go, and sends to every node the address matches.
- **To a `j.in~`:** the signal is added to what enters that `j.in~`, with the signal on its own inlet and that of other senders; the sum goes through `mute`
  and `bypass` as before. In the old object this ran in the next block when the `j.in~` had already run in the block; here it is **always one block
  late** (milestone 6, 5.4: it also settles feedback loops) **(author)**. A sender that stops contributes nothing from the next block.
- **To a `j.parameter` (or other data node):** the **mean of each block** is sent to it as a value, at block rate.
- The documentation says `j.out~` can be a target too; the old code handles only an input and a data node, and **the source wins**: not built.
- The old object has one channel, as `j.in~` has. The core takes any number of channels as everywhere (milestone 6, 5.4).
- The builder lists in the inventory every attribute and message the old external showed, including those the wrapper added.

Implementation: a way for `j.in~` to take further signals each block, built on the shared-signal store of milestone 6 (`core/src/audio/shared_signal.cpp`),
no allocation, locks or logging in the audio thread, shared audio memory never freed while read. The help patcher of `j.in~` gets the audio it
showed (`j.send~` was in it).

### 5.3 The models

Imported as they are wherever possible, as in milestone 6; the builder reads each old model, module, view and help patcher before importing it and
records in the inventory what it does, its parameters and messages. What is known now:

- **Only Max's own signal objects and Jamoma's own** (`j.in~`, `j.out~`): `delay~`, `echo~` and `multidelay~` (`tapin~`, `tapout~`, `matrix~`; the last two
  have feedback parameters), `noisegate~`, `hilbert_modulator~`, `tremolo~`, `sine~`, `10harmonics~` (`ioscbank~`), `risset_glissando~` (`buffer~`,
  `wave~`, `ioscbank~`) and `panning~`.
- **`soundfile~`** has 16 parameters on `sfplay~` (speed, mode, quality, time stretch, formant, pitch shift, tempo and others) and the `file/direct` message,
  as `input~` has file parameters. How the old patcher drives `sfplay~` is read first, and what Max 9's `sfplay~` has in place of what the Max of that time
  had is listed in the inventory; a missing feature is a difference for the author to decide.
- **`scope~`** monitors another model (`monitored_model`) through `j.receive~` and shows a scope view; its pixel and sample parameters feed the view.
- **`spectral_gate~`** is a `pfft~` patch (like `spectral_shift~`) with four `j.xfade~` and a `limiter~` model.
- **`hipnoscope`** (data model) is a two-dimensional pad: a `puck_position` and eight blobs, each a `j.parameter_array` entry with centre and width in x and
  y, and a return `interpolation` that tells how much of each blob the puck is in. Its view draws the blobs with Jitter (`jit.pix`, `jit.matrix`, `jit.lcd`,
  `jit.pack`/`jit.unpack`) and three `jsui` objects (`j.hipno8circles.js`, `j.hipnopuck.js`, which use `mgraphics`); a second patcher makes the one-blob view and
  `preset_converter` converts old presets. The model has 48 presets, named layouts of the blobs (`colour_wheel_2`, `twist_lock_1`, `mitosis_vertical`). **What the author sees is the view**, so it is tried by the author in Max; the tests check the model (the arrays,
  the interpolation values, presets) and that every patcher loads. The builder asks if anything the view needs is missing in Max 9.
- **`amogwai~` and `brita~`** (hipno) are small patchers around two models, read from their model patchers: `hipnoscope` (named `hipnoscope`) and a
  spectral model named `dsp`: `spectral_shift~` in `amogwai~`, `spectral_gate~` in `brita~`, each with its `limiter~` inside and its own view. The
  interpolation weights that `hipnoscope` returns are turned into pairs of a preset number and a weight, offset by `preset_offset` (an integer, times 8, plus
  2), and sent as `dsp/preset:mix` to the spectral model: moving the puck mixes presets of that model. They have 12 and 9 presets of their own, each
  setting `preset_offset`, a `hipnoscope` preset by name and the puck position. **So they depend on `spectral_shift~` (done), on `spectral_gate~` and
  with it `j.xfade~`, on `limiter~` (done), on `hipnoscope` and on `preset:mix` of `j.model` (exists).** The presets of the spectral model (102 for
  `spectral_shift~`) must be there and in the old order.
- Not every model has both `j.in~` and `j.out~`; the model controls of milestone 6 (5.3 there) are made for what exists. `panning~` has a view file
  named `balance~.view.maxpat` beside its own; the builder finds out which is used and asks if one is missing.
- A part of a model or help patcher that needs something outside this milestone is replaced by a comment, listed in `docs/changes.md`.

### 5.4 What is not decided

Left to the builder and put to the author when they are met: model parameters whose address the old model built from the node structure in a way the
new `j.model` does not allow; the old `.model.html` pages (as in milestone 6: the reference page is generated); anything in `soundfile~` that
Max 9 has changed.

## 6. Approaches

| Question | Considered | Chosen and why |
|---|---|---|
| Scope | **All models but `vst~` together, with `j.send~`;** the node-structure externals first (author's alternative); models in two milestones | All models but `vst~` **(author, with the builder's reading of the old files)**: nearly all of them need no new external, so the work is import, tests and `j.xfade~`. `j.send~` is added at the author's wish; no model uses it. The other node externals wait |
| Order inside the milestone | Hipno early; **hipno last (the author)**; by folder | `j.send~` first (it changes `j.in~`, which every model uses, so the existing tests must stay green early). Then one simple model (`delay~`) to set the routine, the other simple models, `crossfade~`/`j.xfade~`, `spectral_gate~`, `soundfile~`, `scope~`, and last `hipnoscope`, `amogwai~` and `brita~`, the most complex. Each of them rests on models made before |
| Tests | One Max test per model; **one test per model plus checks in groups** | A load-and-behave test per model; where several models share a pattern, a shared generator in `build/gen` (git-ignored, as before) |

## 7. Differences from the old models

To be recorded in `docs/changes.md` as they are found. Known in advance: the differences of milestone 6 (audio read by address one block late; model
controls ramped over 10 ms; gain is linear in `j.out~`) apply to these models too.

## 8. Testing

- **Core unit tests** for the sending: a signal added to an input, several senders summed, one block late in both processing orders, a sender or a
  target created and removed from another thread, mute and bypass of the receiving `j.in~`, the mean of a block to a data node, no sender without
  an address, a different block size or sample rate contributes silence (as for `j.receive~`). Core unit tests for `j.xfade~` (all shapes and modes, positions at the ends and the middle, several channel counts, mute and bypass ramps, a
  position signal and a float).
- **Max tests**, quiet, built with `tools/maxtest/make_test.py` and measured as in milestone 6: each model loads, its parameters reach the signal (a
  value from the address to measured samples), a preset recalls, `delay~` delays by the stated amount, `tremolo~` modulates at its frequency,
  `noisegate~` closes below its threshold, `crossfade~` ends at its two inputs, `sine~` and `10harmonics~` make the stated frequencies and
  `spectral_gate~` passes and gates a test signal; `j.send~` into the `j.in~` of another model (also when two senders send, when the sender is
  muted, and with `j.send~` to a `j.parameter`), and every old `j.in~` test still passing. `soundfile~` and `input~`-like parts play a file made by the test.
- **Gates:** sanitizers, Doxygen, tool tests, `scripts/check-help.sh` on every patcher, the full Max run with one test per launch, and the server run
  on both systems.

## 9. Questions answered by the author (1 December 2026)

1. `j.xfade~` and `j.send~` are the new externals; the builder is trusted on the reading of the old files.
2. `vst~` waits (section 3).
3. **The hipno models are the most wanted.** They are not to be dropped; at the author's suggestion they come last, as the most complex (section 6).
