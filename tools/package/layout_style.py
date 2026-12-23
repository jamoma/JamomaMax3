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
  the bottom, in the order of their numbers (8, 14); an `inlet` that feeds a `j.in` stands above it and a `j.out` that feeds an
  `outlet` above that (two rows each, left-aligned as every chain, 3); a box without cords to its inputs sits just above its first target;
* flow top to bottom, parallel chains left to right, boxes of a row ordered to keep the cords from crossing (1, 2, 15);
* a box under the objects that feed it, a single child directly under its parent (3, 5), snapped to the grid (16); a box that collects several
  branches, and the one that fans out to them, line up with the first (leftmost) branch, the spine on the left (4);
* a cord that goes up (a loop) is a segmented cord to the right of the objects between (9, 11); a long cord that would run over a
  box gets bends in free lanes; no other cord is bent (11: bends are for crossings and boxes in the way, never decoration), and a
  diagonal that runs over no box is left as it is, a compromise the guide accepts in a complex patcher ("How to read them");
* a comment directly above or to the left of what it describes, `COMMENT_GAP` away (17);
* the gaps `MIN_GAP_V` and `MIN_GAP_H` (26); the window is the content plus `WINDOW_MARGIN`, at most `WINDOW_MAX_W` wide (20);
* `j.model` one row above its own `outlet` (8); the box that collects a long branch (3 rows or more) in the branch's column, the direct cord a Z
  cord just above it, the runs of Z cords in one gap kept `LANE_STEP` apart (4); a `t`/`route` with 3+ outlets widened so its last outlet is over
  its target, and a box widened to stand under the outlet that feeds its last inlet, where the column is free (5); a long attribute box that
  straight cords pass through narrowed beside them (19, exception);
* a `j.ui` at (0, 0) at its presentation size, the rest of the patch below it (`UI_GAP`), the window large enough for all of it (36);
* the inside of every subpatcher and bpatcher by the same rules.
Not done by the tool, because they depend on what an object is for or on judgement (by hand, rules 4, 5, 14): the same row for objects
with the same purpose, extra vertical space, a branch beside the main chain, widening and narrowing for straight cords.
Reported by `--check`: overlaps, crossings, upward cords, overlapping cord segments (11), the window size.
Not done by the tool: encapsulation (21-24), widening of `t` and `route` for straight cords (13, 5),
port comments (8), heading comments (18).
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
UI_GAP = 64.0          # a j.ui at (0, 0): the first row of the patch is this far below its lower edge
LONGEST_CORD_ROWS = 4
LONG_DIRECT_CORD = 3   # rule 4: a direct cord past this many rows is a Z cord, and the collecting box follows the branch beside it
FAN_OUT = ("t", "trigger", "route", "unpack", "zl", "gate", "select", "sel")
MIN_LONG_WIDTH = 100.0
MODEL_LOW = True       # rule 8: j.model stands low over its outlet; layout_one tries without it if that makes the layout worse or too wide
LANE_STEP = 10.0       # rule 4: two Z cords in one gap keep their horizontal runs this far apart
ENCAPSULATE_ABOVE = 25
WRAP_ROWS = False     # rule 20 wrap of a row that is too wide: off, it needs the staircase of rule 7 or encapsulation (rules 21-23)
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


