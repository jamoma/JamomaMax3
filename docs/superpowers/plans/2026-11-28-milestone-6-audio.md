# JamomaMax3 Milestone 6 (the first audio milestone) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** `j.in~`, `j.out~`, `j.receive~`, the model controls `audio/mute|bypass|mix|gain`, the objects `j.dcblock~`, `j.panorama~`, `j.overdrive~`, `j.limiter~`, `j.stats`, and nine audio models run natively in Max 9.

**Architecture:** All processing, ramping and sharing of audio is in the Max-free core (namespace `jamoma::audio`, plain blocks of `double`, any channel count). Audio ports are namespace nodes (subclasses of `Data`), so presets, `j.send` and `j.receive` reach their attributes. Sound read by address goes through rings that are handed to the audio thread without locks. The externals are thin; the models are imported patchers.

**Tech Stack:** As before (C++20, CMake presets, Catch2, Min-API, max-test, the Python tools).

**Spec:** `docs/superpowers/specs/2026-11-28-milestone-6-audio-design.md` (approved 28 November 2026), parent `docs/superpowers/specs/2026-11-21-jamomamax3-modular-design.md`. Evidence for the sharing method and for measuring in Max: `spikes/audio/REPORT.md` and `spikes/audio/make_tests.py` on the local branch `spike-audio` (read, never merge or copy files wholesale). Old behaviour only from `~/Developer/Jamoma/JamomaMax`: `source/{j.in,j.out,j.receive,j.model,j.ui,j.stats,j.limiter~,j.panorama~,j.overdrive~,j.dcblock~,classwrapper}`, `JamomaCore/Modular/library/source/TT{Input,Output}*.cpp`, `JamomaCore/DSP/extensions/{EffectsLib,Crossfade}`, `JamomaCore/DSP/library/source/TTDCBlock.cpp`, `JamomaCore/Foundation/library/source/TTBase.cpp` (tables), `Jamoma/patchers/models/audio/stereo/…`, their help patchers, reference pages and `JamomaIntegrationTests/patchers/tests/DSP`.

## Global Constraints

The constraints of the earlier plans hold (clean-room: no C++ is copied; Max 9; macOS arm64 + x86_64 from macOS 12; old names, outlets, OSC addresses and file formats; core without Max headers; all C++ Doxygen-documented with no warnings; BSD-3-Clause SPDX headers; `run_on_main` and `Alive` for threading; every test seen failing first; Max only through the runners, announced before and after). Added here:

- Branch `milestone-6` (exists, holds the spec and the server fix). Merge, tag `milestone-6` and push **only when the author asks**.
- **Tests are quiet:** in every test patcher nothing but silence reaches `dac~`; no test opens the microphone's signal to an output. Max is launched only when it is closed.
- Audio thread: no allocation, no locks, no logging, no namespace calls. Settings arrive through atomics, source lists through `jamoma::audio::Handoff`.
- Every core signal type carries a channel count; nothing assumes 1 or 2. `j.in~` and `j.out~` have one channel.
- Ramps: `kSwitchMs = 10.0` for mute, bypass, mix and gain (also mute and bypass of the four processing objects); `Ramp::kTickMs` (20 ms) while a parameter ramp runs.
- `j.receive~` reads one block late. `j.out~` reads its `j.in~` in the same block.
- No existing behaviour changes except the audio controls added to `j.model` and `j.ui`; the 473 unit tests and all Max tests stay green after every task (quick mode between tasks, one test per launch at the end).
- Max tests follow `tests/integration/README.md`, built with `tools/maxtest/make_test.py`: `Modular/<external or model>/<name>_<behaviour>.maxtest.maxpat`, assertions `Jamoma/Modular/<folder>/<behaviour>/<case>`. Never run a generator over a patcher the author has arranged.
- Imported patchers go through `tools/package/clean_patcher.py` once, at import; `package_references` stays green.
- Every deliberate difference goes in `docs/changes.md`, every new feature in `CHANGELOG.md` (Unreleased), in the same commit.
- Check the old source before writing each object; where it disagrees with the spec the source wins, and a difference that matters is asked about.
- After adding files: `cmake --preset macos`. Build: `cmake --build --preset macos`. Unit tests: `ctest --test-dir build/macos -C Debug -j8`.

