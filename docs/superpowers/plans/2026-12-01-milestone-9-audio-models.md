# JamomaMax3 Milestone 9 (the remaining audio models) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 16 more audio models (all but `vst~` of the `hipno` and `stereo` folders of the old package), the data model `hipnoscope`, and the externals `j.send~` and `j.xfade~` run natively in Max 9.

**Architecture:** As in milestone 6. All processing and sharing of audio is in the Max-free core (namespace `jamoma::audio`, plain blocks of `double`, any channel count); the externals are thin Min wrappers; the models are imported patchers. `j.send~` gives an audio input further sources, read like `j.receive~` reads (one block late), through the shared-signal store of milestone 6.

**Tech Stack:** As before (C++20, CMake presets, Catch2, Min-API, max-test, the Python tools).

**Spec:** `docs/superpowers/specs/2026-12-01-milestone-9-audio-models-design.md` (approved 1 December 2026); the rules of `2026-11-28-milestone-6-audio-design.md` apply. Old behaviour only from `~/Developer/Jamoma/JamomaMax`: `source/{j.send,j.send~,j.xfade~,j.in,j.receive}` (`j.send~` is `j.send.cpp` built with `JCOM_SEND_TILDE`), `JamomaCore/Modular/library/source/TTInputAudio.cpp`, `JamomaCore/DSP/extensions/Crossfade/Crossfade.cpp`, `Jamoma/patchers/models/audio/{hipno,stereo}/…`, `Jamoma/patchers/models/data/hipnoscope`, their help patchers, reference pages and old tests.

## Global Constraints

The constraints of the milestone 6 plan hold (clean-room C++; Max 9; macOS arm64 + x86_64 from macOS 12; old names, outlets, OSC addresses and file formats; core without Max headers; Doxygen on all C++ with no warnings; BSD-3-Clause SPDX headers; every test seen failing first; Max only through the runners, announced before and after, and only when it is closed). Added here:

- **Branch `milestone-9`** (exists; cut from `milestone-8`, which is not merged yet). Before any push or merge ask the author; if `milestone-8` has been merged into `main` by then, rebase onto `main`. Merge, tag and push **only when the author asks**.
- **Tests are quiet:** in every test patcher nothing but silence reaches `dac~`; the author is told before Max is launched.
- Audio thread: no allocation, no locks, no logging, no namespace calls; settings through atomics, source lists through `jamoma::audio::Handoff`, shared audio memory never freed while read.
- Every core signal type carries a channel count; nothing assumes 1 or 2. `j.in~` and `j.out~` keep one channel.
- Attributes are addressed `name:attribute` (milestone 8); the deprecated slash form appears in no imported patcher, script or test (the package test `test_editor_packages.py` checks the package). Imported patchers go through `tools/package/clean_patcher.py` once, at import; `package_references` stays green. A patcher the author has saved is never run through it again or overwritten.
- No existing behaviour changes except what `j.in~` gains in Task 2; the 606 unit tests and all Max tests stay green after every task (quick mode between tasks, one test per launch at the end).
- Max tests follow `tests/integration/README.md`, built with `tools/maxtest/make_test.py`: `Modular/<external or model>/<name>_<behaviour>.maxtest.maxpat`, assertions `Jamoma/Modular/<folder>/<behaviour>/<case>`; generators live in `build/gen` (git-ignored).
- Every deliberate difference goes in `docs/changes.md`, every new feature in `CHANGELOG.md` (Unreleased), in the same commit. Check the old source before writing each object; where it disagrees with the spec the source wins, and a difference that matters is asked about.
- After adding files: `cmake --preset macos`. Build: `cmake --build --preset macos`. Unit tests: `ctest --test-dir build/macos -C Debug -j8`.

## Review Focus