FIT_ALLOWANCE = 2  # upward cords a layout may add to a patcher it makes fit its window (rule 20)
LONG_ATTRIBUTE_WIDTH = 300.0
LONG_BOXES = ("j.parameter", "j.message", "j.return", "j.model")
LINE_HEIGHT = 13.5
BOX_HEIGHT_ONE_LINE = 22.0
PORT_INSET = 9.5      # centre of the outermost inlet or outlet from the box edge (measured in Max 9 at 100 %, not the 3.5 of the port's half width)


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
    """Rule 19: a box of j.parameter, j.message, j.return or j.model wraps at LONG_ATTRIBUTE_WIDTH (at most 3 lines: wider only as far
    as that needs); shorter ones keep one line. Max sizes such a box from its `linecount`, not from the width in the file, so the
    stored width and linecount must agree or the box sticks out of the window."""
    if box.get("maxclass") != "newobj" or (box.get("text") or "").split(" ")[0] not in LONG_BOXES:
        return
    r = box["patching_rect"]
    text = box["text"]
    one_line = float(math.ceil(sum(char_width(c) for c in text)) + 8)
    if one_line <= width:
        w, lines = one_line, 1
    else:
        w = width
        lines = wrapped_lines(text, w)
        while lines > 3:
            w += 10.0
            lines = wrapped_lines(text, w)
    box["patching_rect"] = [r[0], r[1], w, float(round(22.0 + LINE_HEIGHT * (lines - 1)))]
    if lines > 1:
        box["linecount"] = lines
    else:
        box.pop("linecount", None)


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
            return self.x + PORT_INSET
        return self.x + (self.w - 2 * PORT_INSET) * k / (self.inlets - 1) + PORT_INSET

    def outlet_x(self, k):
        if self.outlets <= 1:
            return self.x + PORT_INSET
        return self.x + (self.w - 2 * PORT_INSET) * k / (self.outlets - 1) + PORT_INSET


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
    global MODEL_LOW
    for low, long_width in ((True, LONG_ATTRIBUTE_WIDTH), (True, 220.0), (True, 160.0), (False, LONG_ATTRIBUTE_WIDTH), (False, 220.0), (False, 160.0)):
        MODEL_LOW = low
        restore(patcher, snap)
        place(patcher, long_width)
        put_ui_in_corner(patcher)
        after = metrics(patcher)
        new_width = max([b["patching_rect"][0] + b["patching_rect"][2] for b in boxes if "patching_rect" in b] or [0])
        too_wide = new_width > WINDOW_MAX_W - WINDOW_MARGIN and new_width > old_width
        worse = score(after) > score(before) or (score(after) == score(before) and (after[0] > before[0] or after[1] > before[1] or after[2] > before[2]))
        saves = old_width > WINDOW_MAX_W - WINDOW_MARGIN and not too_wide  # rule 20: a layout that makes the patcher fit beats a few upward cords
        if saves and after[0] <= before[0] and after[1] <= before[1] and after[2] <= before[2] + FIT_ALLOWANCE:
            worse = False
        if not too_wide and not worse:
            chosen = after
            break
    MODEL_LOW = True
    if chosen is None:
        restore(patcher, snap)
        if log is not None:
            log.append((name, "kept", before, after))
        return
    if log is not None:
        log.append((name, "laid out", before, chosen))
    return


def put_ui_in_corner(patcher):
    """Rule 36: a `j.ui` stands at the very top left of the patching view, (0, 0), at the size of its presentation, and the rest of the patch
    starts below it (`UI_GAP`; all other boxes and cord bends move down together). Presentation rectangles are not touched. The window
    holds the whole patch in edit mode (20)."""
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    uis = [b for b in boxes if b.get("maxclass") == "j.ui"]
    if not uis:
        return
    others = [b for b in boxes if b.get("maxclass") != "j.ui" and "patching_rect" in b]
    y = 0.0
    for ui in uis:
        pr = ui.get("presentation_rect") or ui.get("patching_rect") or [0, 0, 300.0, 70.0]
        ui["patching_rect"] = [0.0, float(y), float(pr[2]), float(pr[3])]
        y += pr[3]
    shift = 0.0
    if others:
        top = min(b["patching_rect"][1] for b in others)
        shift = snap(y + UI_GAP - top)
        for b in others:
            r = b["patching_rect"]
            b["patching_rect"] = [r[0], r[1] + shift, r[2], r[3]]
        for ln in patcher.get("lines", []):
            m = ln["patchline"].get("midpoints")
            if m:
                ln["patchline"]["midpoints"] = [v + shift if i % 2 else v for i, v in enumerate(m)]
    rect = patcher.get("rect")
    if rect:
        every = [b["patching_rect"] for b in boxes if "patching_rect" in b]
        wide = max(r[0] + r[2] for r in every) + WINDOW_MARGIN
        tall = max(r[1] + r[3] for r in every) + WINDOW_MARGIN
        patcher["rect"] = [rect[0], rect[1], float(round(max(rect[2], wide))), float(round(max(rect[3], tall)))]


