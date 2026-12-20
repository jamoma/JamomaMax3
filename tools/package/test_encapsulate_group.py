# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of encapsulate_group: repeated blocks become subpatchers with the same ports in the same order."""
import unittest

import encapsulate_group as G


def box(i, text, x, y, n_in=1, n_out=1, cls="newobj"):
    """A box with the given text, place and number of ports."""
    return {"box": {"id": i, "maxclass": cls, "text": text, "patching_rect": [x, y, 80.0, 22.0], "numinlets": n_in, "numoutlets": n_out}}


def line(a, ao, b, bi):
    return {"patchline": {"source": [a, ao], "destination": [b, bi]}}


def chains(n=3, click_left_in_one=True):
    """n identical chains (m -> snap -> send); one source and one click feed all of them. In the last chain the click stands left of the source."""
    boxes = [box("src", "soundfile~.model sf", 200, 0, 2, 3), box("click", "click~", 400, 0)]
    lines = []
    for k in range(n):
        x = 100 + 150 * k
        boxes += [box("m%d" % k, "minmax~", x, 60, 2, 2), box("sn%d" % k, "snapshot~", x, 100), box("s%d" % k, "s name_%d_min" % k, x, 140, 1, 0),
                  box("sx%d" % k, "snapshot~", x + 60, 100), box("t%d" % k, "s name_%d_max" % k, x + 60, 140, 1, 0)]
        lines += [line("m%d" % k, 0, "sn%d" % k, 0), line("sn%d" % k, 0, "s%d" % k, 0), line("m%d" % k, 1, "sx%d" % k, 0), line("sx%d" % k, 0, "t%d" % k, 0)]
        if click_left_in_one and k == n - 1:
            boxes[1]["box"]["patching_rect"][0] = 50  # the click stands left of the source for this block
        lines += [line("src", 0, "m%d" % k, 0), line("click", 0, "m%d" % k, 1)]
    return {"rect": [0, 0, 1200, 800], "boxes": boxes, "lines": lines}


class EncapsulateGroupTests(unittest.TestCase):
    """find_repeats and encapsulate_repeats on small patchers."""

    def test_finds_the_repeated_chains_and_not_the_sources(self):
        kinds = G.find_repeats(chains(3), hub_degree=3)
        self.assertEqual(len(kinds), 1)
        self.assertEqual(len(kinds[0]), 3)
        self.assertTrue(all(len(m) == 5 for m in kinds[0]))
        self.assertTrue(all("src" not in m.values() and "click" not in m.values() for m in kinds[0]))

    def test_every_block_has_the_same_ports_in_the_same_order(self):
        p = chains(3)
        G.HUB_DEGREE = 3
        try:
            made = G.encapsulate_repeats(p)
        finally:
            G.HUB_DEGREE = 4
        self.assertEqual(len(made), 3)
        subs = [e["box"] for e in p["boxes"] if "patcher" in e["box"]]
        self.assertEqual({b["numinlets"] for b in subs}, {2})
        self.assertEqual({b["numoutlets"] for b in subs}, {0})
        for line_ in p["lines"]:
            s, d = line_["patchline"]["source"], line_["patchline"]["destination"]
            if s[0] == "src":
                self.assertEqual(d[1], 0)  # the signal always goes to the first inlet
            if s[0] == "click":
                self.assertEqual(d[1], 1)  # the click to the second, wherever it stands
        self.assertEqual(G.validate(p), [])

    def test_the_boxes_of_the_ports_stand_in_the_order_of_the_ports(self):
        p = chains(2)
        G.HUB_DEGREE = 3
        try:
            G.encapsulate_repeats(p)
        finally:
            G.HUB_DEGREE = 4
        for e in p["boxes"]:
            if "patcher" in e["box"]:
                sub = e["box"]["patcher"]
                ins = sorted((b["box"]["patching_rect"][0], b["box"]["id"]) for b in sub["boxes"] if b["box"]["maxclass"] == "inlet")
                self.assertEqual([i for _, i in ins], ["in0", "in1"])

    def test_a_box_that_feeds_several_inner_boxes_is_one_inlet(self):
        boxes = [box("src", "model", 0, 0, 1, 5)]
        lines = []
        for k in range(2):
            x = 100 + 300 * k
            boxes += [box("a%d" % k, "cos~", x, 60), box("b%d" % k, "sqrt~", x, 100), box("c%d" % k, "+~", x + 100, 60), box("d%d" % k, "snapshot~", x + 100, 100)]
            lines += [line("a%d" % k, 0, "b%d" % k, 0), line("c%d" % k, 0, "d%d" % k, 0), line("b%d" % k, 0, "d%d" % k, 0), line("src", 0, "a%d" % k, 0), line("src", 0, "c%d" % k, 0)]
        p = {"rect": [0, 0, 1200, 800], "boxes": boxes, "lines": lines}
        G.HUB_DEGREE = 3
        try:
            G.encapsulate_repeats(p)
        finally:
            G.HUB_DEGREE = 4
        self.assertEqual({e["box"]["numinlets"] for e in p["boxes"] if "patcher" in e["box"]}, {1})
        self.assertEqual(G.validate(p), [])

    def test_nothing_repeated_nothing_made(self):
        p = {"rect": [0, 0, 1200, 800], "boxes": [box("a", "cos~", 0, 0), box("b", "sqrt~", 0, 40), box("c", "+~", 0, 80)], "lines": [line("a", 0, "b", 0), line("b", 0, "c", 0)]}
        self.assertEqual(G.encapsulate_repeats(p), [])


