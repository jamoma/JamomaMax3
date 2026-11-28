# Milestone 6: the first audio milestone (design)

Status: approved by the author, 28 November 2026. Parent spec: `2026-11-21-jamomamax3-modular-design.md`.
The parent spec called the Max 9 additions (dictionaries and JSON, JavaScript, MC) milestone 6; audio takes that number and those additions move later (my call).

## 1. Intent

Milestones 0 to 5 rebuilt the control side. Models with audio still cannot be used, and the help patchers already imported show comments where audio models
and objects were. This milestone brings back the audio that those help patchers use, so that other users get models that make sound (the author's first
priority) and audio can be built on afterwards.

## 2. Goals

1. **Model audio:** `j.in~`, `j.out~`, `j.receive~`, and the model parameters `audio/mute`, `audio/bypass`, `audio/mix`, `audio/gain` with their controls in `j.ui`.
2. **Processing objects:** `j.limiter~`, `j.panorama~`, `j.overdrive~`, and `j.dcblock~` (added by the author; no model of this milestone uses it by itself).
3. **Control object:** `j.stats`.
4. **Nine models** in `package/Jamoma/patchers/models/audio/`, each with its module, presets, help patcher and the views it has: `input~`, `output~`, `degrade~`,
   `equalizer~`, `spectral_shift~`, `balance~`, `limiter~`, `record~`, `saturation~`. The last four are there because the others load some of them, or
   `output~` does.
5. **The patchers they need:** `limiter.parametersAndMessages`, `record.parametersAndMessages`, `j.octavebandwidth2q`, `j.spectral_shift_voice~`, and anything
   else a model loads (found by `tools/package/check_references.py`).
6. **Help, reference pages and tests** for all of it, and the audio placeholders in the imported help patchers replaced by the real thing
   (`j.cue`, `j.initialized`, `j.model`, `j.namespace`, `j.ui`, `j.message`, `mapper`).

## 3. Non-goals and anti-goals

- No MC. No `j.send~` (section 5.4 says what keeps it possible). No other audio model or object.
- Nothing from TapTools and no submodule of it. TapTools' limiter may be read as a second reference only.
- No level meters on `j.ui` (no drawing of them was found in the old one); the models' views show meters through `j.receive~`.
- No `data/bypass`. Nothing from `TrondJamomaModules`. No run in Max on Windows. `jmod.filter~`, a name in the old `mapper` help, stays out.

**Anti-goal:** the behaviour of any existing object changes, apart from `j.model` and `j.ui` gaining the audio controls. All existing tests stay green.

## 4. Constraints

- The compatibility contract of the parent spec (section 9): names, arguments, attributes, messages, outlet order, addresses and file formats are preserved;
  every deliberate difference goes in `docs/changes.md`, every new feature in `CHANGELOG.md`.
- Old behaviour is read from `~/Developer/Jamoma/JamomaMax` only (with its `JamomaCore`). Code is written fresh. **Where this document and the old source
  disagree, the source wins**; the builder records what was read in `docs/inventory/audio.md` and asks if the difference matters.
- The core stays Max-free C++20, and every signal in it has a channel count: nothing assumes one or two.
- Real time: the audio thread does not allocate, lock, log or touch files. Settings and connections reach it lock-free.
- Imported patchers follow the import rules (default colours except in `j.` objects, Arial, size 13 becomes 12). Patchers the author has saved are never
  overwritten.
- Doxygen comments everywhere, no warnings.
- **The server run (macOS and Windows) passes on the branch before it is merged.** The fix of 28 November (`ci-fix`) is on `main` and on this branch.

## 5. How it behaves

### 5.1 `j.in~` and `j.out~`

- One signal inlet, one signal outlet, one channel per object, as before. The argument is the instance (`j.in~ L` is `audio/in.L`); without one an instance is
  assigned. A `j.out~` belongs to the `j.in~` of the same instance in the same model.
- Both are nodes (`audio/in.N`, `audio/out.N`) with the attributes the data objects `j.in` / `j.out` have, plus what they need for audio, among them `mute` and
  `bypass` on `j.in~` and `mute`, `mix` and `gain` on `j.out~`. Addresses and attribute names are unchanged.
