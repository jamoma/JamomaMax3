# JamomaMax3 Milestone 10 (the first 3.0 alpha release) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Pushing the tag `v3.0.0-alpha.1` makes GitHub Actions build, sign, notarise, assemble and publish `Jamoma-3.0.0-alpha.1.zip` (macOS universal + Windows x64) as a GitHub pre-release that former Jamoma developers can install by hand in Max 9.

**Architecture:** The version gains a pre-release label in the core. Bundle identifiers move to `org.jamoma`. A Python tool (`tools/release/`) assembles one package folder from the macOS and Windows builds and checks it. A new workflow, `release.yml`, runs only on `v*` tags (plus an unsigned dry run by hand): Windows and macOS build Release; macOS signs with the Developer ID from repository secrets, notarises, assembles, checks and zips; a last job publishes the pre-release. The ordinary `ci.yml` is unchanged and secret-free.

**Tech Stack:** C++20, CMake presets, Catch2, Min-API, Python 3 (`unittest`), GitHub Actions, `codesign`, `notarytool`, `ditto`.

**Spec:** `docs/superpowers/specs/2026-12-10-milestone-10-alpha-release-design.md` (approved 10 December 2026).

## Global Constraints

- **Branch `milestone-10`** (exists, cut from `main` at 5cb00bc). Commit after each task. Push, merge into `main`, and create or push any tag (`v*`, `milestone-10`) **only when the author asks**. A pushed `v*` tag publishes a release.
- **Secrets are the author's.** Claude never sees, types or stores certificate, password or Apple ID values. The author creates the secrets; the plan only names them: `MACOS_CERTIFICATE_P12`, `MACOS_CERTIFICATE_PASSWORD`, `MACOS_SIGN_IDENTITY`, `APPLE_ID`, `APPLE_TEAM_ID`, `APPLE_APP_PASSWORD`.
- **Secrets are reachable only from a pushed `v*` tag.** No secret is referenced in `ci.yml`, in a pull-request run, or in the dry run.
- Version string: `3.0.0-alpha.1`; tag `v3.0.0-alpha.1`; zip `Jamoma-3.0.0-alpha.1.zip` with `Jamoma/` at its top. ABI stays 1.
- Bundle identifiers: `org.jamoma.<bundle name>`; nothing in the package contains `no.trondlossius`.
- Platforms: macOS 12+, arm64 + x86_64; Windows x64; Max 9.
- Clean-room, Doxygen on all C++ with no warnings, BSD-3-Clause SPDX header on every new file, every test seen failing first.
- Max is never started while the author has it open (`pgrep -x Max`); Max tests run through `tools/maxtest/run_maxtests.py` in the author's Terminal panel (the session sandbox cannot read the Max Packages folder).
- New features go in `CHANGELOG.md`; deliberate differences from the old Jamoma in `docs/changes.md`.
- Commands: `cmake --preset macos`, `cmake --build --preset macos`, `ctest --preset macos`, `python3 -m unittest discover -s tools/<folder>`.

## Review Focus

1. **A secret reachable from anything but a pushed `v*` tag:** a `workflow_dispatch` dry run, a pull request from a fork, or a branch push must not reference any secret or the signing steps. Task 5 adds a tool test that reads `release.yml` and checks this.
2. **A quarantined download on macOS:** every Mach-O in the package (each `.mxo` in `externals/` and `extensions/`, `support/libjamoma_core.dylib`) carries the Developer ID, a secure timestamp and the hardened runtime, and the notarisation covers them all. An unsigned nested binary means a Gatekeeper prompt for the user. Task 4's signature check and Task 5's workflow cover this.
3. **The Windows half of the package:** every `.mxe64` has `jamoma_core.dll` beside it, in `externals/` and `extensions/` (see `docs/decisions/0001-shared-state.md`); an external that exists for one platform only is refused. Task 4.
4. **Tag and source versions disagree** (`v3.0.0-alpha.2` pushed with sources at `alpha.1`): the workflow fails before building. Task 5.
5. **Development leftovers in the package:** `__pycache__`, `.DS_Store`, test patchers, Debug builds, `.maxref.xml` generated files that are git-ignored, absolute paths into the checkout. Task 4 (with the existing `tools/package/check_references.py`).

---

### Task 1: Version 3.0.0-alpha.1 and the package description for both platforms