def place(patcher, long_width=LONG_ATTRIBUTE_WIDTH):
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    real = [b for b in boxes if b.get("maxclass") not in ("comment", "j.ui") and "patching_rect" in b]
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
    pairs = set()      # rule 12: a two-way pair is an ordinary cord down (straight) and a feedback cord up (four break points)
    fwd = [e for e in edges if e not in back]
    attach_comments(nodes, comments)

    # ---- ranks
    has_in = any(n.kind == "in" for n in nodes)
    base = 1 if has_in else 0
    # rule 8: an inlet that feeds a j.in / j.in~ stands above it (the j.in row is the second row), a j.out / j.out~ that
    # feeds an outlet stands above it (the outlet row is the last)
    in_pair = any(by_id[s_].kind == "in" and by_id[d_].kind == "in" for s_, _so, d_, _di in fwd)
    out_pair = any(by_id[s_].kind == "out" and by_id[d_].kind == "out" for s_, _so, d_, _di in fwd)
    if in_pair:
        base = 2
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
                rank[v] = max([rank[p_] + 1 for p_ in parents[v] if by_id[p_].kind == "in"] or [0])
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
                feeds_port = any(by_id[c].kind == "out" for c in children[n.id])
                first = deepest + 1 if any(m.kind != "out" for m in nodes) else 0
                from_free = MODEL_LOW and any(first_word(by_id[p_].box) == "j.model" and not parents[p_] for p_ in parents[n.id])      # rule 8: a j.model over its outlet
                rank[n.id] = first + (0 if feeds_port or not any(by_id[p_].kind == "out" for p_ in parents[n.id]) else 1) + (1 if from_free and first > 0 else 0)
            n.rank = rank[n.id]
        for n in nodes:
            if MODEL_LOW and first_word(n.box) == "j.model" and not parents[n.id] and children[n.id] and all(by_id[c].kind == "out" for c in children[n.id]):
                n.rank = rank[n.id] = min(by_id[c].rank for c in children[n.id]) - 1
        # rule 20: a row that is wider than the window wraps: the boxes that do not fit go to the rows below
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
            rows[r].sort(key=lambda n: 1e6 if n.dummy else port_number(n.box, 1000 + n.ox))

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
    from_port = {}

    def comes_from_port(it):
        """True if the box is fed, directly or through others, by an `inlet` (the main chain; not a parameter chain of its own)."""
        if it.id not in from_port:
            from_port[it.id] = False
            from_port[it.id] = (not it.dummy and it.box.get("maxclass") == "inlet") or any(comes_from_port(e[0]) for e in up[it.id])
        return from_port[it.id]

    def dummy_len(o):
        n_ = 0
        while o.dummy and up[o.id]:
            n_ += 1
            o = up[o.id][0][0]
        return n_

    def desire(it, down_pass):
        """Where a box wants to be: under what feeds it (down pass) or over what it feeds (up pass); the other way if it has only that."""
        def from_parents():
            # rule 3: what feeds the first inlet from the first outlet decides, so the chain shares one left edge
            es = [e for e in up[it.id] if e[1] == 0 and e[2] == 0 and comes_from_port(e[0])] or [e for e in up[it.id] if e[1] == 0 and e[2] == 0 and not e[0].dummy] or up[it.id]
            real = [e for e in es if not e[0].dummy]
            if len(es) > len(real) > 0 and max(dummy_len(e[0]) for e in es) >= LONG_DIRECT_CORD:
                es = real         # rule 4: the branch is a long chain: what follows stands in its column, the direct cord comes in as a Z
            if len(es) > 1:       # rule 4: a section that fans out and is collected again has its spine on the left: the first branch decides
                es = [min(es, key=lambda e: e[0].x)]
            return [o.outlet_x(oo) - (PORT_INSET if it.dummy else (it.inlet_x(ii) - it.x)) for (o, oo, ii) in es]

        def from_children():
            es = [e for e in down[it.id] if e[1] == 0 and e[2] == 0 and not e[0].dummy] or down[it.id]
            if len(es) > 1:
                es = [min(es, key=lambda e: e[0].x)]
            return [o.inlet_x(ii) - (PORT_INSET if it.dummy else (it.outlet_x(oo) - it.x)) for (o, oo, ii) in es]
        def not_first_branch():
            """True for a branch that is collected with others by one box but is not the first (leftmost) of them: it keeps its place
            under what feeds it and does not follow the collector (rule 4)."""
            for (c, oo, ii) in down[it.id]:
                sibs = [e[0] for e in up[c.id] if e[1] == 0 and e[2] == 0]
                if len(sibs) > 1 and it in sibs and it is not min(sibs, key=lambda o: o.x):
                    return True
            return False
        if not down_pass and up[it.id] and not_first_branch():
            vals = from_parents()
        else:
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

    # ---- rule 5: widen so that ports line up. A fan-out box (t, route, ...) with three or more outlets reaches its last target; a box
    # that receives its last inlet from such a box is widened to stand under the outlet. Only where the row has room.
    def room_right(it, row):
        i = row.index(it)
        return (row[i + 1].x - row[i + 1].left_ext() - MIN_GAP_H) if i + 1 < len(row) else 1e9

    def clear_column(cx, r1, r2):
        """True if no box stands in the rows between r1 and r2 at x = cx (a straight cord there would run over it)."""
        return not any(not o.dummy and o.x - 2 <= cx <= o.x + o.w + 2 for rr in range(r1 + 1, r2) for o in rows[rr])

    for r, row in enumerate(rows):
        for it in row:
            if it.dummy or it.box is None or it.box.get("maxclass") != "newobj" or first_word(it.box) not in FAN_OUT or it.outlets < 3:
                continue
            last = [e for e in fwd if e[0] == it.id and e[1] == it.outlets - 1]
            if not last:
                continue
            tx = by_id[last[0][2]].inlet_x(last[0][3])
            w2 = tx - it.x + PORT_INSET
            if it.w < w2 <= room_right(it, row) - it.x and it.x + w2 <= WINDOW_MAX_W - 2 * WINDOW_MARGIN and clear_column(tx, it.rank, by_id[last[0][2]].rank):
                it.w = float(snap(w2))
    for r, row in enumerate(rows):
        for it in row:
            if it.dummy or it.box is None or it.inlets < 2 or it.box.get("maxclass") != "newobj":
                continue
            fed = [e for e in fwd if e[2] == it.id and e[3] == it.inlets - 1 and first_word(by_id[e[0]].box) in FAN_OUT]
            if not fed:
                continue
            sx = by_id[fed[0][0]].outlet_x(fed[0][1])
            w2 = sx - it.x + PORT_INSET
            if it.w < w2 <= room_right(it, row) - it.x and w2 - it.w <= 200 and it.x + w2 <= WINDOW_MAX_W - 2 * WINDOW_MARGIN and clear_column(sx, by_id[fed[0][0]].rank, it.rank):
                it.w = float(snap(w2))

    # ---- rule 19 (exception): a long box that straight cords of other chains pass through is narrowed to stand beside them
    for r, row in enumerate(rows):
        for it in row:
            if it.dummy or it.box is None or it.box.get("maxclass") != "newobj" or first_word(it.box) not in LONG_BOXES:
                continue
            xs = []
            for e in fwd:
                sn, dn = by_id[e[0]], by_id[e[2]]
                if sn is it or dn is it or not (sn.rank < r < dn.rank):
                    continue
                x1, x2 = sn.outlet_x(e[1]), dn.inlet_x(e[3])
                if it.x - 2 <= x1 <= it.x + it.w + 2:      # a Z cord comes down at its source and only turns in the gap above its target
                    xs.append(x1)
            if not xs:
                continue
            w2 = float(snap(min(xs) - 8 - it.x))
            if w2 >= MIN_LONG_WIDTH:
                it.w = w2
                lines = wrapped_lines(it.box["text"], w2)
                it.h = float(round(22.0 + LINE_HEIGHT * (lines - 1)))
                if lines > 1:
                    it.box["linecount"] = lines
                else:
                    it.box.pop("linecount", None)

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
            continue        # two-way pair (rule 12): a short cord, not a loop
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
    z_used = []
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
        if hit or (len(path) - 2 >= LONG_DIRECT_CORD and abs(x1 - x2) > GRID):
            # rule 11: every segment horizontal or vertical. First a Z (two break points: down, across in the gap between two
            # rows, down); if no gap is free, a lane beside the boxes (four break points).
            others = [(rx, ry, rw, rh) for (rx, ry, rw, rh, it) in rects if it is not sn and it is not dn]

            def free(xa, ya, xb, yb):
                return not any(segment_hits_rect(xa, ya, xb, yb, rx - 2, ry - 2, rw + 4, rh + 4) for (rx, ry, rw, rh) in others)
            pts = None
            for r in range(dn.rank - 1, sn.rank - 1, -1):
                ym = row_top[r] + row_h[r] + (row_top[r + 1] - row_top[r] - row_h[r]) / 2
                top, bot = row_top[r] + row_h[r], row_top[r + 1]
                fallback = None
                for k in range(4):
                    yk = ym + (k + 1) // 2 * LANE_STEP * (1 if k % 2 else -1) if k else ym
                    if k and not (top + 3 <= yk <= bot - 3):
                        continue
                    if not (free(x1, y1, x1, yk) and free(x1, yk, x2, yk) and free(x2, yk, x2, y2)):
                        continue
                    if fallback is None:
                        fallback = yk
                    if not any(abs(yk - yu) < LANE_STEP - 1e-9 and min(max(x1, x2), hu) - max(min(x1, x2), lu) > 0 for (yu, lu, hu) in z_used):
                        fallback = yk
                        break
                if fallback is not None:
                    pts = [(x1, fallback), (x2, fallback)]
                    z_used.append((fallback, min(x1, x2), max(x1, x2)))
                if pts:
                    break
            if pts is None:
                # rule 11: a downstream cord has exactly two break points. No free Z: keep the one in the gap above the target;
                # `metrics` counts it as a cord over a box, so this layout loses against one that has none.
                ym = row_top[dn.rank] - (row_top[dn.rank] - row_top[dn.rank - 1] - row_h[dn.rank - 1]) / 2
                pts = [(x1, ym), (x2, ym)]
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
    sx = sr[0] + (PORT_INSET if no <= 1 else (sr[2] - 2 * PORT_INSET) * so / (no - 1) + PORT_INSET)
    dx = dr[0] + (PORT_INSET if ni <= 1 else (dr[2] - 2 * PORT_INSET) * di / (ni - 1) + PORT_INSET)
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