## Review Focus

1. **Max compiling the signal chain again while audio runs** (objects added, deleted, `poly~` voices, vector size or sample rate changed): no crash, no stale or endlessly repeated block, receivers back to one block. Tasks 2, 7.
2. **Non-finite and extreme values** (NaN or inf in the signal, `gain` 1e6, `mix` -5, `lookahead` 0 or 10000, `release` 0, `window_size` 0): clamped or ignored, and NaN never stays in a filter or limiter state. Tasks 3, 9, 10, 11.
3. **Two models with the same instance names, and a model inside a model** (`output~` holding `limiter~`): each `j.out~` finds its own `j.in~`, `audio/gain` reaches only its own model's ports. Tasks 3, 5.
4. **A model without one half** (`output~`: no `j.in~`; `record~`: no `j.out~`), and ports created or deleted after the model initialised: the right parameters appear and go, presets that name a missing one load without error. Task 5.
5. **Presets recalled while ramps run, and ramps interrupted by a new value:** no jump, no click, the final value is reached. Tasks 2, 5.

---

## File Structure

```
core/include/jamoma/audio/{ramped,handoff,shared_signal,ports,amenities,receive,dc_blocker,switches,panorama,overdrive,limiter}.hpp   new
core/include/jamoma/running_stats.hpp                                    new
core/src/audio/*.cpp, core/src/running_stats.cpp                         new (add to core/CMakeLists.txt)
core/tests/audio_*_test.cpp, core/tests/running_stats_test.cpp           new
core/{include/jamoma,src}/data.*                                         added attributes for subclasses
core/include/jamoma/ui_header.hpp                                        four more controls
cmake/JamomaExternal.cmake                                               names with ~
externals/common/max_audio_object.hpp                                    shared by the processing objects
externals/{j.in~,j.out~,j.receive~,j.dcblock~,j.panorama~,j.overdrive~,j.limiter~,j.stats}/
externals/{j.model,j.ui}/                                                amenities, controls
package/Jamoma/patchers/models/audio/stereo/…                            nine models
package/Jamoma/{help,docs/refpages,patchers/components}/
tools/maxtest/make_test.py                                               audio measuring helpers
tests/integration/JamomaIntegrationTests/patchers/tests/Modular/…
docs/inventory/audio.md, docs/conformance/{m6-tests.txt,m6-results.md}
```

---

### Task 1: Inventory and baseline

**Files:** Create `docs/inventory/audio.md`, `docs/conformance/m6-tests.txt`.

**Interfaces:** Produces the note every later task cites, each rule with file and line, ending in **Rulings**; anything not read is marked "to characterise". Sections:
- *Ports:* arguments, instance naming without an argument, node addresses, attributes with defaults, outlets, assist texts, what each does on `dsp64` (spec 5.1 checked against the source).
- *Receive:* outlet order, arguments, `#0`, which address forms mean the signal, data values as signals.
- *Model controls and panel:* spec 5.3 checked; positions, sizes, colours and drag factor of the two dials and two buttons in `j.ui`.
- *Processing objects:* every attribute and message of the four, including the wrapper's, with ranges and what out-of-range values do; outlet order.
- *`j.stats`:* spec 5.6 checked.
- *Models:* per model its files, parameters, presets, bpatchers, scripts, abstractions, externals outside the package, how `balance~` is used and what its module's missing view means; what each help patcher needs.

- [ ] **Step 1: Read** the sources in the header and write the note. List, as questions for the author, any further fault found in old code (spec 7.2).
- [ ] **Step 2: List** the old tests that concern this milestone (`DSP/j.panorama/*`, `modular.externalsLoading`, `dsp.externals.loading`, any other naming an object of the milestone) in `m6-tests.txt`.
- [ ] **Step 3: Run** them (announce Max): `scripts/run-maxtests.sh --tests ~/Developer/Jamoma/JamomaMax --list docs/conformance/m6-tests.txt --out build/maxtests-m6-baseline`. Expected: FAIL, missing objects. Check first that none sends sound to `dac~`.
- [ ] **Step 4: Commit.** Ask the author about anything in Step 1 before the task that depends on it.

---

### Task 2: Ramps, hand-off and shared signals (core)

