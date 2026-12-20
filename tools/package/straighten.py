#!/usr/bin/env python3
"""Rule 5: make cords straight where that costs nothing.

A cord whose outlet is not directly above its inlet is a diagonal (or a bend). This tool tries to move a box, together
with everything below it that only it feeds, sideways so that the cord becomes a straight vertical line; a source that
has no inputs of its own (a receive object, a loadbang) is moved alone. A move is kept only if it makes more cords
straight, creates no overlap and makes none of the layout metrics (overlaps, crossings, upward cords, cords over boxes) worse.
Run on a file it straightens every patcher in it.

    python3 tools/package/straighten.py <file.maxpat> ...
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import layout_style as L  # noqa: E402

GAP = 8.0


def cords_of(patcher, by):
    """The cords of a patcher whose two ends have a rectangle."""
    return [e["patchline"] for e in patcher.get("lines", []) if e["patchline"]["source"][0] in by and e["patchline"]["destination"][0] in by]


def offset(pl, by):
    """Horizontal distance from the outlet to the inlet of a cord with no break points; 0 if it has some."""
    if pl.get("midpoints"):
        return 0.0
    pts = L.cord_points(pl, by)
    return pts[-1][0] - pts[0][0]


def diagonals(patcher, by):
    """The number of cords that are not straight."""
    return sum(1 for pl in cords_of(patcher, by) if abs(offset(pl, by)) > 1.0)


def port_order(by):
    """The ids of the inlet boxes and of the outlet boxes, each left to right: Max numbers the ports of a subpatcher by their position."""
    return tuple(tuple(i for _, i in sorted((b["patching_rect"][0], i) for i, b in by.items() if b.get("maxclass") == kind)) for kind in ("inlet", "outlet"))


def move_set(box_id, patcher, by):
    """The box and every box below it that gets all its cords from boxes of the set."""
    cords = cords_of(patcher, by)
    members = {box_id}
    changed = True
    while changed:
        changed = False
        for i in by:
            if i in members:
                continue
            incoming = [c["source"][0] for c in cords if c["destination"][0] == i]
            if incoming and all(s in members for s in incoming) and any(c["source"][0] in members and c["destination"][0] == i for c in cords):
                members.add(i)
                changed = True
    return members


def overlaps_any(members, dx, by):
    """True if moving the members by dx makes one touch a box outside the set."""
    for i in members:
        r = by[i]["patching_rect"]
        for j, b in by.items():
            if j in members:
                continue
            q = b["patching_rect"]
            if r[0] + dx < q[0] + q[2] + GAP and q[0] < r[0] + dx + r[2] + GAP and r[1] < q[1] + q[3] + 4.0 and q[1] < r[1] + r[3] + 4.0:
                return True
    return False


def widen(patcher, by):
    """A box with two outlets (or two inlets) whose cords go to (come from) different boxes is widened so that the ports are as far
    apart as the first of those boxes is wide, which lets both cords be straight (rule 5)."""
    cords = cords_of(patcher, by)
    for i, b in by.items():
        for ports_key, end in (("numoutlets", "source"), ("numinlets", "destination")):
            if b.get(ports_key, 1) != 2:
                continue
            other = "destination" if end == "source" else "source"
            partners = {}
            for c in cords:
                if c[end][0] == i and c[other][0] != i:
                    partners.setdefault(c[end][1], set()).add(c[other][0])
            if set(partners) == {0, 1} and not (partners[0] & partners[1]):
                first = max(by[j]["patching_rect"][2] for j in partners[0])
                need = first + GAP + 2 * L.PORT_INSET
                if b["patching_rect"][2] < need:
                    b["patching_rect"][2] = round(need, 1)


def straighten(patcher):
    """Straighten one patcher; returns how many cords became straight."""
    by = {e["box"]["id"]: e["box"] for e in patcher.get("boxes", []) if "patching_rect" in e["box"]}
    start = diagonals(patcher, by)
    before = L.metrics(patcher)
    saved = {i: list(b["patching_rect"]) for i, b in by.items()}
    ports = port_order(by)
    widen(patcher, by)
    if any(a > b for a, b in zip(L.metrics(patcher), before)):
        for i, r in saved.items():
            by[i]["patching_rect"] = r
    for _ in range(300):
        base = L.metrics(patcher)
        now = diagonals(patcher, by)
        done = False
        for pl in cords_of(patcher, by):
            off = offset(pl, by)
            if abs(off) <= 1.0:
                continue
            src, dst = pl["source"][0], pl["destination"][0]
            has_inputs = any(c["destination"][0] == src for c in cords_of(patcher, by))
            options = [(move_set(dst, patcher, by), -off)]
            if not has_inputs:
                options.append(({src}, off))
            for members, dx in options:
                if any(c.get("midpoints") and (c["source"][0] in members or c["destination"][0] in members) for c in cords_of(patcher, by)):
                    continue  # a cord with break points keeps its absolute points: its boxes stay
                if any(by[i]["patching_rect"][0] + dx < 10.0 for i in members) or overlaps_any(members, dx, by):
                    continue
                for i in members:
                    by[i]["patching_rect"][0] = round(by[i]["patching_rect"][0] + dx, 1)
                better = port_order(by) == ports and diagonals(patcher, by) < now and all(a <= b for a, b in zip(L.metrics(patcher), base))
                if better:
                    done = True
                    break
                for i in members:
                    by[i]["patching_rect"][0] = round(by[i]["patching_rect"][0] - dx, 1)
            if done:
                break
        if not done:
            break
    return start - diagonals(patcher, by)


def straighten_all(patcher):
    """Straighten a patcher and every patcher inside it; returns the number of cords made straight."""
    n = straighten(patcher)
    for e in patcher.get("boxes", []):
        if "patcher" in e["box"]:
            n += straighten_all(e["box"]["patcher"])
    return n


if __name__ == "__main__":
    for path in sys.argv[1:]:
        data = json.load(open(path))
        n = straighten_all(data["patcher"])
        json.dump(data, open(path, "w"), indent=1)
        print("%s: %d cord(s) made straight" % (os.path.basename(path), n))