def cords_over_boxes(patcher, by_id, lines):
    """Cords with a segment that runs over a box other than their own two ends (rule 10)."""
    n = 0
    for pl in lines:
        pts = cord_points(pl, by_id)
        for i, b in by_id.items():
            if i in (pl["source"][0], pl["destination"][0]) or "patching_rect" not in b:
                continue
            r = b["patching_rect"]
            if any(segment_hits_rect(a[0], a[1], c[0], c[1], r[0], r[1], r[2], r[3]) for a, c in zip(pts, pts[1:])):
                n += 1
                break
    return n


def as_drawn(box):
    """The box with the height Max draws it at: an object or message box is as high as its `linecount` says, whatever the file's
    `patching_rect` says (Max rewrites the rectangle only when the patcher is saved)."""
    lines = box.get("linecount", 1)
    if box.get("maxclass") not in ("newobj", "message") or lines < 2:
        return box
    r = box["patching_rect"]
    height = BOX_HEIGHT_ONE_LINE + LINE_HEIGHT * (lines - 1)
    if r[3] >= height - 1.0:
        return box
    return dict(box, patching_rect=[r[0], r[1], r[2], height])


def metrics(patcher):
    """(overlaps of boxes, crossings of cords, cords that go up without being a loop or a two-way pair) of one patcher."""
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    withrect = [as_drawn(b) for b in boxes if "patching_rect" in b]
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
            if not (port_kind(s_) and port_kind(d_) and s_["patching_rect"][1] == d_["patching_rect"][1]):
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
    return overlaps, crossings, upward + bad_bends(patcher) + cords_over_boxes(patcher, by_id, lines)


