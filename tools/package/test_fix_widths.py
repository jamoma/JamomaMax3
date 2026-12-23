# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of fix_widths: boxes get the width of their text plus the padding (rule 19), and nothing else changes."""
import unittest

import fix_widths as W


def box(text, w=62.6, cls="newobj", n_in=1):
    """A box with the given text and width."""
    return {"box": {"id": "a", "maxclass": cls, "text": text, "patching_rect": [10.0, 20.0, w, 22.0], "numinlets": n_in, "numoutlets": 1}}


class FixWidthsTests(unittest.TestCase):
    """fix_widths on single boxes."""

    def test_a_short_box_shrinks_to_text_plus_padding(self):
        p = {"boxes": [box("r s_inL")], "lines": []}
        W.fix_widths(p)
        w = p["boxes"][0]["box"]["patching_rect"][2]
        self.assertLess(w, 55)
        self.assertGreater(w, 38)
        self.assertEqual(p["boxes"][0]["box"]["patching_rect"][:2], [10.0, 20.0])

    def test_a_box_never_gets_narrower_than_its_ports_need(self):
        p = {"boxes": [box("-~", n_in=2)], "lines": []}
        W.fix_widths(p)
        self.assertGreaterEqual(p["boxes"][0]["box"]["patching_rect"][2], W.MIN_WIDTH)

    def test_long_attribute_boxes_and_other_classes_are_left_alone(self):
        p = {"boxes": [box("j.parameter foo @type decimal", 300.0), box("hello", 200.0, cls="comment")], "lines": []}
        W.fix_widths(p)
        self.assertEqual([e["box"]["patching_rect"][2] for e in p["boxes"]], [300.0, 200.0])


if __name__ == "__main__":
    unittest.main()
