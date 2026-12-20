# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of grid_test.py (rules 38 and 40)."""
import unittest

import grid_test as G
import layout_style as L


def box(i, text, x, y, w=60.0, cls="newobj", **kw):
    b = {"id": i, "maxclass": cls, "text": text, "patching_rect": [x, y, w, 22.0], "numinlets": 1, "numoutlets": 1}
    b.update(kw)
    return {"box": b}


def line(a, ao, b, bi=0):
    return {"patchline": {"source": [a, ao], "destination": [b, bi]}}


def chain(results=6, name="Jamoma/Modular/x/basic/result_number_"):
    boxes = [box("start", "loadbang", 10, 10), box("step0", "p one", 10, 60, patcher={"boxes": [], "lines": []}, numoutlets=results + 1),
             box("end", "test.terminate", 10, 400)]
    lines = [line("start", 0, "step0"), line("step0", 0, "end")]
    for k in range(results):
        boxes += [box("t%d" % k, "", 10 + 40 * k, 120, 24, cls="toggle"), box("a%d" % k, "test.assert " + name + str(k), 10 + 40 * k, 160, 60)]
        lines += [line("step0", k + 1, "t%d" % k), line("t%d" % k, 0, "a%d" % k)]
    return {"patcher": {"rect": [0, 0, 600, 400], "boxes": boxes, "lines": lines}}


def overlaps(patcher):
    return L.metrics(patcher)[0]


class GridTests(unittest.TestCase):
    def test_no_overlaps_and_within_the_window(self):
        out = G.grid_test(chain(12))["patcher"]
        self.assertEqual(overlaps(out), 0)
        right = max(e["box"]["patching_rect"][0] + e["box"]["patching_rect"][2] for e in out["boxes"])
        self.assertLessEqual(right, 1200.0)

    def test_first_result_at_the_top_right_and_rows_fill_right_to_left(self):
        out = G.grid_test(chain(6))["patcher"]
        pos = {e["box"]["id"]: e["box"]["patching_rect"] for e in out["boxes"]}
        # outlets fire right to left: the last outlet (t5) runs first
        self.assertGreaterEqual(pos["a5"][0], pos["a4"][0])
        self.assertLessEqual(pos["a5"][1], pos["a0"][1])

    def test_assertion_is_as_wide_as_its_longest_word(self):
        out = G.grid_test(chain(2, "x" * 60))["patcher"]
        a = next(e["box"] for e in out["boxes"] if e["box"]["id"] == "a0")
        self.assertGreaterEqual(a["patching_rect"][2], L.char_width("x") * 60)

    def test_several_starters_before_the_first_step_are_one_flow(self):
        data = chain(3)
        top = data["patcher"]
        top["boxes"] = [e for e in top["boxes"] if e["box"]["id"] != "start"] + [
            box("s1", "j.initialized /a", 10, 10), box("s2", "j.initialized /b", 100, 10), box("bar", "counter 1 2", 10, 30), box("sel", "sel 2", 10, 50)]
        top["lines"] = [l for l in top["lines"] if l["patchline"]["source"][0] != "start"] + [
            line("s1", 0, "bar"), line("s2", 0, "bar"), line("bar", 0, "sel"), line("sel", 0, "step0")]
        out = G.grid_test(data)["patcher"]
        pos = {e["box"]["id"]: e["box"]["patching_rect"] for e in out["boxes"]}
        self.assertLess(pos["sel"][1], pos["step0"][1])
        self.assertLess(pos["bar"][1], pos["sel"][1])
        self.assertEqual(overlaps(out), 0)

    def test_a_fixture_chain_wider_than_the_window_is_laid_out_again(self):
        data = chain(2)
        top = data["patcher"]
        ids = ["f%d" % k for k in range(9)]
        top["boxes"] += [box(i, "r name_%d" % k, 10 + 220 * k, 600, 200) for k, i in enumerate(ids)]
        top["lines"] += [line(ids[k], 0, ids[k + 1]) for k in range(8)]
        out = G.grid_test(data)["patcher"]
        right = max(e["box"]["patching_rect"][0] + e["box"]["patching_rect"][2] for e in out["boxes"])
        self.assertLessEqual(right, 1200.0)
        self.assertEqual(overlaps(out), 0)

    def test_other_shapes_are_kept(self):
        data = chain(2)
        data["patcher"]["boxes"] = [e for e in data["patcher"]["boxes"] if e["box"]["id"] != "step0"]
        with self.assertRaises(G.Skip):
            G.grid_test(data)


if __name__ == "__main__":
    unittest.main()
