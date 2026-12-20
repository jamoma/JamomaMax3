# SPDX-License-Identifier: AGPL-3.0-or-later
"""Removes upward cords by moving the box a cord runs up to, and everything that follows it, further down (rule 5 of "Alignment and cords": cords run downwards).

A cord that runs up leads from a box to one that stands higher. The target and everything it feeds (not the loops: a target that feeds the source is feedback and stays) move down until the
target is `GAP` below the source; boxes that then overlap are moved apart (`reflow.make_room`). The layout is changed only by moving boxes down; nothing is rearranged.

    python3 tools/package/push_down.py <patcher or test file> ...
"""
import json
import sys

import pad_scrolling as P
import reflow as R

GAP = 40.0
LIMIT = 200


def descendants(start, forward):
    """The boxes reachable from `start` by cords, `start` included."""
    seen, todo = {start}, [start]
    while todo:
        for d in forward.get(todo.pop(), ()):
            if d not in seen:
                seen.add(d)
                todo.append(d)
    return seen


def push_down(patcher, limit=LIMIT):
    """Moves targets of upward cords down; returns the number of cords fixed (the same patcher object is changed)."""
    by = {e["box"]["id"]: e["box"] for e in patcher["boxes"] if "patching_rect" in e["box"] and e["box"].get("id") != P.PAD_ID}
    fixed = 0
    for _ in range(limit):
        forward = {}
        for e in patcher["lines"]:
            s, d = e["patchline"]["source"][0], e["patchline"]["destination"][0]
            if s in by and d in by:
                forward.setdefault(s, set()).add(d)
        worst = None
        for e in patcher["lines"]:
            pl = e["patchline"]
            s, d = pl["source"][0], pl["destination"][0]
            if s not in by or d not in by or s == d or "midpoints" in pl:
                continue
            rs, rd = by[s]["patching_rect"], by[d]["patching_rect"]
            if rd[1] < rs[1] + rs[3] and s not in descendants(d, forward):
                gap = rs[1] + rs[3] + GAP - rd[1]
                if worst is None or rd[1] < worst[0]:
                    worst = (rd[1], d, gap)
        if worst is None:
            break
        _, d, gap = worst
        for i in descendants(d, forward):
            by[i]["patching_rect"][1] += gap
        R.make_room(patcher)
        fixed += 1
    return fixed


if __name__ == "__main__":
    for path in sys.argv[1:]:
        data = json.load(open(path))
        n = push_down(data["patcher"])
        P.pad_all(data["patcher"])
        json.dump(data, open(path, "w"), indent=1)
        print(path, n)