**Files:** Create `core/include/jamoma/audio/{ramped,handoff,shared_signal}.hpp`, `core/src/audio/{ramped,shared_signal}.cpp`, `core/tests/audio_ramped_test.cpp`, `core/tests/audio_shared_signal_test.cpp`; modify `core/CMakeLists.txt`.

**Interfaces (produces), namespace `jamoma::audio`:**
```cpp
inline constexpr double kSwitchMs = 10.0;
class JAMOMA_API Ramped {                         // a value that glides; set() from any thread, the rest audio thread
    explicit Ramped(double value = 0.0);
    void set(double target, double ms = kSwitchMs) noexcept;  // non-finite ignored; ms < kSwitchMs counts as kSwitchMs
    double target() const noexcept;
    void prepare(double sample_rate) noexcept;    // jumps to the target (new chain)
    void fill(double* out, std::size_t frames) noexcept;      // linear from the value reached, round(ms*sr/1000) samples
};
template <class T> class Handoff {                // header only
    void publish(std::shared_ptr<const T> next);  // main thread; frees nothing the audio thread holds
    const T* acquire() noexcept;                  // audio thread; may be null
    void release() noexcept;                      // audio thread, after use
    void collect();                               // main thread: drops what is no longer held
};
inline constexpr std::size_t kRingFrames = 16384; // blocks up to kRingFrames / 2
class JAMOMA_API SharedSignal {                   // the ring of one source
    explicit SharedSignal(std::size_t channels);
    std::size_t channels() const noexcept;
    void restart(std::size_t frames, double sample_rate) noexcept;
    void write(const double* const* in, std::size_t frames) noexcept;
    bool latest(double* const* out, std::size_t channels, std::size_t frames, double sample_rate) const noexcept; // newest block; false and zeros if size or rate differ
};
struct Follow { std::int64_t shift = 0; std::int64_t distance = -1; std::uint64_t written = ~0ull; };
class JAMOMA_API SignalReader {                   // reads one block late, adding into out
    void restart(double sample_rate) noexcept;
    void add(const SharedSignal& source, Follow& follow, double* const* out, std::size_t channels, std::size_t frames) noexcept;
    void advance(std::size_t frames) noexcept;    // once per block, after all add()
    bool take_mismatch() noexcept;                // true once after restart if a source had another size or rate
};
```

- [ ] **Step 1: Failing tests.** `audio_ramped`: at 1000 Hz, 0 → 1 gives 0.1, 0.2 … 1.0 then stays; same with blocks of 3; a new target at 0.5 starts from 0.5; `ms = 100` takes 100 samples; `ms = 0` takes 10; `prepare` jumps; NaN ignored. `audio_shared_signal`, with a sample counter as signal, block 64: reader after the source and before it both give delay 64; the source stalls 100 blocks (silence meanwhile, then 64 again); the reader stalls 100 and 1000 blocks (64 again); a source with block 32 or another rate is silent and `take_mismatch` is true once; two sources add; 1 channel into 2 adds the first only; `latest` equals the block just written; a thread test: one thread publishes 10000 source lists through `Handoff` while another acquires and reads (run under TSan in Task 16).
- [ ] **Step 2:** Run `ctest --test-dir build/macos -C Debug -R audio_`. Expected: build fails, headers missing.
- [ ] **Step 3: Implement.** `Ramped`: target and duration published with a sequence counter so the audio thread reads a matching pair. `Handoff`: one hazard pointer. Reader: realign when `written - (position + shift)` is neither 0 nor `frames`, keeping the last good distance (`frames` if none); a source whose `written` did not move contributes nothing.
- [ ] **Step 4:** Tests pass; whole suite passes.
- [ ] **Step 5: Commit.**

**Known limit to settle here:** a chain muted from the start may end up 2 blocks late (spec 5.2). Add a test for it; if it cannot be made 1 block without guessing the order, document it in `docs/changes.md`.

---

### Task 3: Audio ports (core)

**Files:** Create `core/include/jamoma/audio/ports.hpp`, `core/src/audio/ports.cpp`, `core/tests/audio_ports_test.cpp`; modify `core/include/jamoma/data.hpp`, `core/src/data.cpp`, `core/tests/data_test.cpp`.

