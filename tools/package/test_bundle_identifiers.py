# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Every macOS bundle of the package is identified as org.jamoma.<bundle name>, never by the author's own domain."""

import pathlib
import plistlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
PACKAGE = ROOT / "package/Jamoma"


class BundleIdentifierTests(unittest.TestCase):
    def test_the_build_sets_org_jamoma(self):
        cmake = (ROOT / "cmake/JamomaExternal.cmake").read_text(encoding="utf-8")
        self.assertNotIn("no.trondlossius", cmake)
        self.assertIn('"org.jamoma.${JE_BUNDLE_NAME}"', cmake)

    def test_every_built_bundle_is_org_jamoma(self):
        bundles = sorted(PACKAGE.glob("externals/*.mxo")) + sorted(PACKAGE.glob("extensions/*.mxo"))
        if not bundles:
            self.skipTest("no macOS bundles built")
        for bundle in bundles:
            with (bundle / "Contents/Info.plist").open("rb") as f:
                identifier = plistlib.load(f)["CFBundleIdentifier"]
            # A bundle identifier cannot hold "_" or "~": the build writes "-" and "-tilde" (j.in~ -> org.jamoma.j.in-tilde).
            self.assertEqual(identifier, "org.jamoma." + bundle.stem.replace("_", "-").replace("~", "-tilde"), bundle.name)


if __name__ == "__main__":
    unittest.main()
