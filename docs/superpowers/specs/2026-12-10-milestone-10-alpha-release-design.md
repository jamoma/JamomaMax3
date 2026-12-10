# Milestone 10: the first 3.0 alpha release (design)

## Intent

Put JamomaMax3 in the hands of people outside the project for the first time, as **Jamoma 3.0.0-alpha.1**. The first users are former Jamoma
developers. What matters now is a **proof of concept**: they download the package from a GitHub release link, install it by hand in Max 9 on macOS
or Windows, and see that it is up and running. Their reports shape what comes next.

Later, the same package should go into the Max Package Manager; this milestone should not make that harder, and where it costs little it should
prepare for it.

## Goals

1. A tag (`v3.0.0-alpha.1`) makes GitHub Actions build, sign, notarise, assemble and publish the release, with no step on the author's machines.
2. One zip, `Jamoma-3.0.0-alpha.1.zip`, holding the `Jamoma` package folder with the macOS (universal) and Windows (x64) builds side by side.
3. On a Mac, the package works after a browser download, with the quarantine flag set, without any `xattr` or Gatekeeper workaround.
4. On Windows, the package works after a download and unpacking (with the "Unblock" step described if Windows needs it).
5. Max reports the version as 3.0.0-alpha.1 (start message, `package-info.json`).
6. Short documentation for former developers: how to install, what has changed from the old Jamoma, how to report problems.

## Non-goals

- Tutorials, a getting-started patch, an overview patcher, and website content: a later milestone, which should review the old tutorials and may
  rethink them from the start.
- Submission to the Max Package Manager.
- Code signing on Windows.
- Porting more externals, and the deferred registration change for data objects (see "Left out" below).

## Anti-goals

- A release that only works on the author's machines (links into the checkout, an installed `max-test`, files outside the package).
- A release that cannot be traced to one tagged commit.
- A new user having to run terminal commands to get past Gatekeeper.

## Approaches considered

- **A. Everything by hand on the author's two machines** (a script on the Mac, the Windows half copied over). Simple, but the Windows half depends
  on that machine's checkout and the copy is easy to get wrong.
- **B. CI builds both halves, the author's Mac signs and assembles.** Reproducible from a tag, signing identity stays on the Mac.
- **C. Everything in CI, including signing and publishing.** The Developer ID certificate and the notarisation credentials live in GitHub
  secrets; pushing the tag publishes the release.

