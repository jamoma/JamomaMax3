# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of reflow: boxes that were made bigger push what lies behind them away, and nothing overlaps afterwards."""
import unittest

import reflow as R


def box(i, x, y, w, h=22.0):
    """A box with the given place and size."""
    return {"box": {"id": i, "patching_rect": [x, y, w, h]}}


class ReflowTests(unittest.TestCase):
    """make_room on small patchers."""

    def test_a_widened_box_pushes_its_right_neighbour_and_what_lies_beyond(self):
        p = {"boxes": [box("a", 0, 0, 150), box("b", 100, 0, 100), box("c", 300, 40, 50), box("d", 0, 40, 50)], "lines": []}
        R.make_room(p)
        r = {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}
        self.assertGreaterEqual(r["b"][0], 150 + R.GAP_X)
        self.assertEqual(r["c"][0] - r["b"][0], 200)  # the distance between b and c is kept
        self.assertEqual(r["d"][0], 0)  # a box left of the line stays
        self.assertIsNone(R.first_overlap(R.rects(p)))

    def test_a_taller_box_pushes_the_box_below_it_down(self):
        p = {"boxes": [box("a", 0, 0, 100, 60), box("b", 0, 40, 100), box("c", 0, 100, 100)], "lines": []}
        R.make_room(p)
        r = {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}
        self.assertGreaterEqual(r["b"][1], 60 + R.GAP_Y)
        self.assertEqual(r["c"][1] - r["b"][1], 60)
        self.assertEqual(r["a"][1], 0)

    def test_nothing_moves_when_nothing_overlaps(self):
        p = {"boxes": [box("a", 0, 0, 50), box("b", 100, 0, 50)], "lines": []}
        self.assertEqual(R.make_room(p), 0)


if __name__ == "__main__":
    unittest.main()
