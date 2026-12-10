# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""The description of the package, package/Jamoma/package-info.json, says what is true of it."""

import json
import pathlib
import re
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]


class PackageInfoTests(unittest.TestCase):
    def setUp(self):
        self.info = json.loads((ROOT / "package/Jamoma/package-info.json").read_text(encoding="utf-8"))

    def test_name_is_the_folder_name_max_needs(self):
        self.assertEqual(self.info["name"], "Jamoma")

    def test_version_is_the_version_of_the_cmake_project_and_of_the_core(self):
        cmake = (ROOT / "CMakeLists.txt").read_text(encoding="utf-8")
        project = re.search(r"project\(JamomaMax3 VERSION ([0-9.]+)", cmake).group(1)
        label = re.search(r'set\(JAMOMA_PRERELEASE "([^"]*)"\)', cmake).group(1)
        full = project + ("-" + label if label else "")
        core = re.search(r'Version\{(\d+), (\d+), (\d+), "([^"]*)"\}', (ROOT / "core/src/version.cpp").read_text(encoding="utf-8")).groups()
        core_full = ".".join(core[:3]) + ("-" + core[3] if core[3] else "")
        self.assertEqual((self.info["version"], core_full), (full, full))

    def test_macos_and_windows(self):
        self.assertEqual(sorted(self.info["os"]), ["macintosh", "windows"])
        self.assertEqual(sorted(self.info["os"]["macintosh"]["platform"]), ["aarch64", "x64"])
        self.assertEqual(self.info["os"]["windows"]["platform"], ["x64"])

    def test_needs_max_9(self):
        self.assertEqual(self.info["max_version_min"], "9.0")


if __name__ == "__main__":
    unittest.main()