- `j.in~`: its output is silence while `mute` or `bypass` is on, otherwise its input.
- `gain` on `j.out~` is a **linear factor** (1 is 0 dB); `mix` is 0 to 100.
- `j.out~`, per block:
  1. `mute` on: silence.
  2. Otherwise, with a matching `j.in~`: if that input is bypassed, take the signal that entered `j.in~`; else mix what `j.in~` puts out (dry) with what
     enters `j.out~` (wet) by an equal-power crossfade at position `mix`/100 (the old table lookup).
  3. Then multiply by `gain`.
  4. Without a matching `j.in~`: step 3 only.
- **Changes are ramped (decided by the author).** A change of `mute`, `bypass`, `mix` or `gain` is reached linearly over **10 ms**, counted in time, not in
  blocks: mute fades out and in; bypass cross-fades between the two outputs, and what `j.in~` sends to the algorithm fades with it. A change during a ramp
  starts from the value reached. When audio starts, or an object is new, the values apply at once (my call).
- `j.out~` reads its `j.in~` directly. With a cord path from one to the other, which is the normal case, that is the same block. Without such a path Max chooses
  the order and the dry signal may be one block late. A different block size or sample rate between the two (one of them inside `poly~` or `pfft~`, see 5.2)
  gives a silent dry signal and the warning of 5.2.

### 5.2 `j.receive~`

- A signal outlet and the other outlet, arguments and the `address` message as before (relative or absolute address, `#0` substitution; an address ending in
  `in` or `out` means its signal). It gives the sum of its own signal input and of every source the address matches: an output after gain, an input after
  mute and bypass, a data value as a constant signal. `active` works as before. It follows sources that appear, move and go.
- **Audio read by address is one block late** (decided by the author). The delay does not depend on how the patch was built. The old object was 0 or 1 block.
- A receiver realigns itself when its own or the source's part of the patch has stood still (muted); while a source stands still it contributes silence. The
  method is that of the experiment on the branch `spike-audio` (`spikes/audio/REPORT.md`), rewritten, not merged.
- A source with another block size or sample rate contributes silence, and the receiver says so once in the Max console each time audio starts (my call).
  This happens when one of the two sits inside `pfft~`, or inside a `poly~` that sets its own block size (`vs`) or resamples (`up`, `down`), and the other
  outside. The experiment confirmed it for `poly~` with `vs 32` and with `up 2`. Models that use `pfft~` inside, such as `spectral_shift~`, are not affected,
  since their `j.in~` and `j.out~` are outside it. Reading across different block sizes at one sample rate could be added later; across sample rates it would
  need resampling.
- Shared audio memory is never freed while an audio thread could read it.
- Known limit, to be settled or documented: a part of a patch that is muted from the start may be 2 blocks late after unmuting.

### 5.3 Model controls and the panel

`j.model` makes these when `amenities` includes `audio` (or is `all`) and the model's patcher has the objects named. All are tagged `generic` and are stored in
presets like other parameters. `audio/gain` is in **dB** (its dataspace is gain, so a value can also be sent with another unit); the model turns it into the
linear factor that `j.out~` takes.

**Longer ramps.** `audio/gain` and `audio/mix` take a ramp time as other parameters do (`audio/gain -12 ramp 2000`), which replaces the 10 ms of 5.1. Parameter
ramps deliver a new value every 20 ms, so while a ramp runs the audio glides from each value until the next is due: the level changes continuously, without
steps. A ramp time shorter than 10 ms still takes 10 ms.

| Parameter | Made when the model has | Type, range, default | Goes to |
|---|---|---|---|
| `audio/mute` | `j.in~` or `j.out~` | boolean, 0 | `mute` of every `j.in~` and `j.out~` |
| `audio/bypass` | both | boolean, 0 | `bypass` of every `j.in~` |
| `audio/mix` | both | decimal, 0 to 100, clipped at both ends, 100 | `mix` of every `j.out~` |
| `audio/gain` | `j.out~` | decimal, dataspace gain in dB, range -96 to 12 clipped low only, 0 | `gain` of every `j.out~`, as a linear factor |

`j.ui` shows, for the parameters that exist, a gain dial and a mix dial (dragged vertically; -96 to 12 dB and 0 to 100), a mute button and a bypass button,
in the old order from the right of the header.

### 5.4 Room for later

- **`j.send~`:** `j.in~` must be able to add further signals to its input, each read as `j.receive~` reads (so at least one block late, which also settles
  feedback loops). Nothing for it is built now.
- **MC:** the core takes any channel count; one ordinary cable stays one channel. The shared-signal store records a channel count for each source. `j.ui`
  assumes nothing about two channels. Two findings for later are in the spike report: what Min needs, and that an object's output channel count should not
  depend on bypass.