1. **`j.send~` with feedback and with either processing order** (sender before and after the receiving `j.in~`; a cord loop through two models; a sender that appears, moves or goes while audio runs; 64 senders to one input; a sender inside `pfft~` or `poly~`): always one block late, never a stale or endlessly repeated block, silence and one console warning for a different block size or sample rate, no crash. Tasks 2, 3.
2. **`j.in~` for every existing model:** with no sender nothing changes, bit for bit; mute and bypass still silence what a sender adds. Tasks 2, 3.
3. **Non-finite and extreme values** (a `position` of NaN or 5 for `j.xfade~`, a NaN signal into either new object, an empty or relative address for `j.send~`, a channel count of 0 or 100): clamped or ignored, NaN never stays in a state. Tasks 2, 9.
4. **`hipnoscope` with its eight blobs:** presets recalled while the puck moves, blobs of width near 0, a preset from before the arrays existed (`preset_converter`), the interpolation return always finite and summing as the old one did. Task 14.
5. **A model without one half, or whose presets name a parameter that is missing** (`scope~` monitoring a model that is deleted; `amogwai~` whose inner models are not there): the right parameters appear and go, presets load without error. Tasks 4–16.

---

## File Structure

```
core/include/jamoma/audio/{send,crossfade}.hpp                          new
core/include/jamoma/audio/ports.hpp                                     AudioInput takes further sources
core/src/audio/{send,crossfade}.cpp                                     new (add to core/CMakeLists.txt)
core/tests/audio_{send,crossfade}_test.cpp                              new
externals/{j.send~,j.xfade~}/                                           new
externals/j.in~/                                                        the node answers `signal` writes from senders
package/Jamoma/patchers/models/audio/stereo/…                           14 models
package/Jamoma/patchers/models/audio/hipno/{amogwai,brita}/             2 models
package/Jamoma/patchers/models/data/hipnoscope/                         model, view, presets, two scripts, two helper patchers
package/Jamoma/{help,docs/refpages/modular,patchers/components}/
tests/integration/JamomaIntegrationTests/patchers/tests/Modular/…
docs/inventory/audio.md (extended), docs/conformance/{m9-tests.txt,m9-results.md}
```

---

### Task 1: Inventory and baseline

**Files:** Modify `docs/inventory/audio.md`; create `docs/conformance/m9-tests.txt`.

**Interfaces:** Produces the note every later task cites, each rule with file and line, ending in **Rulings**; anything not read is marked "to characterise". New sections:
- *`j.send~`:* arguments, `address` message, relative and absolute forms, `#0`, the `in` to `in:signal` rule, what it does to an input (cache, sum, one block late or not in the old code), what to a data node (mean of the block), the unhandled `j.out~` target, assist texts, outlets (dump only), every attribute and message of the wrapper.
- *`j.xfade~`:* inlets (two signals, a control that is a signal or a float), arguments (channels, default 2, limit 32), attributes with ranges and defaults (`position` 0.5, `shape`, `mode`), the 512-point tables and the index `position * 511`, what the control signal does per sample, `mute` and `bypass`, outlets.
- *Models (16):* per model its files, parameters, messages, returns, presets, bpatchers, scripts, abstractions, what `sfplay~` and `ioscbank~` are given, how `panning~` uses the two view files, how `scope~` finds its model, what each help patcher needs.
- *`hipnoscope`:* parameters and arrays, the interpolation return, the two scripts, the view's Jitter objects, `preset_converter`, how `amogwai~` and `brita~` use it and what `preset_offset` does.

- [ ] **Step 1: Read** the sources in the header and write the sections. List, as questions for the author, any fault found in old code.
- [ ] **Step 2: List** the old tests that concern this milestone (`DSP/j.xfade~/*`, `modular.externalsLoading`, any other naming an object here) in `m9-tests.txt`.
- [ ] **Step 3: Run** them (announce Max): `scripts/run-maxtests.sh --tests ~/Developer/Jamoma/JamomaMax --list docs/conformance/m9-tests.txt --out build/maxtests-m9-baseline`. Expected: FAIL, missing objects. Check first that none sends sound to `dac~`.
- [ ] **Step 4: Commit.** Ask the author about anything in Step 1 before the task that depends on it.

---

### Task 2: Further sources for an audio input, and `AudioSend` (core)

**Files:** Create `core/include/jamoma/audio/send.hpp`, `core/src/audio/send.cpp`, `core/tests/audio_send_test.cpp`; modify `ports.hpp`, `core/src/audio/ports.cpp`, `core/CMakeLists.txt`.

