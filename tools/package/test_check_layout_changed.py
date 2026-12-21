# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""The layout check of changed patchers: a new patcher must be clean, a changed one must not get worse."""

import json
import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import check_layout_changed as c  # noqa: E402


def box(i, x, y, w=60):
    return {"box": {"id": i, "maxclass": "newobj", "text": "t b", "numinlets": 1, "numoutlets": 1, "outlettype": [""], "patching_rect": [x, y, w, 22]}}


def patcher(boxes, lines=(), rect=None):
    return json.dumps({"patcher": {**({"rect": rect} if rect else {}), "boxes": boxes, "lines": [{"patchline": {"source": [a, 0], "destination": [b, 0]}} for a, b in lines]}})


CLEAN = patcher([box("a", 10, 10), box("b", 10, 80)], [("a", "b")])
OVERLAP = patcher([box("a", 10, 10), box("b", 20, 15)], [("a", "b")])
UPWARD = patcher([box("a", 10, 80), box("b", 10, 10)], [("a", "b")])


WIDE_TOP = patcher([box("a", 10, 10, 1500)], rect=[0, 0, 1200, 800])
TALL_TOP = patcher([box("a", 10, 10), box("b", 10, 900), {"box": {"id": "scroll_padding", "maxclass": "comment", "text": "", "numinlets": 1, "numoutlets": 0, "patching_rect": [10, 2000, 20, 20]}}], rect=[0, 0, 1200, 800])
PAD_SUB = {"box": {"id": "scroll_padding", "maxclass": "comment", "text": "", "numinlets": 1, "numoutlets": 0, "patching_rect": [1540, 20, 20, 20]}}
SUB_RIGHT = json.dumps({"patcher": {"rect": [0, 0, 1200, 800], "boxes": [{"box": {"id": "s", "maxclass": "newobj", "text": "p s", "numinlets": 1, "numoutlets": 0, "patching_rect": [10, 10, 40, 22], "patcher": json.loads(patcher([box("a", 10, 10, 1500), PAD_SUB], rect=[0, 0, 600, 400]))["patcher"]}}], "lines": []}})
SUB_BOTH = json.dumps({"patcher": {"rect": [0, 0, 1200, 800], "boxes": [{"box": {"id": "s", "maxclass": "newobj", "text": "p s", "numinlets": 1, "numoutlets": 0, "patching_rect": [10, 10, 40, 22], "patcher": json.loads(patcher([box("a", 10, 10, 1500), box("b", 10, 900)], rect=[0, 0, 600, 400]))["patcher"]}}], "lines": []}})


class ScrollingTests(unittest.TestCase):
    def test_the_top_level_of_a_test_may_scroll_down(self):
        self.assertIsNone(c.verdict(None, c.totals_of_text(TALL_TOP, True)))

    def test_the_top_level_of_a_test_must_not_scroll_right(self):
        self.assertIn("scrolling", c.verdict(None, c.totals_of_text(WIDE_TOP, True)))

    def test_a_scrolling_patcher_needs_padding_at_the_end(self):
        self.assertIn("scrolling 1", c.verdict(None, c.totals_of_text(patcher([box("a", 10, 10), box("b", 10, 900)], rect=[0, 0, 1200, 800]), True)))

    def test_a_subpatcher_may_scroll_in_one_direction(self):
        self.assertIsNone(c.verdict(None, c.totals_of_text(SUB_RIGHT, True)))

    def test_a_subpatcher_must_not_scroll_in_both_directions(self):
        self.assertIn("scrolling", c.verdict(None, c.totals_of_text(SUB_BOTH, True)))

    def test_scrolling_is_not_checked_outside_tests(self):
        self.assertIsNone(c.verdict(None, c.totals_of_text(WIDE_TOP, False)))


class AssertionWidthTests(unittest.TestCase):
    NAME = "test.assert Jamoma/Modular/some_module/a_long_name_of_an_assertion_that_is_one_word_and_does_not_wrap"

    def assertion(self, width, lines):
        """A test patcher with one assertion of the given width and linecount."""
        b = box("a", 10, 10, width)
        b["box"]["text"] = self.NAME
        b["box"]["maxclass"] = "newobj"
        if lines > 1:
            b["box"]["linecount"] = lines
        return patcher([b], rect=[0, 0, 1200, 800])

    def test_a_box_narrower_than_its_longest_word_is_a_violation(self):
        self.assertIn("assertion width 1", c.verdict(None, c.totals_of_text(self.assertion(200, 2), True)))

    def test_a_box_of_the_right_size_passes(self):
        width, lines = c.tidy_test.assertion_size(self.NAME)
        self.assertIsNone(c.verdict(None, c.totals_of_text(self.assertion(width, lines), True)))

    def test_a_wider_box_with_the_matching_linecount_passes(self):
        """Rule 43: a grid has one common width, so a box may be wider than its own text needs."""
        width, lines = c.tidy_test.assertion_size(self.NAME)
        wide = width + 80
        self.assertIsNone(c.verdict(None, c.totals_of_text(self.assertion(wide, c.layout_style.wrapped_lines(self.NAME, wide)), True)))

    def test_a_wider_box_with_a_linecount_that_does_not_match_is_a_violation(self):
        width, lines = c.tidy_test.assertion_size(self.NAME)
        self.assertIn("assertion width 1", c.verdict(None, c.totals_of_text(self.assertion(width + 400, 9), True)))