### 5.5 Effects

Read from `JamomaCore/DSP/extensions/EffectsLib` and the wrappers in `source/`. The builder lists in the inventory every attribute and message the old external
showed, including those the Max wrapper added (among them `mute`, `bypass` and `clear`). The wrapper's argument sets the **number of channels, 2 without an
argument** (`j.dcblock~ 4`), with one signal inlet and outlet for each; `j.panorama~` always has two outlets. The core classes take any number of channels.
`mute` and `bypass` of these four objects are ramped over 10 ms like the model controls (my call).

| Object | Settings and defaults | Behaviour |
|---|---|---|
| `j.limiter~` | `preamp` 0 dB, `postamp` 0 dB, `threshold` 0 dB, `lookahead` 100 samples (1 to 511), `release` 1000 ms, `mode` exponential or linear, `dcBlocker` on | DC blocker, input gain, look-ahead delay, one gain shared by all channels (7.1) |
| `j.panorama~` | `position` 0 (-1 left to 1 right), `shape` equalPower, squareRoot or linear, `mode` lookup or calculate; `j.panorama~ 2` pans a stereo pair | the old curves and tables; position changes per block |
| `j.overdrive~` | `drive` 3 (1 to 10; also set by a signal at one more inlet at the right), `preamp` 0 dB, `mode` 1, `dcBlocker` on | DC blocker, then mode 0 (power curve) or mode 1 (sine curve) |

| `j.dcblock~` | no settings of its own (`mute`, `bypass`, `clear` from the wrapper) | the DC blocker on each channel |

The DC blocker is `y = x - x1 + 0.9997 * y1`, with values too small to matter set to zero. One core class serves `j.dcblock~`, the limiter and the overdrive.

### 5.6 `j.stats`

Arguments: largest window (500) and window size (the largest). Attribute `windowed` (1). Messages `int`, `float`, `set` (no output), `bang`, `window_size`,
`clear`. Outlets, left to right: count, minimum, maximum, mean, standard deviation, dump.

### 5.7 Models

The old patchers are imported and kept as they are wherever possible; each module wraps its view. `degrade~`, `equalizer~` and `spectral_shift~` use Max's own
signal objects between `j.in~` and `j.out~`. Not every model has both: `input~`, `output~` and `balance~` have only `j.out~`, `record~` only `j.in~`, so
they get fewer of the model parameters (5.3). `balance~` has no view file, although its module names one; the builder finds out how it is used and asks if a
view is missing. `input~` uses `sfplay~`, `adc~` and test signals; `output~` uses `dac~` and `adstatus`; `record~` writes files
with `sfrecord~`. `equalizer~` has a small and a large view too, and uses the array objects and `j.map`. A part of a model or help patcher that needs something
outside this milestone is replaced by a comment, listed in `docs/changes.md`.

## 6. Approaches

| Question | Considered | Chosen (by the author) and why |
|---|---|---|
| The effect objects | **Our own from old behaviour;** TapTools as a submodule; patchers or `gen~` | Own. TapTools matches only the limiter closely, its panner takes mono, its overdrive is a new design |
| Reading audio by address | Directly, as before; **one block late** | One block late: the same delay however the patch was built |
| Channels | **Stereo as before, ready for MC;** MC from the start | Compatibility, and MC raises questions the old system never answered |

Structure (as for earlier objects): processing and sharing in the core with unit tests; a thin Min wrapper per external. `jamoma_add_external` has to learn
names with `~` (a CMake target and a bundle identifier may not contain it).

## 7. The limiter and the differences

### 7.1 The limiter's look-ahead (decided by the author: as documented)

In the old source as it stands, the limiter writes each sample into a ring of `lookahead` places and then reads the place it has just written
(`TTLimiter.cpp`, `processAudio`). So the output is not delayed and the gain reduction cannot start ahead of a peak. This was found by reading the code; no old
binary was run. The new object does what the documentation promises:

- The output is delayed by exactly `lookahead` samples.
- Ahead of a peak the gain eases down over those samples, along the old curve of the `mode` (linear or quadratic), so that it is low enough when the peak
  comes out. It recovers afterwards as `release` and `mode` say.
- The output never exceeds the threshold raised by `postamp`, as the old order of operations gives.
- Sound below the threshold passes unchanged (decided by the author, 28 November 2026): the gain is capped at 1. The old code capped it at the
  threshold, which also lowered quiet sound by a threshold below 0 dB.
