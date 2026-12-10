#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Builds the release package from the macOS and Windows builds, and checks it.

    release_package.py assemble --mac package/Jamoma --windows <windows build> --out <folder>
    release_package.py check <folder>/Jamoma --version 3.0.0-alpha.1 [--team-id <Apple team id>]
    release_package.py zip <folder>/Jamoma <file>.zip
    release_package.py notes --version 3.0.0-alpha.1 [--changelog CHANGELOG.md]

assemble copies the macOS package folder (patchers, help, docs, media, misc, init, the .mxo bundles, support/) and adds from the Windows build
the `.mxe64` modules and `.dll` files of its `externals/` and `extensions/` folders, plus the repository's LICENSE. It leaves out what users do
not need: `__pycache__` folders, `.pyc` files, `.DS_Store`, and the stub reference pages Min writes into `docs/` (`docs/*.maxref.xml`; the
real ones are in `docs/refpages/`).

check prints one line per problem and exits with 1 if there is one (see package_problems; with --team-id also signature_problems).
zip makes the archive (macOS: ditto, keeping bundle structure, without resource forks and extended attributes, which would otherwise become
`._` files on other systems) and refuses one that holds AppleDouble entries.
notes prints the CHANGELOG.md section of a version, for the release notes.
"""

import argparse
import fnmatch
import json
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools/package"))
import check_references  # noqa: E402

#: Names of files and folders that never go into a release.
DEVELOPMENT_NAMES = ("__pycache__", "*.pyc", ".DS_Store")
#: The old bundle-identifier prefix; nothing in a release may contain it.
OLD_PREFIX = b"no.trondlossius"
#: The core library as a Windows DLL; it must lie beside every module (docs/decisions/0001-shared-state.md).
CORE_DLL = "jamoma_core.dll"
#: Folders that hold modules.
MODULE_FOLDERS = ("externals", "extensions")


def _is_development(name):
    """True for a file or folder name that is left out of a release."""
    return any(fnmatch.fnmatch(name, pattern) for pattern in DEVELOPMENT_NAMES)


def _ignore(folder, names):
    """shutil.copytree filter: development files, and the stub reference pages directly in docs/."""
    left_out = {name for name in names if _is_development(name)}
    if pathlib.Path(folder).name == "docs":
        left_out |= {name for name in names if name.endswith(".maxref.xml")}
    return left_out


def assemble(mac, windows, out):
    """Builds <out>/Jamoma from the macOS package folder and the Windows build's module folders; returns the new folder."""
    mac, windows, out = pathlib.Path(mac), pathlib.Path(windows), pathlib.Path(out)
    pkg = out / "Jamoma"
    if pkg.exists():
        shutil.rmtree(pkg)
    shutil.copytree(mac, pkg, symlinks=True, ignore=_ignore)
    for folder in MODULE_FOLDERS:
        source = windows / folder
        if not source.is_dir():
            continue
        (pkg / folder).mkdir(parents=True, exist_ok=True)
        for item in sorted(source.iterdir()):
            if item.suffix in (".mxe64", ".dll"):
                shutil.copy2(item, pkg / folder / item.name)
    shutil.copy2(ROOT / "LICENSE", pkg / "LICENSE")
    return pkg


def package_problems(pkg, version):
    """Returns what is wrong with an assembled package, one text per problem (empty if nothing).

    Checks: every module exists for macOS (.mxo) and Windows (.mxe64); the core DLL lies beside the Windows modules; the macOS core library is
    in support/; package-info.json has the version; LICENSE is there; no development files; nothing contains the old bundle prefix; every file a
    patcher refers to is in the package.
    """
    pkg = pathlib.Path(pkg)
    problems = []
    for folder in MODULE_FOLDERS:
        path = pkg / folder
        mac = {p.stem for p in path.glob("*.mxo")}
        win = {p.stem for p in path.glob("*.mxe64")}
        for name in sorted(mac - win):
            problems.append(f"{folder}/{name}: macOS only (no {name}.mxe64)")
        for name in sorted(win - mac):
            problems.append(f"{folder}/{name}: Windows only (no {name}.mxo)")
        if win and not (path / CORE_DLL).exists():
            problems.append(f"{folder}: Windows modules without {CORE_DLL} beside them")
    if not (pkg / "support/libjamoma_core.dylib").exists():
        problems.append("support/libjamoma_core.dylib is missing")
    try:
        found = json.loads((pkg / "package-info.json").read_text(encoding="utf-8")).get("version")
        if found != version:
            problems.append(f"package-info.json has version {found}, expected {version}")
    except (OSError, ValueError) as error:
        problems.append(f"package-info.json cannot be read: {error}")
    if not (pkg / "LICENSE").exists():
        problems.append("LICENSE is missing")
    for path in sorted(pkg.rglob("*")):
        relative = path.relative_to(pkg)
        if _is_development(path.name):
            problems.append(f"{relative}: development file")
        elif path.is_file() and not path.is_symlink() and OLD_PREFIX in path.read_bytes():
            problems.append(f"{relative}: contains {OLD_PREFIX.decode()}")
    for kind, name, source in check_references.missing_references(str(pkg)):
        problems.append(f"{source}: {kind} {name} is not in the package")
    return problems