**Interfaces:**
- Consumes: Task 2.
- Produces:
```cpp
// Data (protected): an attribute of a subclass, seen by has_attribute / get_attribute / set_attribute / observe
void add_attribute(std::string name, std::function<Value()> get, std::function<bool(const Value&)> set);

struct InputFeed { std::shared_ptr<SharedSignal> raw, dry; std::atomic<bool> bypass{false}; };
class JAMOMA_API AudioInput : public jamoma::Data {      // attributes mute, bypass
    explicit AudioInput(std::size_t channels = 1);
    void set_mute(bool on) noexcept;  void set_bypass(bool on) noexcept;
    std::shared_ptr<InputFeed> feed() const;             // raw: what entered; dry: what it sends
    void prepare(std::size_t frames, double sample_rate);
    void process(const double* const* in, double* const* out, std::size_t frames) noexcept;
};
class JAMOMA_API AudioOutput : public jamoma::Data {     // attributes mute, mix (0..100, default 100), gain (linear, default 1)
    explicit AudioOutput(std::size_t channels = 1);
    void set_mute(bool on) noexcept;
    void set_mix(double percent, double ms = kSwitchMs) noexcept;   // clipped to 0..100
    void set_gain(double linear, double ms = kSwitchMs) noexcept;   // negative -> 0
    void link(std::shared_ptr<const InputFeed> input);   // main thread; null unlinks
    std::shared_ptr<SharedSignal> signal() const;        // after gain
    void prepare(std::size_t frames, double sample_rate);
    void process(const double* const* in, double* const* out, std::size_t frames) noexcept;
    bool take_mismatch() noexcept;
};
class JAMOMA_API OutputLink {                            // keeps an output linked to the input at `input_address`, as it comes and goes
    OutputLink(jamoma::Namespace& ns, AudioOutput& output, const jamoma::Address& input_address);
};
```
Room for `j.send~` (spec 5.4, nothing built): `AudioInput::process` forms the signal that entered in one buffer before it writes `raw`, so that further sources, read with a `SignalReader`, can later be added there.

Per sample: input gate `g = ramp(!mute && !bypass)`, `dry = g*in`. Output: `i = floor(ramp(mix/100)*511)`, `mixed = cos(i/511*pi/2)*dry + cos((511-i)/511*pi/2)*in`; `b = ramp(input bypass)`; `v = (1-b)*mixed + b*raw`; unlinked: `v = in`; `out = v * ramp(gain) * ramp(!mute)`.

- [ ] **Step 1: Failing tests.** An added attribute is listed, set, read, observed, and set through a `Sender` to `/m/audio/*.*:mute`. Constant inputs raw 1, algorithm 0.5, sr 48000, ramps run out first: mix 100 → 0.5; mix 0 → 1.0; mix 50 → `0.708193*1 + 0.706019*0.5`; mix 25 → `0.924759 + 0.380552*0.5`; gain 0.5 halves; bypass → 1.0 whatever the mix; input mute → `dry` 0 and output at mix 0 is 0; output mute → 0. A change reaches its value after exactly 480 samples and is monotonic. Unlinked output: `in*gain`. Link follows: input created later, removed (output becomes unlinked), two models with the instance `L`. Input of another block size: dry silent, mismatch once. NaN into `set_gain` and `set_mix` ignored.
- [ ] **Step 2:** Run `-R audio_ports`. Expected: FAIL.
- [ ] **Step 3: Implement.** `link` hands the feed over with a `Handoff`; no allocation in `process` (buffers made in `prepare`).
- [ ] **Step 4:** All tests pass.
- [ ] **Step 5: Commit.**

---

### Task 4: `j.in~` and `j.out~`

**Files:** Create `externals/{j.in~,j.out~}/`; modify `cmake/JamomaExternal.cmake`, `externals/CMakeLists.txt`, `tools/maxtest/{make_test.py,test_make_test.py}`; tests `Modular/{j.in~,j.out~}/`.

