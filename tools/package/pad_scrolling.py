#!/usr/bin/env python3
"""Rule 41: a patcher that scrolls gets blank space after its content.

A patcher whose content reaches beyond its window (down or right) gets an empty
comment box `SCROLL_PADDING` beyond the last box in the direction it scrolls, so the
scroll area ends with space instead of cutting at the last object. Run on a file it
adds, moves or removes these boxes in every patcher of the file.

    python3 tools/package/pad_scrolling.py <file.maxpat> ...
"""
import json
import sys

SCROLL_PADDING = 40.0
PAD_ID = "scroll_padding"
PAD_SIZE = 20.0


def is_pad(box):
    """True for the padding box (an empty comment with the fixed id)."""
    return box.get("id") == PAD_ID


def content_extent(patcher):
    """(right, bottom) of the boxes of a patcher, not counting the padding box; None if empty."""
    rects = [e["box"]["patching_rect"] for e in patcher.get("boxes", []) if "patching_rect" in e["box"] and not is_pad(e["box"])]
    if not rects:
        return None
    return max(r[0] + r[2] for r in rects), max(r[1] + r[3] for r in rects)


WINDOW_MAX_W = 1200.0
WINDOW_MAX_H = 800.0
SCROLLBAR = 60.0


def fit_window(patcher, ext):
    """The window is at most WINDOW_MAX_W x WINDOW_MAX_H. A patcher that scrolls down is as wide as its content plus room
    for the scroll bar (so all of it is visible); returns the rectangle."""
    rect = patcher["rect"]
    rect[2], rect[3] = min(rect[2], WINDOW_MAX_W), min(rect[3], WINDOW_MAX_H)
    if ext[1] > rect[3] + 1:
        rect[2] = round(min(WINDOW_MAX_W, max(rect[2], ext[0] + SCROLLBAR)), 1)
    return rect


def pad_patcher(patcher):
    """Add, move or remove the padding box of one patcher. Returns True if it changed."""
    boxes = patcher.get("boxes", [])
    before = json.dumps([boxes, patcher.get("rect")], sort_keys=True)
    boxes[:] = [e for e in boxes if not is_pad(e["box"])]
    ext = content_extent(patcher)
    rect = patcher.get("rect")
    if ext and rect:
        rect = fit_window(patcher, ext)
        down, right = ext[1] > rect[3] + 1, ext[0] > rect[2] + 1
        if down or right:
            x, y = (ext[0] + SCROLL_PADDING - PAD_SIZE, 20.0) if right and not down else (20.0, ext[1] + SCROLL_PADDING - PAD_SIZE)
            boxes.append({"box": {"id": PAD_ID, "maxclass": "comment", "text": "", "numinlets": 1, "numoutlets": 0,
                                  "patching_rect": [round(x, 1), round(y, 1), PAD_SIZE, PAD_SIZE]}})
    return json.dumps([boxes, patcher.get("rect")], sort_keys=True) != before


def pad_all(patcher):
    """Pad a patcher and all patchers inside it. Returns the number of patchers changed."""
    n = 0
    for e in patcher.get("boxes", []):
        if "patcher" in e["box"]:
            n += pad_all(e["box"]["patcher"])
    return n + int(pad_patcher(patcher))


def main(paths):
    for p in paths:
        d = json.load(open(p))
        n = pad_all(d["patcher"])
        if n:
            json.dump(d, open(p, "w"), indent=1)
        print("%s: %d patcher(s) changed" % (p, n))


if __name__ == "__main__":
    main(sys.argv[1:])
