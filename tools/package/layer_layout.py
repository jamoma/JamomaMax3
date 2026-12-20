# SPDX-License-Identifier: AGPL-3.0-or-later
"""Lays out a group of boxes in layers so that every cord runs downwards and the main flow is straight (rules 5, 13 and 46 of the patching style guide).

1. **Rows.** The row of a box is the longest path to it from a box that nothing feeds (a cord back to a box on the way is feedback and is ignored). Blocks of one kind (`groups`) stand
   in one row, the deepest of theirs. A box that nothing feeds hangs in the row just above its first target, not at the top.
2. **Columns.** Every box has one *main* feeder: the deepest box that feeds it (of the boxes that nothing feeds, the one that feeds most). A box stands under its main feeder, left edges
   aligned, so that cord is straight; the boxes that share a feeder stand side by side under it, those fed from rows further up first (so their cords run down beside the others, over no
   box), then in the order of the outlets (rule 13). A source that has no boxes of its own under it (a click) stands after the others, beyond all of them.
3. A band that would be wider than `width` continues below, as a new band.
Only positions change; no box or cord is added or removed.
"""
import collections

GAP_X = 40.0
GAP_Y = 50.0
PRIVATE_FAN = 2  # a feeder of at most this many boxes belongs to them


def layer_layout(patcher, ids=None, width=None, groups=None, far_first=True):
    """Lays out the boxes `ids` (all boxes with a rectangle when None). `groups` maps a box to the kind of block it is. Returns the number of rows."""
    by = {e["box"]["id"]: e["box"] for e in patcher["boxes"] if "patching_rect" in e["box"] and e["box"].get("maxclass") != "comment"}
    ids = [i for i in (ids or by) if i in by]
    ix = set(ids)
    cords = [(l["patchline"]["source"][0], l["patchline"]["source"][1], l["patchline"]["destination"][0]) for l in patcher["lines"]
             if l["patchline"]["source"][0] in ix and l["patchline"]["destination"][0] in ix and l["patchline"]["source"][0] != l["patchline"]["destination"][0]]
    ox = lambda i: by[i]["patching_rect"][0]
    out = collections.defaultdict(list)
    for s, so, d in cords:
        out[s].append((d, so))
    state, back = {}, set()

    def visit(v):
        state[v] = 1
        for d, _ in sorted(out[v], key=lambda t: ox(t[0])):
            if state.get(d) == 1:
                back.add((v, d))
            elif d not in state:
                visit(d)
        state[v] = 2
    for v in sorted(ids, key=lambda i: (ox(i), by[i]["patching_rect"][1])):
        if v not in state:
            visit(v)
    preds, succs = collections.defaultdict(list), collections.defaultdict(list)
    for s, so, d in cords:
        if (s, d) not in back:
            preds[d].append((s, so))
            succs[s].append(d)
    layer = {}

    def depth(v):
        if v not in layer:
            layer[v] = 0 if not preds[v] else 1 + max(depth(s) for s, _ in preds[v])
        return layer[v]
    for v in ids:
        depth(v)
    # blocks of one kind in one row, and what follows them below them
    for _ in range(len(ids)):
        changed = False
        for kind in set((groups or {}).values()):
            members = [i for i in ids if (groups or {}).get(i) == kind]
            if not members:
                continue
            deepest = max(layer[i] for i in members)
            for i in members:
                if layer[i] < deepest:
                    layer[i], changed = deepest, True
        for v in ids:
            need = max((layer[s] + 1 for s, _ in preds[v]), default=0)
            if layer[v] < need:
                layer[v], changed = need, True
        if not changed:
            break
    # a box that nothing feeds hangs just above its first target
    for v in ids:
        if not preds[v] and succs[v]:
            layer[v] = max(layer[v], min(layer[s] for s in succs[v]) - 1)
    fan = {v: len(set(succs[v])) for v in ids}

    reach = {}

    def below(v):
        if v not in reach:
            reach[v] = set()
            for s in succs[v]:
                reach[v] |= {s} | below(s)
        return reach[v]

    def main_feeder(v):
        """A feeder that feeds only a few boxes (it belongs to this one) wins; else the one with most boxes below it (the main source), not a click that merely feeds all."""
        feeders = [p[0] for p in preds[v]]
        private = [p for p in feeders if fan[p] <= PRIVATE_FAN and preds[p]]
        if private:
            return max(private, key=lambda p: (layer[p], -ox(p)))
        return max(feeders, key=lambda p: (len(below(p)), -ox(p)))
    parent = {v: main_feeder(v) for v in ids if preds[v]}
    children = collections.defaultdict(list)
    for v, p in parent.items():
        outlet = min(so for s, so in preds[v] if s == p)
        children[p].append((0 if far_first and layer[v] > layer[p] + 1 else 1, outlet, ox(v), v))
    for p in children:
        children[p].sort()
    w = lambda i: by[i]["patching_rect"][2]
    colw = {}

    def column(v):
        kids = [c[3] for c in children[v]]
        total = sum(column(k) for k in kids) + GAP_X * max(0, len(kids) - 1)
        colw[v] = max(w(v), total)
        return colw[v]
    roots = [v for v in ids if v not in parent]
    for r in roots:
        column(r)
    roots.sort(key=lambda r: (0 if children[r] else 1, ox(r), by[r]["patching_rect"][1]))
    x0 = min(ox(i) for i in ids)
    y0 = min(by[i]["patching_rect"][1] for i in ids)
    xs = {}

    def place(v, x):
        xs[v] = x
        cx = x
        for c in children[v]:
            place(c[3], cx)
            cx += colw[c[3]] + GAP_X
    def tree_ids(v):
        yield v
        for c in children[v]:
            yield from tree_ids(c[3])
    feeds_other = set()
    for r in roots:
        mine = set(tree_ids(r))
        if any(s in mine and d not in mine for s, _, d in cords):
            feeds_other.add(r)  # its cords go to boxes of other columns: it stays in the first band, a cord back up is worse than a wide row
    bands, current, x = [], [], x0
    for r in roots:
        if width and current and r not in feeds_other and x + colw[r] > x0 + width:
            bands.append(current)
            current, x = [], x0
        place(r, x)
        current.append(r)
        x += colw[r] + GAP_X
    bands.append(current)

    def tree(v):
        yield v
        for c in children[v]:
            yield from tree(c[3])
    y = y0
    for band in bands:
        members = [m for r in band for m in tree(r)]
        rows = sorted({layer[m] for m in members})
        for k in rows:
            height = 0.0
            for m in members:
                if layer[m] == k:
                    r_ = by[m]["patching_rect"]
                    r_[0], r_[1] = round(xs[m], 1), round(y, 1)
                    height = max(height, r_[3])
            y += height + GAP_Y
    for l in patcher["lines"]:
        l["patchline"].pop("midpoints", None)
    return len(set(layer.values()))


