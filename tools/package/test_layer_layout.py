# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of layer_layout: every cord runs down, the main flow is straight, fan-out targets stand in the order of the outlets."""
import unittest

import layer_layout as Y
import layout_style as L


def box(i, x, y, n_out=1, w=60.0):
    """A box with one inlet."""
    return {"box": {"id": i, "maxclass": "newobj", "text": i, "patching_rect": [x, y, w, 22.0], "numinlets": 2, "numoutlets": n_out}}


def line(a, ao, b, bi=0):
    return {"patchline": {"source": [a, ao], "destination": [b, bi]}}


class LayerLayoutTests(unittest.TestCase):
    """layer_layout on small patchers."""

    def test_every_cord_runs_down_whatever_the_old_positions(self):
        p = {"boxes": [box("a", 0, 300, 2), box("b", 0, 0), box("c", 90, 10), box("d", 0, 120)], "lines": [line("a", 0, "b"), line("a", 1, "c"), line("b", 0, "d"), line("c", 0, "d", 1)]}
        Y.layer_layout(p)
        self.assertEqual(L.metrics(p)[2], 0)
        self.assertEqual(L.metrics(p)[0], 0)

    def test_targets_stand_in_the_order_of_the_outlets_and_the_main_flow_is_straight(self):
        p = {"boxes": [box("a", 0, 0, 2), box("right", 0, 90), box("left", 200, 90), box("after", 300, 200)], "lines": [line("a", 1, "right"), line("a", 0, "left"), line("left", 0, "after")]}
        Y.layer_layout(p)
        r = {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}
        self.assertLess(r["left"][0], r["right"][0])
        self.assertEqual(r["after"][0] + r["after"][2] / 2, r["left"][0] + r["left"][2] / 2)

    def test_feedback_is_not_made_to_go_down(self):
        p = {"boxes": [box("a", 0, 0), box("b", 0, 100)], "lines": [line("a", 0, "b"), line("b", 0, "a", 1)]}
        self.assertEqual(Y.layer_layout(p), 2)
        r = {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}
        self.assertLess(r["a"][1], r["b"][1])


class BandTests(unittest.TestCase):
    def test_a_source_of_another_column_is_never_wrapped_below_it(self):
        boxes = [box("model", 0, 0, 1, 80.0), box("start", 400, 300, 1, 40.0), box("click", 400, 340, 1, 40.0)]
        lines = [line("start", 0, "click")]
        for k in range(4):
            boxes.append(box("m%d" % k, 100 * k, 200, 1, 80.0))
            lines += [line("model", 0, "m%d" % k), line("click", 0, "m%d" % k, 1)]
        p = {"boxes": boxes, "lines": lines}
        Y.layer_layout(p, width=300.0)
        self.assertEqual(L.metrics(p)[2], 0)


