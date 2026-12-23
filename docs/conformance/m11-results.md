# Milestone 11 results

**Headline:** 23 video models of the old package are back, processing on the GPU and passing textures, and `texture2matrix%` is new. **The full Max
run passes 419 of 420 on macOS; on Windows 373 of 420 passed, the 47 failures being faults of the tests, since fixed.**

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
| CI on GitHub | run 51193289544 failed on both systems at `package_amenities`: `record%` had a `data/active` that did nothing. Fixed. Run 51203944767, on `e839c66`, passes on both systems |

## The review and what was done

- Fixed: `texture2matrix%` had mute, freeze and bypass buttons that did nothing (the package check now catches this); a `record%` test assumed the
  macOS codec order; `hd` and `full hd` were lost if chosen before the first picture; `%` in `op%` is guarded against rounding (the fault was not
  seen on this Mac); changed `preview%` addresses and video presets are now in `docs/changes.md`.
- Not reproduced, tests added: a `write` from the scheduler (`record%_scheduled`), effect settings made before there is an OpenGL context
  (`brcosa%_late_context`).
- The Windows video engine (VIDDLL), tried on this Mac: length, recording state and codec checks of `record%` pass; the four read-back checks
  fail because `jit.movie` here does not open its files. To be seen on Windows.

## Full Max run, macOS

Commit: `e839c66` . Command: `scripts/run-maxtests.sh --all --out build/maxtests-m11`

| Tests | Passed | Failed | Notes |
|---|---|---|---|
| 420 | 419 | 1 | `cue_script_run`, `a_unit_with_a_ramp`: intermittent, a fault of the test (below) |

`a_unit_with_a_ramp` reads the value of a 100 ms ramp 250 ms after the test sends `cue a`. The cue sometimes starts late (158 ms in the failing
run that was logged), so the ramp ends after the check (17 ms after it, in that run). No C++ source changed on this branch. It was not run on `main`.

Fixed afterwards: the test now counts the 250 ms from the first line of the cue. With `cue a` held back 200 ms the old test fails and the new one
passes, and the `cue_script` tests passed 7 of 7 in six runs. The full run was not repeated.

## Full Max run, Windows

Commit: `e839c66` , 23 December 2026, Windows 11. Preparation: [windows-setup.md](../windows-setup.md), step 9.
Command: `python tools\maxtest\run_maxtests.py --all --end-hung-max --out build\run-all-e839c66`

| Tests | Passed | Failed | Notes |
|---|---|---|---|
| 420 | 373 | 47 | video tests that waited a fixed 1500 ms for their models, a fault of the tests (below) |

A model is initialised later than that on Windows, so values the test had sent were overwritten by the defaults. The tests now wait for
`j.initialized` (`0bcd2c1`, `92e62c1`). All 47 failing files were among those changed, and the changed tests passed when run again (73 of 73, and
`alphablend%_keeps_alpha` 3 of 3). The full run was not repeated, neither after that nor after the later changes to `j.ui`, the texture read-back,
the codec menu of `record%` and the video presets, for which only the related tests were run.


## For the author to check (the part no test can judge)

- The video items of [windows-manual-checklist.md](../windows-manual-checklist.md), section 6, on both systems.
- `record%`: press Record, then Cancel in the file dialog; the button should go off.
- `record%` and `record~`: the views with the Record button at the right.

On Windows the author had done all three by 23 December 2026. On macOS the author has done them too:
everything in sections 1 to 6 of the checklist was checked by hand on 23 December 2026, at `1789151` or earlier, so before `6a2fd52` changed how
`texture2matrix%` and `record%` read a texture back. After that change, at `d4e59c9`, the Max tests of those two pass on macOS, 14 of 14, the camera
picture in `grab%`'s help patcher looks right, and so do the countdown movie in `record%`'s help patcher and the file recorded from it.

Before the merge, at `2798806` on macOS: the video and `mapper` tests and the other test files changed since `e839c66` pass, 125 of 125
(`--list`, out `build/maxtests-premerge`).