def bad_bends(patcher):
    """Cords with a bend that breaks rule 11: a segment that is neither horizontal nor vertical, or more than four break points."""
    by_id = {e["box"]["id"]: e["box"] for e in patcher.get("boxes", []) if "patching_rect" in e["box"]}
    n = 0
    for ln in patcher.get("lines", []):
        pl = ln["patchline"]
        if "midpoints" not in pl or pl["source"][0] not in by_id or pl["destination"][0] not in by_id:
            continue
        pts = cord_points(pl, by_id)
        if len(pts) - 2 > 4 or any(abs(a[0] - b[0]) > 1.0 and abs(a[1] - b[1]) > 1.0 for a, b in zip(pts, pts[1:])):
            n += 1
    return n


def overlapping_segments(patcher):
    """Pairs of cords with a horizontal or vertical segment on the same line that run along each other (rule 11)."""
    by_id = {e["box"]["id"]: e["box"] for e in patcher.get("boxes", []) if "patching_rect" in e["box"]}
    cords = [cord_points(ln["patchline"], by_id) for ln in patcher.get("lines", [])
             if ln["patchline"]["source"][0] in by_id and ln["patchline"]["destination"][0] in by_id]
    n = 0
    for i in range(len(cords)):
        for j in range(i + 1, len(cords)):
            hit = False
            for a in range(len(cords[i]) - 1):
                for b in range(len(cords[j]) - 1):
                    (x1, y1), (x2, y2), (x3, y3), (x4, y4) = cords[i][a], cords[i][a + 1], cords[j][b], cords[j][b + 1]
                    if abs(x1 - x2) < 0.5 and abs(x3 - x4) < 0.5 and abs(x1 - x3) < 1.0:
                        hit = hit or min(max(y1, y2), max(y3, y4)) - max(min(y1, y2), min(y3, y4)) > 1.0
                    if abs(y1 - y2) < 0.5 and abs(y3 - y4) < 0.5 and abs(y1 - y3) < 1.0:
                        hit = hit or min(max(x1, x2), max(x3, x4)) - max(min(x1, x2), min(x3, x4)) > 1.0
            n += hit
    return n


