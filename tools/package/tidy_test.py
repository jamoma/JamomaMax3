#!/usr/bin/env python3
"""Tidy a test patcher after its layout is made: wrap long assertions, straighten cords, fit the windows, pad what scrolls.

    python3 tools/package/tidy_test.py <test.maxtest.maxpat> ...

1. every `test.assert` box wraps at LONG_ATTRIBUTE_WIDTH (the width and `linecount` agree);
2. cords are made straight where that costs nothing (straighten.py, rule 5);
3. every window is at most 1200 x 800 and as wide as its content when it scrolls down (rule 39);
4. every patcher that scrolls gets its padding box (rule 41).
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import layout_style as L  # noqa: E402
import pad_scrolling as P  # noqa: E402
import straighten as S  # noqa: E402


def assertion_size(text):
    """(width, linecount) of a test.assert box: one line if it fits in LONG_ATTRIBUTE_WIDTH, else that wide, but never narrower than
    its longest word (Max wraps at spaces only, so a long name is cut off in a narrower box)."""
    one_line = float(sum(L.char_width(c) for c in text) + 8)
    if one_line <= L.LONG_ATTRIBUTE_WIDTH:
        return round(one_line, 1), 1
    word = max(sum(L.char_width(c) for c in w) for w in text.split(" "))
    width = round(max(L.LONG_ATTRIBUTE_WIDTH, word + 16.0), 1)
    return width, L.wrapped_lines(text, width)


def wrap_assertions(patcher):
    """Size every test.assert box of a patcher and of the patchers inside it (see assertion_size). A box that gets wider keeps its left edge."""
    for e in patcher.get("boxes", []):
        b = e["box"]
        if "patcher" in b:
            wrap_assertions(b["patcher"])
        if b.get("text", "").startswith("test.assert "):
            r = b["patching_rect"]
            w, lines = assertion_size(b["text"])
            b["patching_rect"] = [r[0], r[1], w, round(22.0 + L.LINE_HEIGHT * (lines - 1), 1)]
            if lines > 1:
                b["linecount"] = lines
            else:
                b.pop("linecount", None)


def tidy(path):
    """Tidy one file; returns a report line."""
    data = json.load(open(path))
    top = data["patcher"]
    wrap_assertions(top)
    straight = S.straighten_all(top)
    P.pad_all(top)
    json.dump(data, open(path, "w"), indent=1)
    return "%s: %d cord(s) made straight, metrics %s" % (os.path.basename(path), straight, L.metrics(top))


if __name__ == "__main__":
    for p in sys.argv[1:]:
        print(tidy(p))