**Interfaces (consumes):** `SharedSignal` (`write`, `latest`, `restart`), `SignalReader` and `Follow`, `Handoff<T>`, `AudioInput`, `Namespace::observe`. **(produces)**:
```cpp
// ports.hpp, class AudioInput: further sources added to what enters, one block late (main thread adds and removes, audio thread reads)
void add_source(std::shared_ptr<SharedSignal> source);
void remove_source(const SharedSignal* source);
// send.hpp
class JAMOMA_API AudioSend {
public:
    explicit AudioSend(jamoma::Namespace& ns, std::size_t channels = 1);
    void set_address(const jamoma::Address& address);   // an absolute address; an input (node `in`, or attribute `signal`) or a data node; empty: nothing
    jamoma::Address address() const;
    void prepare(std::size_t frames, double sample_rate);
    void process(const double* const* in, std::size_t frames) noexcept;   // audio thread: publishes the block, sends the block's mean to data nodes
    bool take_mismatch() noexcept;
};
```
`AudioInput::process` adds `0..64` sources through one `SignalReader` after the cord signal and before mute/bypass gating; with no source nothing changes.

- [ ] **Step 1: Failing tests** (`audio_send_test.cpp`, extend `audio_ports_test.cpp`): a sender's signal appears in the input's feed one block late in both processing orders; two senders add; the cord signal and a sender add; mute and bypass silence the sum; a sender added or removed while processing, from another thread, never repeats or drops a block (thread-sanitizer build); no sender: output identical to before (bit for bit, against a recorded block); a block of another size or rate adds silence and `take_mismatch()` is true once; a data node gets the mean of each block as a command; no address: nothing; 65 senders: the 65th is ignored; NaN in the signal does not reach the mean.
- [ ] **Step 2:** Implement; the sources are held in an immutable list handed over with `Handoff`; `AudioSend` follows the address with the namespace observer as `AudioReceive` does.
- [ ] **Step 3:** Run all unit tests, also under both sanitizers; **commit.**

---

### Task 3: `j.send~`

**Files:** Create `externals/j.send~/{CMakeLists.txt,j.send~.cpp}`, help patcher, reference page, tests `Modular/j.send~/`; modify `externals/CMakeLists.txt`, `package/Jamoma/help/j.in~.maxhelp` (the audio it showed), `conformance/implemented.txt`, `docs/changes.md`, `CHANGELOG.md`.

**Interfaces:** Consumes Task 2. The object has one signal inlet, a dump outlet, the argument and `address` message of `j.send`, `dsp64` through the shared audio-object helper (`externals/common/max_audio_object.hpp`); sends nothing without an address.

- [ ] **Step 1: Max tests** (failing, quiet): into the `j.in~` of another model the signal arrives one block late (`count~` reference, `minmax~`); two senders add; a muted sender or target is silent; an address to a `j.parameter` gets the block mean as a value; a relative address resolves against the model; a target created after the sender is found; a target deleted: silence, no crash; a cord loop through two models is stable; every old `j.in~` and `j.receive~` test still passes.
- [ ] **Step 2:** Implement the external; migrate the help patchers (`j.send~.maxhelp`, `j.in~.maxhelp`) and the reference page; `tools/refpages/check_refpages.py` reports no differences.
- [ ] **Step 3:** Run `--dir j.send~` and `--dir j.in~`; **commit.**

---

### Task 4: `delay~`, the first model of the milestone

**Files:** Create `package/Jamoma/patchers/models/audio/stereo/delay/delay/…` (imported); tests `Modular/delay~/`.

**Interfaces:** Produces the import recipe later model tasks follow: copy the model folder (no `.html`), run `clean_patcher.py` once, no attribute address with a slash after the colon, `check_references.py`, open with `scripts/check-help.sh`.

- [ ] **Step 1: Max tests** (failing): loads without errors; namespace (`delay/left`, `delay/right`, `delay/max_size`, the message `delay`, the audio controls, ports); a click is delayed by the stated samples in each channel; `delay/max_size` limits it; `audio/bypass` passes at once; a preset recalls; the view receives its values.
- [ ] **Step 2:** Import; fix only what Max 9 needs, each fix in `docs/changes.md`.
- [ ] **Step 3:** Run `--dir delay~`; all pass. **Commit.** Tell the author it is ready for listening.