def check_one(patcher, name, report):
    boxes = [e["box"] for e in patcher.get("boxes", [])]
    for b in boxes:
        if "patcher" in b:
            check_one(b["patcher"], name + " > " + (b.get("text") or b.get("maxclass")), report)
    o, c, u = metrics(patcher)
    o += 0
    rect = patcher.get("rect", [0, 0, 0, 0])
    report.append((name, len(boxes), o, c, u, int(rect[2]), int(rect[3]), overlapping_segments(patcher)))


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
            print("%-60s boxes %3d  overlaps %3d>%3d  crossings %3d>%3d  upward %3d>%3d  overlapping segments %d>%d  window %dx%d > %dx%d" % (
                b[0][:60], b[1], b[2], a[2], b[3], a[3], b[4], a[4], b[7], a[7], b[5], b[6], a[5], a[6]))
        boxes = [e["box"] for e in data["patcher"].get("boxes", [])]
        ui = [i for i, b in enumerate(boxes) if b.get("maxclass") == "j.ui" or (b.get("text") or "").startswith("j.ui")]
        if ui and (ui[0] != 0 or boxes[ui[0]].get("background") != 1):
            print("   j.ui must have background 1 and be the first box (rule 48), or it covers the controls: it is box %d of %d, background %s" % (ui[0] + 1, len(boxes), boxes[ui[0]].get("background", 0)))
        for name, what, b_, a_ in log:
            if what == "kept":
                print("   KEPT   %-70s before %s  new would be %s" % (name[:70], b_, a_))
        if svg_dir:
            os.makedirs(svg_dir, exist_ok=True)
            svg_one(data["patcher"], os.path.join(svg_dir, os.path.basename(f) + ".png"))


if __name__ == "__main__":
    main(sys.argv)
