# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Tests of open_help.py that need no Max."""

import unittest

import open_help


class QuitDriver(unittest.TestCase):
    def test_every_cord_joins_two_boxes_of_the_driver(self):
        """A cord to a removed box makes Max log 'patchcord destination not found', which fails the help check."""
        patcher = open_help.quit_driver()["patcher"]
        ids = {b["box"]["id"] for b in patcher["boxes"]}
        for line in patcher["lines"]:
            self.assertIn(line["patchline"]["source"][0], ids)
            self.assertIn(line["patchline"]["destination"][0], ids)

    def test_it_can_still_quit_max(self):
        patcher = open_help.quit_driver()["patcher"]
        ends = {(l["patchline"]["source"][0], l["patchline"]["destination"][0]) for l in patcher["lines"]}
        self.assertTrue({("obj-4", "obj-5"), ("obj-5", "obj-6")} <= ends)


if __name__ == "__main__":
    unittest.main()
