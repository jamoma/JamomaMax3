# SPDX-License-Identifier: AGPL-3.0-or-later
"""Makes the top level of a test patcher fit across its window (rule 39) by taking out blank space, never by changing what the boxes are.

1. Everything moves left as far as the margin allows (a rigid move: cords stay as they are).
2. Still too wide: the empty vertical strips between the columns (no box crosses them) are narrowed, widest first, down to `MIN_GAP`.
The cut lines are straight, so a box keeps its row and the order of everything; only the horizontal distances shrink. Break points of cords move with the boxes.
3. Still too wide: the columns on the right, as few as possible, move below everything else as one block, keeping their layout, with the left margin as their left edge
   (a row of columns wrapped, as the grid of rule 40 wraps its rows). Cords that join the block with the rest lose their break points.
A patcher that does not fit after this is left as far as it got and reported, for the person to lay out by hand.

    python3 tools/package/fit_width.py <test.maxtest.maxpat> ...
"""
import json
import sys

import pad_scrolling as P

MARGIN = 20  # space between the content and the window edge (WINDOW_MARGIN)
MIN_GAP = 20  # the narrowest strip left between two columns


NOTE_ID = "fixture_note"  # the comment of rule 42 stands under everything, from the left margin; it does not block a strip


def content_boxes(patcher):
    """The boxes that count (the scroll padding and the fixture comment do not)."""
    return [e["box"] for e in patcher["boxes"] if "patching_rect" in e["box"] and not P.is_pad(e["box"]) and e["box"].get("id") != NOTE_ID]


def gaps_of(boxes):
    """The empty vertical strips (start, end) between the boxes, left to right."""
    spans = sorted((b["patching_rect"][0], b["patching_rect"][0] + b["patching_rect"][2]) for b in boxes)
    out, reach = [], spans[0][1]
    for left, right in spans[1:]:
        if left > reach:
            out.append((reach, left))
        reach = max(reach, right)
    return out


def shift_of(x, cuts):
    """How far a point at x moves left, given the (start, end, taken) strips narrowed."""
    return sum(min(taken, max(0.0, x - start)) if x < end else taken for start, end, taken in cuts)


def right_edge(boxes):
    """The right edge of the widest-reaching box."""
    return max((b["patching_rect"][0] + b["patching_rect"][2] for b in boxes), default=0.0)


def wrap_right(patcher):
    """Moves the rightmost columns, as few as possible, below the rest (step 3). Returns True if something moved."""
    boxes = content_boxes(patcher)
    limit = patcher["rect"][2]
    if right_edge(boxes) <= limit:
        return False
    for c in sorted({b["patching_rect"][0] for b in boxes}, reverse=True):
        stay = [b for b in boxes if b["patching_rect"][0] < c]
        if stay and right_edge(stay) <= limit:
            break
    else:
        return False
    moved = [b for b in boxes if b["patching_rect"][0] >= c]
    dx = MARGIN - min(b["patching_rect"][0] for b in moved)
    dy = max(b["patching_rect"][1] + b["patching_rect"][3] for b in stay) + 2 * MARGIN - min(b["patching_rect"][1] for b in moved)
    ids = {b["id"] for b in moved}
    for b in moved:
        b["patching_rect"][0] += dx
        b["patching_rect"][1] += dy
    for e in patcher.get("lines", []):
        line = e["patchline"]
        ends = {line["source"][0] in ids, line["destination"][0] in ids}
        if "midpoints" in line and ends == {True}:
            line["midpoints"] = [v + (dx if i % 2 == 0 else dy) for i, v in enumerate(line["midpoints"])]
        elif "midpoints" in line and True in ends:
            del line["midpoints"]
    bottom = max(b["patching_rect"][1] + b["patching_rect"][3] for b in boxes)
    for e in patcher["boxes"]:
        if e["box"].get("id") == NOTE_ID:
            e["box"]["patching_rect"][1] = bottom + MARGIN
    return True


def fit(patcher, wrap=True):
    """Narrows a patcher so its right edge is `MARGIN` inside the window (`wrap`: and if that is not enough, moves columns below). Returns the width still missing (0 when it fits)."""
    boxes = content_boxes(patcher)
    if not boxes or "rect" not in patcher:
        return 0.0
    limit = patcher["rect"][2] - MARGIN
    right = max(b["patching_rect"][0] + b["patching_rect"][2] for b in boxes)
    need = right - limit
    if need <= 0:
        return 0.0
    left = min(b["patching_rect"][0] for b in boxes)
    rigid = min(need, max(0.0, left - MARGIN))
    cuts = []
    need -= rigid
    for start, end in sorted(gaps_of(boxes), key=lambda g: g[0] - g[1]):
        if need <= 0:
            break
        take = min(need, end - start - MIN_GAP)
        if take > 0:
            cuts.append((start, end, take))
            need -= take
    for b in boxes:
        r = b["patching_rect"]
        r[0] = r[0] - rigid - shift_of(r[0], cuts)
    for e in patcher["boxes"]:
        if e["box"].get("id") == NOTE_ID:
            e["box"]["patching_rect"][0] = MARGIN
    for e in patcher.get("lines", []):
        line = e["patchline"]
        if "midpoints" in line:
            m = line["midpoints"]
            for i in range(0, len(m), 2):
                m[i] = m[i] - rigid - shift_of(m[i], cuts)
    if wrap and wrap_right(patcher):
        return fit(patcher)
    return max(0.0, need)


def main(paths):
    """Fits each file, pads it and writes it back; prints the width still missing."""
    for p in paths:
        data = json.load(open(p))
        missing = fit(data["patcher"])
        P.pad_all(data["patcher"])
        json.dump(data, open(p, "w"), indent=1)
        print("%s: %s" % (p, "fits" if missing <= 0 else "still %d px too wide" % missing))


if __name__ == "__main__":
    main(sys.argv[1:])
