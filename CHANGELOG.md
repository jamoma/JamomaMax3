# Changelog

New features and notable changes for each release of JamomaMax3. Everything that deliberately differs from the old JamomaMax objects is described in `docs/changes.md`.

## Unreleased

## 3.0.0-alpha.2

Video is back: 23 video models of the old Jamoma, processing on the GPU and passing textures, and the new `texture2matrix%`. The control and data
models, the views and `j.textslider` are tidied and improved as well. What differs from the old JamomaMax objects is described in
[`docs/changes.md`](https://github.com/jamoma/JamomaMax3/blob/v3.0.0-alpha.2/docs/changes.md).

### Before you update from alpha 1

Changes that can break a patch, a preset or a cue script made with alpha 1:

- **`data/active`** is now only on the models that act on it: `hi`, `mapper`, `osc_receive` and `qmetro`. Audio models no longer have it.
- **Video ports:** a `j.in` or `j.out` marked `@tags video` is the node `video/in.N` or `video/out.N` of its model, no longer `data/in.N` or `data/out.N`.
- **`midiin`:** `Init` is now `refresh`.
- **`j.textslider`:** a click no longer moves the value, only a drag does, and the attribute `clickjump` is gone.

### Video

- **Sources:** `grab%` (cameras), `movie%` (with a preset for each of the videos that come with Max), `noise%` and `input%` (a camera, a movie or noise).
- **Effects:** `alphablend%`, `blur%`, `brcosa%`, `chromakey%`, `emboss%`, `fluoride%`, `keyscreen%`, `mblur%`, `op%`, `orsize%`, `posterize%`,
  `rgb2gray%`, `television%` (with presets from good reception to a bad antenna), `wake%`, `xfade%` and `yfade%`. Those that mix pictures give the
  size of their largest input.
- **Output:** `window%`, with a `screen` parameter (`left`, `right` or a number) and presets for the common frame sizes up to 4K, `fullscreen`,
  `overlay` and `windowed`; `preview%`, which shows the video of another model; and `record%`, with a view like that of `record~`, presets for
  sharing, editing and mastering, and the parameters `file/time` and `file/recording`.
- **Textures:** the models take a matrix or a texture and output a texture. `texture2matrix%` turns a texture back into a Jitter matrix. A patch
  without `window%` or a video source needs a `jit.world`.
- **Mute, freeze and bypass:** a model with video ports has `video/mute` and `video/freeze`, and with an input also `video/bypass`. `j.ui` shows
  buttons for them and takes the message `freeze`.
- **Components:** `j.video_controls` gives a video model of your own its mute, freeze and bypass, and `j.video_size` gives the largest size of up to
  three pictures.

### Control and data

- **`midiin`** behaves like the `midiin` object: it receives from port `a` until told otherwise, and `device` takes a device name, a port letter or
  `none`. The menu of the view shows the input in use. `midiin.module` names its model after its argument, so several can be used side by side.
- **`hi`:** the device menu shows the chosen device, also when it is not connected. No device is polled until one is chosen.
- **`osc_receive.module`** is new.
- **`j.send`** can recall a preset of a model by its address (`<model>/preset/recall`), as the old `j.send` did.
- **`j.namespace_menu`** has an attribute `@filter` (`none`, `video` or `audio`) to list only the ports of that kind.

### Views and interface

- **`j.ui`** gives the bpatcher or window that hosts its view or module its own size again, as in Jamoma 0.6, and lists models in alphabetical order.
- **`j.textslider`:** click it, type a value and press Return; with `fromzero` on, the bar runs from zero to the value.
- **`mapper`:** hints in both views; in the large view, a pad that follows the colour theme of Max and a tidier function row.
- **Stereo audio views:** the dials and menus of `balance~`, `crossfade~` and `panning~` fit inside their views, and `risset_glissando~` has a range
  slider and sliders for spacing, rate and rolloff. Several parameters have new or corrected ranges.
- **Labels and hints** are clearer in the views of `cue_script`, `midiin`, `mouse`, `osc_receive` and `qmetro`.

### Fixed

- **Create New Preset** in the menu of `j.ui` ended Max on Windows.
- `risset_glissando~` blipped when an oscillator wrapped from one end of its range to the other.
- `j.in` and `j.out` stayed registered under the name a model had before it took the name given to it as an argument.
- `hi.module` did not pass its name to `hi.model`.
- The large `mapper` view showed only the first parameter of a function chosen from outside the view.

## 3.0.0-alpha.1

The first alpha of Jamoma 3 for Max 9, for people who know the old Jamoma: a proof of concept that the framework is up and running on macOS
and Windows. What it holds, what is not there yet and what feedback is wanted: [`docs/for-jamoma-developers.md`](https://github.com/jamoma/JamomaMax3/blob/v3.0.0-alpha.1/docs/for-jamoma-developers.md).
Everything that deliberately differs from the old JamomaMax objects is in [`docs/changes.md`](https://github.com/jamoma/JamomaMax3/blob/v3.0.0-alpha.1/docs/changes.md).

_This section was reorganised and shortened after the release. The text as released is in the tag `v3.0.0-alpha.1`._

### Platforms and editors

- The package runs in Max 9 on macOS (universal, signed and notarised) and Windows (x64). The console shows at start which version and commit it
  was built from.
- TextMate and Sublime Text bundles for cue scripts and preset files are in `misc/editors`.

### Models, parameters and cues

- Models take the name given by their argument, as before, and can have aliases.
- All dataspaces of the old library, easing functions for ramps with their settings as attributes, and `j.map` with the 38 mapping functions.
- `j.cue` stores and recalls the state of several models. The `cue_script` model runs hand-written cues again, with waits, ramps and units.
- `j.namespace`, with filters, and the new `j.namespace_menu` browse what is below an address.
- `j.stats`.
- The `osc_receive` model receives OSC over UDP.

### Views and interface

- `j.ui` with menus for models and presets, reference pages, a second panel, gain, mix, mute and bypass controls, and a mark on unsaved and
  altered presets.
- A new inspector (`j.inspector`), and the current state of a model as text to copy into a cue script.
- `j.textslider`, a slider with a text and its value.
- `j.ui` and `j.textslider` follow the colour theme of Max; colours you set are used as they are.
- The `mapper` views pick their input and output from a menu and take minimum and maximum from its range.

### Audio

- Audio in models (`j.in~`, `j.out~`), with click-free mute, bypass, wet/dry mix and gain.
- `j.send~`, `j.receive~` and `j.xfade~` send, receive and crossfade audio.
- The audio models of the old package except `vst~`, with help patchers, and `j.dcblock~`, `j.stereo_balance~`, `j.overdrive~` and `j.limiter~`.

### Coming from the old Jamoma

- `j.panorama~` is now `j.stereo_balance~`; the old name works as an alias.
- The values of `shape` and `mode` of `balance~`, `panning~` and `j.xfade~`, and the shapes of `crossfade~`, start with a small letter
  (`equalPower`). Presets, patches and cue scripts that write them with a capital must be changed.
- An attribute is written `name:attribute`. The old `x:/ramp/function` still works, is deprecated and is reported once in the console.
- `j.ui` still snaps its size to the grid of the interface; `@snap 0` allows any size.
- `j.maxhelpui` is gone.
