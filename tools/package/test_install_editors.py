# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""scripts/install-editors.sh puts the editor packages where TextMate and Sublime Text look for them (macOS)."""

import os
import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
SCRIPT = ROOT / "scripts/install-editors.sh"
EDITORS = ROOT / "package/Jamoma/misc/editors"
TEXTMATE = "Library/Application Support/TextMate/Pristine Copy/Bundles/Jamoma.tmbundle"
SUBLIME = "Library/Application Support/Sublime Text/Packages/Jamoma"
RECORD = ".jamoma-installed"


def contents(folder):
    """The files of a folder with what they hold, without the record of the script and the files of the Finder."""
    return {p.relative_to(folder).as_posix(): p.read_bytes() for p in sorted(folder.rglob("*"))
            if p.is_file() and p.name not in (RECORD, ".DS_Store")}


@unittest.skipUnless(sys.platform == "darwin", "the script is for macOS")
class InstallEditorsTests(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.home = pathlib.Path(folder.name) / "home with spaces"
        self.source = pathlib.Path(folder.name) / "editors"
        shutil.copytree(EDITORS, self.source)
        for application in ("TextMate", "Sublime Text/Packages"):
            (self.home / "Library/Application Support" / application).mkdir(parents=True)
        self.textmate, self.sublime = self.home / TEXTMATE, self.home / SUBLIME
        self.snippet = "cue.sublime-snippet"

    def run_script(self, *arguments):
        env = dict(os.environ, HOME=str(self.home), JAMOMA_EDITORS=str(self.source))
        return subprocess.run(["bash", str(SCRIPT), *arguments], env=env, capture_output=True, text=True)

    def installed(self):
        result = self.run_script()
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        return result.stdout

    def test_installs_both(self):
        self.installed()
        self.assertEqual(contents(self.textmate), contents(self.source / "textmate/Jamoma.tmbundle"))
        self.assertEqual(contents(self.sublime), contents(self.source / "sublime/Jamoma"))

    def test_leaves_out_an_editor_that_is_not_there(self):
        shutil.rmtree(self.home / "Library/Application Support/TextMate")
        said = self.installed()
        self.assertFalse((self.home / "Library/Application Support/TextMate").exists())
        self.assertIn("TextMate: not found", said)
        self.assertTrue(self.sublime.is_dir())

    def test_says_when_there_is_nothing_to_do(self):
        self.installed()
        self.assertEqual(self.installed().count("up to date"), 2)

    def test_replaces_a_copy_that_it_installed_and_nobody_changed(self):
        self.installed()
        (self.source / "sublime/Jamoma" / self.snippet).write_text("newer", encoding="utf-8")
        (self.source / "sublime/Jamoma/clipmode.sublime-snippet").unlink()
        (self.sublime / ".DS_Store").write_bytes(b"finder")
        self.installed()
        self.assertEqual(contents(self.sublime), contents(self.source / "sublime/Jamoma"))

    def test_does_not_overwrite_a_changed_copy_unless_told_to(self):
        self.installed()
        (self.sublime / self.snippet).write_text("mine", encoding="utf-8")
        result = self.run_script()
        self.assertEqual(result.returncode, 1)
        self.assertIn("--force", result.stdout)
        self.assertEqual((self.sublime / self.snippet).read_text(encoding="utf-8"), "mine")
        self.assertEqual(self.run_script("--force").returncode, 0)
        self.assertEqual(contents(self.sublime), contents(self.source / "sublime/Jamoma"))

    def test_does_not_overwrite_a_file_added_to_a_copy(self):
        self.installed()
        (self.textmate / "Snippets/mine.tmSnippet").write_text("mine", encoding="utf-8")
        (self.source / "textmate/Jamoma.tmbundle/info.plist").write_text("newer", encoding="utf-8")
        self.assertEqual(self.run_script().returncode, 1)
        self.assertTrue((self.textmate / "Snippets/mine.tmSnippet").is_file())

    def test_does_not_overwrite_a_different_copy_that_something_else_made(self):
        self.sublime.mkdir()
        (self.sublime / self.snippet).write_text("from elsewhere", encoding="utf-8")
        self.assertEqual(self.run_script().returncode, 1)
        self.assertEqual((self.sublime / self.snippet).read_text(encoding="utf-8"), "from elsewhere")
        self.assertTrue(self.textmate.is_dir())  # the other editor is installed all the same

    def test_takes_over_a_copy_that_is_already_the_same(self):
        shutil.copytree(self.source / "sublime/Jamoma", self.sublime)
        self.installed()
        (self.source / "sublime/Jamoma" / self.snippet).write_text("newer", encoding="utf-8")
        self.installed()
        self.assertEqual((self.sublime / self.snippet).read_text(encoding="utf-8"), "newer")

    def test_refuses_an_argument_it_does_not_know(self):
        self.assertEqual(self.run_script("--frce").returncode, 2)
        self.assertFalse(self.sublime.exists())


if __name__ == "__main__":
    unittest.main()
