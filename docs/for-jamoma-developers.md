# Jamoma 3 for those who know the old Jamoma

Jamoma 3 (this repository, JamomaMax3) is a clean-room rewrite of Jamoma for Max 9. It keeps what patchers see: object names, inlets and
outlets, OSC addresses, attributes, preset and cue files, and the models. Everything underneath is new: the old JamomaCore (Foundation, DSP,
Modular, Graph, AudioGraph, Score) is replaced by one small C++20 library without Max headers (`core/`), and the externals are thin
[Min](https://github.com/Cycling74/min-api) wrappers around it. It runs natively on Apple silicon, Intel Macs and Windows (x64).

The first alphas are a **proof of concept**: the aim is to show that it is up and running, and to hear from you where it is not.

## What to open first

- `j.model`, `j.parameter` and `j.ui`: their help patchers show a model, its namespace and its panel.
- The `qmetro` model (`qmetro.model.maxhelp`): the old test model, fully working.
- An audio model, for example `sine~`, `filter~` or `equalizer~` (`patchers/models/audio/stereo/`), and `output~` to hear it.
- `mapper`, `midiin`, `hi`, `mouse`, `osc_receive` and `hipnoscope` (`patchers/models/data/`).
- The `cue_script` model: hand-written cues with waits, ramps and units.
- `j.namespace_menu`, which replaces the old namespace browser window.

## What is there

The modular framework (`j.model`, `j.parameter`, `j.message`, `j.return` and their arrays, `j.send`, `j.receive`, `j.remote`, `j.view`, `j.in`,
`j.out`, `j.init`, `j.initialized`, `j.savebang`, `j.unit`, `j.map`, `j.namespace`, `j.node`, `j.cue`, `j.oscroute`, `j.oscinstance`, `j.route`,
`j.pass`, `j.stats`, `j.textslider`), the panel (`j.ui` with its menus, the inspector, presets and the current state as text), audio in models
(`j.in~`, `j.out~`, `j.send~`, `j.receive~`, `j.xfade~`), a few audio objects (`j.dcblock~`, `j.limiter~`, `j.overdrive~`, `j.stereo_balance~`,
the old `j.panorama~`), and the audio and data models of the old package except `vst~`. New: `j.cue_script`, `j.inspector`, `j.namespace_menu`.

## What is not there yet

73 of the old package's 110 externals are not ported. In four groups, by what they depended on in the old JamomaCore:

- **Built on Modular's application layer:** `j.modular` (local and distant applications, protocols), `j.score` (i-score, through the Score
  library) and the control-rate `j.ramp`.
- **Wrappers of DSP classes:** `j.allpass~`, `j.array~`, `j.average~`, `j.balance~`, `j.clip~`, `j.degrade~`, `j.delay~`, `j.filter~`,
  `j.function~`, `j.hmlshelf~`, `j.mutesolo~`, `j.onepole~`, `j.op~`, `j.ramp~`, `j.unit~`, `j.waveshaper~`, `j.zerox~`, `j~`, and `j.vimic~`.
  `j.balance~` is to return as `j.level_balance~`.
- **Audio Graph (the `=` objects):** all 41 of them (`j.in=`, `j.out=`, `j.gain=`, `j.filter=` and so on). Max's MC channels now do much of what
  Audio Graph was made for; whether to port them is open.
- **Small Max objects that hardly used the core:** `j.cubicinterpolate`, `j.delta`, `j.envexp`, `j.folder`, `j.gang`, `j.push`, `j.unfocus`,
  `j.dbap`, `j.dbap_bformat`.

Also not yet: the `vst~` and `cue_manager` models, tutorials and an overview patcher (a later milestone will rethink them), and a search in the
namespace menu. Ideas noted for later are in [`later.md`](later.md).

## What behaves differently

Every deliberate difference is listed in [`changes.md`](changes.md), milestone by milestone. A few that old patches meet first:

- `j.panorama~` is now `j.stereo_balance~`; the old name still works as an alias.
- An attribute is written `name:attribute`; the old `x:/ramp/function` still works but is reported once in the console.
- `j.cue` reads and writes `CUE <name>`; files with the old `- cue <name>` are not read.
- The values of `shape` and `mode` of `balance~` and `panning~` and the shapes of `crossfade~` start with a small letter (`equalPower`).

## What feedback is wanted

Anything that does not load, behaves differently from the old Jamoma without being listed in `changes.md`, or crashes Max. Old patches that
fail are especially useful. Please open an [issue](https://github.com/jamoma/JamomaMax3/issues/new?template=bug_report.md) with the Max
version, the operating system, the version line from the Max console, what you did and what happened, and the console output; a small patch
that shows the problem helps most.
