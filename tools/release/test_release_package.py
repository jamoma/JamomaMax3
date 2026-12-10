# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Tests of release_package.py: one package from the macOS and Windows builds, and the checks a release must pass."""

import json
import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import release_package  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parents[2]
VERSION = "3.0.0-alpha.1"


def touch(path, text=""):
    """Creates a file (and its folders) holding text."""
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


class Trees(unittest.TestCase):
    """Fake macOS and Windows builds in a temporary folder; empty files stand for binaries."""

    def setUp(self):
        self.tmp = pathlib.Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.tmp)
        self.mac = self.tmp / "mac/Jamoma"
        self.win = self.tmp / "win"
        self.out = self.tmp / "out"
        for name in ("j.model", "j.in~"):
            touch(self.mac / f"externals/{name}.mxo/Contents/MacOS/{name}")
            touch(self.win / f"externals/{name}.mxe64")
        touch(self.win / "externals/jamoma_core.dll")
        touch(self.mac / "extensions/j.loader.mxo/Contents/MacOS/j.loader")
        touch(self.win / "extensions/j.loader.mxe64")
        touch(self.win / "extensions/jamoma_core.dll")
        touch(self.mac / "support/libjamoma_core.dylib")
        touch(self.mac / "help/j.model.maxhelp", json.dumps({"patcher": {"boxes": []}}))
        touch(self.mac / "package-info.json", json.dumps({"name": "Jamoma", "version": VERSION}))
        touch(self.mac / "docs/refpages/j.model.maxref.xml", "<c74object/>")

    def assembled(self):
        """Assembles the fake trees and returns the Jamoma folder."""
        return release_package.assemble(self.mac, self.win, self.out)


class AssembleTests(Trees):
    def test_assemble_takes_both_platforms(self):
        pkg = self.assembled()
        self.assertEqual(pkg, self.out / "Jamoma")
        for path in ("externals/j.model.mxo/Contents/MacOS/j.model", "externals/j.model.mxe64", "externals/jamoma_core.dll",
                     "extensions/j.loader.mxo/Contents/MacOS/j.loader", "extensions/j.loader.mxe64", "extensions/jamoma_core.dll",
                     "support/libjamoma_core.dylib", "help/j.model.maxhelp", "docs/refpages/j.model.maxref.xml"):
            self.assertTrue((pkg / path).exists(), path)

    def test_assemble_leaves_out_development_files(self):
        touch(self.mac / "misc/__pycache__/x.cpython-312.pyc")
        touch(self.mac / "misc/tool.pyc")
        touch(self.mac / "help/.DS_Store")
        touch(self.mac / "docs/j.model.maxref.xml", "<stub/>")
        pkg = self.assembled()
        for path in ("misc/__pycache__", "misc/tool.pyc", "help/.DS_Store", "docs/j.model.maxref.xml"):
            self.assertFalse((pkg / path).exists(), path)
        self.assertEqual((pkg / "LICENSE").read_text(encoding="utf-8"), (ROOT / "LICENSE").read_text(encoding="utf-8"))

    def test_clean_package_has_no_problems(self):
        self.assertEqual(release_package.package_problems(self.assembled(), VERSION), [])