class ColumnsTests(unittest.TestCase):
    def test_a_click_that_is_itself_fed_does_not_become_the_main_feeder(self):
        p = self.patch()
        p["boxes"].append(box("start", 500, 0))
        p["lines"].append(line("start", 0, "click"))
        Y.layer_layout(p, groups={"mt1": "m", "mt2": "m", "mt3": "m", "mt4": "m", "dl": "m", "dr": "m"})
        r = self.rects(p)
        for name in ("t1", "t2", "t3", "t4"):
            self.assertEqual(r["m" + name][0], r[name][0])
        self.assertEqual(L.metrics(p)[2], 0)

    """The shape of the soundfile fixture: a model, a click, tones under the model, measures under the tones, two measures fed by the sources directly."""

    def patch(self):
        boxes = [box("model", 0, 0, 2, 80.0), box("click", 500, 300, 1, 40.0)]
        lines = []
        for k, (name, outlet) in enumerate((("t1", 0), ("t2", 0), ("t3", 1), ("t4", 1))):
            boxes += [box(name, 100 * k, 150), box("m" + name, 100 * k, 150 + 30 * k)]
            lines += [line("model", outlet, name), line(name, 0, "m" + name, 0), line("click", 0, "m" + name, 1)]
        for k, name in enumerate(("dl", "dr")):
            boxes.append(box(name, 700 + 50 * k, 20))
            lines += [line("model", k, name, 0), line("click", 0, name, 1)]
        return {"boxes": boxes, "lines": lines}

    def rects(self, p):
        return {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}

    def test_a_measure_stands_straight_under_its_tone_and_the_measures_share_a_row(self):
        p = self.patch()
        Y.layer_layout(p, groups={"mt1": "m", "mt2": "m", "mt3": "m", "mt4": "m", "dl": "m", "dr": "m"})
        r = self.rects(p)
        for name in ("t1", "t2", "t3", "t4"):
            self.assertEqual(r["m" + name][0], r[name][0])
            self.assertGreater(r["m" + name][1], r[name][1])
        self.assertEqual(len({round(r[i][1]) for i in ("mt1", "mt2", "mt3", "mt4", "dl", "dr")}), 1)
        self.assertEqual(L.metrics(p)[2], 0)

    def test_the_source_with_many_targets_hangs_just_above_them_and_beyond_them(self):
        p = self.patch()
        Y.layer_layout(p, groups={"mt1": "m", "mt2": "m", "mt3": "m", "mt4": "m", "dl": "m", "dr": "m"})
        r = self.rects(p)
        self.assertGreater(r["click"][0], max(r[i][0] for i in ("mt1", "mt2", "mt3", "mt4", "dl", "dr")))
        self.assertEqual(r["click"][1], r["t1"][1])  # in the row above its targets, not in the first row

    def test_boxes_fed_from_far_up_stand_beside_the_source_so_no_cord_runs_over_a_box(self):
        p = self.patch()
        Y.layer_layout(p, groups={"mt1": "m", "mt2": "m", "mt3": "m", "mt4": "m", "dl": "m", "dr": "m"})
        r = self.rects(p)
        self.assertLess(max(r["dl"][0], r["dr"][0]), min(r[i][0] for i in ("t1", "t2", "t3", "t4")))
        self.assertEqual(L.metrics(p)[2], 0)


if __name__ == "__main__":
    unittest.main()


class TuckTests(unittest.TestCase):
    """tuck_sources: the feeders of a box stand above its inlets, a source of many stands above its rightmost target."""

    def rects(self, p):
        return {e["box"]["id"]: e["box"]["patching_rect"] for e in p["boxes"]}

    def test_the_second_feeder_of_a_box_stands_above_its_other_inlet(self):
        model = box("model", 0, 200, 1, 215.0)
        model["box"]["numinlets"] = 2
        p = {"boxes": [box("rl", 0, 0), box("sl", 0, 80), model, box("rr", 900, 0), box("sr", 900, 80)],
             "lines": [line("rl", 0, "sl"), line("sl", 0, "model", 0), line("rr", 0, "sr"), line("sr", 0, "model", 1)]}
        Y.tuck_sources(p)
        r = self.rects(p)
        self.assertEqual(r["sl"][0], r["model"][0])
        self.assertGreater(r["sr"][0] + r["sr"][2], r["model"][0] + r["model"][2] - 70)
        self.assertLess(r["sr"][0], r["model"][0] + r["model"][2])
        self.assertEqual(r["rr"][0], r["sr"][0])

    def test_a_source_of_many_stands_above_its_rightmost_target_a_little_above_the_row(self):
        boxes = [box("src", 800, 0, 1, 40.0)]
        lines = []
        for k in range(3):
            boxes.append(box("t%d" % k, 100 * k, 300))
            lines.append(line("src", 0, "t%d" % k))
        p = {"boxes": boxes, "lines": lines}
        Y.tuck_sources(p)
        r = self.rects(p)
        self.assertEqual(r["src"][0], r["t2"][0])
        self.assertLess(r["src"][1] + r["src"][3], r["t2"][1])
        self.assertGreater(r["src"][1], 200)
