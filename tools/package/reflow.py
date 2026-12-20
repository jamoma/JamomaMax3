# SPDX-License-Identifier: AGPL-3.0-or-later
"""Gives the boxes of a test room after they were made bigger (an assertion box that Rule 43 widens or makes taller), by moving what is behind them.

1. every `test.assert` box is sized (`tidy_test.wrap_assertions`);
2. while two boxes of the top level overlap, the one that lies later along the axis where their centres are further apart (in box sizes) moves away, and with it everything that lies at or beyond its edge
   (right for boxes side by side, down for boxes one above the other): the layout is stretched at that line, nothing is rearranged;
3. cords are straightened (`straighten.py`, it may widen boxes, so it comes first), `fit_width.fit` brings the result inside the window again, and the windows and padding are fitted;
4. the result is kept only if it is not worse than the file was (`check_layout_changed.verdict`) and no port order changed.

    python3 tools/package/reflow.py <test.maxtest.maxpat> ...
"""
import json
import sys

import check_layout_changed as C
import fit_width as F
import pad_scrolling as P
import straighten as S
import tidy_test as T

GAP_X = 20.0
GAP_Y = 14.0


def rects(patcher):
    """The boxes that count, with their rectangles."""
    return [b for b in F.content_boxes(patcher)] + [e["box"] for e in patcher["boxes"] if e["box"].get("id") == F.NOTE_ID]


def first_overlap(boxes):
    """(a, b, overlap in x, overlap in y) of the first two overlapping boxes (a is the one further left or higher), or None."""
    for i, a in enumerate(boxes):
        ra = a["patching_rect"]
        for b in boxes[i + 1:]:
            rb = b["patching_rect"]
            ox = min(ra[0] + ra[2], rb[0] + rb[2]) - max(ra[0], rb[0])
            oy = min(ra[1] + ra[3], rb[1] + rb[3]) - max(ra[1], rb[1])
            if ox > 0 and oy > 0:
                return (a, b, ox, oy)
    return None


def make_room(patcher, limit=500):
    """Step 2: stretches the top level at the lines where boxes overlap. Returns the number of moves."""
    moves = 0
    boxes = rects(patcher)
    while moves < limit:
        found = first_overlap(boxes)
        if not found:
            break
        a, b, ox, oy = found
        ra, rb = a["patching_rect"], b["patching_rect"]
        nx = abs((ra[0] + ra[2] / 2) - (rb[0] + rb[2] / 2)) / ((ra[2] + rb[2]) / 2)
        ny = abs((ra[1] + ra[3] / 2) - (rb[1] + rb[3] / 2)) / ((ra[3] + rb[3]) / 2)
        if ny > nx:  # one above the other (their centres are further apart across than along, measured in box sizes), else side by side
            first, second = (a, b) if ra[1] <= rb[1] else (b, a)
            f, s = first["patching_rect"], second["patching_rect"]
            d = f[1] + f[3] + GAP_Y - s[1]
            for x in boxes:
                if x["patching_rect"][1] >= s[1] - 0.01 and x is not first:
                    x["patching_rect"][1] += d
            axis = 1
        else:
            first, second = (a, b) if ra[0] <= rb[0] else (b, a)
            f, s = first["patching_rect"], second["patching_rect"]
            d = f[0] + f[2] + GAP_X - s[0]
            for x in boxes:
                if x["patching_rect"][0] >= s[0] - 0.01 and x is not first:
                    x["patching_rect"][0] += d
            axis = 0
        for e in patcher.get("lines", []):
            mp = e["patchline"].get("midpoints")
            if mp:
                del e["patchline"]["midpoints"]
        moves += 1
    return moves


def reflow_data(data):
    """Steps 1 to 3 on the data of a test; returns the number of overlap moves."""
    top = data["patcher"]
    T.wrap_assertions(top)
    S.straighten_all(top)  # before the room is made and the width fitted: it widens boxes
    n = make_room(top)
    F.fit(top)
    P.pad_all(top)
    return n


def reflow(path):
    """Reflows one file in place, keeps it only if it is not worse; returns a report line."""
    original = open(path).read()
    before = C.totals(json.loads(original)["patcher"], True, True)
    data = json.loads(original)
    try:
        n = reflow_data(data)
        text = json.dumps(data, indent=1)
        after = C.totals(json.loads(text)["patcher"], True, True)
        why = C.verdict(before, after) or ("interface order changed" if C.port_problems_of_text(original, text) else None)
    except Exception as error:  # noqa: BLE001
        return "%s: kept as it was (%r)" % (path, error)
    if why:
        return "%s: kept as it was (%s)" % (path, why)
    open(path, "w").write(text)
    return "%s: %d move(s); %s -> %s" % (path, n, before, after)


if __name__ == "__main__":
    for p in sys.argv[1:]:
        print(reflow(p))
