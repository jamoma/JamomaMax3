# Milestone 6 results

**Headline:** audio is back in models. `j.in~`, `j.out~`, `j.receive~`, `j.dcblock~`, `j.panorama~`, `j.overdrive~`, `j.limiter~` and `j.stats` are
built, the model controls `audio/mute`, `audio/bypass`, `audio/mix` and `audio/gain` work from patchers and from `j.ui`, and the models `input~`,
`output~`, `degrade~`, `saturation~`, `limiter~`, `balance~`, `record~`, `equalizer~` and `spectral_shift~` are in the package. All tests pass on
macOS. **Nothing was listened to**, and the branch has not run on the server (so not on Windows).

## Run of 28 November 2026

macOS 27.2 arm64, Max 9.

| What | Result |
|---|---|
| Every Max test (`run_maxtests.py --all`), **one test per Max launch**, on commit `861250e` | **239 of 239 pass** (1084 assertions) |
| `balance~`, run again after its last change (commit `49a1ffb`) | pass (24 assertions) |
| Core unit tests, with the tool checks `test_layout` and `package_references` | 530 of 530 pass |
| The same under AddressSanitizer + UndefinedBehaviorSanitizer and under ThreadSanitizer | all 530 pass, no reports |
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

## Not done

- `balance~` has no view or module: the view file does not exist in the old repository either.
- `j.send~` is not built.

## Not covered

- Listening, a microphone (`input~`, source `live`), loudspeakers.
- `j.ui`: dragging the dials and clicking the buttons by hand.
- The drawing of the model views, and `equalizer~`'s small and large views beyond loading.
- The feedback of `spectral_shift~`, and the shape of the limiter's two curves in Max (the unit tests cover the limiting and the recovery).
- `j.namespace.maxhelp` (Max asks to save it on quit).
- **Windows is untested.**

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