---

### Task 5: `echo~` and `multidelay~`

**Files:** the two model folders (recipe of Task 4); tests per model.

- [ ] **Step 1: Tests** per model: loads; namespace (`feedback/mode`, `feedback/gain`, `delay/left|right`, `delay/max` for `multidelay~`; `clear`); the first echo at the stated delay, the second at the feedback gain; both feedback modes; `clear` silences; the inner `filter~` and `limiter~` models are present; presets.
- [ ] **Step 2:** Import, run, **commit**; one commit per model.

---

### Task 6: `noisegate~`, `hilbert_modulator~`, `tremolo~`

**Files:** the three model folders; tests per model.

- [ ] **Step 1: Tests:** `noisegate~`: loads; a signal above `threshold` passes after `attack`, below it is closed after `release`; `lookahead` delays the signal; the return `status` follows; presets. `hilbert_modulator~`: a sine at the input is shifted by `modulating_frequency`, to the upper or (with `lower_sideband/active`) the lower sideband as the inventory says, measured; presets. `tremolo~`: the output is modulated at `lfo/frequency` with `lfo/depth`, phase as `lfo/phase` says; presets.
- [ ] **Step 2:** Import, run, **commit**; one commit per model.

---

### Task 7: `sine~`, `10harmonics~`, `risset_glissando~`

**Files:** the three model folders; tests per model.

- [ ] **Step 1: Tests:** `sine~`: `oscillator` selects, `note` gives the frequency (measured with `zerox~` or a count of zero crossings); `10harmonics~`: `frequency` gives the fundamental and the ten partials are present; `risset_glissando~`: loads, the `buffer~` is made, `rate` and `oscillators` change the sound (measured), `dspstate~` handling does not start audio by itself; presets. No sound reaches `dac~`.
- [ ] **Step 2:** Import, run, **commit**; one commit per model.

---

### Task 8: `panning~`

**Files:** the model folder (with its two view files `balance~.view.maxpat` and `panning~.view.maxpat`); tests.

- [ ] **Step 1: Tests:** loads; position -1, 0, 1 against the gains of `j.stereo_balance~` (the old `j.panorama~` name is an alias); `shape` and `mode`; presets; which view file the module uses is recorded in the inventory.
- [ ] **Step 2:** Import, run, **commit.**

---

### Task 9: `j.xfade~` (core)

**Files:** Create `core/include/jamoma/audio/crossfade.hpp`, `core/src/audio/crossfade.cpp`, `core/tests/audio_crossfade_test.cpp`; modify `core/CMakeLists.txt`.

**Interfaces (produces):**
```cpp
enum class FadeShape { EqualPower, SquareRoot, Linear };
enum class FadeMode { Lookup, Calculate };
class JAMOMA_API Crossfade {
public:
    explicit Crossfade(std::size_t channels);
    void set_position(double position) noexcept;           // 0..1, clipped; NaN ignored
    void set_shape(FadeShape) noexcept;  void set_mode(FadeMode) noexcept;
    void set_mute(bool, double ms = kSwitchMs) noexcept;  void set_bypass(bool, double ms = kSwitchMs) noexcept;
    void prepare(std::size_t frames, double sample_rate);
    // a: first signal, b: second, control: per-sample position or null to use the set position; out may be a or b
    void process(const double* const* a, const double* const* b, const double* control, double* const* out, std::size_t frames) noexcept;
};
```
Formulas of the old class: equal power `b·sin(p·π/2) + a·cos(p·π/2)`, square root `b·√p + a·√(1-p)`, linear `b·p + a·(1-p)`; lookup mode takes index `int(p·511)` of the old 512-point tables.

