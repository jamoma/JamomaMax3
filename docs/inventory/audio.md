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
