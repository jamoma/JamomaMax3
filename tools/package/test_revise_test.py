"""Tests of revise_test.py: which tests must keep their fixture on the top level."""
import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(__file__))
import revise_test  # noqa: E402


def patcher(*texts):
    """A test patcher with one newobj per text."""
    return {"patcher": {"boxes": [{"box": {"id": "b%d" % i, "maxclass": "newobj", "text": t}} for i, t in enumerate(texts)]}}


class FixtureOnTop(unittest.TestCase):
    """`j.init` initialises the models of its own patcher level only."""

    def test_j_init_with_a_model_keeps_the_fixture_on_top(self):
        self.assertTrue(revise_test.needs_fixture_on_top(patcher("j.init", "j.model m", "test.terminate")))

    def test_without_j_init_the_fixture_may_move(self):
        self.assertFalse(revise_test.needs_fixture_on_top(patcher("loadbang", "j.model m", "test.terminate")))

    def test_j_init_alone_is_no_reason(self):
        self.assertFalse(revise_test.needs_fixture_on_top(patcher("j.init", "test.terminate")))


if __name__ == "__main__":
    unittest.main()