if __name__ == "__main__":
    unittest.main()


def relay_patcher(pairs=5):
    """A main chain of four boxes and `pairs` two-box relays that nothing connects to it."""
    boxes = [box("a", "cos~", 0, 0), box("b", "sqrt~", 0, 40), box("c", "+~", 0, 80), box("d", "snapshot~", 0, 120)]
    lines = [line("a", 0, "b", 0), line("b", 0, "c", 0), line("c", 0, "d", 0)]
    for k in range(pairs):
        boxes += [box("r%d" % k, "r s_%d" % k, 300, 40 * k), box("s%d" % k, "j.send /x/%d" % k, 300, 40 * k + 22)]
        lines.append(line("r%d" % k, 0, "s%d" % k, 0))
    return {"rect": [0, 0, 1200, 800], "boxes": boxes, "lines": lines}


class SeparateTests(unittest.TestCase):
    """encapsulate_separate: what is not connected to the main flow becomes one subpatcher without ports."""

    def test_the_unconnected_pairs_become_one_subpatcher_with_no_ports(self):
        p = relay_patcher()
        name = G.encapsulate_separate(p)
        self.assertEqual(name, "relays")
        subs = [e["box"] for e in p["boxes"] if "patcher" in e["box"]]
        self.assertEqual(len(subs), 1)
        self.assertEqual((subs[0]["numinlets"], subs[0]["numoutlets"]), (0, 0))
        self.assertEqual(len(subs[0]["patcher"]["boxes"]), 10)
        self.assertEqual(len(p["boxes"]), 5)  # the four of the main flow and the subpatcher
        self.assertEqual(len(p["lines"]), 3)
        self.assertEqual(G.validate(p), [])

    def test_a_few_unconnected_boxes_stay_where_they_are(self):
        p = relay_patcher(pairs=2)
        self.assertIsNone(G.encapsulate_separate(p))
        self.assertEqual(len(p["boxes"]), 8)

    def test_comments_and_the_initialiser_stay_on_the_level(self):
        p = relay_patcher()
        p["boxes"].append(box("i", "j.init", 600, 0))
        p["boxes"].append(box("n", "a note", 600, 40, cls="comment"))
        G.encapsulate_separate(p)
        ids = {e["box"]["id"] for e in p["boxes"]}
        self.assertIn("i", ids)
        self.assertIn("n", ids)


def step_file(tmp, pairs=4):
    """A test patcher on disk: one step (inlet, `pairs` chains r -> route -> t -> int, one outlet) under a starter, as a test has them."""
    sub_boxes = [box("in", "", 20, 10, 0, 1, "inlet")]
    sub_lines = []
    for k in range(pairs):
        x = 20 + 140 * k
        sub_boxes += [box("r%d" % k, "r from_model", x, 60), box("ro%d" % k, "route v%d" % k, x, 100, 1, 2), box("t%d" % k, "t b", x, 140, 1, 1), box("i%d" % k, "int", x, 180, 2, 1)]
        sub_lines += [line("r%d" % k, 0, "ro%d" % k, 0), line("ro%d" % k, 0, "t%d" % k, 0), line("t%d" % k, 0, "i%d" % k, 0), line("in", 0, "i%d" % k, 1)]
    sub_boxes.append(box("out", "", 20, 260, 1, 0, "outlet"))
    sub_lines += [line("i%d" % k, 0, "out", 0) for k in range(pairs)]
    sub = {"box": {"id": "step", "maxclass": "newobj", "text": "p a_step", "numinlets": 1, "numoutlets": 1, "patching_rect": [30.0, 100.0, 60.0, 22.0],
                   "patcher": {"rect": [0, 0, 700, 400], "boxes": sub_boxes, "lines": sub_lines}}}
    top = {"patcher": {"rect": [0, 0, 700, 400], "boxes": [box("go", "loadbang", 30, 20, 0, 1), sub, box("end", "test.terminate", 30, 160, 1, 0)],
                       "lines": [line("go", 0, "step", 0), line("step", 0, "end", 0)]}}
    import json
    path = tmp + "/a.maxtest.maxpat"
    json.dump(top, open(path, "w"))
    return path


class StepTests(unittest.TestCase):
    """apply_to_steps: a step that repeats the same chain gets it as one named block, with its own inlet and outlet in the same order."""

    def test_the_repeated_chains_of_a_step_become_blocks_and_the_step_keeps_its_ports(self):
        import json
        import tempfile
        with tempfile.TemporaryDirectory() as tmp:
            path = step_file(tmp)
            report = G.apply_to_steps(path)
            data = json.load(open(path))
            step = next(e["box"] for e in data["patcher"]["boxes"] if e["box"].get("text") == "p a_step")
            self.assertEqual((step["numinlets"], step["numoutlets"]), (1, 1))
            self.assertLess(len(step["patcher"]["boxes"]), 18, report)
            self.assertEqual(G.validate(step["patcher"]), [])
