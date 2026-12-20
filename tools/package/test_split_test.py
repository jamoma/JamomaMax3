# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of split_test: a chain of steps is cut into pieces, each with its own start, stop, fixture and the results of its steps."""
import unittest

import split_test as S


def box(i, text, x, y, n_in=1, n_out=1, cls="newobj"):
    """A box."""
    return {"box": {"id": i, "maxclass": cls, "text": text, "patching_rect": [x, y, 80.0, 22.0], "numinlets": n_in, "numoutlets": n_out}}


def line(a, ao, b, bi=0):
    return {"patchline": {"source": [a, ao], "destination": [b, bi]}}


def chain(names=("one", "two", "three", "four")):
    """loadbang -> p start -> steps (each with two results: toggle -> test.assert) -> p stop -> test.terminate, and a p fixture."""
    boxes = [box("lb", "loadbang", 0, 0), box("start", "p start", 0, 40), box("stop", "p stop", 0, 900), box("end", "test.terminate", 0, 940),
             box("fx", "p fixture", 400, 0), box("pad", "", 20, 2000, cls="comment")]
    lines = [line("lb", 0, "start"), line("stop", 0, "end")]
    prev = "start"
    for k, n in enumerate(names):
        sid = "s%d" % k
        boxes.append(box(sid, "p " + n, 0, 100 + 100 * k, 1, 3))
        lines.append(line(prev, 0, sid))
        for r in (1, 2):
            boxes += [box("t%d%d" % (k, r), "", 200 + 50 * r, 100 + 100 * k, 1, 1, "toggle"), box("a%d%d" % (k, r), "test.assert Jamoma/x/%s_%d" % (n, r), 200 + 50 * r, 130 + 100 * k, 1, 0)]
            lines += [line(sid, r, "t%d%d" % (k, r)), line("t%d%d" % (k, r), 0, "a%d%d" % (k, r))]
        prev = sid
    lines.append(line(prev, 0, "stop"))
    return {"rect": [0, 0, 1200, 800], "boxes": boxes, "lines": lines}


class SplitTests(unittest.TestCase):
    """split_test.split on a chain of four steps."""

    def ids(self, p):
        return {e["box"]["id"] for e in p["boxes"]}

    def test_a_piece_keeps_the_start_the_stop_the_fixture_and_only_its_steps(self):
        piece = S.split(chain(), ["two", "three"])
        ids = self.ids(piece)
        self.assertTrue({"lb", "start", "stop", "end", "fx", "s1", "s2"} <= ids)
        self.assertFalse(ids & {"s0", "s3"})

    def test_the_results_of_the_removed_steps_go_with_them(self):
        ids = self.ids(S.split(chain(), ["two", "three"]))
        self.assertTrue({"t11", "a11", "t12", "a12", "t21", "a21", "t22", "a22"} <= ids)
        self.assertFalse(ids & {"t01", "a01", "t31", "a31"})

    def test_the_chain_is_joined_again(self):
        p = S.split(chain(), ["two", "three"])
        cords = {(l["patchline"]["source"][0], l["patchline"]["source"][1], l["patchline"]["destination"][0]) for l in p["lines"]}
        self.assertIn(("start", 0, "s1"), cords)
        self.assertIn(("s1", 0, "s2"), cords)
        self.assertIn(("s2", 0, "stop"), cords)
        self.assertNotIn(("s0", 0, "s1"), cords)

    def test_no_cord_points_at_a_box_that_is_gone(self):
        p = S.split(chain(), ["three", "four"])
        ids = self.ids(p)
        for l in p["lines"]:
            self.assertIn(l["patchline"]["source"][0], ids)
            self.assertIn(l["patchline"]["destination"][0], ids)

    def test_an_unknown_step_is_an_error(self):
        with self.assertRaises(S.SplitError):
            S.split(chain(), ["nine"])

    def test_the_steps_must_follow_each_other(self):
        with self.assertRaises(S.SplitError):
            S.split(chain(), ["one", "three"])

    def test_the_original_is_not_changed(self):
        original = chain()
        S.split(original, ["two"])
        self.assertEqual(len(original["boxes"]), len(chain()["boxes"]))


if __name__ == "__main__":
    unittest.main()
