# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""scripts/sign-macos.sh, run with stand-ins for codesign and xcrun under macOS's own bash (3.2)."""

import os
import pathlib
import shutil
import stat
import subprocess
import sys
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
SCRIPT = ROOT / "scripts/sign-macos.sh"


@unittest.skipUnless(sys.platform == "darwin" and pathlib.Path("/bin/bash").exists(), "the script runs on macOS")
class SignScriptTests(unittest.TestCase):
    def setUp(self):
        self.tmp = pathlib.Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.tmp)
        self.bin = self.tmp / "bin"
        self.bin.mkdir()
        self.calls = self.tmp / "calls.txt"

    def stub(self, name, body):
        """Puts a stand-in command on the PATH that records its arguments and runs body."""
        path = self.bin / name
        path.write_text(f'#!/bin/bash\necho "{name} $*" >> "{self.calls}"\n{body}\n', encoding="utf-8")
        path.chmod(path.stat().st_mode | stat.S_IEXEC)

    def run_script(self, *args, **env):
        environment = dict(os.environ, PATH=f"{self.bin}:{os.environ['PATH']}", **env)
        environment.pop("SIGN_KEYCHAIN", None)
        environment.update(env)
        return subprocess.run(["/bin/bash", str(SCRIPT), *args], env=environment, capture_output=True, text=True)

    def test_signs_without_a_named_keychain(self):
        self.stub("codesign", "exit 0")
        pkg = self.tmp / "Jamoma"
        (pkg / "externals/j.model.mxo").mkdir(parents=True)
        result = self.run_script("sign", str(pkg), SIGN_IDENTITY="Developer ID Application: Test (ABCDE12345)")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("--options runtime", self.calls.read_text())

    def test_a_rejected_notarisation_still_fetches_the_log(self):
        self.stub("xcrun", 'if [ "$2" = submit ]; then echo \'{"id": "abc", "status": "Invalid"}\'; exit 1; fi\n'
                           'if [ "$2" = log ]; then echo "{}" > "${@: -1}"; fi\nexit 0')
        archive = self.tmp / "J.zip"
        archive.write_text("zip")
        log = self.tmp / "log.json"
        result = self.run_script("notarize", str(archive), str(log), APPLE_ID="a@example.invalid", APPLE_TEAM_ID="ABCDE12345",
                                 APPLE_APP_PASSWORD="x")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("Invalid", result.stderr)
        self.assertTrue(log.exists(), self.calls.read_text())


if __name__ == "__main__":
    unittest.main()