**Files:**
- Modify: `core/include/jamoma/version.hpp`, `core/src/version.cpp`, `core/tests/version_test.cpp`
- Modify: `CMakeLists.txt` (project version 3.0.0 and `JAMOMA_PRERELEASE "alpha.1"`)
- Modify: `externals/j.loader/j.loader.cpp`
- Modify: `package/Jamoma/package-info.json`, `tools/package/test_package_info.py`

**Interfaces:**
- Produces: `jamoma::Version{int major, minor, patch; const char* prerelease;}` (`prerelease` is `""` for a final release); `std::string jamoma::version_string()` → `"3.0.0-alpha.1"` (no `-` when the label is empty). Task 4 and Task 5 read the version from `package-info.json` and compare it with the tag.

- [ ] **Step 1: Failing tests.** In `version_test.cpp` replace "version is 0.7.0" with `TEST_CASE("version is 3.0.0-alpha.1")`: `v.major == 3`, `v.minor == 0`, `v.patch == 0`, `std::string(v.prerelease) == "alpha.1"`, `jamoma::version_string() == "3.0.0-alpha.1"`. In `test_package_info.py`: the version test compares `package-info.json`'s `version` with `<cmake project version>-<JAMOMA_PRERELEASE>` and with the numbers and label of `version.cpp`; replace `test_only_macos_until_...` with `test_macos_and_windows`: `sorted(os) == ["macintosh", "windows"]`, macOS platforms `["aarch64", "x64"]`, Windows platforms `["x64"]`.
- [ ] **Step 2: Run, see both fail.** `cmake --build --preset macos && ctest --preset macos -R version` → FAIL; `python3 -m unittest discover -s tools/package` → FAIL in `test_package_info`.
- [ ] **Step 3: Implement.** Version 3.0.0 with label `alpha.1` in `version.cpp`; `version_string()` in the core (documented); `project(JamomaMax3 VERSION 3.0.0 ...)` and `set(JAMOMA_PRERELEASE "alpha.1")` in the root `CMakeLists.txt`; `package-info.json` `"version": "3.0.0-alpha.1"` and an `os.windows` entry. Check the form of the Windows entry against a Max 9 package that ships Windows binaries (`/Applications/Max 9/Max.app/Contents/Resources/C74/packages/*/package-info.json` or an installed package) and follow it. `j.loader` posts `Jamoma %s%s (abi %d) loaded` with `version_string()`.
- [ ] **Step 4: Run, see them pass,** and the whole suite: `ctest --preset macos` (644 pass), all `tools/*` test folders pass, `cmake --build --preset macos --target docs` gives no warnings.
- [ ] **Step 5: Commit** `Version 3.0.0-alpha.1; package-info.json lists Windows`.

### Task 2: Bundle identifiers under `org.jamoma`

**Files:**
- Modify: `cmake/JamomaExternal.cmake:67`
- Create: `tools/package/test_bundle_identifiers.py`

**Interfaces:**
- Produces: identifiers `org.jamoma.<name>` in every built bundle. (Task 4's `check` refuses `no.trondlossius` anywhere in a release package; this task's test reads the built package directly.)

- [ ] **Step 1: Failing test.** `test_bundle_identifiers.py`: for every `package/Jamoma/{externals,extensions}/*.mxo/Contents/Info.plist` (read with `plistlib`), `CFBundleIdentifier == "org.jamoma." + <bundle name without .mxo>`; and `cmake/JamomaExternal.cmake` contains no `no.trondlossius`. Skip the plist part (with `self.skipTest`) when no `.mxo` exists (Windows, unbuilt tree).
- [ ] **Step 2: Run, see it fail** (`python3 -m unittest tools/package/test_bundle_identifiers.py`; identifiers start with `no.trondlossius.jamoma.`).
- [ ] **Step 3: Implement** `MACOSX_BUNDLE_GUI_IDENTIFIER "org.jamoma.${JE_BUNDLE_NAME}"`; reconfigure and rebuild (`cmake --preset macos && cmake --build --preset macos`).
- [ ] **Step 4: Run, see it pass;** `grep -rn no.trondlossius --exclude-dir=build --exclude-dir=third_party --exclude-dir=.git .` finds only the spec and this plan.
- [ ] **Step 5: Run the Max tests quickly** (author's Max closed; Terminal panel): `python3 tools/maxtest/run_maxtests.py --all --fast 20 --out build/maxtests-m10-ids` → all pass (the identifiers are Max's key for loaded bundles; a quick run shows nothing depends on the old ones).
- [ ] **Step 6: Commit** `Bundle identifiers org.jamoma.<name>` (add a line to `CHANGELOG.md`).

