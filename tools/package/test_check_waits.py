# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Tests of check_waits.py."""

import unittest

import check_waits as W


def box(ident, text, y=0.0, maxclass="newobj", **extra):
    return {"box": {"id": ident, "text": text, "maxclass": maxclass, "patching_rect": [0.0, y, 60.0, 22.0], **extra}}


def cord(a, b):
    return {"patchline": {"source": [a, 0], "destination": [b, 0]}}


def step(*boxes, lines=()):
    return {"boxes": list(boxes), "lines": list(lines)}


def waiting(why, after_a_send=False):
    """A step that waits, at once or after a send, with the comment `why` next to the delay."""
    boxes = [box("in", None, maxclass="inlet"), box("w", "delay 1500", y=100.0), box("why", why, y=100.0, maxclass="comment")]
    if after_a_send:
        return step(*boxes, box("t", "t b b"), lines=[cord("in", "t"), cord("t", "w")])
    return step(*boxes, lines=[cord("in", "w")])


def test_patcher(inner, start="loadbang", model="wake%.model fx"):
    boxes = [box("s", start), box("step0", "p first", patcher=inner)]
    if model:
        boxes.append(box("m", model))
    return step(*boxes, lines=[cord("s", "step0")])


class CheckWaits(unittest.TestCase):
    def test_a_wait_for_loading_is_reported(self):
        for why in ("the model is made", "model and view are loaded", "the models finish loading",
                    "the OpenGL context is made", "everything has initialised"):
            self.assertEqual(1, len(W.problems(test_patcher(waiting(why, True)))), why)

    def test_a_wait_for_a_process_is_allowed(self):
        for why in ("the filters settle", "the ramp ends, the wait does not", "the file is opened"):
            self.assertEqual([], W.problems(test_patcher(waiting(why, True))), why)

    def test_a_test_with_a_model_does_not_open_with_a_wait(self):
        self.assertEqual(1, len(W.problems(test_patcher(waiting("the filters settle")))))

    def test_without_a_model_it_may(self):
        self.assertEqual([], W.problems(test_patcher(waiting("the message arrives"), model=None)))

    def test_after_a_ready_signal_it_may(self):
        self.assertEqual([], W.problems(test_patcher(waiting("the filters settle"), start="j.initialized /fx")))

    def test_the_model_may_be_in_a_subpatcher(self):
        patcher = test_patcher(waiting("the filters settle"), model=None)
        patcher["boxes"].append(box("f", "p fixture", patcher=step(box("m", "j.model zz"))))
        self.assertEqual(1, len(W.problems(patcher)))

    def test_the_comment_of_another_delay_does_not_count(self):
        inner = step(box("in", None, maxclass="inlet"), box("t", "t b b"), box("w0", "delay 100", y=100.0),
                     box("c0", "the ramp ends", y=100.0, maxclass="comment"), box("w1", "delay 100", y=300.0),
                     box("c1", "the module loads", y=300.0, maxclass="comment"), lines=[cord("in", "t"), cord("t", "w0")])
        self.assertEqual(1, len(W.problems(test_patcher(inner))))

    def test_a_change_may_not_add_one(self):
        bad, good = test_patcher(waiting("the model is made", True)), test_patcher(waiting("the filters settle", True))
        self.assertIsNotNone(W.verdict(good, bad))
        self.assertIsNotNone(W.verdict(None, bad))
        self.assertIsNone(W.verdict(bad, bad))
        self.assertIsNone(W.verdict(bad, good))

    def test_no_test_of_the_tree_waits_for_set_up_unless_listed(self):
        self.assertEqual(W.listed(), W.counted())


if __name__ == "__main__":
    unittest.main()