- [ ] **Step 1: Failing tests:** each shape and mode at positions 0, 0.25, 0.5, 1 against numbers worked out from the formulas; lookup within the table step of calculate; 1, 2, 4 and 32 channels; a control signal against per-sample worked numbers; position NaN ignored, 5 clipped to 1, -1 to 0; mute and bypass ramps of 10 ms; the result is finite for finite input; cost small enough for four instances inside `pfft~` (a timing test with a generous bound).
- [ ] **Step 2:** Implement (tables built once, fresh code); **commit.**

---

### Task 10: `j.xfade~` and `crossfade~`

**Files:** Create `externals/j.xfade~/…`, help patcher, reference page, the model folder `stereo/imaging/crossfade/…`; tests `Modular/j.xfade~/`, `Modular/crossfade~/`.

**Interfaces:** Consumes Task 9. Two signal inlets, a control inlet (signal or float), one outlet per channel, the argument and attributes of the inventory.

- [ ] **Step 1: Max tests** (failing, quiet): the object at positions 0 and 1 outputs each input; at 0.5 the equal-power mix; the float and the signal control; `shape` and `mode`; four channels; the model `crossfade~`: loads, namespace (`mode`, `shape`, `position`), `position` reaches the object, `line~` smooths a change, presets.
- [ ] **Step 2:** Implement the external through the shared audio-object helper; import `crossfade~`; migrate help and reference page.
- [ ] **Step 3:** Run both folders; **commit.**

---

### Task 11: `spectral_gate~`

**Files:** Create `stereo/spectral/spectral_gate/…` (with `j.spectral_gate~.lib.maxpat`); tests `Modular/spectral_gate~/`.

**Interfaces:** Consumes Task 10 and the model `limiter~`. Produces the model `spectral_gate~`, the one `brita~` (Task 16) holds.

- [ ] **Step 1: Max tests** (failing): `spectral_gate~`: loads (four `j.xfade~` inside `pfft~`); namespace (`threshold`, `response/attack`, `response/decay`, `invert`); a tone above the threshold passes, one below is gated, `invert` swaps them (measured on the spectrum); no added delay beyond `pfft~`'s own; presets. 
- [ ] **Step 2:** Import, run, **commit.**

---

### Task 12: `soundfile~`

**Files:** the model folder; tests `Modular/soundfile~/`.

- [ ] **Step 1:** In the inventory (Task 1) list what the 16 parameters do in the old `sfplay~` patch and what Max 9's `sfplay~` has in their place; ask the author about any feature Max 9 lacks before importing.
- [ ] **Step 2: Tests:** loads; `file/path` loads a file the test makes; `file/play` plays it, `file/loop` loops; `speed` and `file/transpose`-like parameters change the played speed (measured); the returns `file/time/relative` and `file/time/absolute` follow; the message `file/direct`; presets; nothing plays when the patcher opens.
- [ ] **Step 3:** Import, run, **commit.**

---

### Task 13: `scope~`

**Files:** the model folder (with `scope~.view.html` left out); tests.

- [ ] **Step 1: Tests:** loads; `monitored_model` names another model and the scope shows its signal (the buffer receives it through `j.receive~`); `range`, `buffer/pixel`, `buffer/samples` take effect (measured in the buffer); the monitored model deleted: silence, no error; presets.
- [ ] **Step 2:** Import, run, **commit.**

---

### Task 14: `hipnoscope`

**Files:** Create `package/Jamoma/patchers/models/data/hipnoscope/…` (imported: model, view, presets, `j.hipno8circles.js`, `j.hipnopuck.js`, `hipnoscope.one_blob_gen_view.maxpat`, `preset_converter.maxpat`, help); tests `Modular/hipnoscope/`.

**Interfaces:** Consumes `j.parameter_array`, `j.return`, `j.ui`. Produces the model `hipnoscope`: `puck_position` (array), `blob.[8]/center.x|center.y|width.x|width.y`, the return `interpolation`.