### Task 3: Release presets and a clean-commit check

**Files:**
- Modify: `CMakePresets.json`
- Modify: `cmake/JamomaCommit.cmake`

**Interfaces:**
- Produces: configure presets `macos-release` (binary dir `build/macos-release`, universal, deployment target 12.0, `JAMOMA_REQUIRE_CLEAN_COMMIT=ON`) and `windows-release` (`build/windows-release`, x64, same option); build and test presets of the same names with configuration `Release`. Task 5 calls them.
- Produces: CMake option `JAMOMA_REQUIRE_CLEAN_COMMIT` (default OFF): when ON, the build fails if the commit id would end in `+` or is empty.

- [ ] **Step 1: Failing check.** With a changed tracked file (e.g. `echo >> README.md`), `cmake --preset macos-release` → FAIL "No such preset".
- [ ] **Step 2: Implement** the presets and the option. The check runs where `JamomaCommit.cmake` computes the id (at build time, since the header is rewritten per build), with a message naming the changed state.
- [ ] **Step 3: Verify.** With the changed `README.md`: `cmake --preset macos-release && cmake --build --preset macos-release` → fails with the message. After `git checkout README.md`: the build succeeds, `ctest --preset macos-release` passes (644), and `build/macos-release` holds a Release `jamoma_core`. The Debug presets are unchanged and still allow `+`.
- [ ] **Step 4: Commit** `Release presets; release builds refuse uncommitted changes`.

