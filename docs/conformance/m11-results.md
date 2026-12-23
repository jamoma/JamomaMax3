# Milestone 11 results

**Headline:** 23 video models of the old package are back, processing on the GPU and passing textures, and `texture2matrix%` is new. **The full Max
run has not been made yet.**

## Local checks, 23 December 2026

macOS 27.2 arm64, Max 9, on the branch `milestone-11-jitter`.

| What | Result |
|---|---|
| Core unit tests and package checks (ctest) | 669 of 669 pass |
| Review of the whole branch by a reviewer with fresh context | no critical and seven important findings; fixed or tested, see below |
| Tool tests (`tools/inventory`, `package`, `conformance`, `maxtest`) | 9, 169, 7 and 128 pass |
| Doxygen, reference pages and package references | no warnings, no differences |
| The 24 video help patchers, opened with `scripts/check-help.sh` | all open |
| The Max tests of `record%`, `op%` and `texture2matrix%`, after the fixes | 10, 6 and 3 pass |
| CI on GitHub | run 51193289544 failed on both systems at `package_amenities`: `record%` had a `data/active` that did nothing. Fixed |

## The review and what was done

- Fixed: `texture2matrix%` had mute, freeze and bypass buttons that did nothing (the package check now catches this); a `record%` test assumed the
  macOS codec order; `hd` and `full hd` were lost if chosen before the first picture; `%` in `op%` is guarded against rounding (the fault was not
  seen on this Mac); changed `preview%` addresses and video presets are now in `docs/changes.md`.
- Not reproduced, tests added: a `write` from the scheduler (`record%_scheduled`), effect settings made before there is an OpenGL context
  (`brcosa%_late_context`).
- The Windows video engine (VIDDLL), tried on this Mac: length, recording state and codec checks of `record%` pass; the four read-back checks
  fail because `jit.movie` here does not open its files. To be seen on Windows.

## Full Max run, macOS

Commit: ______________ . Command: `scripts/run-maxtests.sh --all --out build/maxtests-m11`

| Tests | Passed | Failed | Notes |
|---|---|---|---|
| | | | |

## Full Max run, Windows

Commit: ______________ . Preparation: [windows-setup.md](../windows-setup.md), step 9.
Command: `python tools\maxtest\run_maxtests.py --all --end-hung-max --out build\maxtests-m11`

| Tests | Passed | Failed | Notes |
|---|---|---|---|
| | | | |

## For the author to check (the part no test can judge)

- The video items of [windows-manual-checklist.md](../windows-manual-checklist.md), section 6, on both systems.
- `record%`: press Record, then Cancel in the file dialog; the button should go off.
- `record%` and `record~`: the views with the Record button at the right.
