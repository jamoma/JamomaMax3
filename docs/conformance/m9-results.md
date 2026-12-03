# Milestone 9 results

**Headline:** the remaining audio models are back: 17 models (`delay~`, `echo~`, `multidelay~`, `noisegate~`, `hilbert_modulator~`, `tremolo~`, `sine~`,
`10harmonics~`, `risset_glissando~`, `panning~`, `crossfade~`, `spectral_gate~`, `soundfile~`, `scope~` and the three hipno models `hipnoscope`, `amogwai~`
and `brita~`), the two new objects `j.send~` and `j.xfade~`, and two additions to the core that the hipno models needed. `vst~` is left for later, as the
author asked. **Nobody has listened to or looked at the models yet;** the check list below is for the author.

## Final full run of 2 December 2026

macOS 27.2 arm64, Max 9, on the branch `milestone-9`, after the review of the whole branch and its fix pass (below).

| What | Result |
|---|---|
| Every Max test, one test per Max launch | **292 of 292 pass** (270 at the end of milestone 8, 22 new: `j.send~` 4, `j.xfade~` 1, the 17 models 17; 292 again after the fix pass) |
| Core unit tests (ctest); also under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 628 pass in each, no reports (606 at milestone 8; 628 after the fix pass) |
| Tool tests (`python3 -m unittest discover` in each folder of `tools`) | 192 pass |
| Reference pages and package references | no differences |
| Doxygen | no warnings |
| Help, model, view and module patchers, 184 of them | 183 open with no message; `hipnoscope.view` opened on its own posts that it does not understand `#2`: it needs its two arguments (`hipnoscope.view <model> <size>`), which the Max test and the two hipno modules give it |
| CI on GitHub (macOS and Windows) | **pass** on the fix commit `fda2b06` (run 46987163231, both jobs). The run before it (46971935981) failed only because GitHub gave the macOS job no runner |

Console lines in the Max tests: "needs a name as first argument, such as name.[4]" (3 times) at every launch of Max, as in milestone 8's run (263 of its 270 tests);
it comes from Max's start, not from a test or from this milestone. The others are those the tests provoke on purpose.

## Review of the whole branch and its fix pass

A reviewer with fresh context read the whole branch. Fixed, each with a test that failed first: `j.send~` kept feeding a `j.in~` that had moved to another
address (`audio_send_stops_feeding_an_input_that_moved_to_another_address`); `j.xfade~` took an unknown `shape`/`mode` name as the first value and a non-number
`position` as 0 (now the value is kept, and an unknown name posts an error; the Max test has 60 assertions). Not changed: `preset:mix` to a model already runs on
the main thread (`j.send` defers to it). Smaller points are noted in the ledger for later.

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
6. **The open questions** in [m9-author-review.md](m9-author-review.md): why the message `clear` of `echo~` cannot be reached by address; whether the names of `j.xfade~`'s
   `shape` and `mode` should be written without a capital (`linear`); the `hipnoscope` view.

## Known gaps (also in `docs/changes.md` and `docs/later.md`)

- `echo~`: the message `clear` cannot be reached by address (cause not found).
- `multidelay~` makes no sound until its default preset is recalled (its limiter is inactive and `delay/max` is 0 before it), as in the old model.
- `noisegate~`: a `lookahead` above 10 samples acts as 10 (the old `delay~ 10`).
- `10harmonics~`: the factors of the partials take effect when `frequency` is sent again.
- `soundfile~`: a looped file leaves a small gap at each restart; at double speed the level of a short loop is about 12 % below the ideal.
- A preset that is stored again (`preset:new`, `preset:update`) holds parameters only, so a `<model>/preset` line is lost (the hipno presets are only read and recalled).
- `vst~` and the audio externals `j.array~`, `j.function~`, `j.ramp~`, `j.unit~` and `j~` are not built.

## Not covered

- Windows with Max, and the macOS and Windows CI run.
- Anything audible or visible (see the check list above).
