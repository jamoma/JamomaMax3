"""Tests of straighten.py: a straightened cord must never change the order of a subpatcher's ports (Max numbers them by position)."""
import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(__file__))
import straighten  # noqa: E402


def box(i, kind, x, y, text=None, ins=1, outs=1):
    """A box of a patcher for the tests."""
    b = {"id": i, "maxclass": kind, "patching_rect": [x, y, 60.0, 22.0], "numinlets": ins, "numoutlets": outs}
    if text:
        b["text"] = text
    return {"box": b}


def cord(a, b):
    """A cord from the outlet 0 of a to the inlet 0 of b."""
    return {"patchline": {"source": [a, 0], "destination": [b, 0]}}


class StraightenKeepsPortOrder(unittest.TestCase):
    """The outlets stay in their order, whatever the cords would gain."""

    def test_outlets_keep_their_order(self):
        patcher = {"boxes": [box("a", "newobj", 300.0, 20.0, "t b"), box("b", "newobj", 20.0, 20.0, "t b"),
                             box("left", "outlet", 20.0, 100.0, None, 1, 0), box("right", "outlet", 200.0, 100.0, None, 1, 0)],
                   "lines": [cord("a", "left"), cord("b", "right")]}
        before = straighten.port_order({e["box"]["id"]: e["box"] for e in patcher["boxes"]})
        straighten.straighten(patcher)
        after = straighten.port_order({e["box"]["id"]: e["box"] for e in patcher["boxes"]})
        self.assertEqual(before, after)


if __name__ == "__main__":
    unittest.main()
