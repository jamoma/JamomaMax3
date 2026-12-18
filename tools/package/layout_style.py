#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Lays out Max patchers by the rules of docs/patching-style.md.

    layout_style.py [--check] [--svg DIR] <files.maxpat ...>

Only positions change: `patching_rect` of the boxes (size is kept), the bends (`midpoints`) of the cords, and the window of
the patcher and of the subpatchers inside it. Boxes, cords, their order, presentation positions and everything else stay as
they are. `--check` changes nothing and prints what the rules find; `--svg DIR` also writes a picture of every patcher.

What it does (rule numbers of the guide):
* rows by the longest path from the inlets, `inlet` and `j.in` in one row at the top and `outlet` and `j.out` in one row at
  the bottom, in the order of their numbers (3, 7); a box without cords to its inputs sits just above its first target;
* flow top to bottom, parallel chains left to right, boxes of a row ordered to keep the cords from crossing (1, 2, 8);
* a box under the objects that feed it, a single child directly under its parent (9, 10), snapped to the grid (11);
* a cord that goes up (a loop) is a segmented cord to the right of the objects between (4); a long cord that would run over a
  box gets bends in free lanes;
* a comment directly above or to the left of what it describes, `COMMENT_GAP` away (13);
* the gaps `MIN_GAP_V` and `MIN_GAP_H` (21); the window is the content plus `WINDOW_MARGIN`, at most `WINDOW_MAX_W` wide (15);
* the inside of every subpatcher and bpatcher by the same rules.
Not done by the tool (reported by `--check`): encapsulation (16-19), widening of `t` and `route` for straight cords (6, 10),
port comments (3), heading comments (13b).
"""

import json
import math
import os
import sys

GRID = 2
BOX_HEIGHT = 22.0
MIN_GAP_V = 22.0
MIN_GAP_H = 14.0
COMMENT_GAP = 8.0
WINDOW_MAX_W = 1200.0
WINDOW_MAX_H = 800.0
WINDOW_MARGIN = 20.0
LONGEST_CORD_ROWS = 4
ENCAPSULATE_ABOVE = 25
WRAP_ROWS = False     # rule 15 wrap of a row that is too wide: off, it needs the staircase of rule 12b or encapsulation (rules 16-18)
DUMMY_W = 10.0
SWEEPS = 24


def snap(v):
    return round(v / GRID) * GRID


# ---------------------------------------------------------------------------------------------------------------- model

def first_word(box):
    return (box.get("text") or "").split(" ")[0]


def port_kind(box):
    """'in' for an inlet or j.in, 'out' for an outlet or j.out, else None."""
    mc = box.get("maxclass")
    if mc == "inlet":
        return "in"
    if mc == "outlet":
        return "out"
    w = first_word(box)
    if mc == "newobj" and w in ("j.in", "j.in~", "in", "in~"):
        return "in"
    if mc == "newobj" and w in ("j.out", "j.out~", "out", "out~"):
        return "out"
    return None


def port_number(box, fallback):
    if "index" in box and isinstance(box["index"], int):
        return box["index"]
    parts = (box.get("text") or "").split(" ")
    if len(parts) > 1 and parts[0] in ("j.in", "j.in~", "j.out", "j.out~", "in", "in~", "out", "out~"):
        try:
            return int(parts[1])
        except ValueError:
            pass
    return fallback


LONG_ATTRIBUTE_WIDTH = 300.0
LONG_BOXES = ("j.parameter", "j.message", "j.return", "j.model")
LINE_HEIGHT = 13.5


def char_width(ch):
    """Width of a character of Arial 12, estimated (slightly generous: a box that is too tall does no harm)."""
    if ch in "iljI.,;:!|'\"` ":
        return 3.8 if ch != " " else 3.6
    if ch in "ftr()[]{}-/\\":
        return 4.6
    if ch in "mwMW@%":
        return 10.0
    if ch.isupper() or ch in "~_#$&":
        return 8.2
    return 6.6


def wrapped_lines(text, width):
    """Lines the text takes when Max wraps it at spaces inside `width` (minus the box padding)."""
    room = width - 8.0
    lines, cur = 1, 0.0
    for word in text.split(" "):
        wl = sum(char_width(c) for c in word)
        add = wl if cur == 0 else wl + 3.6
        if cur and cur + add > room:
            lines += 1
            cur = wl
        else:
            cur += add
    return lines


def apply_long_attribute_width(box, width=LONG_ATTRIBUTE_WIDTH):
    """Rule 14: a box of j.parameter, j.message, j.return or j.model that is wider than LONG_ATTRIBUTE_WIDTH is that wide and wraps."""
    if box.get("maxclass") != "newobj" or (box.get("text") or "").split(" ")[0] not in LONG_BOXES:
        return
    r = box["patching_rect"]
    if r[2] <= width:
        return
    lines = wrapped_lines(box["text"], width)
    box["patching_rect"] = [r[0], r[1], width, float(round(22.0 + LINE_HEIGHT * (lines - 1)))]


class Node:
    def __init__(self, box, order):
        self.box = box
        self.id = box["id"]
        r = box["patching_rect"]
        self.ox, self.oy, self.w, self.h = r[0], r[1], r[2], r[3]
        self.order = order
        self.kind = port_kind(box)
        self.inlets = max(1, box.get("numinlets", 1))
        self.outlets = box.get("numoutlets", 1)
        self.rank = 0
        self.x = 0.0
        self.y = 0.0
        self.left = []     # comments to the left
        self.above = []    # comments above
        self.dummy = False

    def width_for_packing(self):
        above_w = max([c["patching_rect"][2] for c in self.above] or [0])
        return max(self.w, above_w)

    def left_ext(self):
        return sum(c["patching_rect"][2] + COMMENT_GAP for c in self.left)

    def inlet_x(self, k):
        if self.inlets <= 1:
            return self.x + 3.5
        return self.x + (self.w - 7.0) * k / (self.inlets - 1) + 3.5

    def outlet_x(self, k):
        if self.outlets <= 1:
            return self.x + 3.5
        return self.x + (self.w - 7.0) * k / (self.outlets - 1) + 3.5


class Dummy(Node):
    def __init__(self, rank, tag):
        self.box = None
        self.id = tag
        self.ox = self.oy = 0.0
        self.w = DUMMY_W
        self.h = 0.0
        self.order = 0
        self.kind = None
        self.inlets = self.outlets = 1
        self.rank = rank
        self.x = self.y = 0.0
        self.left = []
        self.above = []
        self.dummy = True

    def inlet_x(self, k):
        return self.x + self.w / 2

    def outlet_x(self, k):
        return self.x + self.w / 2


# ---------------------------------------------------------------------------------------------------------- the layout

def find_back_edges(nodes, out):
    """Depth-first walk from the boxes in reading order; an edge to a box on the stack closes a loop (feedback)."""
    state = {n.id: 0 for n in nodes}
    back = set()
    ordered = sorted(nodes, key=lambda n: (n.oy, n.ox))
    for root in ordered:
        if state[root.id]:
            continue
        stack = [(root, iter(sorted(out[root.id], key=lambda e: (e[1], e[3]))))]
        state[root.id] = 1
        while stack:
            node, it = stack[-1]
            advanced = False
            for e in it:
                dst = e[2]
                if state[dst] == 1:
                    back.add(e)
                elif state[dst] == 0:
                    state[dst] = 1
                    stack.append((by_id_global[dst], iter(sorted(out[dst], key=lambda e2: (e2[1], e2[3])))))
                    advanced = True
                    break
            if not advanced:
                state[node.id] = 2
                stack.pop()
    return back


by_id_global = {}


def attach_comments(nodes, comments):
    """Every comment goes to the nearest box: above it when it is more above than beside, else to its left."""
    for c in comments:
        cx, cy, cw, ch = c["patching_rect"]
        best = None
        for n in nodes:
            dx = max(0.0, n.ox - (cx + cw), cx - (n.ox + n.w))
            dy = max(0.0, n.oy - (cy + ch), cy - (n.oy + n.h))
            d = math.hypot(dx, dy)
            if best is None or d < best[0]:
                best = (d, n, dx, dy)
        if best is None:
            continue
        _, n, dx, dy = best
        above = (cy + ch / 2) < (n.oy + n.h / 2) and dy >= dx
        (n.above if above else n.left).append(c)
    for n in nodes:
        n.above.sort(key=lambda c: -c["patching_rect"][1])   # nearest first
        n.left.sort(key=lambda c: -c["patching_rect"][0])


def isotonic_place(items, desired):
    """x of every item of a row, in order, as close to `desired` as the minimum gaps allow (pool adjacent violators)."""
    n = len(items)
    seps = []
    for i in range(n - 1):
        a, b = items[i], items[i + 1]
        gap = DUMMY_W if (a.dummy or b.dummy) else MIN_GAP_H
        seps.append(a.width_for_packing() + gap + b.left_ext())
    offs = [0.0] * n
    for i in range(1, n):
        offs[i] = offs[i - 1] + seps[i - 1]
    blocks = []     # [sum, count, start index]
    for i in range(n):
        blocks.append([desired[i] - offs[i], 1, i])
        while len(blocks) > 1 and blocks[-2][0] / blocks[-2][1] > blocks[-1][0] / blocks[-1][1]:
            s, c, _ = blocks.pop()
            blocks[-1][0] += s
            blocks[-1][1] += c
    xs = [0.0] * n
    for bi, (s, c, start) in enumerate(blocks):
        mean = s / c
        for i in range(start, start + c):
            xs[i] = mean + offs[i]
    return xs


def snapshot(patcher):
    return {
        "rect": list(patcher.get("rect", [])),
        "boxes": {e["box"]["id"]: (list(e["box"]["patching_rect"]) if "patching_rect" in e["box"] else None) for e in patcher.get("boxes", [])},
        "mid": [json.loads(json.dumps(ln["patchline"].get("midpoints"))) for ln in patcher.get("lines", [])],
    }


def restore(patcher, snap):
    if snap["rect"]:
        patcher["rect"] = snap["rect"]
    for e in patcher.get("boxes", []):
        r = snap["boxes"][e["box"]["id"]]
        if r is not None:
            e["box"]["patching_rect"] = r
    for ln, m in zip(patcher.get("lines", []), snap["mid"]):
        if m is None:
            ln["patchline"].pop("midpoints", None)
        else:
            ln["patchline"]["midpoints"] = m


def layout_one(patcher, log=None, name=""):
    """Lays out the patcher; keeps the old layout where the new one is worse (overlaps, crossings, upward cords)."""
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    for b in boxes:
        if "patcher" in b:
            layout_one(b["patcher"], log, name + " > " + (b.get("text") or "p"))
    snap = snapshot(patcher)
    before = metrics(patcher)
    old_width = max([b["patching_rect"][0] + b["patching_rect"][2] for b in boxes if "patching_rect" in b] or [0])
    score = lambda m: 10 * m[0] + 3 * m[2] + m[1]
    chosen = None
    for long_width in (LONG_ATTRIBUTE_WIDTH, 220.0, 160.0):
        restore(patcher, snap)
        place(patcher, long_width)
        after = metrics(patcher)
        new_width = max([b["patching_rect"][0] + b["patching_rect"][2] for b in boxes if "patching_rect" in b] or [0])
        too_wide = new_width > WINDOW_MAX_W - WINDOW_MARGIN and new_width > old_width
        worse = score(after) > score(before) or (score(after) == score(before) and (after[0] > before[0] or after[1] > before[1] or after[2] > before[2]))
        if not too_wide and not worse:
            chosen = after
            break
    if chosen is None:
        restore(patcher, snap)
        if log is not None:
            log.append((name, "kept", before, after))
        return
    if log is not None:
        log.append((name, "laid out", before, chosen))
    return


def place(patcher, long_width=LONG_ATTRIBUTE_WIDTH):
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    real = [b for b in boxes if b.get("maxclass") != "comment" and "patching_rect" in b]
    for b in real:
        apply_long_attribute_width(b, long_width)
    comments = [b for b in boxes if b.get("maxclass") == "comment" and "patching_rect" in b]
    if not real:
        return
    nodes = [Node(b, i) for i, b in enumerate(real)]
    by_id = {n.id: n for n in nodes}
    by_id_global.clear()
    by_id_global.update(by_id)
    out = {n.id: [] for n in nodes}
    inc = {n.id: [] for n in nodes}
    edges = []
    for ln in patcher.get("lines", []):
        pl = ln["patchline"]
        s, d = pl["source"][0], pl["destination"][0]
        if s in by_id and d in by_id and s != d:
            e = (s, pl["source"][1], d, pl["destination"][1])
            edges.append(e)
            out[s].append(e)
            inc[d].append(e)
    back = find_back_edges(nodes, out)
    pairs = {(e[0], e[1], e[2], e[3]) for e in back if any(f[0] == e[2] and f[2] == e[0] for f in edges)}
    fwd = [e for e in edges if e not in back]
    attach_comments(nodes, comments)

    # ---- ranks
    has_in = any(n.kind == "in" for n in nodes)
    base = 1 if has_in else 0
    parents = {n.id: [] for n in nodes}
    children = {n.id: [] for n in nodes}
    for s, so, d, di in fwd:
        parents[d].append(s)
        children[s].append(d)
    indeg = {n.id: len(parents[n.id]) for n in nodes}
    queue = [n.id for n in sorted(nodes, key=lambda n: (n.oy, n.ox)) if indeg[n.id] == 0]
    topo = []
    while queue:
        v = queue.pop(0)
        topo.append(v)
        for c in children[v]:
            indeg[c] -= 1
            if indeg[c] == 0:
                queue.append(c)
    minrank = {}
    limit = WINDOW_MAX_W - 2 * WINDOW_MARGIN
    for attempt in range(8):
        rank = {}
        for v in topo:
            n = by_id[v]
            if n.kind == "in":
                rank[v] = 0
            elif not parents[v]:
                rank[v] = max(base, minrank.get(v, 0))
            else:
                rank[v] = max(max(rank[p] + 1 for p in parents[v]), minrank.get(v, 0))
        # a box with nothing above it sits just above its first target, not at the top
        for v in reversed(topo):
            n = by_id[v]
            if n.kind is None and not parents[v] and children[v]:
                rank[v] = max(base, minrank.get(v, 0), min(rank[c] for c in children[v]) - 1)
        deepest = max([rank[v] for v in topo if by_id[v].kind != "out"] or [0])
        for n in nodes:
            if n.kind == "out":
                rank[n.id] = deepest + 1 if any(m.kind != "out" for m in nodes) else 0
            n.rank = rank[n.id]
        # rule 15: a row that is wider than the window wraps: the boxes that do not fit go to the rows below
        by_rank = {}
        for n in sorted(nodes, key=lambda n: (n.ox, n.oy)):
            by_rank.setdefault(n.rank, []).append(n)
        wrapped = False
        for r, row in sorted(by_rank.items()):
            if not WRAP_ROWS or any(n.kind for n in row):
                continue
            total = sum(n.left_ext() + n.width_for_packing() + MIN_GAP_H for n in row)
            if total <= limit:
                continue
            used, k = 0.0, 0
            for n in row:
                w = n.left_ext() + n.width_for_packing() + MIN_GAP_H
                if used + w > limit and used > 0:
                    k += 1
                    used = 0.0
                used += w
                if k:
                    minrank[n.id] = max(minrank.get(n.id, 0), r + k)
                    wrapped = True
            if wrapped:
                break
        if not wrapped:
            break
    nrows = max(n.rank for n in nodes) + 1

    # ---- rows, with dummies on long cords
    rows = [[] for _ in range(nrows)]
    initial = sorted(nodes, key=lambda n: (n.ox, n.oy))
    pos0 = {n.id: i for i, n in enumerate(initial)}
    for n in sorted(nodes, key=lambda n: pos0[n.id]):
        rows[n.rank].append(n)
    chain = {}      # edge -> list of items from source to destination (dummies in between)
    up = {}         # item id -> list of (parent item, outlet, inlet)
    down = {}
    for n in nodes:
        up[n.id] = []
        down[n.id] = []
    dcount = 0
    for e in fwd:
        s, so, d, di = e
        rs, rd = by_id[s].rank, by_id[d].rank
        path = [by_id[s]]
        for r in range(rs + 1, rd):
            dcount += 1
            dm = Dummy(r, "dummy%d" % dcount)
            up[dm.id] = []
            down[dm.id] = []
            rows[r].append(dm)
            path.append(dm)
        path.append(by_id[d])
        chain[e] = path
        for i in range(len(path) - 1):
            a, b = path[i], path[i + 1]
            outlet = so if i == 0 else 0
            inlet = di if i == len(path) - 2 else 0
            down[a.id].append((b, outlet, inlet))
            up[b.id].append((a, outlet, inlet))
    # rank 0 / last are rows of ports: ordered by number
    for r in range(nrows):
        kinds = {n.kind for n in rows[r] if not n.dummy}
        if kinds == {"in"} or kinds == {"out"}:
            rows[r].sort(key=lambda n: port_number(n.box, 1000 + n.ox))

    def row_crossings():
        total = 0
        for r in range(nrows - 1):
            pos = {it.id: i for i, it in enumerate(rows[r + 1])}
            segs = []
            for i, it in enumerate(rows[r]):
                for (b, o, ii) in down[it.id]:
                    if b.id in pos:
                        segs.append((i + o * 0.01, pos[b.id] + ii * 0.01))
            for a in range(len(segs)):
                for b in range(a + 1, len(segs)):
                    if (segs[a][0] - segs[b][0]) * (segs[a][1] - segs[b][1]) < 0:
                        total += 1
        return total

    def sweep(direction):
        order = range(1, nrows) if direction == 0 else range(nrows - 2, -1, -1)
        for r in order:
            kinds = {n.kind for n in rows[r] if not n.dummy}
            if kinds == {"in"} or kinds == {"out"}:
                continue
            ref = rows[r - 1] if direction == 0 else rows[r + 1]
            rpos = {it.id: i for i, it in enumerate(ref)}
            keyed = []
            for i, it in enumerate(rows[r]):
                vals = []
                links = up[it.id] if direction == 0 else down[it.id]
                for (o, oo, ii) in links:
                    if o.id in rpos:
                        vals.append(rpos[o.id] + (oo if direction == 0 else ii) * 0.001)
                keyed.append((sum(vals) / len(vals) if vals else None, i, it))
            known = [k for k in keyed if k[0] is not None]
            slots = [i for i, k in enumerate(keyed) if k[0] is not None]
            known.sort(key=lambda k: (k[0], k[1]))
            new = list(keyed)
            for slot, k in zip(slots, known):
                new[slot] = k
            rows[r] = [k[2] for k in new]

    best = [list(r) for r in rows]
    best_c = row_crossings()
    for s in range(SWEEPS):
        sweep(s % 2)
        c = row_crossings()
        if c < best_c:
            best_c = c
            best = [list(r) for r in rows]
    rows = best

    # ---- x
    for r, row in enumerate(rows):
        x = 0.0
        for it in row:
            x += it.left_ext()
            it.x = x
            x += it.width_for_packing() + (DUMMY_W if it.dummy else MIN_GAP_H)
    def desire(it, down_pass):
        """Where a box wants to be: under what feeds it (down pass) or over what it feeds (up pass); the other way if it has only that."""
        def from_parents():
            return [o.outlet_x(oo) - (3.5 if it.dummy else (it.inlet_x(ii) - it.x)) for (o, oo, ii) in up[it.id]]

        def from_children():
            return [o.inlet_x(ii) - (3.5 if it.dummy else (it.outlet_x(oo) - it.x)) for (o, oo, ii) in down[it.id]]
        vals = (from_parents() or from_children()) if down_pass else (from_children() or from_parents())
        return sum(vals) / len(vals) if vals else 0.0

    for row in rows:                      # a first packing from the left
        x = 0.0
        for it in row:
            x += it.left_ext()
            it.x = 0.0 if False else x
            x += it.width_for_packing() + (DUMMY_W if it.dummy else MIN_GAP_H)
    for it_pass in range(16):
        order = list(range(1, nrows)) if it_pass % 2 == 0 else list(range(nrows - 2, -1, -1))
        for r in order:
            row = rows[r]
            desired = [desire(it, it_pass % 2 == 0) for it in row]
            xs = isotonic_place(row, desired)
            for it, x in zip(row, xs):
                it.x = x
    # compaction: a vertical band that no row uses is closed up to a normal gap (the boxes to its right move left)
    spans = sorted((it.x - it.left_ext(), it.x + it.width_for_packing()) for row in rows for it in row)
    merged = []
    for lo, hi in spans:
        if merged and lo <= merged[-1][1] + 3 * MIN_GAP_H:
            merged[-1][1] = max(merged[-1][1], hi)
        else:
            merged.append([lo, hi])
    shifts = []                       # (position, how far everything at or right of it moves left)
    total = 0.0
    for i in range(1, len(merged)):
        gap = merged[i][0] - merged[i - 1][1]
        total += gap - 3 * MIN_GAP_H
        shifts.append((merged[i][0], total))
    for row in rows:
        for it in row:
            start = it.x - it.left_ext()
            move = 0.0
            for pos, amount in shifts:
                if start >= pos - 1e-9:
                    move = amount
            it.x -= move
    # ports rows keep their order; shift everything to the margin and snap to the grid
    minx = min(it.x - it.left_ext() for row in rows for it in row)
    for row in rows:
        for it in row:
            it.x = snap(it.x - minx + WINDOW_MARGIN + 0.0)
            if not it.dummy:
                pass
    # snapping can break the gaps: push right where two boxes now touch
    for row in rows:
        for i in range(1, len(row)):
            a, b = row[i - 1], row[i]
            gap = DUMMY_W if (a.dummy or b.dummy) else MIN_GAP_H
            need = a.x + a.width_for_packing() + gap + b.left_ext()
            if b.x < need:
                b.x = snap(need + GRID - 1e-9)

    # ---- y
    y = WINDOW_MARGIN
    row_top = []
    row_h = []
    for r, row in enumerate(rows):
        band = 0.0
        for it in row:
            if not it.dummy:
                band = max(band, sum(c["patching_rect"][3] + COMMENT_GAP for c in it.above))
        if r > 0:
            y += MIN_GAP_V
        y += band
        h = max([it.h for it in row if not it.dummy] or [BOX_HEIGHT])
        row_top.append(snap(y))
        row_h.append(h)
        y += h
    for r, row in enumerate(rows):
        for it in row:
            it.y = row_top[r]

    # ---- write positions
    maxx = maxy = 0.0
    for row in rows:
        for it in row:
            if it.dummy:
                continue
            it.box["patching_rect"] = [float(it.x), float(it.y), it.w, it.h]
            maxx = max(maxx, it.x + it.w)
            maxy = max(maxy, it.y + it.h)
            cx = it.x
            for c in it.left:
                cw, ch = c["patching_rect"][2], c["patching_rect"][3]
                cx -= cw + COMMENT_GAP
                c["patching_rect"] = [float(snap(cx)), float(snap(it.y + max(0.0, (it.h - ch) / 2))), cw, ch]
            cy = it.y
            for c in it.above:
                cw, ch = c["patching_rect"][2], c["patching_rect"][3]
                cy -= ch + COMMENT_GAP
                c["patching_rect"] = [float(it.x), float(snap(cy)), cw, ch]
                maxx = max(maxx, it.x + cw)
    # comments that belong to nobody (a patcher of comments only) stay where they are

    # ---- cords: bends
    for ln in patcher.get("lines", []):
        ln["patchline"].pop("midpoints", None)
    lanes_used = []
    by_line = {}
    for ln in patcher.get("lines", []):
        pl = ln["patchline"]
        by_line[(pl["source"][0], pl["source"][1], pl["destination"][0], pl["destination"][1])] = ln["patchline"]
    for e in sorted(back, key=lambda e: (by_id[e[0]].rank, by_id[e[0]].x)):
        s, so, d, di = e
        sn, dn = by_id[s], by_id[d]
        if e in pairs:
            continue        # two-way pair (rule 5): a short cord, not a loop
        lo, hi = sorted((sn.rank, dn.rank))
        lane = max([it.x + it.w for r in range(lo, hi + 1) for it in rows[r] if not it.dummy] + [sn.x + sn.w, dn.x + dn.w]) + MIN_GAP_H
        while any(abs(lane - used) < MIN_GAP_H and not (r_hi < lo or r_lo > hi) for used, r_lo, r_hi in lanes_used):
            lane += MIN_GAP_H
        lanes_used.append((lane, lo, hi))
        sx, dx = sn.outlet_x(so), dn.inlet_x(di)
        top_of_dst = dn.y - 11
        bottom_of_src = sn.y + sn.h + 11
        pts = [(sx, bottom_of_src), (lane, bottom_of_src), (lane, top_of_dst), (dx, top_of_dst)]
        if sn.rank < dn.rank or (sn.rank == dn.rank and True):
            pass
        by_line[e]["midpoints"] = [float(snap(v)) if i % 2 == 0 else float(snap(v)) for p in pts for i, v in enumerate(p)]
        maxx = max(maxx, lane)
    rects = [(it.x, it.y, it.w, it.h, it) for row in rows for it in row if not it.dummy]
    for e, path in chain.items():
        if len(path) <= 2:
            continue
        s, so, d, di = e
        sn, dn = path[0], path[-1]
        x1, y1 = sn.outlet_x(so), sn.y + sn.h
        x2, y2 = dn.inlet_x(di), dn.y
        hit = False
        for (rx, ry, rw, rh, it) in rects:
            if it is sn or it is dn:
                continue
            if segment_hits_rect(x1, y1, x2, y2, rx, ry, rw, rh):
                hit = True
                break
        if hit:
            pts = []
            for dm in path[1:-1]:
                top = row_top[dm.rank]
                pts.append((dm.x + dm.w / 2, top - 11))
                pts.append((dm.x + dm.w / 2, top + row_h[dm.rank] + 11))
            by_line[e]["midpoints"] = [float(snap(v)) for p in pts for v in p]
    # ---- window
    rect = patcher.get("rect", [60.0, 80.0, 600.0, 400.0])
    width = min(WINDOW_MAX_W, maxx + WINDOW_MARGIN)
    height = maxy + WINDOW_MARGIN
    patcher["rect"] = [rect[0], rect[1], float(round(width)), float(round(height))]


def segment_hits_rect(x1, y1, x2, y2, rx, ry, rw, rh):
    """True if the segment passes through the inside of the rectangle (sampled)."""
    n = 40
    for i in range(1, n):
        t = i / n
        x = x1 + (x2 - x1) * t
        y = y1 + (y2 - y1) * t
        if rx - 1 < x < rx + rw + 1 and ry - 1 < y < ry + rh + 1:
            return True
    return False


# ------------------------------------------------------------------------------------------------------------- checks

def cord_points(pl, by_id):
    s, d = by_id[pl["source"][0]], by_id[pl["destination"][0]]
    sr, dr = s["patching_rect"], d["patching_rect"]
    so, no = pl["source"][1], max(1, s.get("numoutlets", 1))
    di, ni = pl["destination"][1], max(1, d.get("numinlets", 1))
    sx = sr[0] + (3.5 if no <= 1 else (sr[2] - 7.0) * so / (no - 1) + 3.5)
    dx = dr[0] + (3.5 if ni <= 1 else (dr[2] - 7.0) * di / (ni - 1) + 3.5)
    pts = [(sx, sr[1] + sr[3])]
    m = pl.get("midpoints")
    if m:
        pts += [(m[i], m[i + 1]) for i in range(0, len(m) - 1, 2)]
    pts.append((dx, dr[1]))
    return pts


def seg_cross(a, b, c, d):
    def ccw(p, q, r):
        return (r[1] - p[1]) * (q[0] - p[0]) - (q[1] - p[1]) * (r[0] - p[0])
    d1, d2 = ccw(a, b, c), ccw(a, b, d)
    d3, d4 = ccw(c, d, a), ccw(c, d, b)
    return (d1 * d2 < 0) and (d3 * d4 < 0)


def metrics(patcher):
    """(overlaps of boxes, crossings of cords, cords that go up without being a loop or a two-way pair) of one patcher."""
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    withrect = [b for b in boxes if "patching_rect" in b]
    by_id = {b["id"]: b for b in withrect}
    overlaps = 0
    for i in range(len(withrect)):
        ra = withrect[i]["patching_rect"]
        for j in range(i + 1, len(withrect)):
            rb = withrect[j]["patching_rect"]
            if ra[0] < rb[0] + rb[2] and rb[0] < ra[0] + ra[2] and ra[1] < rb[1] + rb[3] and rb[1] < ra[1] + ra[3]:
                overlaps += 1
    lines = [ln["patchline"] for ln in patcher.get("lines", []) if ln["patchline"]["source"][0] in by_id and ln["patchline"]["destination"][0] in by_id]
    pairset = {(pl["source"][0], pl["destination"][0]) for pl in lines}
    cords = []
    upward = 0
    for pl in lines:
        pts = cord_points(pl, by_id)
        cords.append(pts)
        s_, d_ = by_id[pl["source"][0]], by_id[pl["destination"][0]]
        if d_["patching_rect"][1] < s_["patching_rect"][1] + s_["patching_rect"][3] and "midpoints" not in pl:
            if (pl["destination"][0], pl["source"][0]) not in pairset and not (port_kind(s_) and port_kind(d_) and s_["patching_rect"][1] == d_["patching_rect"][1]):
                upward += 1
    crossings = 0
    for i in range(len(cords)):
        for j in range(i + 1, len(cords)):
            hit = False
            for a in range(len(cords[i]) - 1):
                for b in range(len(cords[j]) - 1):
                    if seg_cross(cords[i][a], cords[i][a + 1], cords[j][b], cords[j][b + 1]):
                        hit = True
            if hit:
                crossings += 1
    return overlaps, crossings, upward


def check_one(patcher, name, report):
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    for b in boxes:
        if "patcher" in b:
            check_one(b["patcher"], name + " > " + (b.get("text") or b.get("maxclass")), report)
    o, c, u = metrics(patcher)
    rect = patcher.get("rect", [0, 0, 0, 0])
    report.append((name, len(boxes), o, c, u, int(rect[2]), int(rect[3]), 0))


def svg_one(patcher, path):
    """A picture of the patcher (PNG, needs Pillow): boxes, comments in yellow, cords in red."""
    from PIL import Image, ImageDraw
    boxes = [e["box"] for e in patcher.get("boxes", []) if "patching_rect" in e["box"]]
    by_id = {b["id"]: b for b in boxes}
    w = int(max(b["patching_rect"][0] + b["patching_rect"][2] for b in boxes) + 40)
    h = int(max(b["patching_rect"][1] + b["patching_rect"][3] for b in boxes) + 40)
    img = Image.new("RGB", (w, h), "white")
    d = ImageDraw.Draw(img)
    for b in boxes:
        x, y, bw, bh = b["patching_rect"]
        fill, line = ("#ffffcc", "#cccc66") if b["maxclass"] == "comment" else ("#eeeeff", "#444477")
        d.rectangle([x, y, x + bw, y + bh], fill=fill, outline=line)
        d.text((x + 3, y + 4), (b.get("text") or b["maxclass"])[:int(bw / 6)], fill="black")
    for ln in patcher.get("lines", []):
        pl = ln["patchline"]
        if pl["source"][0] in by_id and pl["destination"][0] in by_id:
            d.line(cord_points(pl, by_id), fill="#cc2222", width=1)
    img.save(path)


def dump_inline_arrays(v, unit, level=0):
    """JSON in the style of the generated patchers: objects expanded, arrays of plain values on one line ("[ 1, 2 ]")."""
    pad, inner = unit * level, unit * (level + 1)
    if isinstance(v, dict):
        if not v:
            return "{}"
        items = [inner + json.dumps(k, ensure_ascii=False) + ": " + dump_inline_arrays(x, unit, level + 1) for k, x in v.items()]
        return "{\n" + ",\n".join(items) + "\n" + pad + "}"
    if isinstance(v, list):
        if all(not isinstance(x, (dict, list)) for x in v):
            return "[ " + ", ".join(json.dumps(x, ensure_ascii=False) for x in v) + " ]"
        items = [inner + dump_inline_arrays(x, unit, level + 1) for x in v]
        return "[\n" + ",\n".join(items) + "\n" + pad + "]"
    return json.dumps(v, ensure_ascii=False)


def dump_like(data, original):
    """The JSON text of `data` in the form of the file it came from (tab or space indent, final newline or not)."""
    second = original.split("\n", 2)[1] if "\n" in original else ""
    lead = second[: len(second) - len(second.lstrip())]
    end = "\n" if original.endswith("\n") else ""
    if "[ " in original[:2000]:
        return dump_inline_arrays(data, lead or "    ") + end
    indent = "\t" if lead.startswith("\t") else (len(lead) or 1)
    return json.dumps(data, indent=indent, ensure_ascii=False) + end


def main(argv):
    check_only = "--check" in argv
    svg_dir = None
    files = []
    i = 1
    while i < len(argv):
        a = argv[i]
        if a == "--svg":
            svg_dir = argv[i + 1]
            i += 1
        elif not a.startswith("--"):
            files.append(a)
        i += 1
    for f in files:
        text = open(f, encoding="utf-8", newline="").read()
        data = json.loads(text)
        before = []
        check_one(data["patcher"], os.path.basename(f), before)
        log = []
        if not check_only:
            layout_one(data["patcher"], log, os.path.basename(f))
            open(f, "w", encoding="utf-8", newline="").write(dump_like(data, text))
        after = []
        check_one(data["patcher"], os.path.basename(f), after)
        for b, a in zip(before, after):
            print("%-60s boxes %3d  overlaps %3d>%3d  crossings %3d>%3d  upward %3d>%3d  window %dx%d > %dx%d" % (
                b[0][:60], b[1], b[2], a[2], b[3], a[3], b[4], a[4], b[5], b[6], a[5], a[6]))
        for name, what, b_, a_ in log:
            if what == "kept":
                print("   KEPT   %-70s before %s  new would be %s" % (name[:70], b_, a_))
        if svg_dir:
            os.makedirs(svg_dir, exist_ok=True)
            svg_one(data["patcher"], os.path.join(svg_dir, os.path.basename(f) + ".png"))


if __name__ == "__main__":
    main(sys.argv)