class ProblemTests(Trees):
    def test_external_for_one_platform_only_is_a_problem(self):
        touch(self.mac / "externals/j.view.mxo/Contents/MacOS/j.view")
        problems = release_package.package_problems(self.assembled(), VERSION)
        self.assertTrue(any("j.view" in p for p in problems), problems)

    def test_windows_module_without_core_dll_is_a_problem(self):
        (self.win / "extensions/jamoma_core.dll").unlink()
        problems = release_package.package_problems(self.assembled(), VERSION)
        self.assertTrue(any("extensions" in p and "jamoma_core.dll" in p for p in problems), problems)

    def test_version_mismatch_is_a_problem(self):
        problems = release_package.package_problems(self.assembled(), "3.0.0-alpha.2")
        self.assertTrue(any("3.0.0-alpha.2" in p for p in problems), problems)

    def test_old_bundle_prefix_is_a_problem(self):
        touch(self.mac / "externals/j.model.mxo/Contents/Info.plist", "<string>no.trondlossius.jamoma.j.model</string>")
        problems = release_package.package_problems(self.assembled(), VERSION)
        self.assertTrue(any("no.trondlossius" in p for p in problems), problems)

    def test_development_file_in_package_is_a_problem(self):
        pkg = self.assembled()
        touch(pkg / "help/.DS_Store")
        problems = release_package.package_problems(pkg, VERSION)
        self.assertTrue(any(".DS_Store" in p for p in problems), problems)

    def test_missing_reference_is_a_problem(self):
        touch(self.mac / "help/j.view.maxhelp", json.dumps({"patcher": {"boxes": [{"box": {"maxclass": "bpatcher", "name": "nowhere.maxpat"}}]}}))
        problems = release_package.package_problems(self.assembled(), VERSION)
        self.assertTrue(any("nowhere.maxpat" in p for p in problems), problems)


class ZipTests(Trees):
    def test_archive_with_appledouble_entries_is_a_problem(self):
        import zipfile
        archive = self.tmp / "bad.zip"
        with zipfile.ZipFile(archive, "w") as z:
            z.writestr("Jamoma/package-info.json", "{}")
            z.writestr("Jamoma/._package-info.json", "")
            z.writestr("__MACOSX/Jamoma/._x", "")
        problems = release_package.zip_problems(archive)
        self.assertEqual(len(problems), 2, problems)

    @unittest.skipUnless(sys.platform == "darwin", "ditto and xattr exist on macOS only")
    def test_zip_leaves_out_extended_attributes(self):
        import zipfile
        pkg = self.assembled()
        subprocess.run(["xattr", "-w", "org.jamoma.test", "1", str(pkg / "package-info.json")], check=True)
        archive = release_package.make_zip(pkg, self.tmp / "Jamoma.zip")
        names = zipfile.ZipFile(archive).namelist()
        self.assertIn("Jamoma/package-info.json", names)
        self.assertEqual(release_package.zip_problems(archive), [], names)


@unittest.skipUnless(sys.platform == "darwin", "codesign exists on macOS only")
class SignatureTests(unittest.TestCase):
    def test_signature_problems_reports_ad_hoc_signing(self):
        built = ROOT / "package/Jamoma/externals/j.pass.mxo"
        if not built.exists():
            self.skipTest("no built bundle")
        tmp = pathlib.Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, tmp)
        pkg = tmp / "Jamoma"
        shutil.copytree(built, pkg / "externals/j.pass.mxo", symlinks=True)
        subprocess.run(["codesign", "-s", "-", "-f", str(pkg / "externals/j.pass.mxo")], check=True, capture_output=True)
        problems = release_package.signature_problems(pkg, "ABCDE12345")
        self.assertTrue(any("j.pass.mxo" in p and "Developer ID" in p for p in problems), problems)


class ChangelogTests(unittest.TestCase):
    TEXT = "# Changelog\n\n## Unreleased\n\n## 3.0.0-alpha.1 (2026-12-20)\n\nFirst alpha.\n\n- A\n\n## 0.7.0\n\n- old\n"

    def test_section_is_cut_at_the_next_heading(self):
        self.assertEqual(release_package.changelog_section(self.TEXT, VERSION), "First alpha.\n\n- A")

    def test_changelog_has_a_section_for_the_version(self):
        version = json.loads((ROOT / "package/Jamoma/package-info.json").read_text(encoding="utf-8"))["version"]
        section = release_package.changelog_section((ROOT / "CHANGELOG.md").read_text(encoding="utf-8"), version)
        self.assertTrue(section)
        self.assertNotIn("\n## ", section)
        # The section becomes the release notes on GitHub, where relative links do not resolve.
        self.assertNotRegex(section, r"\]\((?!https?://)")

    def test_missing_section_is_an_error(self):
        with self.assertRaises(ValueError):
            release_package.changelog_section(self.TEXT, "9.9.9")


if __name__ == "__main__":
    unittest.main()