Note: the release presets build into the same `package/Jamoma/externals` as Debug (the externals' output folder is the package). The workflow builds on clean runners, so this only matters locally: after a local release build, rebuild Debug before running Max tests. Say so in `docs/releasing.md` (Task 6).

### Task 4: Assemble and check the release package (`tools/release/`)

**Files:**
- Create: `tools/release/release_package.py`, `tools/release/test_release_package.py`, `tools/release/__init__.py` if the other tool folders have one (follow them)
- Modify: `.github/workflows/ci.yml` (run `python3 -m unittest discover -s tools/release` on both platforms)

**Interfaces:**
- Consumes: the package layout (`externals/`, `extensions/`, `support/`, patchers, help, docs, init, media, misc, `package-info.json`), `version_string()` via `package-info.json`.
- Produces (command line, used by Task 5):
  - `release_package.py assemble --mac <package dir> --windows <dir holding externals/ and extensions/ from the Windows build> --out <dir>` → `<out>/Jamoma/`
  - `release_package.py check <Jamoma dir> --version <x.y.z-label> [--team-id <id>]` → exit 0, or 1 with one line per problem
  - Functions: `assemble(mac: Path, windows: Path, out: Path) -> Path`; `package_problems(pkg: Path, version: str) -> list[str]`; `signature_problems(pkg: Path, team_id: str) -> list[str]` (macOS only; runs `codesign --verify --strict` and `codesign -dv` per Mach-O).

- [ ] **Step 1: Failing tests** on fake trees made in a temporary folder (empty files stand for binaries):
  - `test_assemble_takes_both_platforms`: `j.model.mxo/` from mac and `j.model.mxe64` + `jamoma_core.dll` from windows both end up in `out/Jamoma/externals/`; the same for `extensions/j.loader.*`.
  - `test_assemble_leaves_out_development_files`: `__pycache__/`, `.DS_Store`, `*.pyc` and the git-ignored `docs/*.maxref.xml` stubs are not copied; `LICENSE` from the repository root is copied into `Jamoma/`.
  - `test_external_for_one_platform_only_is_a_problem`: `j.view.mxo` without `j.view.mxe64` → a problem naming `j.view`.
  - `test_windows_module_without_core_dll_is_a_problem`: a folder with `.mxe64` files and no `jamoma_core.dll`.
  - `test_version_mismatch_is_a_problem`: `package-info.json` `3.0.0-alpha.1`, `--version 3.0.0-alpha.2`.
  - `test_old_bundle_prefix_is_a_problem`: a file containing `no.trondlossius`.
  - `test_clean_package_has_no_problems`.
  - `test_signature_problems_reports_unsigned` (skipped off macOS): an ad-hoc-signed copy of a built `.mxo` → a problem saying it is not Developer ID signed.
- [ ] **Step 2: Run, see them fail** (`python3 -m unittest discover -s tools/release` → import error, then assertion failures once the module exists with stubs).
- [ ] **Step 3: Implement.** `check` also runs `tools/package/check_references.py`'s logic over the assembled folder (import it; no copy). Exact file lists of what is left out are written in the module's docstring.
- [ ] **Step 4: Run, see them pass;** then assemble the real macOS package with an empty Windows folder and see `check` report the missing `.mxe64` files (proof it reads the real layout).
- [ ] **Step 5: Commit** `tools/release: assemble and check the release package`.

### Task 5: The release workflow and macOS signing

**Files:**
- Create: `.github/workflows/release.yml`
- Create: `scripts/sign-macos.sh` (sign every Mach-O inside out, notarise, staple where possible)
- Create: `tools/release/test_release_workflow.py`

**Interfaces:**
- Consumes: presets `macos-release`, `windows-release` (Task 3); `release_package.py assemble|check` (Task 4); `package-info.json` version (Task 1); the six secrets (Global Constraints).
- Produces: on a pushed `v*` tag, a GitHub pre-release named `Jamoma 3.0.0-alpha.1` with `Jamoma-3.0.0-alpha.1.zip`, `Jamoma-3.0.0-alpha.1.zip.sha256` and the notarisation log; on `workflow_dispatch`, an unsigned `Jamoma-<version>-unsigned.zip` artifact and nothing published.

- [ ] **Step 1: Failing test** `test_release_workflow.py` (reads the YAML with a small parser of its own or `yaml` if the runners have it; follow what `tools/` already depends on):
  - triggers are exactly `push: tags: ["v*"]` and `workflow_dispatch`;
  - every step that mentions `secrets.` has `if:` requiring `github.event_name == 'push' && startsWith(github.ref, 'refs/tags/v')`, and so does the publish job;
  - `ci.yml` mentions no `secrets.`;
  - the first macOS step compares the tag (without `v`) with `package-info.json`'s version and fails on a mismatch.
- [ ] **Step 2: Run, see it fail** (no file).
- [ ] **Step 3: Write `sign-macos.sh`:** inputs `PACKAGE_DIR`, `SIGN_IDENTITY`, keychain name; `codesign --force --timestamp --options runtime -s "$SIGN_IDENTITY"` on `support/libjamoma_core.dylib` first, then every `.mxo` in `extensions/` and `externals/` (no `--deep`); `codesign --verify --strict` each; zip with `ditto -c -k --keepParent`; `xcrun notarytool submit --wait --output-format json` with `APPLE_ID`, `APPLE_TEAM_ID`, `APPLE_APP_PASSWORD`, fail unless status `Accepted`, save `notarytool log`; try `xcrun stapler staple` on each `.mxo` and record which succeed (a failure to staple is not an error: Gatekeeper checks online); re-zip after stapling. `DRY_RUN=1` skips signing and notarisation.
- [ ] **Step 4: Write `release.yml`:** jobs `windows` (checkout with submodules, `windows-release` configure/build/test, upload `package/Jamoma/externals/*.mxe64`, `*.dll` and `extensions/*` as artifact `windows-build`); `macos` (needs `windows`; version check; `macos-release` configure/build/test; download `windows-build`; on tag: import `MACOS_CERTIFICATE_P12` into a temporary keychain, sign, notarise; `release_package.py assemble` and `check --team-id "$APPLE_TEAM_ID"` (dry run: `check` without `--team-id`); zip; SHA-256; upload artifact; delete the keychain in an `if: always()` step); `publish` (needs `macos`, tag only, `permissions: contents: write`; `gh release create "$GITHUB_REF_NAME" --prerelease --title "Jamoma <version>" --notes-file <section of CHANGELOG.md for the version>` with the zip, checksum and log). The notes are cut from `CHANGELOG.md` by a small function in `release_package.py` (`changelog_section(text, version) -> str`, tested in Task 4's test file: add the test there first).
- [ ] **Step 5: Run the tool tests, see them pass;** run `actionlint` if installed (`brew list actionlint`); else note it was not run.
- [ ] **Step 6: Commit** `Release workflow: build both platforms, sign and notarise macOS, publish on v* tags`.
- [ ] **Step 7: Dry run on GitHub — ask the author first** (it needs `milestone-10` pushed). Then `gh workflow run release.yml --ref milestone-10`, and download the artifact: it unpacks to `Jamoma/` with `.mxo` and `.mxe64` side by side, and `check` passed in the log. Fix and repeat until green.

### Task 6: Documentation for users, former developers and releasing

**Files:**
- Modify: `README.md` (an "Install" section at the top; correct the Platforms paragraph; developer build below)
- Create: `docs/for-jamoma-developers.md`
- Create: `docs/releasing.md`
- Create: `.github/ISSUE_TEMPLATE/bug_report.md`
- Modify: `CHANGELOG.md`

**Interfaces:**
- Consumes: the version (Task 1), the workflow and secret names (Task 5), the unported externals (the four groups of 10 December: Modular 3, DSP wrappers 18, Audio Graph 41, plain Max objects 9, plus `allpass1~.model`).
- Produces: the `## 3.0.0-alpha.1` section of `CHANGELOG.md`, which Task 5's `changelog_section` cuts out.

- [ ] **Step 1: Failing test.** Add to `tools/release/test_release_package.py`: `test_changelog_has_a_section_for_the_version` (the real `CHANGELOG.md` has `## 3.0.0-alpha.1` and `changelog_section` returns non-empty text that does not run into the next `## ` heading).
- [ ] **Step 2: Run, see it fail.**
- [ ] **Step 3: Write.**
  - README Install: download the zip from the release, unpack, move `Jamoma` to `~/Documents/Max 9/Packages` (Windows: `Documents\Max 9\Packages`), on Windows unblock the zip first if Max reports blocked files, restart Max, look for `Jamoma 3.0.0-alpha.1 … loaded` in the console, open a help patcher. Platforms: macOS 12+ and Windows x64, both tested in Max 9.
  - `for-jamoma-developers.md`: what is there (a few things to open first: `j.model.maxhelp`, the `qmetro` and an audio model, a cue script); what is not yet (the four groups, briefly; what they depend on in the old core); the main differences, as links into `docs/changes.md`; what feedback is wanted and the issue link. One or two screens.
  - `releasing.md`: exporting the Developer ID certificate as `.p12`, making an app-specific password, the six secrets (names only), the dry run, cutting a release (update `CHANGELOG.md`, version in the three places, merge, tag, push the tag), what to check after (Task 7), and the local note of Task 3.
  - Issue template: Max version, OS and version, Jamoma version from the console, what was done, what happened, console output.
  - `CHANGELOG.md`: `## Unreleased` becomes `## 3.0.0-alpha.1 (<date of release>)`, a new empty `## Unreleased` above it, and an opening line saying this is the first alpha for former Jamoma developers.
- [ ] **Step 4: Run the tool tests, see them pass;** check the README links.
- [ ] **Step 5: Commit** `Documentation for the first alpha`.

### Task 7: Release and verification (with the author)

Each step needs the author: Claude asks before pushing, merging or tagging, and the author handles secrets and downloads.

- [ ] **Step 1: Full checks on the branch.** `ctest --preset macos` (all pass); all tool tests; Doxygen gate; Max tests one at a time with the author's Max closed: `python3 tools/maxtest/run_maxtests.py --all --out build/maxtests-m10-full` → all pass. Ask the author to run the Windows Max tests on the branch.
- [ ] **Step 2: The author adds the six secrets** (following `docs/releasing.md`).
- [ ] **Step 3: Merge** `milestone-10` into `main` (merge commit, as before) and push `main` — when the author asks.
- [ ] **Step 4: Tag** `v3.0.0-alpha.1` and `milestone-10` on the merge commit and push them — when the author asks. Watch the release workflow; on failure, fix on a branch, delete the tag (with the author's approval) and repeat.
- [ ] **Step 5: Check the download.** macOS: the author downloads the zip with a browser, installs it with the development links removed from the Packages folder (`scripts/max-links.sh` or by hand; the runner's links must not shadow the installed package), starts Max: version message, no Gatekeeper prompt, `j.model.maxhelp` and an audio model open. `spctl -a -vv -t install` on one `.mxo` from the download says "Notarized Developer ID" if `spctl` accepts bundles of that kind (record what it says). Windows: the same on the Windows machine, plus the hand checks of `docs/windows-manual-checklist.md`.
- [ ] **Step 6:** Record the results (what `stapler` accepted, the `spctl` answer, any Windows "Unblock" need) in `docs/releasing.md` and commit on `main` when the author asks.
