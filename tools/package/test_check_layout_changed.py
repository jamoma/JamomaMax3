# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""The layout check of changed patchers: a new patcher must be clean, a changed one must not get worse."""

import json
import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import check_layout_changed as c  # noqa: E402


def box(i, x, y, w=60):
    return {"box": {"id": i, "maxclass": "newobj", "text": "t b", "numinlets": 1, "numoutlets": 1, "outlettype": [""], "patching_rect": [x, y, w, 22]}}


def patcher(boxes, lines=()):
    return json.dumps({"patcher": {"boxes": boxes, "lines": [{"patchline": {"source": [a, 0], "destination": [b, 0]}} for a, b in lines]}})


CLEAN = patcher([box("a", 10, 10), box("b", 10, 80)], [("a", "b")])
OVERLAP = patcher([box("a", 10, 10), box("b", 20, 15)], [("a", "b")])
UPWARD = patcher([box("a", 10, 80), box("b", 10, 10)], [("a", "b")])


class LayoutCheckTests(unittest.TestCase):
    def test_a_clean_new_patcher_passes(self):
        self.assertIsNone(c.verdict(None, c.totals_of_text(CLEAN)))

    def test_a_new_patcher_with_an_overlap_fails(self):
        self.assertIn("overlaps 1", c.verdict(None, c.totals_of_text(OVERLAP)))

    def test_a_new_patcher_with_an_upward_cord_fails(self):
        self.assertIn("upward cords 1", c.verdict(None, c.totals_of_text(UPWARD)))

    def test_a_changed_patcher_that_gets_worse_fails(self):
        self.assertIn("worse", c.verdict(c.totals_of_text(CLEAN), c.totals_of_text(OVERLAP)))

    def test_an_old_problem_that_stays_does_not_block(self):
        self.assertIsNone(c.verdict(c.totals_of_text(OVERLAP), c.totals_of_text(OVERLAP)))

    def test_a_patcher_that_gets_better_passes(self):
        self.assertIsNone(c.verdict(c.totals_of_text(OVERLAP), c.totals_of_text(CLEAN)))

    def test_text_that_is_not_a_patcher_fails(self):
        self.assertEqual("not a readable patcher", c.verdict(None, c.totals_of_text("{}")))


if __name__ == "__main__":
    unittest.main()
