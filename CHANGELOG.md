# Changelog

New features and notable changes for each release of JamomaMax3. Everything that deliberately differs from the old JamomaMax objects is described in `docs/changes.md`.

## Unreleased

- `record%` has presets for sharing, editing and mastering, and for the sizes HD and full HD.
- The view of `record%` follows that of `record~`: a button that turns red while recording and shows the length of the movie so far, and menus for codec and quality.
- The codec menu of `record%` lists only common codecs that the computer offers: `jpeg`, `h264`, `prores422`, `prores4444`, `png` and `qtrle` (the last two not with the AVFoundation engine on macOS). Any other codec can still be set on the `codec` parameter, and the menu then shows it too.
- `record%` returns `file/time` (the length of the movie in seconds, as `record~` does) and `file/recording`.
- `television%` has presets for good reception, a weak signal, no signal, ghosting and a bad antenna.
- Both views of `mapper` have hints on their controls, and two small misalignments are fixed.
- New `osc_receive.module`, with a `default` preset.
- `midiin.module` names its model after its argument, so several can be used side by side.
- The views of `mouse` and `osc_receive` have labels or hints, `View` in `cue_script` is now `View Script`, and `qmetro.module` has no dark border.
- `midiin` behaves like the `midiin` object: it receives from port `a` until told otherwise, and `device` takes a device name, a port letter or `none`; a letter is replaced by the name of its device. The menu of the view fills at load and shows the input in use; `Init` is now `refresh`.
- The device menu of `hi` starts with `Select device`, shows a chosen device that is missing as `Not connected`, follows the `device` parameter and ticks the current device. No device is polled until one is chosen.
- Fix: `hi.module` did not pass its name to `hi.model`. A comment bubble covering the view in its help patcher is removed.
- The views of `midiin`, `qmetro` and `cue_script` have clearer labels and hints.
- `window%` has a `screen` parameter: `left`, `right`, or a number counted from the left, whatever the resolutions are. The view has a menu for it, and the presets `fullscreen_left` and `fullscreen_right` use it.
- `window%` has presets for the common video frame sizes up to 4K, and `overlay`, `fullscreen` and `windowed`.
- Views of `input%`, `window%` and `grab%`: nothing is cut off or crowded against the border, the fields have labels, and the buttons that refresh the camera lists explain themselves on hover.
- `risset_glissando~`: no more blips when an oscillator wraps from one end of the range to the other. The window now reaches silence at both ends, whatever `rolloff` is.
- Stereo audio views: the dials and menus of `balance~`, `crossfade~` and `panning~` fit inside their views, `risset_glissando~` has a range slider for its range and sliders for spacing, rate and rolloff, and the number boxes of `filter~` take the ranges of their parameters. `note` of `sine~` has the MIDI range, and `speed` and `originaltempo` of `soundfile~`, `testtone/frequency` of `input~`, `range` of `risset_glissando~` and `position` of `crossfade~` have new or corrected ranges.
- The views of the video effects use sliders for their numbers; `blur%`, `mblur%` and `rgb2gray%` are half as wide. `brightness` of `brcosa%` has a range (0 to 4), `angle` of `orsize%` covers a full turn, and the key settings of `chromakey%` and the key colour of `keyscreen%` are clipped to what they accept.
- New `j.video_size`: the largest width and the largest height of up to three pictures, sent as `dim w h` only when it changes. `xfade%`, `alphablend%`, `chromakey%` and `keyscreen%` use it, so their output has the size of the largest of their inputs (before, the size of the first).
- Fixed: `j.in` and `j.out` stayed registered under the name a model had before it took the name given to it as an argument.
- New model `texture2matrix%`: reads a texture back as a Jitter matrix, at its own size or another, synchronously or without waiting for the GPU.
- `movie%` has a preset for each of the videos that come with Max.
- The video models `rgb2gray%`, `posterize%`, `blur%`, `mblur%` and `orsize%` are back, processing on the GPU.
- The video model `brcosa%` is back, processing on the GPU: it takes a matrix or a texture and outputs a texture. `j.video_controls` gives video models their mute, freeze and bypass.
- The video model `window%` is back: it draws textures and matrices in an OpenGL window.
- The video model `movie%` is back: it outputs textures.
- The video module `preview%` is back: it shows the video of another model.
- The video model `noise%` is back: it outputs textures.
- The video model `grab%` is back: it outputs the picture of a camera as textures.
- The video model `input%` is back: a camera, a movie or noise, as textures.
- `j.ui` gives what hosts its view or module its own size again, as in Jamoma 0.6: the bpatcher, or the window of the object box (which opens without toolbar and scrollbars, titled with the class).
- The video models `xfade%`, `yfade%` and `alphablend%` are back, on the GPU.
- The video models `chromakey%` and `keyscreen%` are back, on the GPU.
- The video model `op%` is back, on the GPU.
- The video models `emboss%`, `fluoride%` and `wake%` are back, on the GPU.
- The header of `j.ui` shows mute, freeze and bypass buttons for a video model, and `j.ui` takes the message `freeze`.
- A model with a `j.in` or `j.out` marked `@tags video` has the parameters `video/mute` and `video/freeze`, and with such an input also `video/bypass`.
- A `j.in` or `j.out` marked `@tags video` is now the node `video/in.N` or `video/out.N` of its model instead of `data/in.N` or `data/out.N`.
- `j.namespace_menu` has an attribute `@filter` (`none`, `video` or `audio`; default `none`): `video` lists only the ports marked `@tags video`, `audio` only `j.in~` and `j.out~`.
- The model menu of `j.ui` lists the names under each heading in alphabetical order.
- The xy pad of the large `mapper` view follows the colour theme of Max (background, curve and centre lines) instead of a fixed light grey.
  The red position lines are unchanged.
