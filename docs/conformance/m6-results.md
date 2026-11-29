# Milestone 6 results

**Headline:** audio is back in models. `j.in~`, `j.out~`, `j.receive~`, `j.dcblock~`, `j.panorama~`, `j.overdrive~`, `j.limiter~` and `j.stats` are
built, the model controls `audio/mute`, `audio/bypass`, `audio/mix` and `audio/gain` work from patchers and from `j.ui`, and the models `input~`,
`output~`, `degrade~`, `saturation~`, `limiter~`, `balance~`, `record~`, `equalizer~` and `spectral_shift~` are in the package. All tests pass on
macOS. **Nothing was listened to** by the tests.

## Run of 29 November 2026, after the author's review

macOS 27.2 arm64, Max 9, on commit `a24a409`. The review brought `j.stereo_balance~` (the new name of `j.panorama~`), changes to `j.textslider`,
`j.ui`, `j.view` and `j.receive`, the model `filter~`, the view of `balance~`, and the patchers as the author arranged them.

| What | Result |
|---|---|
| Every Max test (`run_maxtests.py --all`), one test per Max launch | **249 of 249 pass** (1171 assertions) |
| Core unit tests, with the tool checks | 540 of 540 pass |
| The same under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 540 pass, no reports |
| Tool tests | 146 pass |
| Reference pages and package references | no differences |
| Help patchers (all, `j.namespace.maxhelp` by name) and the model, module and view patchers of audio and data | 106 opened, no missing object or load error |
| Doxygen | no warnings |

## Run of 28 November 2026

macOS 27.2 arm64, Max 9.

| What | Result |
|---|---|
| Every Max test (`run_maxtests.py --all`), **one test per Max launch**, on commit `861250e` | **239 of 239 pass** (1084 assertions) |
| `balance~`, run again after its last change (commit `49a1ffb`) | pass (24 assertions) |
| After the review fixes: the 69 Max tests of the audio objects and models, `j.model`, `j.ui`, `j.view` and `j.cue` | all pass (68 in one run; the new placement test after its correction) |
| Core unit tests, with the tool checks `test_layout` and `package_references`, after the review fixes | 534 of 534 pass |
| The same under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 534 pass, no reports |
| Tool tests (`python3 -m unittest discover` in each folder of `tools`) | 134 pass |
| Reference pages (`tools/refpages/check_refpages.py`) | no differences |
| Help patchers and model patchers (`scripts/check-help.sh`; `j.namespace.maxhelp` left out), and the new and changed ones by name | no missing object or load error |
| Doxygen | no warnings |

Console errors in the full run are those the tests provoke on purpose, and "Node for Max process manager quit" at each quit.

The sound tests are quiet: they measure signals inside the patcher. `output~` is only ever given silence, and nothing from `input~` reaches a `dac~`.

## Differences from the old objects

All are in `docs/changes.md`. The ones decided by the author: `j.limiter~` delays its output by the look-ahead and leaves sound below the threshold
unchanged; `j.receive~` reads one signal vector late; mute, bypass, mix and gain change over 10 ms; `shape` and `mode` of `balance~` reach the panner.

## Found on the way

- The old `j.overdrive~` has a signal inlet that sets `drive`. The inventory missed it; opening the old help patcher showed it, and it was restored.
- `record~`: nothing opens a file dialog while the model loads. `file/path` starts recording to that file without a dialog; `active 1` opens one. A
  `file/path` sent in about the first second, before the model has finished starting, is lost.
- `record~`: a new `file/path` while it is recording posts two errors from `sfrecord~` (the old patcher does not stop first).

## Final review

A fresh Opus reviewer read the core classes, the externals and the `j.model` and `j.ui` changes (not the patchers or reference pages). Fixed, each with
a test that failed first:
- **Critical:** the four audio controls shared one ramp clock, so a ramp of one froze a running ramp of another.
- `j.limiter~` did not get the sample rate: `release` was right at 48 kHz only.
- A port could be destroyed while a ramp was handing it a value.
- `j.out~` repeated the last block of a `j.in~` that had stopped being processed.
- A model whose name changed or whose parent went lost its audio settings.

Left, minor:
- A sample that is not a number entering `j.in~` leaves `j.out~`, also when the algorithm removed it.
- `release` of infinity stops the limiter's recovery.
- Turning the `audio` amenity off while running leaves the ports as they were; a muted output stays muted.
- A port made while audio runs may reach its preset values over 10 ms instead of at once (not verified).
- `j.in~` and `j.out~` outside any model can pair across patchers.

## Not done

- `balance~` has no module. Its view was found in another folder of the old repository (`imaging/panning`) and imported after the review.
- `j.send~` is not built.

## Not covered

- Listening, a microphone (`input~`, source `live`), loudspeakers.
- `j.ui`: dragging the dials and clicking the buttons by hand.
- The drawing of the model views, and `equalizer~`'s small and large views beyond loading.
- The feedback of `spectral_shift~`, and the shape of the limiter's two curves in Max (the unit tests cover the limiting and the recovery).
- Windows with Max: the server builds the externals and runs the unit tests there, but runs no Max tests.

## Checks for the author

By ear, in each model's help patcher (start audio yourself; none starts it on opening):
- `degrade~`, `saturation~`, `equalizer~`, `spectral_shift~`, `balance~`: the effect sounds as you remember, and bypass, mix, mute and gain change
  without clicks.
- `limiter~`: loud material is held at the threshold without audible distortion; quiet material is unchanged. At a mix between 0 and 100 the dry and
  the delayed signal comb slightly (accepted).
- `input~`: each source, with `live` and a microphone; channel selection.
- `output~`: sound reaches the loudspeakers, `ch.1` and `ch.2` choose the outputs, the CPU figure and meters move, `audio/active` and `dspStatus` work.
- `record~`: `active 1` asks for a file; the recording plays back; `file/type` and `samptype` take effect.
- `j.ui`: the gain and mix dials and the mute and bypass buttons of a model with audio.