def tuck_sources(patcher, ids=None):
    """Moves chains that feed other columns next to what they feed (what an author does first by hand).

    A *chain* is a box nothing feeds and everything that only it feeds (a clock, a click and the message before it).
    - A chain that feeds **one** box from outside (the second input of a model) stands above that box, over the inlet it goes to: left edge at the box's left edge plus the inlet's share of its width.
    - A chain that feeds **several** boxes (a counter, a click) stands above the rightmost of them, left edges aligned, its last box just above the topmost target.
    Only left edges and, for the second kind, heights change. Returns the number of chains moved."""
    by = {e["box"]["id"]: e["box"] for e in patcher["boxes"] if "patching_rect" in e["box"] and e["box"].get("maxclass") != "comment"}
    ids = [i for i in (ids or by) if i in by]
    ix = set(ids)
    cords = [(l["patchline"]["source"][0], l["patchline"]["source"][1], l["patchline"]["destination"][0], l["patchline"]["destination"][1]) for l in patcher["lines"]
             if l["patchline"]["source"][0] in ix and l["patchline"]["destination"][0] in ix and l["patchline"]["source"][0] != l["patchline"]["destination"][0]]
    preds, succs = collections.defaultdict(set), collections.defaultdict(set)
    for s, _, d, _ in cords:
        preds[d].add(s)
        succs[s].add(d)
    rect = lambda i: by[i]["patching_rect"]
    moved = 0
    for root in sorted((i for i in ids if not preds[i] and succs[i]), key=lambda i: rect(i)[0]):
        chain, grew = {root}, True
        while grew:
            grew = False
            for d in {d for s in chain if len(succs[s]) == 1 for d in succs[s]} - chain:
                if preds[d] <= chain:
                    chain.add(d)
                    grew = True
        targets = {d for s in chain for d in succs[s]} - chain
        if not targets or len(chain) > 6:
            continue
        right = max(targets, key=lambda i: rect(i)[0] + rect(i)[2] / 2)
        if len(targets) == 1:
            t = right
            inlet = min(di for s, _, d, di in cords if d == t and s in chain)
            n = max(1, by[t].get("numinlets", 1) - 1)
            top = min(rect(i)[0] for i in chain)
            width = max(rect(i)[0] + rect(i)[2] for i in chain) - top
            x = rect(t)[0] + (rect(t)[2] - width) * (inlet / n if n else 0)
            dy = 0.0
        else:
            x = rect(right)[0]
            top = min(rect(i)[0] for i in chain)
            bottom = max(rect(i)[1] + rect(i)[3] for i in chain)
            dy = max(0.0, min(rect(i)[1] for i in targets) - GAP_Y / 2 - bottom)
        shift = x - min(rect(i)[0] for i in chain)
        for i in chain:
            rect(i)[0] = round(rect(i)[0] + shift, 1)
            rect(i)[1] = round(rect(i)[1] + dy, 1)
        for l in patcher["lines"]:
            if l["patchline"]["source"][0] in chain or l["patchline"]["destination"][0] in chain:
                l["patchline"].pop("midpoints", None)
        moved += 1
    return moved
