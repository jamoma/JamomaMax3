# Audio: characterisation for milestone 6

Read in `~/Developer/Jamoma/JamomaMax` (with its `JamomaCore`), 28 November 2026. Nothing was run. What was not read is marked "to characterise".

## Ports (`source/j.in/j.in.cpp`, `source/j.out/j.out.cpp`, `TT{Input,Output}[Audio].cpp`)

- **Argument and node.** The argument is the instance. The node is `<model>/audio/in.<instance>` (`out.<instance>`); **without an argument the instance is empty**
  (`audio/in`), and a second one gets an instance from the namespace (`in_subscribe`: `appendInstance(EXTRA->instance)`, then reads the returned instance back).
- **Max object.** One signal inlet, one signal outlet, no dump outlet. `Z_NO_INPLACE | Z_PUT_FIRST`.
- **Input attributes:** `mute` (0), `bypass` (0). Process: output = input, or silence when muted or bypassed (`TTInputAudio::process`). Signals sent by `j.send~` are
  added to the input first.
- **Output attributes:** `tags`, `mute` (0), `mix` (100), `gain` (a linear factor; stored 100 until set), `freeze` (data only).
- **Output process** (`TTOutputAudio::process`): muted → silence; else, with a linked input of the same instance: input bypassed → the signal that entered the
  input, otherwise crossfade(input's output, own input) at `mix/100`; then gain, interpolated over one block. Unlinked → gain only.
- **Crossfade** (`DSP/extensions/Crossfade`): equal power, lookup: `i = int(position*511)`, A·T[i] + B·T[511−i] with A the input's output, B the algorithm's;
  T[i] = cos(i/511·π/2) exactly (`TTBase.cpp`, compared).
- **Link:** the output follows the node `<same parent>/in.<instance>` as it comes and goes (`TTOutput::setInputAddress`).

## Receive (`source/j.receive/j.receive.cpp`, `JCOM_RECEIVE_TILDE`)

- Signal outlet on the left, then the address / dump outlet. One signal inlet; its signal is the start of the sum.
- Argument: an address, with `#0` substitution (`jamoma_parse_dieze`). A relative address is resolved against the model (in a view: its `model:address`). When the
  last part is `in` or `out` and no attribute is given, `:signal` is appended.
- Sources: an output → its signal after gain; an input → its output signal; a data node → its value as a constant signal; all matches summed.
- Message `address <symbol>`; attribute `active` (off → silence).

## Model controls (`source/j.model/j.model_signal.cpp`)

As the table of the spec (5.3), which was written from this file. The parameters are made when an input or output appears (`input_created`, `output_created`), from
what the model's patcher holds (`jamoma_patcher_get_input_output`). `audio/gain` is converted dB → linear by the model before it is sent to the outputs. Also
there, and not part of this milestone: `data/bypass`.

## Panel (`source/j.ui/j.ui.cpp`)

- Header controls from the right, 16 px each: panel, active, freeze, bypass, mute, mix, gain (`ui_paint`).
- Gain dial: radius 6.5, filled arc from π/2 of `2π·(1 + (gain − 12)/108)`, colours dark green (0.05, 0.4, 0.05) with ring (0.25, 0.75, 0.25), a centre dot.
  Mix dial: arc `mix/100·2π`, dark blue (0.1, 0.1, 0.5) with ring (0.45, 0.45, 1.0).
- Mute: circle, red (0.6, 0.2, 0.2) when on, letter "m". Bypass: the same kind of button (letter and colours: to characterise in Task 6).
- Dragging up raises: value = anchor − dy·factor, factor 1.0, with shift 0.02; clipped -96..12 and 0..100 (`ui_mousedragdelta`). Buttons toggle through the
  model's `*.*/mute` and `*.*/bypass`. A shift-click "highlight" mode is not part of this milestone.

## Processing objects

Common (`TTClassWrapperMax.cpp`, `TTAudioObjectBase.cpp`): the first argument is the channel count (default 2): that many signal inlets and outlets; a dump outlet
at the right. Attributes `bypass`, `mute`, `sampleRate`; messages `test`, `calculate`, `resetBenchmarking`, `getProcessingBenchmark`; each object's own below.

| Object | Attributes (default, range) | Messages |
|---|---|---|
| `j.dcblock~` | none of its own | `clear` |
| `j.panorama~` | `position` (0, clipped -1..1), `shape` (equalPower; linear, squareRoot), `mode` (lookup; calculate). Always 2 outlets | |
| `j.overdrive~` | `drive` (3, clipped 1..10), `preamp` (0 dB), `mode` (1; 0), `dcBlocker` (1) | `clear` |
| `j.limiter~` | `preamp`, `postamp`, `threshold` (0 dB), `lookahead` (100, clipped 1..511), `release` (1000 ms), `mode` (exponential; linear), `dcBlocker` (1) | `clear` |

- **Panorama** (`TTPanorama.cpp`): s = (position+1)/2; lookup i = int(s·510), equal power cos(i/510·π/2) and cos((510−i)/510·π/2), square root sqrt(1−i/510) and
  sqrt(i/510); calculate cos/sin(s·π/2), sqrt(1−s)/sqrt(s); linear 1−s and s. A stereo input: each side times its gain; one input feeds both.
- **Overdrive inlet** (`j.overdrive~.cpp`, found at the help check): one more signal inlet at the right; while connected, its first sample of each block sets `drive`.
- **Overdrive** (`TTOverdrive.cpp`): DC blocker, preamp; mode 0: |x|>1 → ±1, else sign·(1 − (1−|x|)^drive); mode 1: f = (drive − 0.999)·0.111, z = π·f,
  b = min(1/f, 1), x beyond ±b → ±1, else sin(z·x)/sin(z), times `scale` (sin(z) if the fraction of f is above 0.5, else 1).
- **Limiter** (`TTLimiter.cpp`): see spec 5.5 and 7.1.
- **DC blocker** (`TTDCBlock.cpp`): y = x − x1 + 0.9997·y1, denormals to zero.

## `j.stats` (`source/j.stats/j.stats.cpp`)

As spec 5.6, written from this file. Every number answers with all five outlets (right to left: deviation, mean, maximum, minimum, count). Deviation divides by
count − 1. A new `window_size` or `windowed` clears. The first argument is the largest window (500), the second the window (the largest).

## Models (`Jamoma/patchers/models/audio/stereo/`)

All have a model, module, presets file and help patcher; all but `balance~` a view.

| Model | Folder | Ports | Loads / uses | Parameters of its own |
|---|---|---|---|---|
| `degrade~` | `distortion/degrade` | in, out L R | Max `degrade~` | `bitdepth`, `samplerate_ratio` |
| `saturation~` | `distortion/saturation` | in, out L R | one `j.overdrive~` | `active` (→ `bypass`), `preamp`, `mode` (menu s-shaped, sinus → 0, 1), `depth` 0..99 → `drive` 1..10 |
| `limiter~` | `dynamics/limiter` | in, out L R | one `j.limiter~`; `limiter.parametersAndMessages` (the folder also had `limiter~.panel.widget`, which nothing loads; deleted 29 November 2026) | `clear`, `active`, `dcblocker/active`, `mode`, `release`, `lookahead` 0..256, `threshold`, `postamp`, `preamp` |
| `balance~` | `imaging/balance` | out L R only | `j.panorama~ 2` between inlets and `j.out~` | `mode`, `shape`, `position` (presets use `EqualPower`, `FastMode`) |
| `record~` | `output/record` | in L R only | `sfrecord~ 2`; `record.parametersAndMessages` | `file/type`, `file/path`, `active`, `samptype`, `file/time` |
| `output~` | `output/output` | out L R only | `saturation~`, `limiter~`, `balance~`, `record~` (all `@amenities none`), `j.stats 50 50`, `adstatus`, `dac~ 1 2` | `cpu`, `audio/active`, `dspStatus`, `ch.1`, `ch.2` |
| `input~` | `sources/input` | out L R only | `balance~`, a sub-model `input` with `limiter~`, `sfplay~`, `adc~`, test signals | `source`, `clicktrain/rate`, `file/*`, `testtone/frequency`, `channel.L/R`, others |
| `equalizer~` | `eq/equalizer` | in, out L R | `cascade~`, `j.parameter_array`, `j.map`, `j.octavebandwidth2q`; views normal, small, large | `filter.[0]/*`, `bands`, `filtergraph` |
| `spectral_shift~` | `spectral/spectral_shift` | in, out L R | `pfft~ j.spectral_shift_voice~ 1024 4`, `tapin~/tapout~`, `limiter~` | `feedback/gain`, `feedback/time`, `frequency/shift`, `frequency/scale` |

Views read `audio/out.L/R` (`record~`: `audio/in.L/R`) with `j.receive~`; `spectral_shift~.view` holds `limiter~.view`. `output~` and `input~` define a parameter or
message `audio/active` of their own. Help patchers need the models and views of their own folder (`equalizer~`'s also `input~` and `output~`).

## Old tests

`DSP/j.panorama/` (four) test this milestone's object. `Modular/modular.externalsLoading` and `DSP/dsp.externals.loading` also load many objects that are not built.

## Rulings

1. **Instances:** audio ports follow the old naming (`audio/in` without an argument), not the `data/in.1` of the data objects.
2. **Dump outlet:** `j.in~` and `j.out~` have none, as before; `j.receive~` has the address / dump outlet.
3. **Benchmark messages** (`test`, `calculate`, `resetBenchmarking`, `getProcessingBenchmark`) and the attribute `sampleRate` of the processing objects are not
   built: they served the old framework. To be listed in `docs/changes.md`.
4. **Old tests:** the panorama tests are copied into this repository's tests with renamed assertions in Task 9. No baseline run of them before: the runner sees
   only this repository's test package, and the objects they need do not exist.
5. **`balance~.view` missing:** asked of the author before Task 12.


# Milestone 9: `j.send~`, `j.xfade~`, the remaining models (1 December 2026)

Read from `~/Developer/Jamoma/JamomaMax` (with `JamomaCore`). Where this section and the design `2026-12-01-milestone-9-audio-models-design.md` differ, this
section is the source's word (rulings M9-1 to M9-3).

## `j.send~` (`source/j.send/j.send.cpp` built with `JCOM_SEND_TILDE`, `TTInputAudio.cpp`, `Jamoma/docs/refpages/modular/j.send~.maxref.xml`)

- **Object:** one argument, the address of the target; one signal inlet (`dsp_setup` 1, `Z_NO_INPLACE | Z_PUT_FIRST`: it runs first among the objects of
  the chain); **no signal outlet**, a dump outlet. Attribute `address` (symbol); the message `address` reports the absolute address on the dump outlet.
  The reference page also lists the messages `dump` and `signal` (nothing in the source handles a message `signal`). Assist: "signal: Forwarded to node,
  address of node" / "dumpout". Without an address nothing is sent.
- **Binding:** as `j.send`: absolute address at once; a relative one against the model of the patcher, followed through `model:address` (in a view, deferred);
  it tries up to 100 times to bind, then says "tries to bind too many times" and sends `error` on the dump outlet. If the name of the address is `in` the
  attribute `signal` is bound (`…/in` becomes `…/in:signal`).
- **Perform:** the block is stored in the sender's signal and then, for every object the address matches: an **`InputAudio`** (a `j.in~`) gets the signal
  appended (once) to its cache; a **`Data`** gets the **mean of the block** (a `float32` sum over the vector) as a `Command`. Nothing else: a `j.out~`
  (`OutputAudio`) is not handled, although the reference page says it can be a target.
- **At the input** (`TTInputAudio::process`): the cord signal of that block is copied in, then the cached signals are added (`+=`), the cache is cleared; if the
  input is bypassed or muted the algorithm gets a zero signal. A sender that has run before the input in the same block is added in this block; one that
  runs after it is added in the next. Which comes first follows Max's chain order (the old code has no ordering of its own).
- The old object has **one channel** (as `j.in~`), and the signal of a sender with another block size is not checked.

## `j.xfade~` (`source/j.xfade~/j.xfade~.cpp`, `JamomaCore/DSP/extensions/Crossfade/Crossfade.cpp`)

- **Arguments:** the number of channels N, clipped 1 to 32; **1 without an argument.** Inlets 2N+1: the N channels of A, the N channels of B, then the position
  (a float, or a signal). Outlets N signal and the dump outlet. Assist: "(signal) Input A - channel n", "Input B - channel n", "(float/signal) Crossfade
  Position", "Mix between A and B - channel n".
- **Attributes:** `shape` (an enumerated index: `EqualPower` 0, `Linear` 1, `SquareRoot` 2; default 0), `mode` (`LookupTable` 0, `Calculate` 1; default 0),
  `position` (float; default 0.5; the core clips to 0 to 1). The message `float` sets `position`. **No `mute`, `bypass`, `clear` or `sampleRate`.**
- **Control rate:** when no signal is connected to the position inlet, the position is the float (changes between blocks). **When a signal is connected,
  only the first sample of each block is used**, cast to `float32`, as the position of the whole block. There is no per-sample position and no smoothing.
- **Formulas** (`Crossfade.cpp`): equal power `b·sin(p·π/2) + a·cos(p·π/2)` (calculate) or `b·T[511-i] + a·T[i]` with `i = int(p·511)` and `T` = `kTTLookupEqualPower`
  (lookup); square root `b·√p + a·√(1-p)` or the same with `kTTLookupSquareRoot`; linear `b·p + a·(1-p)` (the mode does not matter). Every channel with
  the same position. A channel whose three inlets are not all connected is left out of the chain (`dsp`, 32-bit); in the 64-bit `dsp64` all N channels run.
- The tables are those of the panorama (milestone 6, `core/src/audio/panorama.cpp`).

## The models

All have a model, a module, a presets file and a help patcher; the `.html` pages are not imported (reference pages are generated). `soundfile~` and
`risset_glissando~` use `sfplay~` and `buffer~` with the parameters below; `spectral_gate~` is a `pfft~` patch. Parameters and returns as in the old model patchers (the
list of attributes is what each `j.parameter` says; defaults not written are those of the object).

#### `amogwai~` (audio/hipno/amogwai)

- Files: amogwai~.model.maxhelp, amogwai~.model.maxpat, amogwai~.model.presets.txt, amogwai~.module.maxpat, amogwai~.view.maxpat
- Ports: none; models inside: spectral_shift~.model dsp, hipnoscope.model hipnoscope; presets: 12
- Parameters:
  - `preset_offset @type integer`

#### `brita~` (audio/hipno/brita)

- Files: brita~.model.maxhelp, brita~.model.maxpat, brita~.model.presets.txt, brita~.module.maxpat, brita~.view.maxpat
- Ports: none; models inside: spectral_gate~.model dsp, hipnoscope.model hipnoscope; presets: 9
- Parameters:
  - `preset_offset @type integer`

#### `delay~` (audio/stereo/delay/delay)

- Files: delay~.model.html, delay~.model.maxhelp, delay~.model.maxpat, delay~.model.presets.txt, delay~.module.maxpat, delay~.view.maxpat
- Ports: j.in~ L, j.in~ R, j.out~ L, j.out~ R; models inside: none; presets: 1
- Parameters:
  - `delay/max_size @type integer @ramp/drive none @repetitions/filter 1 @range 0 1000000 @clipmode low @dataspace time @unit sample @priority 1`
  - `delay/right @type integer @ramp/drive max @repetitions/filter 1 @range 0 1000000 @clipmode both @dataspace time @unit sample`
  - `delay/left @type integer @ramp/drive max @repetitions/filter 1 @range 0 1000000 @clipmode both @dataspace time @unit sample`
- Messages:
  - `delay @type integer @ramp/drive max @repetitions/filter 0 @range 0 1000000 @dataspace time @unit sample`

#### `echo~` (audio/stereo/delay/echo)

- Files: echo~.model.html, echo~.model.maxhelp, echo~.model.maxpat, echo~.model.presets.txt, echo~.module.maxpat, echo~.view.maxpat
- Ports: j.in~ L, j.in~ R, j.out~ L, j.out~ R; models inside: filter~.model filter @amenities none, limiter~.model limiter @amenities none; presets: 1
- Parameters:
  - `feedback/mode @type string`
  - `feedback/gain @type decimal @ramp/drive max @repetitions/filter 1 @range -70. 0. @clipmode both @dataspace gain @unit db`
  - `delay/right @type integer @ramp/drive max @repetitions/filter 1 @range 0 10000 @clipmode both @dataspace time @unit ms`
  - `delay/left @type integer @ramp/drive max @repetitions/filter 1 @range 0 10000 @clipmode both @dataspace time @unit ms`
- Messages:
  - `clear @type none`

#### `multidelay~` (audio/stereo/delay/multidelay)

- Files: multidelay~.model.html, multidelay~.model.maxhelp, multidelay~.model.maxpat, multidelay~.model.presets.txt, multidelay~.module.maxpat, multidelay~.view.maxpat
- Ports: j.in~ L, j.in~ R, j.out~ L, j.out~ R; models inside: limiter~.model limiter @amenities none; presets: 1
- Parameters:
  - `feedback/mode @type string`
  - `feedback/gain @type decimal @ramp/drive max @repetitions/filter 1 @clipmode both @range -70. 0. @dataspace gain @unit db`
  - `delay/right @type array @repetitions/filter 1 @ramp/drive none @range 0 10000 @clipmode low`
  - `delay/left @type array @repetitions/filter 1 @ramp/drive none @range 0 10000 @clipmode low`
  - `delay/max @type integer @priority 1 @dataspace time @unit ms @ramp/drive max @repetitions/filter 1 @range 0 10000 @clipmode low`

#### `noisegate~` (audio/stereo/dynamics/noisegate)

- Files: noisegate~.model.html, noisegate~.model.maxhelp, noisegate~.model.maxpat, noisegate~.model.presets.txt, noisegate~.module.maxpat, noisegate~.view.maxpat
- Ports: j.in~ L, j.in~ R, j.out~ L, j.out~ R; models inside: none; presets: 1
- Parameters:
  - `threshold @type decimal @ramp/drive max @repetitions/filter 1 @range -90 24 @clipmode both @dataspace gain @unit dB`
  - `release @type decimal @ramp/drive max @repetitions/filter 1 @range 0 1000 @clipmode both @dataspace time @unit ms`
  - `attack @type decimal @ramp/drive max @repetitions/filter 1 @range 0 1000 @clipmode low @dataspace time @unit ms`
  - `lookahead @type integer @ramp/drive max @repetitions/filter 1 @range 0 100 @clipmode low`
- Returns:
  - `status @type boolean`

#### `crossfade~` (audio/stereo/imaging/crossfade)

- Files: crossfade~.model.html, crossfade~.model.maxhelp, crossfade~.model.maxpat, crossfade~.model.presets.txt, crossfade~.module.maxpat, crossfade~.view.maxpat
- Ports: j.in~ L1, j.in~ L2, j.in~ R1, j.in~ R2, j.out~ L1, j.out~ R1; models inside: none; presets: 4
- Parameters:
  - `mode @type string`
  - `shape @type string`
  - `position @type decimal @range 1. 2. @ramp/drive max`

#### `panning~` (audio/stereo/imaging/panning)

- Files: balance~.view.maxpat, panning~.model.maxhelp, panning~.model.maxpat, panning~.model.presets.txt, panning~.module.maxpat, panning~.view.maxpat
- Ports: j.out~ L, j.out~ R; models inside: none; presets: 1
- Parameters:
  - `mode @type string`
  - `shape @type string`
  - `position @type decimal @range -1 1. @ramp/drive max @clipmode both`

#### `scope~` (audio/stereo/metering/scope)

- Files: scope~.model.maxhelp, scope~.model.maxpat, scope~.model.presets.txt, scope~.module.maxpat, scope~.view.html, scope~.view.maxpat
- Ports: none; models inside: none; presets: 1
- Parameters:
  - `range @type decimal @range -36 36 @clipmode low @repetitions/filter 1 @ramp/drive max @dataspace gain @unit db`
  - `monitored_model @type string`
  - `buffer/pixel @type integer @range 2 8092 @clipmode both`
  - `buffer/samples @type integer @range 8 256 @clipmode both`

#### `hilbert_modulator~` (audio/stereo/modulation/hilbert_modulator)

- Files: hilbert_modulator~.model.html, hilbert_modulator~.model.maxhelp, hilbert_modulator~.model.maxpat, hilbert_modulator~.model.presets.txt, hilbert_modulator~.module.maxpat, hilbert_modulator~.view.maxpat
- Ports: j.in~ L, j.in~ R, j.out~ L, j.out~ R; models inside: none; presets: 1
- Parameters:
  - `lower_sideband/active @type boolean`
  - `modulating_frequency @type decimal @range -200. 1000. @clipmode none @ramp/function linear @ramp/drive max @dataspace time @unit Hz`

#### `tremolo~` (audio/stereo/modulation/tremolo)

- Files: tremolo~.model.html, tremolo~.model.maxhelp, tremolo~.model.maxpat, tremolo~.model.presets.txt, tremolo~.module.maxpat, tremolo~.view.maxpat
- Ports: j.in~ L, j.in~ R, j.out~ L, j.out~ R; models inside: none; presets: 1
- Parameters:
  - `lfo/depth @type decimal @range 0. 100. @clipmode both @ramp/drive max @repetitions/filter 1`
  - `lfo/frequency @type decimal @range 0. 100. @clipmode low @ramp/drive max @repetitions/filter 1 @dataspace time @unit Hz`
  - `lfo/phase @type decimal @range 0. 1. @clipmode wrap @ramp/drive max`

#### `10harmonics~` (audio/stereo/sources/10harmonics)

- Files: 10harmonics~.model.html, 10harmonics~.model.maxhelp, 10harmonics~.model.maxpat, 10harmonics~.model.presets.txt, 10harmonics~.module.maxpat, 10harmonics~.view.maxpat
- Ports: j.out~ L, j.out~ R; models inside: none; presets: 1
- Parameters:
  - `harmonic.[10]/gain @format single @type decimal @ramp/drive Max @ramp/function linear @dataspace gain @unit dB`
  - `factor.[10] @format array @type decimal @range 1. 100. @clipmode low`
  - `frequency @type decimal @range 20 20000 @clipmode none @ramp/drive Max @ramp/function linear @dataspace time @unit Hz`

#### `risset_glissando~` (audio/stereo/sources/risset_glissando)

- Files: risset_glissando~.model.html, risset_glissando~.model.maxhelp, risset_glissando~.model.maxpat, risset_glissando~.model.presets.txt, risset_glissando~.module.maxpat, risset_glissando~.view.maxpat
- Ports: j.out~ L, j.out~ R; models inside: none; presets: 5
- Parameters:
  - `rolloff @type decimal @range -96 0. @clipmode high @ramp/drive max @ramp/function linear @dataspace gain @unit dB`
  - `oscillators @type integer @range 1 64 @clipmode both @ramp/drive none`
  - `rate @type decimal @range -12 12 @clipmode none @ramp/drive max @ramp/function linear`
  - `spacing @type decimal @range 0 12 @clipmode low @ramp/drive max @ramp/function linear`
  - `range @type array @ramp/drive max @ramp/function linear`

#### `sine~` (audio/stereo/sources/sine)

- Files: sine~.model.html, sine~.model.maxhelp, sine~.model.maxpat, sine~.model.presets.txt, sine~.module.maxpat, sine~.view.maxpat
- Ports: j.out~ L, j.out~ R; models inside: none; presets: 1
- Parameters:
  - `oscillator @type string`
  - `note @type decimal @range 0. 20000. @ramp/drive max @dataspace time @unit midinote`

#### `soundfile~` (audio/stereo/sources/soundfile)

- Files: soundfile~.model.maxhelp, soundfile~.model.maxpat, soundfile~.model.presets.txt, soundfile~.module.maxpat, soundfile~.view.maxpat
- Ports: j.out~ L, j.out~ R; models inside: j.model @tags audio; presets: 1
- Parameters:
  - `speed @type decimal @default 1.`
  - `mode @type string @default basic`
  - `quality @type string @default basic`
  - `timestretch @type boolean @default 0`
  - `formant @type decimal @default 1. @range 0.5 2. @clipmode both`
  - `formantcorrection @type boolean @default 0`
  - `basictuning @type integer @default 440 @range 400 500 @clipmode both`
  - `pitchcorrection @type boolean @default 0`
  - `pitchshift @type decimal @default 1. @range 0.01 10. @clipmode both @dataspace time @unit speed`
  - `slurtime @type decimal @default 2. @range 0. 20. @clipmode both`
  - `originallength @type array @default 1 0 0`
  - `followglobaltempo @type boolean @default 0`
  - `originaltempo @type decimal @default 120.`
  - `file/play @type boolean @repetitions/filter 0`
  - `file/path @type string @priority 2`
  - `file/loop @type boolean`
- Messages:
  - `file/direct @type generic @repetitions/filter 0 for various messages sent directly to the sfplay~ object. Refer to the MSP documentation for further details.`
- Returns:
  - `file/time/relative @type decimal @range 0. 1.`
  - `file/time/absolute @type decimal @dataspace time @unit s`

#### `spectral_gate~` (audio/stereo/spectral/spectral_gate)

- Files: j.spectral_gate~.lib.maxpat, spectral_gate~.model.html, spectral_gate~.model.maxhelp, spectral_gate~.model.maxpat, spectral_gate~.model.presets.txt, spectral_gate~.module.maxpat, spectral_gate~.view.maxpat
- Ports: j.in~ L, j.in~ R, j.out~ L, j.out~ R; models inside: limiter~.model limiter @amenities none; presets: 73
- Parameters:
  - `invert @type boolean`
  - `response/decay @type decimal @range 0. 1. @clipmode both @ramp/drive max @ramp/function linear`
  - `response/attack @type decimal @range 0. 1. @clipmode both @ramp/drive max @ramp/function linear`
  - `threshold @type decimal @range -48. 18. @clipmode none @ramp/drive max @ramp/function linear`

#### `hipnoscope` (data/hipnoscope)

- Files: hipnoscope.model.maxhelp, hipnoscope.model.maxpat, hipnoscope.model.presets.txt, hipnoscope.one_blob_gen_view.maxpat, hipnoscope.view.maxpat, j.hipno8circles.js, j.hipnopuck.js, preset_converter.maxpat
- Ports: none; models inside: none; presets: 48
- Parameters:
  - `blob.[8]/center.x @type decimal @range -1. 1. @clipmode both @format array @ramp/function linear @ramp/drive max`
  - `blob.[8]/width.y @type decimal @range 0.01 1. @clipmode low @format array @ramp/function linear @ramp/drive max`
  - `blob.[8]/center.y @type decimal @range -1. 1. @clipmode both @format array @ramp/function linear @ramp/drive max`
  - `blob.[8]/width.x @type decimal @range 0.01 1. @clipmode low @format array @ramp/function linear @ramp/drive max`
  - `puck_position @type array @range -1. 1. @clipmode both @ramp/function linear @ramp/drive max @repetitions/filter 1`
- Returns:
  - `interpolation @type array`

### What the models hold, and who shows whom

- `crossfade~` has **four inputs and two outputs** (`j.in~ L1 L2 R1 R2`, `j.out~ L1 R1`): two stereo signals cross-faded by `position`, whose range is 1 to 2
  (between input 1 and input 2); `j.xfade~ 2` does the work.
- `panning~` and `balance~` both have the module of their folder; `panning~`'s folder has the view file `balance~.view.maxpat` beside its own, from the
  time the two were one; which one the module loads is to be read at the import (Task 8).
- `scope~` names the model it monitors in `monitored_model` (a string) and reads it with `j.receive~`.
- `amogwai~` and `brita~` hold `hipnoscope hipnoscope` and a spectral model named `dsp` (`spectral_shift~` in `amogwai~`, 102 presets; `spectral_gate~` in
  `brita~`, 73 presets); `j.receive hipnoscope/interpolation` feeds `zl.group`, `listfunnel` and a few `+`/`*` objects (`preset_offset × 8 + 2`, `+ 1`),
  and `j.send dsp/preset:mix` gets pairs of preset number and weight. Their presets (12 and 9) set `preset_offset`, `hipnoscope/preset <name>` and
  `hipnoscope/puck_position`. The views of the inner models (`limiter~.view` too) sit inside theirs. `preset_offset` is also on the view.
- `hipnoscope`: 48 presets named layouts of the blobs; its view uses `jit.matrix`, `jit.pack`/`jit.unpack`, `jit.lcd`, `jit.pix` and `jsui` with
  `j.hipno8circles.js` and `j.hipnopuck.js` (`mgraphics`); `preset_converter.maxpat` converts old presets.

## Old tests

Only `Modular/modular.externalsLoading` and `DSP/dsp.externals.loading` name any of these objects, among many that are not built. No other test of the old package
concerns this milestone.

## Rulings (milestone 9)

- **M9-1:** `j.xfade~` has **one channel without an argument**, not two as the design said (the source wins).
- **M9-2:** the position of `j.xfade~` is **one value for each block**, the first sample of a connected signal; the design's "a position signal per sample" is wrong.
- **M9-3:** `j.xfade~` has no `mute` and `bypass`; the design's ramps are not built. A `mute` of an effect is not needed here (the model has `audio/mute`).
- **M9-4:** `shape` and `mode` take the index and the name (`EqualPower`, `Linear`, `SquareRoot`; `LookupTable`, `Calculate`); the model patchers send
  `equalPower`, `squareRoot`, `linear`, `lookup`, `calculate` as strings to the object that the old patcher addresses (read at the import).
- **M9-5:** `j.send~` to a `j.out~` is not built (the source handles only an input and a data node); a data node gets the block mean.
- **M9-6:** a `j.send~` is **always one block late** at the input, whatever the chain order (design 5.2, the author's rule of milestone 6); the old object was
  0 or 1 block, depending on Max's order.
- **M9-7:** no baseline run of the old tests: the two that mention these objects load many that are not built and say nothing about them.
- **M9-8:** the amounts of presets are 12 (`amogwai~`), 9 (`brita~`), 73 (`spectral_gate~`), 48 (`hipnoscope`); earlier notes of 48 and 36 for the two hipno models were wrong.

Questions for the author: none so far.

- `panning~` (milestone 9): the module of `panning~` loads `panning~.view.maxpat`; the second file in the old folder, `balance~.view.maxpat`, is the view of `balance~` and is not used by `panning~`. The model has one signal inlet and the outlets L and R; presets: `default` (FastMode, position 0, EqualPower).

### `soundfile~` and the `sfplay~` of Max 9 (Task 12, 2 December 2026)

The model has one `sfplay~ 2 403200 1` (two channels, a buffer of 403200 bytes, one outlet for the position) and sets it by messages made from its parameters. Max 9's `sfplay~`
has an attribute for each of the time-stretching and pitch parameters (checked in its reference page), so **no feature is missing**:

| Parameter of the model | What the old patch does | In Max 9's `sfplay~` |
|---|---|---|
| `file/path` (string, priority 2) | `none` closes the file (`fclose`), any other name is opened (`open <name>`, found through Max's search path) | the messages `fclose` and `open`; `fclose` with no file open now posts "no open file" |
| `file/play` (boolean) | 1 plays, 0 stops; set back to 0 by the model when the file ends (and loop is off) | an int in the left inlet; the right outlet gives a bang at the end |
| `file/loop` (boolean) | `loop $1` | the attribute `loop` and the message `loop` |
| `speed` | `speed $1` | the attribute `speed` |
| `timestretch`, `mode`, `quality` | the attributes of the same names | `timestretch`, `mode` (basic, ...), `quality` |
| `formant`, `formantcorrection` | the attributes of the same names | `formant` (0.5 to 2), `formantcorrection` |
| `pitchshift`, `pitchcorrection`, `basictuning`, `slurtime` | the attributes of the same names | `pitchshift`, `pitchcorrection`, `basictuning`, `slurtime` |
| `originallength`, `originaltempo`, `followglobaltempo` | the attributes of the same names (the model converts bars.beats.units to ticks) | `originallength`, `originaltempo`, `followglobaltempo` |
| message `file/direct` (generic) | passes any message to the `sfplay~` | `pause`, `resume`, `seek`, `loopone`, ... |
| returns `file/time/relative`, `file/time/absolute` | a `snapshot~ 65` of the position outlet of the `sfplay~`, with the length from `sfinfo~` | the position outlet (milliseconds) |