**Chosen: C** (the author's choice). It is the most automated, needs no step on either machine, and is the shape the Package Manager will want later.
The cost is that the signing identity is stored on GitHub, so the workflow must be careful about what can reach the secrets (see Constraints).

## Constraints

- **Secrets.** The author puts these into the repository's secrets (Claude never handles their values):
  `MACOS_CERTIFICATE_P12` (base64 of the exported Developer ID Application certificate with its key), `MACOS_CERTIFICATE_PASSWORD`,
  `MACOS_SIGN_IDENTITY` (`Developer ID Application: <name> (<team>)`), and for notarisation `APPLE_ID`, `APPLE_TEAM_ID`, `APPLE_APP_PASSWORD`
  (an app-specific password), or an App Store Connect API key instead (builder's call, documented either way).
  The release workflow runs **only** on pushed tags matching `v*`, never on pull requests or branches, so code from a fork cannot reach the secrets.
  The ordinary `ci.yml` stays unsigned and secret-free. The temporary keychain is created and deleted inside the job.
- **Tagging is the author's decision.** Pushing a `v*` tag publishes; per the standing rules, Claude creates or pushes such a tag only when asked.
  The milestone also keeps the `milestone-10` tag convention for the merge commit.
- **Pre-release.** The GitHub release is marked as a pre-release; its notes are the `3.0.0-alpha.1` section of `CHANGELOG.md`.
- **Platforms.** macOS 12 or later, universal (x64 and arm64), as now. Windows x64 (what CI builds). Max 9.
- **Licence.** BSD 3-clause; the zip includes `LICENSE`.
- **Existing rules.** The three version places stay equal (the tool test keeps them so); every external keeps `kAbiVersion`; nothing in the package
  may refer to paths outside it.

## Design

### 1. Version with a pre-release label

- `jamoma::Version` gains a pre-release label (`"alpha.1"`; empty for a final release). `version()` returns 3.0.0 with label `alpha.1`. Formatting
  follows semantic versioning: `3.0.0-alpha.1`.
- The start message reads `Jamoma 3.0.0-alpha.1 (<commit>) (abi 1) loaded`.
- CMake's `project(VERSION ...)` cannot hold a label: the label is a separate CMake variable, and the tool test that keeps the three places equal
  compares the full string. `package-info.json` gets `"version": "3.0.0-alpha.1"`.
- `kAbiVersion` stays 1.
- A **unit test** pins `version()` and the formatted string; the tool test covers the three places.

### 2. `package-info.json` for both platforms

Add a `windows` entry under `os` (x64), keep `macintosh`. The builder checks what Max's own packages write for Windows and follows that.

### 2a. Bundle identifiers under `org.jamoma`

- The macOS bundle identifier of every external and extension changes from `no.trondlossius.jamoma.<name>` to `org.jamoma.<name>`
  (`MACOSX_BUNDLE_GUI_IDENTIFIER` in `cmake/JamomaExternal.cmake`), in every build, not only the release, so no released bundle carries the
  personal prefix. Any other place that uses the old prefix (the core library's install name or identifier, scripts, docs) follows.
- A **test** (in the package check of section 4 and a tool test over a built package) checks that every bundle's `CFBundleIdentifier` starts with
  `org.jamoma.` and that no file in the package contains `no.trondlossius`.
- The signature still names the author's Developer ID (`Developer ID Application: Trond Lossius`): Apple ties it to the account holder, not to a
  domain. Signing as "Jamoma" would need an organisation account for a legal entity; that is outside this milestone and would change only the secrets.

### 3. Release builds

- Release configure/build presets for macOS (universal) and Windows (x64), beside the Debug ones.
- A release build must not embed a "+" (changed files) in the commit shown at start; the release workflow fails if it would.

### 4. Package assembly and checking (`tools/release/`)

A Python tool, unit-tested like the other tools:

- **assemble**: from the macOS package folder and the Windows build's externals, extensions and core library, build one `Jamoma` folder:
  every `.mxo` and the `.mxe64` of the same external, `support/` with `libjamoma_core.dylib` and the Windows DLLs where Windows looks for them
  (today the core DLL sits beside every module, see `docs/decisions/0001-shared-state.md`), the patchers, help, docs, init, media, misc, the
  `LICENSE`, `package-info.json`.
  It leaves out what users do not need (test files, `__pycache__`, `.DS_Store`, build leftovers); the builder lists what is left out.
- **check**: refuses a package where an external exists for one platform only, a file refers to a path outside the package, the version
  differs between `package-info.json` and the library, or (on macOS) a binary is not signed with the Developer ID and a secure timestamp.
- **zip**: `Jamoma-<version>.zip` with `Jamoma/` at its top, made so that macOS bundle structure and symlinks survive (`ditto -c -k --keepParent`
  on the Mac runner).

### 5. Signing and notarisation (macOS job)

- Import the certificate into a temporary keychain; sign every `.mxo` and `libjamoma_core.dylib` with the Developer ID, `--timestamp` and
  `--options runtime`, inside out (libraries first). Replace the ad-hoc signing for this build only.
- Notarise with `notarytool submit --wait`, fail the job on anything but "Accepted", and save the notarisation log as an artifact.
- Staple where the tooling allows (bundles); a zip cannot be stapled, so Gatekeeper checks online on first load. The builder finds out what
  `stapler` accepts for `.mxo` bundles and records it.
- **Verification in CI:** `codesign --verify --strict` on every binary and `spctl --assess` where it applies.

### 6. Release workflow (`.github/workflows/release.yml`)

On a pushed `v*` tag:

1. **windows**: Release build, unit tests, upload the Windows build as an artifact.
2. **macos**: Release build, unit tests, sign, notarise, download the Windows artifact, assemble, check, zip.
3. **publish**: create the GitHub pre-release for the tag with the zip and its SHA-256, the notes taken from `CHANGELOG.md`.

The tag must match the version in the sources (`v3.0.0-alpha.1` ↔ `3.0.0-alpha.1`), else the workflow fails before building. A
**dry run** (`workflow_dispatch` that builds and checks but does not sign, notarise or publish) lets the workflow be tried without a tag.

### 7. Documentation

- **README**: a short "Install" section for users at the top (download, unpack to `Documents/Max 9/Packages`, restart Max, the Windows unblock
  note, how to check it is loaded); correct the platform paragraph (Windows runs in Max); the developer build stays below.
- **`docs/for-jamoma-developers.md`** (or similar): for people who know the old Jamoma: what is there, what is not yet (the unported externals,
  grouped as in the inventory), the main differences (pointing into `docs/changes.md`), and what feedback is wanted.
- **`CHANGELOG.md`**: the "Unreleased" section becomes `3.0.0-alpha.1` with the date of the release; a new empty "Unreleased" above it.
- **Feedback**: GitHub issues, with a simple bug-report template (Max version, OS, what was done, console output).

### 8. Verification before the release is announced

- The dry run passes; then the author pushes the tag and the release appears.
- **macOS:** download the zip with a browser on a Mac (quarantine set), install, start Max: the start message shows the version, a few help
  patchers and an audio model open without Gatekeeper prompts. The max-test suite run against the installed package rather than the checkout's
  links, if the runner can be pointed at it (builder's call); else the smoke test.
- **Windows:** the same with the downloaded zip on the Windows machine, plus the Windows hand checks.

## Left out, with reasons

- **The registration change for data objects** (agreed on 3 December): it changes behaviour and needs a full Max run; for a proof of concept it
  is better as its own change soon after, so the alpha is the code that just passed on both platforms. *My call; the author may move it in.*
- **Windows signing**: no certificate yet; Max loads unsigned modules.
- **Package Manager submission**: later; this milestone makes the package in the form it needs (one folder, both platforms, notarised).

## Left to the builder

- Exact secret names and API-key vs app-password notarisation (documented in `docs/releasing.md`, which the builder writes: how to set up the
  secrets, how to cut a release).
- The `package-info.json` Windows entry's exact form, what `stapler` accepts, which files the package leaves out.
- Whether `run_maxtests.py` can test an installed package.