- The other settings, their ranges and defaults are unchanged. TapTools' port may be read as a second reference.
- `bypass` passes the input on without delay (my call).

**A consequence:** in the `limiter~` model, an `audio/mix` between 0 and 100 now mixes the dry signal with a signal `lookahead` samples later (2 ms at 48 kHz
with the default 100), which colours the sound. At the default of 100, and at 0, nothing is mixed. This is accepted and documented, not compensated (my call).

### 7.2 Deliberate differences (each goes in `docs/changes.md`)

1. Audio read by address is one block late (5.2).
2. `gain` of a `j.out~` that no model sets is 1 (0 dB). The old object stored 100, left from when this value was a MIDI value (100 = 0 dB); the source
   passes it on as a linear factor, which unmuting could apply.
3. A source or input with another block size or sample rate is silent rather than read, with a warning.
4. Changes of mute, bypass, mix and gain are ramped over 10 ms. The old object switched mute, bypass and mix at once and ramped gain over one block.
5. `j.limiter~` delays its output by `lookahead` samples, reduces the gain ahead of peaks, and leaves sound below the threshold unchanged (7.1).
6. `mute` and `bypass` of `j.limiter~`, `j.panorama~`, `j.overdrive~` and `j.dcblock~` are ramped over 10 ms; the old objects switched at once.

Other faults found while building are reported to the author before they are changed or copied.

## 8. Testing

- **Core unit tests**, against numbers worked out from the old formulas: the crossfade, the 10 ms ramps (also at other block sizes and sample rates, and a
  change during a ramp), a long parameter ramp without steps, each state of mute and bypass, the shared-signal store
  (both processing orders, stalls, several sources, creation and removal from another thread), the DC blocker (also with 1, 2 and 4 channels, and `clear`), limiter (delay of `lookahead` samples, never above its ceiling, release),
  each panorama shape and mode at chosen positions, both overdrive modes, `j.stats`.
- **Max tests** built with `tools/maxtest/make_test.py`, measuring audio as in the spike (`count~` as reference, `minmax~` reset by a signal, `dspstate~`):
  each new object (the limiter: delay of exactly `lookahead` samples, never above its ceiling); the four model parameters from address to output samples; a preset recall; every model loads and passes or makes sound as expected;
  `j.in~` to `j.out~` adds no delay, including models with `tapin~`/`tapout~` or `pfft~` between them; receivers with sources muted, created and deleted while
  audio runs. The old `j.panorama~` Max tests join the conformance run.
- **Gates:** the sanitizers (including the thread sanitizer for the sharing), Doxygen, tool tests, `scripts/check-help.sh`, the full Max run with one test per
  launch, and the server run on both systems.
- **Tests are quiet (decided by the author):** nothing but silence reaches `dac~` (relevant for `output~`), and the author is told before Max is launched.
- **The author checks by ear and by hand:** sound of each model, `input~` with a real microphone, `output~` with real speakers, recording, the `j.ui` controls.
  Tests cannot judge sound.

## 9. Order of work (each step ends green and committed)

1. Core: shared-signal store; inventory document.
2. Core: input and output processing; `j.in~`, `j.out~`, the build change for `~`.
3. `audio/*` in `j.model`, then `j.ui`.
4. `j.receive~`.
5. `degrade~` (the first whole model, end to end).
6. Core and externals: DC blocker, `j.dcblock~`, `j.panorama~`, `j.overdrive~`, `j.limiter~`, `j.stats`.
7. `balance~`, `saturation~`, `limiter~`, `record~`, `output~`, `input~`, `equalizer~`, `spectral_shift~`.
8. Help and reference pages, placeholders restored, `docs/conformance/m6-results.md`, `docs/changes.md`, `CHANGELOG.md`.

Branch `milestone-6`; merged, tagged and pushed only when the author asks.

## 10. My calls (to be checked)

- The milestone number, the step order, and the folder `models/audio/` (keeping the old subfolders).
- Differences 2 and 3, the console warning, that new values apply at once when audio starts, the two limiter calls in 7.1, and the ramps of 7.2 item 6.
- `docs/inventory/audio.md` holds details this document leaves out, rather than lengthening it.

## Left to the builder

Class names, the layout of the shared store, error texts, test names, and every detail of the old objects and models not mentioned here.
