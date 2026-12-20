# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of common_grid: the assertions of a test share one width and the columns of the grid stand at the same x in every step."""
import unittest

import common_grid as G


def assertion(i, x, y, w, name="Jamoma/Modular/x/%s"):
    """A test.assert box."""
    return {"box": {"id": i, "maxclass": "newobj", "text": "test.assert " + (name % i), "patching_rect": [x, y, w, 22.0], "numinlets": 1, "numoutlets": 0}}


def toggle(i, x, y):
    """A toggle."""
    return {"box": {"id": i, "maxclass": "toggle", "patching_rect": [x, y, 24.0, 24.0], "numinlets": 1, "numoutlets": 1}}


def line(a, b):
    return {"patchline": {"source": [a, 0], "destination": [b, 0]}}


def grid_patcher():
    """Two steps with a grid of two columns each; the columns and widths differ from step to step."""
    boxes = [toggle("t1", 83, 100), assertion("a1", 83, 140, 300.0), toggle("t2", 693, 100), assertion("a2", 693, 140, 301.0),
             toggle("t3", 48, 300), assertion("a3", 48, 340, 352.0), toggle("t4", 746, 300), assertion("a4", 746, 340, 300.0)]
    return {"rect": [0, 0, 1200, 800], "boxes": boxes, "lines": [line("t1", "a1"), line("t2", "a2"), line("t3", "a3"), line("t4", "a4")]}


class CommonGridTests(unittest.TestCase):
    """common_grid on a small grid."""

    def rects(self, p):
        return {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}

    def test_every_assertion_gets_the_widest_width(self):
        p = grid_patcher()
        G.common_grid(p)
        r = self.rects(p)
        self.assertEqual({r[i][2] for i in ("a1", "a2", "a3", "a4")}, {352.0})

    def test_the_columns_stand_at_the_same_x_in_every_step(self):
        p = grid_patcher()
        G.common_grid(p)
        r = self.rects(p)
        self.assertEqual(r["a1"][0], r["a3"][0])
        self.assertEqual(r["a2"][0], r["a4"][0])
        self.assertGreaterEqual(r["a2"][0], r["a1"][0] + 352.0)
        self.assertLess(r["a1"][0], r["a2"][0])

    def test_a_toggle_moves_with_its_assertion(self):
        p = grid_patcher()
        before = self.rects(p)
        G.common_grid(p)
        r = self.rects(p)
        for t, a in (("t1", "a1"), ("t2", "a2"), ("t3", "a3"), ("t4", "a4")):
            self.assertEqual(r[a][0] - r[t][0], before[a][0] - before[t][0])

    def test_nothing_else_moves_and_no_box_gets_a_new_row(self):
        p = grid_patcher()
        before = self.rects(p)
        G.common_grid(p)
        for i, rect in self.rects(p).items():
            self.assertEqual(rect[1], before[i][1])

    def test_a_patcher_without_assertions_is_left_alone(self):
        p = {"rect": [0, 0, 1200, 800], "boxes": [toggle("t", 10, 10)], "lines": []}
        self.assertEqual(G.common_grid(p), 0)


    def test_per_column_widths_keep_the_columns_in_place_but_each_column_has_its_own_width(self):
        p = grid_patcher()
        p["boxes"][5]["box"]["patching_rect"][2] = 500.0  # a3, in the left column
        G.common_grid(p, per_column=True)
        r = self.rects(p)
        self.assertEqual({r[i][2] for i in ("a1", "a3")}, {500.0})
        self.assertEqual({r[i][2] for i in ("a2", "a4")}, {301.0})
        self.assertEqual(r["a1"][0], r["a3"][0])
        self.assertEqual(r["a2"][0], r["a4"][0])
        self.assertGreaterEqual(r["a2"][0], r["a1"][0] + 500.0)


if __name__ == "__main__":
    unittest.main()
