"""Tests of encapsulate_fixture.py: what stays on the top level and what moves into p fixture."""
import json
import os
import tempfile
import unittest

import encapsulate_fixture as e


def box(i, text, cls="newobj", x=10, y=10):
    """A box with the given id and text."""
    return {"box": {"id": i, "maxclass": cls, "text": text, "numinlets": 1, "numoutlets": 1, "patching_rect": [x, y, 80, 22]}}


def line(a, b):
    """A cord from the outlet 0 of a to the inlet 0 of b."""
    return {"patchline": {"source": [a, 0], "destination": [b, 0]}}


def write(boxes, lines):
    """Write a test patcher to a temporary file and return its path."""
    fd, path = tempfile.mkstemp(suffix=".maxtest.maxpat")
    with os.fdopen(fd, "w") as f:
        json.dump({"patcher": {"rect": [0, 0, 600, 400], "boxes": boxes, "lines": lines}}, f)
    return path


class EncapsulateFixtureTests(unittest.TestCase):
    def test_the_fixture_moves_into_a_subpatcher_and_the_assertions_stay(self):
        path = write([box("a", "loadbang"), box("t", "", "toggle", 10, 40), box("s", "test.assert x", y=70), box("m", "r mod", y=200), box("n", "s mod", y=240)], [line("m", "n"), line("t", "s")])
        self.assertIn("2 boxes into p fixture", e.encapsulate(path))
        top = json.load(open(path))["patcher"]
        texts = [b["box"].get("text") for b in top["boxes"]]
        self.assertIn("p fixture", texts)
        self.assertNotIn("r mod", texts)
        self.assertIn("test.assert x", texts)

    def test_a_cord_between_fixture_and_the_rest_stops_the_move(self):
        path = write([box("a", "loadbang"), box("m", "r mod", y=200)], [line("a", "m")])
        self.assertIn("NOT changed", e.encapsulate(path))
        self.assertEqual(len(json.load(open(path))["patcher"]["boxes"]), 2)


if __name__ == "__main__":
    unittest.main()