def _mach_o_items(pkg):
    """The signed items of a macOS package: the core library first, then every bundle."""
    pkg = pathlib.Path(pkg)
    items = sorted(pkg.glob("support/*.dylib"))
    for folder in MODULE_FOLDERS:
        items += sorted((pkg / folder).glob("*.mxo"))
    return items


def signature_problems(pkg, team_id):
    """Returns the items that are not validly signed with a Developer ID of the team, a secure timestamp and the hardened runtime."""
    problems = []
    for item in _mach_o_items(pkg):
        relative = item.relative_to(pkg)
        verify = subprocess.run(["codesign", "--verify", "--strict", str(item)], capture_output=True, text=True)
        if verify.returncode != 0:
            problems.append(f"{relative}: signature does not verify: {verify.stderr.strip()}")
            continue
        details = subprocess.run(["codesign", "-dv", "--verbose=4", str(item)], capture_output=True, text=True).stderr
        if "Authority=Developer ID Application" not in details or f"TeamIdentifier={team_id}" not in details:
            problems.append(f"{relative}: not signed with the Developer ID of team {team_id}")
        if "Timestamp=" not in details:
            problems.append(f"{relative}: signature has no secure timestamp")
        if not re.search(r"flags=0x[0-9a-f]+\([^)]*runtime", details):
            problems.append(f"{relative}: hardened runtime is not on")
    return problems


def make_zip(pkg, archive):
    """Zips the package folder (with the folder itself at the top) without extended attributes; returns the archive's path."""
    pkg, archive = pathlib.Path(pkg), pathlib.Path(archive)
    if archive.exists():
        archive.unlink()
    subprocess.run(["ditto", "-c", "-k", "--norsrc", "--noextattr", "--keepParent", str(pkg), str(archive)], check=True)
    return archive


def zip_problems(archive):
    """Returns the AppleDouble entries (`._*`, `__MACOSX/`) of a zip, which must not reach users, one text per entry."""
    import zipfile
    with zipfile.ZipFile(archive) as z:
        return [f"{name}: AppleDouble entry in the zip" for name in z.namelist()
                if name.startswith("__MACOSX/") or pathlib.PurePosixPath(name).name.startswith("._")]


def changelog_section(text, version):
    """Returns the body of the `## <version>` section of a changelog (up to the next `## ` heading), without surrounding blank lines."""
    match = re.search(rf"^## {re.escape(version)}\b[^\n]*\n(.*?)(?=^## |\Z)", text, re.MULTILINE | re.DOTALL)
    if not match:
        raise ValueError(f"no section for {version}")
    return match.group(1).strip()


def main(argv):
    """Runs the command given on the command line; returns the exit code."""
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    a = commands.add_parser("assemble")
    a.add_argument("--mac", required=True)
    a.add_argument("--windows", required=True)
    a.add_argument("--out", required=True)
    c = commands.add_parser("check")
    c.add_argument("package")
    c.add_argument("--version", required=True)
    c.add_argument("--team-id")
    z = commands.add_parser("zip")
    z.add_argument("package")
    z.add_argument("archive")
    n = commands.add_parser("notes")
    n.add_argument("--version", required=True)
    n.add_argument("--changelog", default=str(ROOT / "CHANGELOG.md"))
    args = parser.parse_args(argv)
    if args.command == "assemble":
        print(assemble(args.mac, args.windows, args.out))
        return 0
    if args.command == "check":
        problems = package_problems(args.package, args.version)
        if args.team_id:
            problems += signature_problems(args.package, args.team_id)
        for problem in problems:
            print(problem)
        return 1 if problems else 0
    if args.command == "zip":
        problems = zip_problems(make_zip(args.package, args.archive))
        for problem in problems:
            print(problem)
        return 1 if problems else 0
    print(changelog_section(pathlib.Path(args.changelog).read_text(encoding="utf-8"), args.version))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
