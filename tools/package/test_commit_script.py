# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""cmake/JamomaCommit.cmake writes the commit that is being built into a header, for the message Max shows at start."""

import os
import pathlib
import subprocess
import tempfile
import unittest

SCRIPT = pathlib.Path(__file__).resolve().parents[2] / "cmake" / "JamomaCommit.cmake"


class CommitScriptTests(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.root = pathlib.Path(folder.name)
        self.source = self.root / "source"
        self.source.mkdir()
        self.header = self.root / "out" / "jamoma_commit.hpp"
        # git must not find a repository above the temporary folder
        self.env = dict(os.environ, GIT_CEILING_DIRECTORIES=str(self.root.resolve()))

    def git(self, *args):
        settings = ["-c", "user.name=test", "-c", "user.email=test@example.invalid", "-c", "commit.gpgsign=false"]
        return subprocess.run(["git", *settings, *args], cwd=self.source, env=self.env, check=True, capture_output=True,
                              text=True).stdout.strip()

    def commit_one_file(self):
        self.git("init", "-q")
        (self.source / "file.txt").write_text("one\n", encoding="utf-8")
        self.git("add", "file.txt")
        self.git("commit", "-q", "-m", "one")
        return self.git("rev-parse", "--short=11", "HEAD")

    def run_script(self, *options):
        subprocess.run(["cmake", f"-DSOURCE_DIR={self.source}", f"-DOUTPUT={self.header}", *options, "-P", str(SCRIPT)], env=self.env,
                       check=True, capture_output=True)
        return self.header.read_text(encoding="utf-8")

    def run_script_requiring_a_clean_commit(self):
        return subprocess.run(["cmake", f"-DSOURCE_DIR={self.source}", f"-DOUTPUT={self.header}", "-DREQUIRE_CLEAN=ON", "-P", str(SCRIPT)],
                              env=self.env, capture_output=True, text=True)

    def test_names_the_commit(self):
        commit = self.commit_one_file()
        self.assertIn(f'#define JAMOMA_COMMIT "{commit}"\n', self.run_script())

    def test_marks_a_changed_file_with_a_plus(self):
        commit = self.commit_one_file()
        (self.source / "file.txt").write_text("two\n", encoding="utf-8")
        self.assertIn(f'#define JAMOMA_COMMIT "{commit}+"\n', self.run_script())

    def test_a_file_git_does_not_follow_is_no_change(self):
        commit = self.commit_one_file()
        (self.source / "notes.txt").write_text("mine\n", encoding="utf-8")
        self.assertIn(f'#define JAMOMA_COMMIT "{commit}"\n', self.run_script())

    def test_is_empty_without_a_repository(self):
        self.assertIn('#define JAMOMA_COMMIT ""\n', self.run_script())

    def test_a_release_build_refuses_a_changed_file(self):
        self.commit_one_file()
        (self.source / "file.txt").write_text("two\n", encoding="utf-8")
        result = self.run_script_requiring_a_clean_commit()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("uncommitted", result.stderr)

    def test_a_release_build_refuses_a_build_without_a_commit(self):
        result = self.run_script_requiring_a_clean_commit()
        self.assertNotEqual(result.returncode, 0)

    def test_a_release_build_accepts_a_clean_commit(self):
        commit = self.commit_one_file()
        self.assertEqual(self.run_script_requiring_a_clean_commit().returncode, 0)
        self.assertIn(f'#define JAMOMA_COMMIT "{commit}"\n', self.header.read_text(encoding="utf-8"))

    def test_leaves_the_header_alone_when_nothing_changed(self):
        self.commit_one_file()
        self.run_script()
        os.utime(self.header, (1000000, 1000000))
        self.run_script()
        self.assertEqual(self.header.stat().st_mtime, 1000000)


if __name__ == "__main__":
    unittest.main()
