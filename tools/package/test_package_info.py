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
        project = re.search(r"project\(JamomaMax3 VERSION ([0-9.]+)", (ROOT / "CMakeLists.txt").read_text(encoding="utf-8")).group(1)
        core = re.search(r"Version\{(\d+), (\d+), (\d+)\}", (ROOT / "core/src/version.cpp").read_text(encoding="utf-8")).groups()
        self.assertEqual((self.info["version"], ".".join(core)), (project, project))

    def test_only_macos_until_the_package_has_run_in_max_on_windows(self):
        self.assertEqual(list(self.info["os"]), ["macintosh"])
        self.assertEqual(sorted(self.info["os"]["macintosh"]["platform"]), ["aarch64", "x64"])

    def test_needs_max_9(self):
        self.assertEqual(self.info["max_version_min"], "9.0")


if __name__ == "__main__":
    unittest.main()
