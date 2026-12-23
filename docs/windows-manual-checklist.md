# Windows: what to check by hand

The automated Max tests (`tools/maxtest/run_maxtests.py`) read values and levels. They do not look at the screen, listen, or use the mouse. This is
what is left. Tick a box when it works; write what you saw under "Notes" when it does not.

Before you start: Overdrive on (Options menu), the packages `Jamoma`, `JamomaIntegrationTests` and `max-test` linked into `Documents\Max 9\Packages`,
the externals built at the commit you test (`git log -1`), and Max restarted. Write the commit here: ______________

## 1. Start and quit

- [x] The Max console shows no red errors at start (a line `Jamoma <version> loaded` is expected).
- [x] `File > New` and `j.model` typed in an object box: the box is created (not dashed).
- [x] Max quits at the end of the session without a crash dialog and without a Max process left in Task Manager. (It has stayed running without a
      window after some of the runs of the runner; if it does here too, note how you quit and what was open.)

## 2. Help patchers (39 of the externals in `package/Jamoma/help`, and those of the components, which are next to them in `package/Jamoma/patchers/components`)

Open each one from the Max Help menu or the object's right-click menu. For each: it opens, **no object is dashed**, the console stays free of errors,
and the example in it does what its comments say.

An automated first pass finds the dashed objects: `python tools/maxtest/open_help.py package/Jamoma/help/*.maxhelp package/Jamoma/patchers/components/*/*/*.maxhelp`. By hand, look at those where
something is drawn or played:

- [x] `j.ui`: all of it is drawn (no blank areas, text readable), the menus open, and a value changes when you drag a control.
- [x] `j.textslider`, `j.namespace_menu`, `j.namespacebrowser.view`, `j.inspector`: drawn and usable with the mouse.
- [x] `j.function_edit`, `j.map`: the curve is drawn; editing it changes the output.
- [x] `j.in~`, `j.out~`, `j.send~`, `j.receive~`, `j.limiter~`, `j.xfade~`, `j.stereo_balance~`, `j.dcblock~`, `j.overdrive~`: sound comes out as the help says.
- [x] `j.model`, `j.parameter`, `j.parameter_array`, `j.message`, `j.return`, `j.remote`, `j.send`, `j.receive`, `j.route`, `j.pass`, `j.unit`, `j.cue`:
      send a value from the help patcher and see the reply.

Notes:

## 3. A model with a view

- [x] Open the help of one model (for example `delay~` or `equalizer~`): the module and its view open, and the view is drawn correctly.
- [x] Change a control in the view: the sound or the value changes; `j.receive /<model>/<parameter>` in a new patcher shows it.
- [x] `j.send /<model>/<parameter> <value>` from a new patcher moves the control in the view.
- [x] Two models of the same kind side by side (`delay~ a`, `delay~ b`): they do not disturb each other.

Notes:

- 23 December 2026: in `degrade~`'s help patcher, the audio source, model, view and `live.gain~` were copied to make two models, with audio running.
  They work once the arguments of the models and views are changed. The mouse showed a spinning cursor for a while, though Max stayed responsive
  (the Max log has `ad_spin: timed out!`). The cause was not looked into.

## 4. Presets and files

- [x] Recall a preset from the menu of a view: the controls move to the stored values.
- [x] Store a new preset, change a control, recall the stored one: the control is back.
- [x] Write the presets to a file (the menu asks for a name: the dialog must appear only because you chose it) and read the file back.
- [x] A `.maxpat` with a model saved and reopened: the model and its values are as they were. No dialog opens at load.
- [x] `j.cue_script`: read a script, run it, a `WAIT` waits; the console is quiet.

Notes:

- 23 December 2026: **Create New Preset** in the menu of a view ended Max (heap corruption): `j.ui` freed the text of the name dialog. Fixed in
  `1789151`; checked again afterwards, no crash.

## 5. Audio

Choose the audio device you will use (Options > Audio Status) and note it: built-in sound card. A Bluetooth device changes the sample rate and stalls.

- [x] Start audio: it starts within about a second and the Max window does not freeze for longer.
- [x] Models that make sound do so with their default settings, at a sensible level, with no clicks: `sine~`, `noisegate~`, `echo~`, `delay~`,
      `equalizer~`, `filter~`, `limiter~`, `tremolo~`, `saturation~`, `degrade~`, `risset_glissando~`, `10harmonics~`, `amogwai~`, `brita~`, `hilbert_modulator~`.
- [x] `soundfile~`: load a file, play, stop, loop. `record~`: record a few seconds and play them back (a file dialog opens only when you choose).
- [x] `scope~` and `hipnoscope` draw while audio runs; `hipnoscope`: the puck moves, the eight blobs and their colours are drawn, presets change them.
- [x] Turn audio off and on a few times: nothing hangs, no error in the console.
- [x] Change the sampling rate or vector size while a model runs: the sound continues or recovers.

Notes:

- 23 December 2026: with the built-in sound card only 48 kHz opens. At other rates audio stops (`adportaudio_start: error Invalid sample rate from
  portaudio opening stream`, from Max's audio driver); sound comes back on returning to 48 kHz.

## 6. Video

The models are in `package\Jamoma\patchers\models\video`; each has a help patcher next to it.

- [X] `movie%` into `brcosa%` into `window%`, with a movie of your own: it plays, and the controls of `brcosa%` change the picture.
- [X] `preview%` on `brcosa%` shows the same picture.
- [X] `texture2matrix%` into a `jit.pwindow` shows the picture, the right way up and with the right colours.
- [X] `grab%` (and `input%` with `cam`): the camera is listed by name, opens, and closes when another source is chosen.
- [X] `record%`: press Record and choose a file name ending in `.mov`: the button turns red and shows the length. Press it again; the file plays.
- [X] `record%`: press Record, then Cancel in the dialog: the button goes off again.
- [X] `record%`: each codec of the menu and the presets `share`, `edit`, `master`: note what the console says. The codec names were only checked on macOS.
- [X] `television%`: its presets look different from each other.

Notes:

## 7. Old patchers (priority 2)

- [ ] Open three of your own old Jamoma patchers (name them): they open, objects are not dashed, they sound and behave as before.
      Patchers: ______________ , ______________ , ______________
- [ ] Old names still work through the aliases in `package/Jamoma/init/jamoma-objectmappings.txt` (for example `j.panorama~` is `j.stereo_balance~`).

Notes:

## 8. If something is odd

- All externals must share one `jamoma_core.dll` (`docs/windows-setup.md`, section 8). A sign of split state: `j.receive` gets nothing from a model that is there.
- Max writes errors to `%APPDATA%\Cycling '74\Max 9\Logs\Max.log` (` error]` lines).
- A patcher you have arranged and saved in Max must not be cleaned or laid out by a tool.
