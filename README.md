# JamomaMax3

A clean-room rewrite of the Jamoma modular framework for Max 9, keeping what patchers can see and replacing everything underneath.

Licence: BSD 3-clause (see `LICENSE`).

## Install a release

1. Download `Jamoma-<version>.zip` from the [releases](https://github.com/jamoma/JamomaMax3/releases) page and unpack it. It holds one folder,
   `Jamoma`, for macOS and Windows.
2. Move the `Jamoma` folder into the Packages folder of Max 9: `~/Documents/Max 9/Packages` on macOS, `Documents\Max 9\Packages` on Windows.
   On Windows, if Max reports that files are blocked, open the zip's Properties, tick **Unblock**, and unpack it again.
3. Start (or restart) Max. The Max console shows `Jamoma 3.0.0-alpha.1 (…) (abi 2) loaded`.
4. Open a help patcher to begin, for example `j.model` (Alt/Option-click the object in a patcher, or search for it in the File Browser).

The first releases are alphas for people who know the old Jamoma: see [`docs/for-jamoma-developers.md`](docs/for-jamoma-developers.md).
Problems and questions go to the [issues](https://github.com/jamoma/JamomaMax3/issues).

## What works

- **The modular framework:** models, parameters, messages and returns in one OSC-addressed namespace (`j.model`, `j.parameter`, `j.message`,
  `j.return` and their arrays), with ranges, dataspaces, ramps and priorities; `j.send`, `j.receive`, `j.view`, `j.remote`; `j.namespace_menu` to choose an address from a menu.
- **The panel** (`j.ui`): the menus of the model, presets, the current state as text, an inspector for parameters, messages and returns, and the
  audio controls.
- **Presets and cues**: presets in the old file format, hand-written cue scripts (the `cue_script` model), and `j.map`, `j.namespace`, `j.cue`.
- **Audio in models** (`j.in~`, `j.out~`, `j.receive~`) and a set of stereo audio models.

What differs from the old Jamoma is listed in [`docs/changes.md`](docs/changes.md), new features in [`CHANGELOG.md`](CHANGELOG.md), ideas not yet
built in [`docs/later.md`](docs/later.md).

**Platforms:** Max 9 on macOS 12 or later (Apple silicon and Intel) and on Windows 10 or later (x64). Every Max test passes on both.

## Build

You need CMake 3.25 or later and Xcode.

```
git submodule update --init --recursive
cmake --preset macos
cmake --build --preset macos
ctest --preset macos
cmake --build --preset macos --target docs   # needs Doxygen; any warning is an error
```

On Windows use the `windows` preset in every command; it needs Visual Studio with C++.

## Use a build in Max 9

The Max package folder must be named `Jamoma`. After building, link the package folder into Max (instead of an installed release) and restart Max:

```
ln -s "$PWD/package/Jamoma" "$HOME/Documents/Max 9/Packages/Jamoma"
```

## Checks

Max 9 must be closed for the commands that start it.

```
ctest --preset macos                                       # unit tests of the core
scripts/run-maxtests.sh --all --out build/maxtests         # every Max test, one for each launch of Max
scripts/run-maxtests.sh --dir j.model --out build/maxtests # the tests of one external
scripts/check-help.sh                                      # help and model patchers open without missing objects
python3 tools/refpages/check_refpages.py --package package/Jamoma --externals externals
```

`tools/maxtest/run_maxtests.py --list <list> --out build/x --fast 10` is a quicker mode for development. Sanitizer builds must not write into the
package that Max uses:
`cmake -S . -B build/tsan -G Ninja -DCMAKE_CXX_FLAGS=-fsanitize=thread -DJAMOMA_PACKAGE_DIR=$PWD/build/tsan/package`.

## Releases

Pushing a `v*` tag builds, signs, notarises and publishes a release on GitHub; see [`docs/releasing.md`](docs/releasing.md).

## Layout

`core/` is the framework without any Max headers (namespace `jamoma`), `externals/` the thin Max objects, `package/Jamoma/` the Max package,
`tests/integration/` the Max tests, `docs/` the designs and plans (`docs/superpowers/`) and the results.

## History

| Milestone | What it added | Results |
|---|---|---|
| 1 | Namespace and data objects, `j.model` | [m1](docs/conformance/m1-results.md) |
| 2 | `j.send`, `j.receive`, `j.unit` | [m2](docs/conformance/m2-results.md) |
| 3 | Views, presets, the panel | [m3](docs/conformance/m3-results.md) |
| 4 | `j.namespace`, `j.map`, `j.cue`, `j.textslider` | [m4](docs/conformance/m4-results.md) |
| 5 | Arrays and the models that need them | [m5](docs/conformance/m5-results.md) |
| 6 | Audio | [m6](docs/conformance/m6-results.md) |
| 7 | The menus of the panel, inspector, state editor, unsaved presets, namespace menu, mapper view | [m7](docs/conformance/m7-results.md) |
| 8 | Cue scripts: the `cue_script` model and `j.cue_script` | [m8](docs/conformance/m8-results.md) |
| 9 | `j.send~`, `j.xfade~` and the remaining audio models (not `vst~`) | [m9](docs/conformance/m9-results.md) |
| 10 | Versions and releases | [releasing](docs/releasing.md) |
| 11 | The video models, on the GPU | [m11](docs/conformance/m11-results.md) |