class WrappedBoxTests(unittest.TestCase):
    """Max sizes a box from its linecount, not from the height in the file: overlaps are measured with what Max draws."""

    def stacked(self, linecount):
        top = {"id": "a", "maxclass": "newobj", "text": "j.return x", "patching_rect": [10.0, 10.0, 475.0, 22.0], "linecount": linecount}
        below = {"id": "b", "maxclass": "newobj", "text": "print", "patching_rect": [10.0, 33.0, 60.0, 22.0]}
        return {"rect": [0, 0, 600, 200], "boxes": [{"box": top}, {"box": below}], "lines": []}

    def test_a_box_of_three_lines_saved_one_line_high_overlaps_what_stands_below_it(self):
        self.assertEqual(c.totals(self.stacked(3))[0], 1)

    def test_a_box_of_one_line_does_not(self):
        self.assertEqual(c.totals(self.stacked(1))[0], 0)


class LayoutCheckTests(unittest.TestCase):
    def test_a_clean_new_patcher_passes(self):
        self.assertIsNone(c.verdict(None, c.totals_of_text(CLEAN)))

    def test_a_new_patcher_with_an_overlap_fails(self):
        self.assertIn("overlaps 1", c.verdict(None, c.totals_of_text(OVERLAP)))

    def test_a_new_patcher_with_an_upward_cord_fails(self):
        self.assertIn("upward cords 1", c.verdict(None, c.totals_of_text(UPWARD)))

    def test_a_changed_patcher_that_gets_worse_fails(self):
        self.assertIn("worse", c.verdict(c.totals_of_text(CLEAN), c.totals_of_text(OVERLAP)))

    def test_an_old_problem_that_stays_does_not_block(self):
        self.assertIsNone(c.verdict(c.totals_of_text(OVERLAP), c.totals_of_text(OVERLAP)))

    def test_a_patcher_that_gets_better_passes(self):
        self.assertIsNone(c.verdict(c.totals_of_text(OVERLAP), c.totals_of_text(CLEAN)))

    def test_text_that_is_not_a_patcher_fails(self):
        self.assertEqual("not a readable patcher", c.verdict(None, c.totals_of_text("{}")))



class FitBeatsStraightTests(unittest.TestCase):
    """Rule 20: a patcher that no longer exceeds its window may have up to FIT_ALLOWANCE more upward cords, never more overlaps or crossings."""

    def test_allowance_buys_upward_cords_only_when_a_window_is_saved(self):
        allow = c.layout_style.FIT_ALLOWANCE
        before = (0, 4, 2, 0, 0, 1)
        self.assertIsNone(c.verdict(before, (0, 4, 2 + allow, 0, 0, 0)))
        self.assertIn("upward cords", c.verdict(before, (0, 4, 3 + allow, 0, 0, 0)))
        self.assertIn("upward cords", c.verdict(before, (0, 4, 3, 0, 0, 1)))
        self.assertIsNone(c.verdict(before, (0, 5, 2, 0, 0, 0)))  # crossings are advisory (decided 20 December 2026): straight cords and flow come first
        self.assertIn("overlaps", c.verdict(before, (1, 4, 2, 0, 0, 0)))
        self.assertIn("overlaps", c.verdict(before, (1, 4, 2, 0, 0, 0)))


class SplitFromTests(unittest.TestCase):
    """A test that was split from another is judged against its parent."""

    TABLE = "# new = parent\nMod/a_two.maxtest.maxpat = Mod/a_one.maxtest.maxpat\n\nMod/a_three.maxtest.maxpat=Mod/a_one.maxtest.maxpat\n"

    def test_the_table_is_read_and_comments_and_blank_lines_are_ignored(self):
        self.assertEqual(c.parse_split_from(self.TABLE), {"Mod/a_two.maxtest.maxpat": "Mod/a_one.maxtest.maxpat", "Mod/a_three.maxtest.maxpat": "Mod/a_one.maxtest.maxpat"})

    def test_a_new_file_gets_the_text_of_its_parent_as_its_base(self):
        table = c.parse_split_from(self.TABLE)
        self.assertEqual(c.baseline("Mod/a_two.maxtest.maxpat", None, table, lambda rel: "PARENT " + rel), "PARENT Mod/a_one.maxtest.maxpat")

    def test_a_file_with_a_base_of_its_own_keeps_it(self):
        table = c.parse_split_from(self.TABLE)
        self.assertEqual(c.baseline("Mod/a_two.maxtest.maxpat", "OWN", table, lambda rel: "PARENT"), "OWN")

    def test_a_file_that_is_not_in_the_table_has_no_base(self):
        self.assertIsNone(c.baseline("Mod/other.maxtest.maxpat", None, {}, lambda rel: "PARENT"))


if __name__ == "__main__":
    unittest.main()