- Function row of the large `mapper` view: no frames or colons around "Function" and the parameter labels, and no parameter field for functions
  without parameters (the easing functions, `linear`).
- The large `mapper` view shows all parameters and their values also when the function is changed from outside the view (before: only the first).

## 3.0.0-alpha.1

The first alpha of Jamoma 3 for Max 9, for people who know the old Jamoma: a proof of concept that the framework is up and running on macOS
and Windows. What it holds, what is not there yet and what feedback is wanted: [`docs/for-jamoma-developers.md`](https://github.com/jamoma/JamomaMax3/blob/v3.0.0-alpha.1/docs/for-jamoma-developers.md).
Everything that deliberately differs from the old JamomaMax objects is in [`docs/changes.md`](https://github.com/jamoma/JamomaMax3/blob/v3.0.0-alpha.1/docs/changes.md).

### New features

- **Windows:** the package runs in Max 9 on Windows (x64) as well as on macOS (universal), signed and notarised on macOS.
- **Version 3.0.0-alpha.1**, shown at start as `Jamoma 3.0.0-alpha.1 (<commit>) (abi 2) loaded`.
- **Bundle identifiers** of the externals are `org.jamoma.<name>` (were `no.trondlossius.jamoma.<name>`).
- **Cue scripts:** the `cue_script` model runs hand-written cues with waits, ramps, units and ramp functions again, reloads the script when its
  file is saved, and offers the present values as cue lines (`get_state`). It is driven by the new object `j.cue_script`.
- **Fixed:** `j.cue` `write`, `j.model` `preset:write` and the like with a file name without a folder could not write; they now write beside
  the patcher.
- **Settings of ramp functions** are attributes of a parameter while its function is chosen (`powerValue`, `symmetry`, `base`, `offset`,
  `width`, `coefficient`, `curveList`): cue scripts, `j.send` and a model's inlet set them (`/model/x:powerValue 3`), `j.receive` and
  `j.remote` follow them.
- **Fixed:** a model takes `<name>:<attribute> <value>` at its inlet (as `time:unit second`); it sent the words to the parameter as a value.
- **Deprecated:** a slash after the colon of an attribute, as in `x:/ramp/function` of older scripts and patches. Write `x:ramp/function`.
  The old spelling still works; the Max console says once where it was met (in a cue script, with the line number).
- **Editors:** the package has the TextMate bundle "Jamoma" (the old "OSC for Jamoma", revised for this version) and the same for Sublime Text, in
  `misc/editors`: syntax colouring, snippets and a list of the cues. A script named `*.cuescript.txt`, or with `# OSC for Jamoma` as its first
  line, gets the syntax by itself. Preset files (`*.presets.txt`) have a syntax of their own, with a list of the presets.
- **The message at start** names the commit Jamoma was built from, as in `Jamoma 3.0.0-alpha.1 (1a2b3c4d5e6) (abi 2) loaded`; a `+` after it means
  that files had changed since that commit.
- **The model menu of `j.ui`** opens a reference page made from the running model, the help patcher and the patcher of the model; `j.model` takes `model:reference/open`, `model:reference/write`, `model:help/open` and `model:internal/open`.
- **`array/insert` and `array/remove`** for the array objects; **Add Band** and **Remove Band** of the equalizer act at the band shown.
- **An altered preset** is marked in the menu of `j.ui`.
- **The menus of `j.ui`** begin with the class of the model.
- **The reference page** keeps a readable width in a large window, and does not break names and types in a narrow one.
- **Numbers** are written out (`100.0`, not `1e+02`) wherever they become text, except very large and very small ones.
- **Threshold actions of the `mapper`** are no longer sent when they are typed or set, only when a threshold is crossed.
- **The bypass button of `j.ui`** is amber when it is on, and the mute button a stronger red.
- **The large `mapper` view** has number boxes for the thresholds.
- **Fixed:** the curve and position lines of the large `mapper` view are visible again, and its output up threshold takes effect.
- **Fixed:** `j.send` without an address sends each message to the address it names; it kept the first one, so only the first threshold action of a `mapper` worked.
- **Fixed:** `j.send`, `j.remote` and `j.receive` handle messages from the scheduler (Overdrive) in the order they arrive; a value after `address`
  could reach the previous or the last address.
- **Fixed:** `j.parameter`, `j.message` and `j.return` likewise handle values and `address` from the scheduler in the order they arrive.
- **Changed:** the values of `shape` and `mode` of `balance~` and `panning~` and the shapes of `crossfade~` start with a small letter (`equalPower`,
  `precisionMode`, `linearPowerFade`). Presets, patches and cue scripts that write the capitalised names must be changed.
- **The namespace browser is a menu** (`j.namespace_menu`): submenus follow the addresses, and a `mapper` offers only what its input or output can use.
- **The mapper views** set the minimum and maximum from the range of what is chosen as input or output.
- **The `mapper` views** have a button that clears the input or the output; setting `output` to `none` now releases it.
- **An inspector** (`j.inspector`) shows the attributes of a parameter, message or return, with the possible values.
- **Unsaved presets** are marked in `j.ui` and reported by `j.model`.
- **Edit Current State** shows the values of a model as text that can be copied into a cue script, and applies what is changed.
- **`j.stats`.**
- **`j.dcblock~`, `j.stereo_balance~`, `j.overdrive~`, `j.limiter~`.** `j.stereo_balance~` is the former `j.panorama~`, which still works as an alias.
- **Audio models:** `input~`, `output~`, `degrade~`, `saturation~`, `limiter~`, `equalizer~`, `spectral_shift~`, `record~`, `balance~` (without its module) and `filter~`, `delay~`, `echo~`, `multidelay~`, `noisegate~`, `hilbert_modulator~`, `tremolo~`, `sine~`, `10harmonics~`, `risset_glissando~`, `panning~`, `crossfade~`, `spectral_gate~`, `soundfile~`, `scope~`, `hipnoscope`, `amogwai~`, `brita~`, with help patchers.
- **Audio controls in `j.ui`:** gain and mix dials and mute and bypass buttons, and the messages `gain`, `mix`, `mute` and `bypass`. A double click on a dial gives its default value.
- **`j.receive~`** receives audio by address, for example the meters of a view.
- **`j.send~`** sends audio to an address without a patch cord: to a `j.in~` (added to what enters, one block late) or to a value object (the mean of each block).
- **`j.xfade~`** crossfades two signals of one to 32 channels with a position (a float, or the first sample of a signal for each block); attributes `shape` (equalPower, linear, squareRoot) and `mode` (lookupTable, calculate).
- **Audio in models:** `j.in~` and `j.out~`, with mute, bypass, wet/dry mix and gain that change without clicks, and the model parameters `audio/mute`, `audio/bypass`, `audio/mix` and `audio/gain`.
- **The remaining dataspaces:** `color`, `angle`, `distance`, `speed`, `orientation` and `none`, and the `speed` unit of `time`. All dataspaces of the old library are now built.
- **`j.namespace` filters** (`filter/set`, `filter/remove`, `filter/info`, `@filter/list`).
- **`dump` on the array objects** answers the attributes of the watched instance and `format`.
- **Easing functions for ramps:** `ramp/function` takes the functions of the library, with their parameters.
- **Model aliases:** `alias <address>` and `alias/remove` on `j.model`.
- **Toggles and menus in the inspector** and in `attrui` for attributes that are true or false or have fixed values.
- **`j.namespace`** lists what is below an address, for a menu, a table or a `coll`, and keeps a selection of the items.
- **`j.map`** maps numbers, or the values of one parameter onto another, with the 38 functions of the old function library.
- **`j.cue`** stores the state of chosen parameters of several models under names and recalls it, with text and XML files and an editor.
- **`j.textslider`** is a slider that shows a text on the left and its value on the right, centred from top to bottom; without room for both it shows the text, and the value while the mouse is over it. `fontsize` sets the size of its text (12 by default). With `fromzero` on, the bar runs from zero to the value instead of from the left. Its help patcher has a tab each for the basics, the range, the display, the mouse and the colours. `prepend` puts a symbol in front of the output, for messages such as `position 1.4`; `noprepend` removes it. A drag moves the value from where it is, and a click alone does not change it (the old `clickjump` attribute is gone). To enter a value, click the slider, type it and press Return.
- **`preset:edit`** opens the presets of a model in an editor window.
- **`j.view`: `model:address <address>`** turns a view to another model while the patch runs.
- **The model `osc_receive`** (with its view and help patcher) receives OSC messages over UDP and sends them to the addresses they name.
- **Models are named by their argument** without `#1` in the patcher: `osc_receive.model osc_rcv`, or a model in a bpatcher with an argument, registers under that name, as in the old version.
- **`j.ui`: the messages `preset:name <name>` and `panel`** create a preset of that name, and open the second panel of a view (the subpatcher the outlet feeds), as the menu and the plus button of the header do.
- **The second panel of `j.ui`,** when it is a view, opens titled with the model that view is bound to (for example `/output/limiter`), in a window fitted to its panel.
- **The `+` button of `j.ui` is a toggle:** it is lit while the second panel is open and closes it. The active button shows an `a`.
- **`j.ui` fits the colour theme of Max.** Left at their defaults, its colours are automatic: a faint panel that lets the patcher show through, a header that stands out from it, and a title and active button that stay readable on every theme. The title takes the text colour of the patcher and the lit button the highlight of the theme, or a readable colour where those would be hard to see; automatic colours also adapt to colours you set. A colour you set yourself is used as it is, and the name of the attribute sent without values gives the automatic colour back. A change shows at once. The Inspector shows the default values, not the colours drawn. The help patchers of `j.ui` and `j.textslider` have a new tab, colours, that shows how this works.
- **`j.textslider` follows the colour theme of Max.** A colour that is left at its default takes the theme's colour for that part (track and border, bar, text, line), and these are adjusted where needed so that the slider stands out on the patcher, also at its lowest value, and the text stays readable on every theme. A colour you set yourself is used as it is, and the name of the attribute sent without values gives the automatic colour back. A change of colour, text, unit or font size shows at once.
- **`j.ui`: the attribute `snap`** (default 1) decides whether the size of the object snaps to the grid of the interface: whole units of 150 pixels across and 35 pixels down, at least one unit in each direction. This is how the old `j.ui` behaved, always; with `@snap 0` the object can now have any size.
- **`j.ui`: the message `active [0|1]`** switches the model on or off through its parameter `data/active`, as a click on the active button of the header does (no argument: the other way round).
- **An array parameter in a vector dataspace starts as a vector.** `j.parameter @type array @dataspace position @unit xyz` outputs `0. 0. 0.` when it
  initialises, not one `0.`: 3 zeros for `xyz`, `aed`, `openGL` and `daz`, 2 for `xy` and `ad`, 3 in every `color` unit, and in `orientation` the
  rotation of nothing (`quaternion` `0. 0. 0. 1.`, `euler` `0. 0. 0.`, `axis` `0. 0. 0. 0.`). The default follows a change of the unit unless you set
  `@default`. Other dataspaces and types keep the single `0.`.
