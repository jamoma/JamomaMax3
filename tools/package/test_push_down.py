# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of push_down: upward cords are removed by moving the target (and what follows it) down, nothing else."""
import unittest

import layout_style as L
import push_down as D


def box(i, x, y, w=60.0):
    """A box with one inlet and one outlet."""
    return {"box": {"id": i, "maxclass": "newobj", "text": i, "patching_rect": [x, y, w, 22.0], "numinlets": 1, "numoutlets": 1}}


def line(a, b):
    return {"patchline": {"source": [a, 0], "destination": [b, 0]}}


class PushDownTests(unittest.TestCase):
    """push_down on small patchers."""

    def test_the_target_and_what_follows_it_move_below_the_source(self):
        p = {"rect": [0, 0, 600, 600], "boxes": [box("a", 0, 100), box("b", 0, 20), box("c", 0, 60)], "lines": [line("a", "b"), line("b", "c")]}
        self.assertGreaterEqual(L.metrics(p)[2], 1)
        D.push_down(p)
        r = {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}
        self.assertEqual(L.metrics(p)[2], 0)
        self.assertEqual(r["a"][1], 100)  # the source stays
        self.assertGreater(r["b"][1], r["a"][1] + 22)
        self.assertGreater(r["c"][1], r["b"][1] + 22)  # what follows moves with it
        self.assertEqual(L.metrics(p)[0], 0)

    def test_feedback_stays(self):
        p = {"rect": [0, 0, 600, 600], "boxes": [box("a", 0, 20), box("b", 0, 100)], "lines": [line("a", "b"), line("b", "a")]}
        before = [e["box"]["patching_rect"][1] for e in p["boxes"]]
        D.push_down(p)
        self.assertEqual([e["box"]["patching_rect"][1] for e in p["boxes"]], before)

    def test_boxes_in_the_way_are_moved_apart(self):
        p = {"rect": [0, 0, 600, 600], "boxes": [box("a", 0, 100), box("b", 0, 20), box("x", 0, 140)], "lines": [line("a", "b")]}
        D.push_down(p)
        self.assertEqual(L.metrics(p)[0], 0)


if __name__ == "__main__":
    unittest.main()