**Interfaces:**
- Consumes: Task 3.
- Produces: `jamoma_add_external` accepts a name with `~` (target `<name>_tilde`, bundle identifier `-tilde`, file name unchanged). `make_test.py`: `TestPatcher.audio(prefix) -> str` (adds `r zzdsp` → `;dsp start|stop`, `dspstate~`, a `count~` reference and a `click~` reset; returns the reference box id) and `TestPatcher.measure(label, signal, reference=None)` (difference, `minmax~`, snapshots to `s <label>_min` / `s <label>_max`), as proven in the spike's generator.
- Externals: argument = instance (as `j.in`); node `<model>/audio/in.N` / `out.N`; attributes `mute`, `bypass` / `mute`, `mix`, `gain`; one signal inlet and outlet; `Z_PUT_FIRST` and no in-place buffers, as the old ones; the mismatch warning posted from a qelem.

- [ ] **Step 1: Failing tool tests** for the two helpers, then implement them (`python3 -B -m unittest discover -s tools/maxtest`).
- [ ] **Step 2: Max tests** (built, seen failing): pass-through with delay 0 and samples unchanged; `j.in~ L` → `*~ 0.5` → `j.out~ L` at mix 100, 50, 0; bypass; mute in and out; gain; addresses `audio/in.L:mute` through `j.send` and read by `j.receive`; no delay with `tapin~/tapout~ 0` and with `pfft~` between them (assert the delay equals the processing's own); object deleted and re-made while audio runs; two models.
- [ ] **Step 3: Implement** the externals (C API `dsp64`, or Min `vector_operator` if its multichannel limits in the spike report do not get in the way).
- [ ] **Step 4:** `scripts/run-maxtests.sh --dir j.in~ --dir j.out~ --dir j.in_out --out build/m6-ports`. Expected: all PASS.
- [ ] **Step 5: Commit.**

---

### Task 5: The model's audio controls

**Files:** Create `core/include/jamoma/audio/amenities.hpp`, `core/src/audio/amenities.cpp`, `core/tests/audio_amenities_test.cpp`; modify `externals/j.model/j.model.cpp`, `docs/inventory/audio.md`; tests `Modular/j.model/`.

**Interfaces:**
- Consumes: Task 3, `jamoma::Clock`, the `gain` dataspace.
- Produces:
```cpp
class JAMOMA_API AudioAmenities {   // makes audio/* below `model` while ports of the right kind exist, and forwards their values
    AudioAmenities(jamoma::Namespace& ns, const jamoma::Address& model, jamoma::Clock* clock);
    ~AudioAmenities();
};
```
Parameters, types, ranges, defaults and targets as the table in spec 5.3; each tagged `generic`, `ramp/drive max`, `ramp/function linear`. Forwarding sets the port directly: gain converted dB → linear (-96 gives 0); while the parameter `ramp_running()`, glide `Ramp::kTickMs`, otherwise `kSwitchMs`.

- [ ] **Step 1: Failing tests** with a hand-driven clock: only an input → `audio/mute` only; only an output → mute and gain; both → all four; removed with the last port; a submodel's ports do not count and are not reached; a port added later takes the current values; `audio/gain -6` → port gain 0.501187; `audio/gain 100 midigain` → 1; ramp `-12 ramp 100` gives port targets with 20 ms glide and the final one reaching -12; a preset stores and recalls the four; a preset naming a missing one loads without error.
- [ ] **Step 2:** Expected: FAIL.
- [ ] **Step 3: Implement**; `j.model` creates it when `amenities` contains `audio` or `all` and follows changes of that attribute.
- [ ] **Step 4: Max test** `j_model_audio_controls`: from address to measured samples, a ramp without a step larger than one 20 ms segment, a preset recall, `@amenities none`. Run `--dir j.model`; all pass.
- [ ] **Step 5: Commit** with `docs/changes.md` and `CHANGELOG.md`.

---

### Task 6: The controls on `j.ui`

**Files:** Modify `core/include/jamoma/ui_header.hpp`, its test, `externals/j.ui/j.ui.cpp`; tests `Modular/j.ui/`.

**Interfaces:** Replaces `header_part(x, y, width, has_active, has_panel)` by `header_part(x, y, width, const HeaderControls&)` with `struct HeaderControls { bool gain, mix, mute, bypass, active, panel; };` and `HeaderPart` values `Gain, Mix, Mute, Bypass` added; `double control_x(double width, const HeaderControls&, HeaderPart)`. Order from the right as in the old header. New message answers in `dump`: `gain <dB>`, `mix <percent>`, `mute <0|1>`, `bypass <0|1>` when present; messages `gain|mix|mute|bypass <value>` act like a click or drag.

- [ ] **Step 1: Failing tests:** hit positions with all combinations; existing header tests updated to the new signature without changing their expectations.
- [ ] **Step 2:** Implement drawing (dial: filled arc, -96..12 dB and 0..100; buttons "m" and bypass), dragging with the old factor, following the parameters.
- [ ] **Step 3: Max test** `j_ui_audio_controls` through the messages; run `--dir j.ui`.
- [ ] **Step 4: Commit.** Looks and dragging go on the author's check list.

---

### Task 7: `j.receive~`

**Files:** Create `core/include/jamoma/audio/receive.hpp`, `core/src/audio/receive.cpp`, `core/tests/audio_receive_test.cpp`, `externals/j.receive~/`; tests `Modular/j.receive~/`.

**Interfaces:**
- Consumes: Tasks 2, 3.
- Produces:
```cpp
class JAMOMA_API AudioReceive {
    explicit AudioReceive(jamoma::Namespace& ns);
    void set_address(const jamoma::Address& address);  // main thread; wildcards; follows nodes
    void set_active(bool on) noexcept;
    void prepare(std::size_t frames, double sample_rate);
    void process(const double* in, double* out, std::size_t frames) noexcept;  // out = in + every matching source, one block late
    bool take_mismatch() noexcept;
};
```
Sources: an `AudioOutput` → `signal()`; an `AudioInput` → `feed()->dry`; any other `Data` → its value as a constant. At most 64 sources (more are ignored, with a warning).

- [ ] **Step 1: Failing core tests:** each kind of source, wildcard sum, appear and disappear, address change while processing on another thread, inactive → input only, mismatch.
- [ ] **Step 2: Implement** core, then the external (outlets and arguments from the inventory; relative addresses against the model, following it as `j.receive` does).
- [ ] **Step 3: Max tests** (method of the spike): one block with source first and receiver first; two sources; muted source and muted receiver (`poly~`) back to one block; 200 create/delete rounds with audio running; `vs 32` silent with the console warning.
- [ ] **Step 4:** Run `--dir j.receive~`; all pass. **Commit.**

---

### Task 8: `degrade~`, the first model

**Files:** Create `package/Jamoma/patchers/models/audio/stereo/distortion/degrade/…` (imported); tests `Modular/degrade~/`.

**Interfaces:** Consumes Tasks 4–7. Produces the import recipe later model tasks follow: copy the model folder (no `.html`), run `clean_patcher.py` once, `check_references.py`, open with `scripts/check-help.sh`.

- [ ] **Step 1: Max tests** (failing): loads without errors; namespace (parameters, the audio controls, ports); with `bitdepth` 24 and ratio 1 a signal passes with delay 0; `bitdepth 2` changes the samples; `audio/bypass` restores them; a preset from its file recalls; the view's meters receive a level.
- [ ] **Step 2:** Import; fix only what Max 9 needs, each fix in `docs/changes.md`.
- [ ] **Step 3:** Run `--dir degrade~`; all pass. **Commit.** Tell the author it is ready for listening.

---

### Task 9: DC blocker, switches, `j.dcblock~`, `j.panorama~`, `j.overdrive~`

**Files:** Create `core/include/jamoma/audio/{dc_blocker,switches,panorama,overdrive}.hpp` with sources and `core/tests/audio_{dc_blocker,switches,panorama,overdrive}_test.cpp`; `externals/common/max_audio_object.hpp`; `externals/{j.dcblock~,j.panorama~,j.overdrive~}/`; tests under `Modular/`.

**Interfaces (produces):**
```cpp
class DcBlocker { explicit DcBlocker(std::size_t channels); void clear() noexcept; double tick(std::size_t channel, double x) noexcept; };
class Switches  { void set_mute(bool) noexcept; void set_bypass(bool) noexcept; void prepare(std::size_t frames, double sample_rate);
                  void apply(const double* const* dry, double* const* wet_in_out, std::size_t channels, std::size_t frames) noexcept; }; // 10 ms
enum class PanShape { EqualPower, SquareRoot, Linear };  enum class PanMode { Lookup, Calculate };
struct PanGains { double left, right; };
PanGains pan_gains(double position, PanShape shape, PanMode mode) noexcept;            // position clipped to -1..1
class Overdrive { explicit Overdrive(std::size_t channels); void set_drive(double); void set_preamp_db(double); void set_mode(int);
                  void set_dc_blocker(bool); void clear() noexcept; void process(const double* const* in, double* const* out, std::size_t frames) noexcept; };
```
`max_audio_object.hpp`: channel-count argument (default 2), `mute`, `bypass`, `clear`, dump outlet, `dsp64`, as the old wrapper showed them.

Pan, with `s = (position+1)/2`, lookup `i = floor(s*510)`: equal power `cos(i/510*pi/2)`, `cos((510-i)/510*pi/2)`; square root `sqrt(1-i/510)`, `sqrt(i/510)`; calculate `cos/sin(s*pi/2)`, `sqrt(1-s)/sqrt(s)`; linear `1-s`, `s`. Stereo input: channel 1 gets the left gain, channel 2 the right; one input feeds both. Overdrive: as `TTOverdrive.cpp` (modes 0 and 1, `drive` clipped 1..10).

- [ ] **Step 1: Failing tests.** DC: a step of 1 gives 1, 0.9997, …; per channel; `clear`; NaN in does not stay. Switches: 10 ms fade both ways. Pan: position 0 → 0.707107/0.707107; position -0.5 equal power → 0.924468/0.381260, square root → 0.866591/0.499019, linear → 0.75/0.25; ends 1/0 and 0/1. Overdrive: mode 0 drive 3, 0.5 → 0.875, -0.5 → -0.875, 2 → 1; mode 1 drive 3, 0.5 → 0.532055, 1 → 1; preamp 6 dB doubles before shaping; `set_dc_blocker(false)` for these.
- [ ] **Step 2: Implement** core; tests pass.
- [ ] **Step 3: Max tests** with 1, 2 and 4 channels where the object allows; convert the old panorama tests' assertions into the conformance list. Implement externals. Run the three folders and `m6-tests.txt`; panorama tests PASS.
- [ ] **Step 4: Commit.**

---

### Task 10: The limiter

**Files:** Create `core/include/jamoma/audio/limiter.hpp`, source, `core/tests/audio_limiter_test.cpp`, `externals/j.limiter~/`; tests `Modular/j.limiter~/`.

**Interfaces (produces):**
```cpp
class Limiter { explicit Limiter(std::size_t channels);
    void set_threshold_db(double); void set_preamp_db(double); void set_postamp_db(double);
    void set_lookahead(std::size_t samples);   // clipped 1..511
    void set_release_ms(double); void set_linear(bool); void set_dc_blocker(bool);
    void prepare(double sample_rate); void clear() noexcept; std::size_t latency() const noexcept;   // == lookahead
    void process(const double* const* in, double* const* out, std::size_t frames) noexcept; };
```
Order per sample: DC blocker, preamp; peak over channels; delay line holds the sample times postamp; gain recovers by `1000/(release*sr)` times 0.5 (linear) or 0.707 (exponential, multiplied by the last gain above 0.01), capped at the threshold; a peak lowers the gains of the waiting samples back along `target + (threshold-target)*a` (linear) or `a*a`, `a` stepping by `1/lookahead`; output = delayed sample times its gain. Verify that with the delay in place no output exceeds threshold times postamp, including bursts closer together than the look-ahead; clamp the last gain if the curve alone cannot guarantee it, and record that.

- [ ] **Step 1: Failing tests** (DC blocker off, 48 kHz): below threshold the output is the input delayed by exactly `lookahead` samples; lookahead 1, 100, 511, changed while running without non-finite output; random noise at +12 dB never exceeds the ceiling (threshold 0, -6 → 0.501187; with postamp +6 the ceiling scales); gain falls before the peak (the samples ahead of an impulse are reduced); release 10 and 1000 ms recover monotonically; channels share one gain; `release` 0 and NaN input harmless.
- [ ] **Step 2: Implement**; tests pass.
- [ ] **Step 3: Max tests** (delay, ceiling, bypass undelayed, attributes `preamp`, `postamp`, `threshold`, `lookahead`, `release`, `mode`, `dcBlocker`); implement external; run; **commit** with the difference noted.

---

### Task 11: `j.stats`

**Files:** Create `core/include/jamoma/running_stats.hpp`, source, test, `externals/j.stats/`; tests `Modular/j.stats/`.

**Interfaces (produces):** `class RunningStats { RunningStats(std::size_t max_window, std::size_t window); void add(double) noexcept; void clear() noexcept; void set_window(long) noexcept; void set_windowed(bool) noexcept; std::size_t count() const; double minimum() const, maximum() const, mean() const, deviation() const; };`

- [ ] **Step 1: Failing tests:** window 3 over 1,2,3,4 → 3, 2, 4, 3, 1; unwindowed → 4, 1, 4, 2.5, 1.290994; one value: deviation 0; none: all 0; window 0 or above the maximum → maximum; the minimum leaving the window is recomputed; NaN ignored.
- [ ] **Step 2:** Implement; external with arguments, `windowed`, messages and outlet order of spec 5.6. Max test; **commit.**

---

### Task 12: `balance~`, `saturation~`, `limiter~`

**Files:** the three model folders (import recipe of Task 8); tests per model.

- [ ] **Step 1: Tests** per model: loads; namespace; `balance~` position -1/0/1 against Task 9's numbers (as used by its parent, per the inventory); `saturation~` `active 0` passes, `active 1` changes samples, no click on the switch; `limiter~` ceiling and `dcblocker/active`; presets.
- [ ] **Step 2:** Import, run, **commit**; one commit per model.

---

### Task 13: `record~`, `output~`, `input~`

**Files:** the three model folders; tests per model. **Quiet:** `output~` is tested with silence into it, its signal measured before `dac~`; `input~` without `adc~` selected and never connected to a `dac~`; `record~` writes into a temporary folder that the test removes.

- [ ] **Step 1: Tests:** nested models answer (`output~/limiter/…`), `cpu` of `output~` reports a number from 0 to 100; `input~` sources `testtone`, `pink`, `clicktrain`, file playback from a generated short file; `record~` writes a file with the sent samples.
- [ ] **Step 2:** Import, run, **commit** per model. Add microphone, speakers and recording to the author's check list.

---

### Task 14: `equalizer~`, `spectral_shift~`

**Files:** the two model folders, `package/Jamoma/patchers/components/…` for `j.octavebandwidth2q`; tests per model.

- [ ] **Step 1: Tests:** `equalizer~` with all bands flat passes unchanged, a boost at one band raises a sine there, the three views load, the arrays have the band count; `spectral_shift~` at no shift passes (after the delay of `pfft~`), `frequency/shift` moves a sine's frequency (counted by zero crossings), feedback off; no delay added by the ports.
- [ ] **Step 2:** Import, run, **commit** per model.

---

### Task 15: Help patchers, reference pages, placeholders

**Files:** `package/Jamoma/help/{j.in~,j.out~,j.receive~,j.dcblock~,j.panorama~,j.overdrive~,j.limiter~,j.stats}.maxhelp`, reference pages, the help patchers with audio placeholders (`j.cue`, `j.initialized`, `j.model`, `j.namespace`, `j.ui`, `j.message`, `mapper.model.maxhelp`), model help patchers, `conformance/implemented.txt`.

- [ ] **Step 1:** Import and migrate (`tools/refpages`), restore the real objects where comments stood (as the `mouse` import did; build on the files the author saved). No help patcher may start sound on opening.
- [ ] **Step 2:** `check_refpages.py` reports no differences; `scripts/check-help.sh` over every help and model patcher: no missing object or load error.
- [ ] **Step 3: Commit.**

---

### Task 16: Verification and results

**Files:** `docs/conformance/m6-results.md`, `docs/changes.md`, `CHANGELOG.md`.

- [ ] **Step 1:** Unit tests under AddressSanitizer+UBSan and under ThreadSanitizer (scratch builds with `-DJAMOMA_PACKAGE_DIR`): all pass, no reports.
- [ ] **Step 2:** Tool tests, refpages, Doxygen (no warnings), `check-help.sh`.
- [ ] **Step 3:** The full Max run, one test per launch (announce): all pass.
- [ ] **Step 4:** Ask the author to allow a push of `milestone-6`; the server run passes on macOS and Windows.
- [ ] **Step 5:** Write the results with the author's check list (sound of each model, microphone, speakers, recording, `j.ui` controls); **commit**. Ask before merge, tag and push of `main`.