- [ ] **Step 1: Max tests** (failing): loads without errors, also its view patcher (Jitter, `jsui`); namespace (the eight blobs' four arrays each, the puck, the return); the puck at a blob centre gives that blob the full weight; the interpolation values are finite for every preset of the file and add up as the old model's did (checked against the old source); recalling presets in sequence while the puck moves gives no error; its 48 presets (named layouts of the blobs) all recall; `preset_converter` loads.
- [ ] **Step 2:** Import; the view must draw in Max 9: if a Jitter object or a `jsui` call is missing, ask the author before replacing it.
- [ ] **Step 3:** Run `--dir hipnoscope`; all pass. **Commit.** **Ask the author to open the view and look at it** (the part no test can judge).

---

### Task 15: `amogwai~`

**Files:** Create `package/Jamoma/patchers/models/audio/hipno/amogwai/…` (imported); tests `Modular/amogwai~/`.

**Interfaces:** Consumes Task 14 and the models `spectral_shift~` and `limiter~`. Produces `amogwai~` with `preset_offset`; it holds `hipnoscope` and `spectral_shift~` (named `dsp`, 102 presets) and sends the interpolation weights as `dsp/preset:mix` (pairs of preset number, offset by `preset_offset` × 8 + 2, and weight; `j.model`'s `preset:mix` exists).

- [ ] **Step 1: Max tests** (failing): loads; namespace (`hipnoscope`, `dsp` with its `limiter`, `preset_offset`); its 12 presets recall (`preset_offset`, the `hipnoscope` preset by name, the puck); moving the puck changes the `dsp` parameters to the weighted mix of the presets `preset_offset` selects (a value worked out from the old rule); a signal passes and is shifted as `spectral_shift~` shifts it; `preset_offset` moves which presets are mixed.
- [ ] **Step 2:** Import; run `--dir amogwai~`; **commit.** Tell the author it is ready for listening and looking at.

---

### Task 16: `brita~`

**Files:** Create `package/Jamoma/patchers/models/audio/hipno/brita/…` (imported); tests `Modular/brita~/`.

**Interfaces:** Consumes Task 14 (`hipnoscope`) and Task 11 (`spectral_gate~`). Produces `brita~` with `preset_offset`; it holds `hipnoscope` and `spectral_gate~` (named `dsp`) and sends the interpolation weights as `dsp/preset:mix`.

- [ ] **Step 1: Max tests** (failing): loads; namespace (`hipnoscope`, `dsp` with its `limiter`, `preset_offset`); its 9 presets recall (`preset_offset`, the `hipnoscope` preset by name, the puck); moving the puck changes the `dsp` parameters to the weighted mix of the presets that `preset_offset` selects (a value worked out from the old rule); a signal passes the gate as `spectral_gate~` does.
- [ ] **Step 2:** Import, run `--dir brita~`; **commit.** Tell the author it is ready for listening and looking at.

---

### Task 17: Help patchers, reference pages, placeholders

**Files:** help patchers and reference pages of `j.send~` and `j.xfade~` (Tasks 3 and 12 made them; here the overview), every model's help patcher, the imported help patchers that still show a comment where one of these models was, `conformance/implemented.txt`, `docs/later.md` (the node-structure externals; `vst~` is there already).

- [ ] **Step 1:** Replace the comments with the real models and objects, building on files the author saved. No help patcher may start sound on opening.
- [ ] **Step 2:** `check_refpages.py` reports no differences; `scripts/check-help.sh` over every help and model patcher: no missing object or load error.
- [ ] **Step 3: Commit.**

---

### Task 18: Verification and results

**Files:** `docs/conformance/m9-results.md`, `docs/changes.md`, `CHANGELOG.md`, `README.md` (milestone row).

- [ ] **Step 1:** Unit tests under AddressSanitizer+UBSan and under ThreadSanitizer (scratch builds with `-DJAMOMA_PACKAGE_DIR`): all pass, no reports.
- [ ] **Step 2:** Tool tests, refpages, Doxygen (no warnings), `check-help.sh`.
- [ ] **Step 3:** The full Max run, one test per launch (announce): all pass.
- [ ] **Step 4:** Ask the author to allow a push of `milestone-9`; the server run passes on macOS and Windows.
- [ ] **Step 5:** Write the results with the author's check list (sound of each model, the `hipnoscope` view and the two hipno models, `j.send~` between two models, `crossfade~`, `soundfile~` with a file of their own); **commit**. Ask before merge, tag and push of `main`.
