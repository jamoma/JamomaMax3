# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of fit_width: the width of a test's top level is brought inside its window by taking out blank space only."""
import unittest

import fit_width as F


def box(i, x, y, w=100):
    """A box of the given place and width."""
    return {"box": {"id": i, "patching_rect": [x, y, w, 22]}}


class FitWidthTests(unittest.TestCase):
    """fit() on small patchers."""

    def test_moves_left_into_the_margin_first(self):
        p = {"rect": [0, 0, 400, 300], "boxes": [box("a", 100, 0), box("b", 300, 0)], "lines": []}
        self.assertEqual(F.fit(p), 0)
        self.assertEqual([e["box"]["patching_rect"][0] for e in p["boxes"]], [80, 280])

    def test_narrows_the_gap_between_columns(self):
        p = {"rect": [0, 0, 400, 300], "boxes": [box("a", 20, 0), box("b", 320, 40)], "lines": []}
        self.assertEqual(F.fit(p), 0)
        a, b = (e["box"]["patching_rect"] for e in p["boxes"])
        self.assertEqual(a[0], 20)
        self.assertGreaterEqual(b[0] - (a[0] + a[2]), F.MIN_GAP)
        self.assertLessEqual(b[0] + b[2], 380)

    def test_a_box_crossing_the_strip_blocks_it(self):
        p = {"rect": [0, 0, 400, 300], "boxes": [box("a", 20, 0), box("wide", 20, 40, 300), box("b", 320, 0, 150)], "lines": []}
        self.assertEqual(F.fit(p), 0)
        self.assertGreater(p["boxes"][2]["box"]["patching_rect"][1], 62)  # b could not be pulled in, so it moved below

    def test_moves_the_rightmost_column_below_when_nothing_else_helps(self):
        p = {"rect": [0, 0, 400, 300], "boxes": [box("a", 20, 0, 150), box("w", 20, 30, 150), box("b", 190, 0, 150), box("c", 360, 0, 150)], "lines": []}
        self.assertEqual(F.fit(p), 0)
        rects = {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}
        self.assertGreater(rects["c"][1], rects["w"][1] + rects["w"][3])
        self.assertEqual(rects["c"][0], F.MARGIN)
        self.assertEqual(rects["b"][1], 0)

    def test_break_points_move_with_the_boxes(self):
        p = {"rect": [0, 0, 400, 300], "boxes": [box("a", 20, 0), box("b", 320, 40)],
             "lines": [{"patchline": {"source": ["a", 0], "destination": ["b", 0], "midpoints": [330.0, 20.0]}}]}
        F.fit(p)
        self.assertEqual(p["lines"][0]["patchline"]["midpoints"][0], p["boxes"][1]["box"]["patching_rect"][0] + 10)


if __name__ == "__main__":
    unittest.main()
