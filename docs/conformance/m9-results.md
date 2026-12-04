# Milestone 9 results

**Headline:** the remaining audio models are back: 17 models (`delay~`, `echo~`, `multidelay~`, `noisegate~`, `hilbert_modulator~`, `tremolo~`, `sine~`,
`10harmonics~`, `risset_glissando~`, `panning~`, `crossfade~`, `spectral_gate~`, `soundfile~`, `scope~` and the three hipno models `hipnoscope`, `amogwai~`
and `brita~`), the two new objects `j.send~` and `j.xfade~`, and two additions to the core that the hipno models needed. `vst~` is left for later, as the
author asked. **Nobody has listened to or looked at the models yet;** the check list below is for the author.

## Final full run of 4 December 2026

macOS 27.2 arm64, Max 9, built-in audio devices, on the branch `milestone-9`.

| What | Result |
|---|---|
| Every Max test, one test per Max launch | **297 of 298 passed.** The one failure, `cue_script_run`, was a race in the test (below); with the test mended it passed 20 runs of 20. Nothing but that test and these notes changed after the full run |
| Core unit tests (ctest); also under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 635 pass in each, no reports |
| Tool tests (`python3 -m unittest discover` in each folder of `tools`) | 192 pass |
| Test layout, reference pages, package references | no differences |
| Doxygen | no warnings |
| Every patcher of the package, 193 of them | 191 open with no message. `hipnoscope.view` opened on its own posts that it does not understand `#2` (it needs `hipnoscope.view <model> <size>`); `media/easing_functions/generate_SVG_files_for_easing_functions.maxpat`, a helper that draws pictures, needs the third-party object `aka.shell` |
| CI on GitHub (macOS and Windows) | not run on the commits after `fda2b06` (nothing pushed yet) |

**`cue_script_run`:** the test sent its cue before the model of the test patcher was initialised, so the defaults arrived just after the values of the cue
(15 failures in 20 runs). `j.model` initialises one deferred step later since the change that lets a model's default preset have the last word over its
submodels'; in the runs with time stamps this was up to about 0.8 s after the model was made, with Max just started. The test now waits 2 s after loading (was 0.5 s)
and looks at the cue after 250 ms (was 150 ms), which leaves the ramp room.

Console lines in the Max tests: "needs a name as first argument, such as name.[4]" (3 times) comes from Max's start, as in earlier runs; "Node for Max process
manager quit" comes at Max's end; the others are those the tests provoke on purpose.

The earlier full run (2 December): 292 of 292 Max tests, 628 core tests, 184 patchers opened, and CI passed on `fda2b06` (run 46987163231, both jobs).

## Review of the whole branch and its fix pass

A reviewer with fresh context read the whole branch. Fixed, each with a test that failed first: `j.send~` kept feeding a `j.in~` that had moved to another
address (`audio_send_stops_feeding_an_input_that_moved_to_another_address`); `j.xfade~` took an unknown `shape`/`mode` name as the first value and a non-number
`position` as 0 (now the value is kept, and an unknown name posts an error; the Max test has 60 assertions). Not changed: `preset:mix` to a model already runs on
the main thread (`j.send` defers to it). The smaller points noted then are done (4 December): non-finite preset keys and
channel numbers, the order of scheduler messages in `j.parameter`, `j.message` and `j.return`, a warning for a 65th `j.send~`, sharper tests, licence headers and notes.

## What was built

- **`j.send~`** (`core/include/jamoma/audio/send.hpp`, `AudioInput::add_source`): sends audio to the `j.in~` of a model (added to what enters, one block late, in either
  order) or to a value object (the mean of each block, every 2 ms); a `j.out~` is not a target.
- **`j.xfade~`** (`core/.../crossfade.hpp`): crossfades two signals of 1 to 32 channels; the position is one value for each signal vector; `shape` and `mode` as in the old object.
- **The models** (each imported with its view, module, presets and help patcher, and a Max test): delay `delay~`, `echo~`, `multidelay~`; dynamics `noisegate~`; modulation
  `hilbert_modulator~`, `tremolo~`; sources `sine~`, `10harmonics~`, `risset_glissando~`, `soundfile~`; imaging `panning~`, `crossfade~`; spectral `spectral_gate~`; metering `scope~`;
  the hipno models. Each test measures what the model does (a tone through it, steady states, timing, the presets), not only that it loads.
- **Two additions to the core**, which the old objects had and `amogwai~` and `brita~` need: `j.send` sends `preset:mix` to a model (`<model>:preset:mix` or the old `<model>/preset:mix`),
  and a line of a preset `<model>/preset <name>` recalls a preset of a model below (it was skipped before).
- Reference pages for the 18 models that had none (the headers of their help patchers); `j.list2parameter` (needed by two models) and the colour pictures of the `hipnoscope` view.

All differences from the old objects are in `docs/changes.md` ("Audio (milestone 9)" and the notes under it).

## For the author to check (the part no test can judge)

1. **Listen to each model** with a sound of your own, and say if anything is wrong: `delay~`, `echo~`, `multidelay~`, `noisegate~`, `hilbert_modulator~`, `tremolo~`, `sine~`
   (the waveforms), `10harmonics~`, `risset_glissando~`, `panning~`, `crossfade~`, `spectral_gate~`.
2. **`soundfile~` with a file of your own:** play, loop, speed, pause, and the position returns. (The test file is a second long; a very short loop leaves a gap at double speed.)
3. **`hipnoscope` view, and the two hipno models:** open `hipnoscope.view.maxpat` as `hipnoscope.view hipnoscope 250`, move the puck, look at the blobs and the pictures; then
   `amogwai~` and `brita~` (their 12 and 9 presets) with a sound: does the mix of presets sound as it did?
4. **`j.send~` between two models:** send the output of one model into the `j.in~` of another and see that the sound arrives (one block late).
5. **`crossfade~`:** two stereo sources, the position from 1 to 2.
6. **The open questions** in [m9-author-review.md](m9-author-review.md): the `hipnoscope` view. (The names of values are
   decided: small first letter.)

## Known gaps (also in `docs/changes.md` and `docs/later.md`)

- A value that a patch sends to a model shortly after it is loaded can be overwritten by the defaults when the model is initialised, if Max is still busy
  loading. Wait for the model, or send the value later.
- `multidelay~` makes no sound until its default preset is recalled (its limiter is inactive and `delay/max` is 0 before it), as in the old model.
- `noisegate~`: a `lookahead` above 10 samples acts as 10 (the old `delay~ 10`).
- `10harmonics~`: the factors of the partials take effect when `frequency` is sent again.
- `soundfile~`: a looped file leaves a small gap at each restart; at double speed the level of a short loop is about 12 % below the ideal.
- A preset that is stored again (`preset:new`, `preset:update`) holds parameters only, so a `<model>/preset` line is lost (the hipno presets are only read and recalled).
- `vst~` and the audio externals `j.array~`, `j.function~`, `j.ramp~`, `j.unit~` and `j~` are not built.

## Not covered

- Windows with Max, and the macOS and Windows CI run of the latest commits.
- Anything audible or visible (see the check list above).
