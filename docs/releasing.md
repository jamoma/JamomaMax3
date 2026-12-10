# Releasing

A release is built, signed, notarised and published by GitHub Actions (`.github/workflows/release.yml`) when a tag `v<version>` is pushed. The
signing secrets are used only by that run; the ordinary CI (`ci.yml`) and the dry run use none.

## Once: the secrets

In the repository's **Settings → Secrets and variables → Actions**, add six repository secrets. Only the author handles their values.

| Secret | What it holds |
|---|---|
| `MACOS_CERTIFICATE_P12` | The Developer ID Application certificate with its private key, exported from Keychain Access as `.p12`, then base64: `base64 -i cert.p12 \| pbcopy` |
| `MACOS_CERTIFICATE_PASSWORD` | The password chosen when exporting the `.p12` |
| `MACOS_SIGN_IDENTITY` | The identity's full name, as `security find-identity -v -p codesigning` shows it: `Developer ID Application: <name> (<team id>)` |
| `APPLE_ID` | The Apple ID of the developer account |
| `APPLE_TEAM_ID` | The team id (the ten characters in brackets in the identity) |
| `APPLE_APP_PASSWORD` | An app-specific password for that Apple ID (appleid.apple.com → Sign-In and Security → App-Specific Passwords) |

Delete the exported `.p12` file afterwards. The signature names the holder of the developer account, not a domain; to sign as an organisation,
the account must belong to a legal entity, and only these secrets change.

## A dry run

**Actions → release → Run workflow** on a branch builds both platforms, assembles and checks the package, and keeps an unsigned
`Jamoma-<version>-unsigned.zip` as an artifact of the run. Nothing is signed or published. Do this before tagging.

## Cutting a release

1. Set the version in the three places that `tools/package/test_package_info.py` keeps equal (`core/src/version.cpp`;
   `project(... VERSION ...)` and `JAMOMA_PRERELEASE` in `CMakeLists.txt`; `package/Jamoma/package-info.json`), and in the unit test
   `core/tests/version_test.cpp`. In `CHANGELOG.md`, links in the new section must be absolute (`https://github.com/.../blob/v<version>/...`):
   the section becomes the release notes, where relative links do not work.
2. In `CHANGELOG.md`, give the `Unreleased` section's entries a heading `## <version>` with a short opening paragraph (it becomes the release
   notes), and leave an empty `## Unreleased` above it.
3. Run the checks of the README (unit tests, every Max test one at a time) and the Windows checks (`docs/windows-manual-checklist.md`).
4. Merge into `main` and push.
5. Tag the merge commit `v<version>` (annotated) and push the tag. The workflow refuses a tag that differs from `package-info.json`.
6. Watch the run. It ends with a GitHub **pre-release** holding `Jamoma-<version>.zip`, its SHA-256 and Apple's notarisation log.

If the run fails after the tag was pushed, fix the problem on a branch, merge, delete the tag on GitHub and locally, and tag again.

## After a release: check the download

- **macOS:** download the zip with a browser (so that it is quarantined), unpack it and move `Jamoma` into `~/Documents/Max 9/Packages`, with the
  development link removed. Start Max: the console shows the version, no Gatekeeper dialog appears, and help patchers and an audio model open.
  `spctl -a -vv -t install <one .mxo>` shows whether Gatekeeper takes the bundle as notarised.
- **Windows:** the same in `Documents\Max 9\Packages`, and the checks of `docs/windows-manual-checklist.md`.

## Local release builds

`cmake --preset macos-release && cmake --build --preset macos-release` builds Release into the same `package/Jamoma` as the Debug build, and
refuses uncommitted changes. Afterwards a plain Debug build does **not** put the Debug binaries back (Xcode considers Debug up to date): use
`cmake --build --preset macos --clean-first` before running Max tests.
