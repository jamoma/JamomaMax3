# SPDX-License-Identifier: AGPL-3.0-or-later
"""Repeated blocks become subpatchers with the same ports (rule 22, and rule 45 for the ports), in any patcher.

1. **Hubs** are the boxes that feed many others (a model, a click, a clock): `HUB_DEGREE` distinct targets or more. They stay where they are and are not part of a block.
2. **Blocks** are found by structure: take the smallest connected group of the other boxes (at least `MIN_SIZE` boxes) that occurs again, with the same objects and the same cords between
   them, either as a group of its own or inside a larger one; every occurrence is a block. Repeat on what is left (the signal chains that held the first blocks are now blocks of their own).
3. **Ports by role.** All blocks of one kind get the same inlets and outlets in the same order: one inlet for each set of inner inlets that one outside source feeds together (in any block),
   one outlet for each inner outlet that leaves the block (in any block), ordered by the role of the inner box (top to bottom in the first block, then by port number), never by where the
   outside sources happen to stand. A block that does not use a port leaves it unconnected.
4. The inside of each block is laid out by the layout rules, and the order of the `inlet` boxes (and of the `outlet` boxes) from left to right is the order of the ports (Max numbers them that way, rule 44).

    python3 tools/package/encapsulate_group.py <test.maxtest.maxpat> ...
"""
import collections
import copy
import json
import re
import sys

import check_layout_changed as C
import encapsulate_fixture as E
import layout_style as L
import pad_scrolling as P

DEBUG = False
HUB_DEGREE = 4
MIN_SIZE = 3
SKIP = ("comment", "inlet", "outlet")


def label(box):
    """What makes two boxes the same kind of object: class, first word of the text, number of ports."""
    return (box.get("maxclass"), (box.get("text") or "").split(" ")[0], box.get("numinlets"), box.get("numoutlets"))


def graph(patcher):
    """(boxes by id, cords as (source, outlet, destination, inlet)) of the boxes that can be part of a block."""
    boxes = {e["box"]["id"]: e["box"] for e in patcher["boxes"] if "patching_rect" in e["box"] and e["box"].get("maxclass") not in SKIP and e["box"].get("id") != P.PAD_ID}
    cords = [(l["patchline"]["source"][0], l["patchline"]["source"][1], l["patchline"]["destination"][0], l["patchline"]["destination"][1]) for l in patcher["lines"]]
    return boxes, cords


def hubs_of(boxes, cords, degree):
    """The boxes that feed `degree` distinct boxes or more."""
    targets = collections.defaultdict(set)
    for s, _, d, _ in cords:
        targets[s].add(d)
    return {i for i in boxes if len(targets[i]) >= degree}


def components(ids, cords):
    """The connected groups of `ids` (cords in either direction), each a sorted list."""
    parent = {i: i for i in ids}

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    for s, _, d, _ in cords:
        if s in parent and d in parent:
            parent[find(s)] = find(d)
    groups = collections.defaultdict(list)
    for i in ids:
        groups[find(i)].append(i)
    return [sorted(g) for g in groups.values()]


def embeddings(pattern, boxes, cords, free):
    """Every way the group `pattern` (with its cords) occurs inside `free`: a list of dicts pattern box -> box. Same objects, same cords between them, nothing else between them."""
    pset = set(pattern)
    pedges = collections.Counter((s, so, d, di) for s, so, d, di in cords if s in pset and d in pset)
    order = [pattern[0]]
    while len(order) < len(pattern):  # an order in which every box after the first touches an earlier one
        for i in pattern:
            if i not in order and any((s in order and d == i) or (d in order and s == i) for s, _, d, _ in pedges):
                order.append(i)
                break
        else:
            return []
    found = []

    def between(mapping, a, b):
        """The cords from the image of a to the image of b, as (outlet, inlet)."""
        return collections.Counter((so, di) for s, so, d, di in cords if s == mapping[a] and d == mapping[b])

    def pattern_between(a, b):
        return collections.Counter((so, di) for s, so, d, di in pedges if s == a and d == b)

    def extend(mapping, k):
        if k == len(order):
            found.append(dict(mapping))
            return
        p = order[k]
        used = set(mapping.values())
        anchors = [q for q in order[:k] if pattern_between(q, p) or pattern_between(p, q)]
        candidates = set()
        q = anchors[0]
        for s, so, d, di in cords:
            if pattern_between(q, p) and s == mapping[q] and d in free:
                candidates.add(d)
            if pattern_between(p, q) and d == mapping[q] and s in free:
                candidates.add(s)
        for c in sorted(candidates):
            if c in used or label(boxes[c]) != label(boxes[p]):
                continue
            mapping[p] = c
            if all(between(mapping, q2, p) == pattern_between(q2, p) and between(mapping, p, q2) == pattern_between(p, q2) for q2 in order[:k]) \
                    and between(mapping, p, p) == pattern_between(p, p):
                extend(mapping, k + 1)
            del mapping[p]
    for start in sorted(free):
        if label(boxes[start]) == label(boxes[pattern[0]]):
            extend({pattern[0]: start}, 1)
    return found


def find_repeats(patcher, hub_degree=None, min_size=None):
    """The kinds of block of a patcher: a list of lists of mappings (pattern box -> box), one mapping for each block of the kind; the first is the reference."""
    hub_degree = HUB_DEGREE if hub_degree is None else hub_degree
    min_size = MIN_SIZE if min_size is None else min_size
    boxes, cords = graph(patcher)
    free = set(boxes) - hubs_of(boxes, cords, hub_degree)
    kinds = []
    while True:
        chosen = None
        for comp in sorted(components(sorted(free), cords), key=lambda c: (len(c), c)):
            if len(comp) < min_size:
                continue
            found = embeddings(comp, boxes, cords, free)
            picked, taken = [], set()
            for m in sorted(found, key=lambda m: (0 if set(m.values()) == set(comp) else 1, sorted(m.values()))):
                image = set(m.values())
                if image & taken:
                    continue
                picked.append(m)
                taken |= image
            if len(picked) >= 2:
                chosen = (picked, taken)
                break
        if not chosen:
            return kinds
        kinds.append(chosen[0])
        free -= chosen[1]


def position(box):
    """Sort key: top to bottom, then left to right."""
    r = box["patching_rect"]
    return (round(r[1]), r[0])


def ports_of(patcher, kind):
    """(inlets, outlets) shared by every block of a kind: inlets = ordered list of sets of inner (pattern box, inlet); outlets = ordered list of (pattern box, outlet)."""
    boxes, cords = graph(patcher)
    ref = kind[0]
    rank = {p: n for n, p in enumerate(sorted(ref, key=lambda p: position(boxes[ref[p]])))}
    parent = {}

    def find(x):
        parent.setdefault(x, x)
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    outlets = set()
    for m in kind:
        back = {v: k for k, v in m.items()}
        feeds = collections.defaultdict(set)
        for s, so, d, di in cords:
            if d in back and s not in back:
                feeds[(s, so)].add((back[d], di))
            if s in back and d not in back:
                outlets.add((back[s], so))
        for roles in feeds.values():
            roles = sorted(roles)
            for r in roles:
                find(r)
            for r in roles[1:]:
                parent[find(r)] = find(roles[0])
    classes = collections.defaultdict(set)
    for r in list(parent):
        classes[find(r)].add(r)
    key = lambda r: (rank[r[0]], r[1])
    inlets = sorted(classes.values(), key=lambda c: min(key(r) for r in c))
    return [sorted(c, key=key) for c in inlets], sorted(outlets, key=key)


def kind_name(patcher, kind):
    """A name for a kind of block, from the objects in it."""
    boxes, _ = graph(patcher)
    words = {(boxes[v].get("text") or "").split(" ")[0] for v in kind[0].values()}
    for word, name in (("phasor~", "tone"), ("minmax~", "measure")):
        if word in words:
            return name
    return "block"


def block_names(patcher, kind, base):
    """One name for each block of a kind: `base_<what differs>`; made unique."""
    boxes, _ = graph(patcher)
    ref = kind[0]
    order = sorted(ref, key=lambda p: position(boxes[ref[p]]))
    args = []
    for m in kind:
        a = []
        for p in order:
            words = (boxes[m[p]].get("text") or "").split(" ")[1:]
            a.append(words)
        args.append(a)
    names = []
    for k, a in enumerate(args):
        differing = [a[i][j] for i in range(len(order)) for j in range(len(a[i])) if len({(x[i][j] if j < len(x[i]) else None) for x in args}) > 1]
        word = ""
        if differing:
            word = differing[0]
            same = [w for w in differing if re.sub(r"_[^_]*$", "", w) == re.sub(r"_[^_]*$", "", word)]
            if len(same) > 1:
                word = re.sub(r"_[^_]*$", "", word)
        word = re.sub(r"[^a-z0-9_]", "_", word.lower()).strip("_")
        names.append(base + ("_" + word if word else ""))
    seen = collections.Counter()
    out = []
    for n in names:
        seen[n] += 1
        out.append(n if seen[n] == 1 else "%s_%d" % (n, seen[n]))
    return out


def build_block(patcher, mapping, inlets, outlets, name):
    """Moves the boxes of `mapping` into `p name` with the given ports. Returns the id of the new box."""
    ids = list(mapping.values())
    inside = set(ids)
    by = {e["box"]["id"]: e["box"] for e in patcher["boxes"]}
    lines = [l["patchline"] for l in patcher["lines"]]
    sub = E.make_sub(patcher, [{"box": copy.deepcopy(by[i])} for i in ids], [{"patchline": copy.deepcopy(p)} for p in lines if p["source"][0] in inside and p["destination"][0] in inside])
    for k, roles in enumerate(inlets):
        sub["boxes"].append({"box": {"id": "in%d" % k, "maxclass": "inlet", "numinlets": 0, "numoutlets": 1, "outlettype": [""], "patching_rect": [20.0 + 60 * k, 20.0, 30.0, 30.0], "index": k + 1, "comment": ""}})
        for p, di in roles:
            sub["lines"].append({"patchline": {"source": ["in%d" % k, 0], "destination": [mapping[p], di]}})
    for k, (p, so) in enumerate(outlets):
        sub["boxes"].append({"box": {"id": "out%d" % k, "maxclass": "outlet", "numinlets": 1, "numoutlets": 0, "patching_rect": [20.0 + 60 * k, 400.0, 30.0, 30.0], "index": k + 1, "comment": ""}})
        sub["lines"].append({"patchline": {"source": [mapping[p], so], "destination": ["out%d" % k, 0]}})
    sub["rect"] = [100.0, 100.0, 600.0, 500.0]
    L.layout_one(sub, [], name)
    # rule 44: Max numbers the ports by the x of their boxes, so the boxes stand in the order of the ports
    for kind_ in ("inlet", "outlet"):
        ports = [e["box"] for e in sub["boxes"] if e["box"]["maxclass"] == kind_]
        ports.sort(key=lambda b: int(re.sub(r"\D", "", b["id"])))
        xs = sorted(b["patching_rect"][0] for b in ports)
        for b, x in zip(ports, xs):
            b["patching_rect"][0] = x
    rs = [e["box"]["patching_rect"] for e in sub["boxes"]]
    sub["rect"] = [100.0, 100.0, min(1200.0, max(r[0] + r[2] for r in rs) + 20), min(800.0, max(r[1] + r[3] for r in rs) + 20)]
    pid = "p_" + name
    top = min((by[i] for i in ids), key=position)["patching_rect"]
    nb = {"id": pid, "maxclass": "newobj", "text": "p " + name, "numinlets": len(inlets), "numoutlets": len(outlets), "outlettype": [""] * len(outlets),
          "patching_rect": [top[0], top[1], round(len("p " + name) * 6.6 + 8 + 14 * max(len(inlets), len(outlets)), 1), 22.0], "patcher": sub}
    new = [l for l in patcher["lines"] if l["patchline"]["source"][0] not in inside and l["patchline"]["destination"][0] not in inside]
    back = {v: k for k, v in mapping.items()}
    port_in = {}
    for k, roles in enumerate(inlets):
        for r in roles:
            port_in[r] = k
    port_out = {r: k for k, r in enumerate(outlets)}
    for p in lines:
        if p["destination"][0] in inside and p["source"][0] not in inside:
            new.append({"patchline": {**p, "destination": [pid, port_in[(back[p["destination"][0]], p["destination"][1])]]}})
        elif p["source"][0] in inside and p["destination"][0] not in inside:
            new.append({"patchline": {**p, "source": [pid, port_out[(back[p["source"][0]], p["source"][1])]]}})
    patcher["boxes"] = [e for e in patcher["boxes"] if e["box"]["id"] not in inside] + [{"box": nb}]
    seen, res = set(), []
    for l in new:
        k = json.dumps([l["patchline"]["source"], l["patchline"]["destination"]])
        if k not in seen:
            seen.add(k)
            res.append(l)
    patcher["lines"] = res
    return pid


MIN_SEPARATE = 8  # boxes that nothing connects to the main flow before they are worth a subpatcher of their own
RELAY_WORDS = ("r", "s", "j.send", "j.receive")


def encapsulate_separate(patcher):
    """Rule 47: boxes that no cord joins to the main flow (relays, bookkeeping) are made one subpatcher without ports. Returns its name, or None.

    The main flow is the connected group with most boxes. A `j.init` and comments stay where they are (a `j.init` only initialises the models of its own level)."""
    boxes, cords = graph(patcher)
    comps = sorted(components(sorted(boxes), cords), key=len, reverse=True)
    if len(comps) < 2:
        return None
    rest = [i for comp in comps[1:] for i in comp if (boxes[i].get("text") or "").split(" ")[0] != "j.init"]
    if len(rest) < MIN_SEPARATE:
        return None
    words = [(boxes[i].get("text") or "").split(" ")[0] for i in rest]
    name = "relays" if sum(w in RELAY_WORDS for w in words) * 5 >= len(words) * 3 else "bookkeeping"
    build_block(patcher, {i: i for i in rest}, [], [], name)
    return name


def validate(patcher, path="top"):
    """Problems of the cords and ports of a patcher and of those inside it: duplicates, ports that do not exist, port counts that do not match the boxes inside."""
    by = {e["box"]["id"]: e["box"] for e in patcher["boxes"]}
    seen, bad = set(), []
    for l in patcher["lines"]:
        s, d = l["patchline"]["source"], l["patchline"]["destination"]
        if (tuple(s), tuple(d)) in seen:
            bad.append(("duplicate cord", path, s, d))
        seen.add((tuple(s), tuple(d)))
        if s[0] not in by or d[0] not in by:
            bad.append(("cord to a box that is not there", path, s, d))
        elif s[1] >= by[s[0]].get("numoutlets", 1) or d[1] >= by[d[0]].get("numinlets", 1):
            bad.append(("cord to a port that does not exist", path, s, d))
    for b in by.values():
        if "patcher" in b:
            sub = b["patcher"]
            ni = sum(1 for x in sub["boxes"] if x["box"]["maxclass"] == "inlet")
            no = sum(1 for x in sub["boxes"] if x["box"]["maxclass"] == "outlet")
            if ni != b.get("numinlets", 0) and not (ni == 0 and b.get("numinlets") == 1):
                bad.append(("inlet count", b.get("text"), ni, b.get("numinlets")))
            if no != b.get("numoutlets", 0):
                bad.append(("outlet count", b.get("text"), no, b.get("numoutlets")))
            bad += validate(sub, path + ">" + str(b.get("text")))
    return bad


def encapsulate_repeats(patcher, groups=None):
    """Finds the repeated blocks of a patcher and makes each a subpatcher; returns the names made. `groups`, if given, is filled with box id -> kind of block."""
    made = []
    kinds = find_repeats(patcher)
    plans = [(kind, ports_of(patcher, kind), kind_name(patcher, kind), block_names(patcher, kind, kind_name(patcher, kind))) for kind in kinds]
    for kind, (inlets, outlets), base, names in plans:
        for m, n in zip(kind, names):
            pid = build_block(patcher, m, inlets, outlets, n)
            made.append(n)
            if groups is not None:
                groups[pid] = base
    return made




def is_step_with_pairs(box):
    """True for a subpatcher with an outlet (a step, rule 42) that holds at least three receives each feeding a route."""
    sub = box.get("patcher")
    if sub is None or box.get("text") == "p fixture":
        return False
    by = {e["box"]["id"]: e["box"] for e in sub["boxes"]}
    pairs = sum(1 for e in sub["lines"] if by.get(e["patchline"]["source"][0], {}).get("text", "").startswith("r ")
                and by.get(e["patchline"]["destination"][0], {}).get("text", "").startswith("route "))
    return pairs >= 3 and any(b["maxclass"] == "outlet" for b in by.values())


def improve(sub, with_relays):
    """Encapsulates the repeated blocks (and, if asked, the relays) of one subpatcher and lays it out again by the guide. Returns the best layout, or None if nothing was made."""
    import fit_width as F
    import fix_widths
    import layer_layout as Y
    import push_down as D
    import reflow as R
    groups = {}
    separate = encapsulate_separate(sub) if with_relays else None
    made = encapsulate_repeats(sub, groups) + ([separate] if separate else [])
    if not made:
        return None
    fix_widths.fix_widths(sub)
    sub["boxes"] = [e for e in sub["boxes"] if e["box"].get("id") != P.PAD_ID]  # the padding is made again at the end
    best, best_key = None, None
    for far_first, tuck in ((True, True), (False, True), (True, False), (False, False)):
        trial = copy.deepcopy(sub)
        boxes, cords = graph(trial)
        for comp in components(sorted(boxes), cords):
            if len(comp) >= 4:
                Y.layer_layout(trial, comp, width=1100.0, groups=groups, far_first=far_first)
                if tuck:
                    Y.tuck_sources(trial, comp)
        E.pack(trial)
        D.push_down(trial)
        R.make_room(trial)
        F.fit(trial, wrap=False)
        key = L.metrics(trial)
        if DEBUG:
            print("variant", far_first, tuck, key)
        if best is None or (key[0], key[2] * 5 + key[1]) < (best_key[0], best_key[2] * 5 + best_key[1]):
            best, best_key = trial, key
    best["_made"] = len(made)
    return best


def apply_to(path, wanted, with_relays):
    """Improves every subpatcher of the top level of a test that `wanted` picks; keeps the file only if the layout check passes and no interface changes."""
    import fit_width as F
    original = open(path).read()
    data = json.loads(original)
    before = C.totals(data["patcher"], True, True)
    targets = [e["box"] for e in data["patcher"]["boxes"] if wanted(e["box"])]
    if not targets:
        return "%s: nothing to do" % path
    made = 0
    for target in targets:
        best = improve(target["patcher"], with_relays)
        if best is not None:
            made += best.pop("_made")
            target["patcher"].clear()
            target["patcher"].update(best)
    if not made:
        return "%s: no repeated blocks" % path
    results = []
    for wrap in (True, False):
        trial = copy.deepcopy(data)
        for e in trial["patcher"]["boxes"]:
            if wanted(e["box"]):
                F.fit(e["box"]["patcher"], wrap=wrap)
                P.pad_all(e["box"]["patcher"])
        P.pad_all(trial["patcher"])
        text = json.dumps(trial, indent=1)
        problems = [x for e in trial["patcher"]["boxes"] if "patcher" in e["box"] for x in validate(e["box"]["patcher"])]
        after = C.totals(json.loads(text)["patcher"], True, True)
        why = "invalid: %s" % problems[:2] if problems else (C.verdict(before, after) or ("interface order changed" if C.port_problems_of_text(original, text) else None))
        results.append((why, text, after))
        if not why and after[3] == 0:
            break  # fits: no need to try the other
    passing = [r for r in results if not r[0]]
    if not passing:
        return "%s: kept as it was (%s) %s -> %s" % (path, results[-1][0], before, results[-1][2])
    why, text, after = min(passing, key=lambda r: (r[2][3], r[2][1] + 5 * r[2][2]))
    open(path, "w").write(text)
    return "%s: %d blocks; %s -> %s" % (path, made, before, after)


def apply_to_fixture(path):
    """Encapsulates the repeated blocks and the relays of the `p fixture` of a test, lays it out again and fits it; keeps the file only if it is not worse."""
    return apply_to(path, lambda b: b.get("text") == "p fixture" and "patcher" in b, True)


def apply_to_steps(path):
    """The same for the steps of a test that repeat a receive and a route (rule 23); the step keeps its inlet and outlets in order."""
    return apply_to(path, is_step_with_pairs, False)


if __name__ == "__main__":
    for path in [a for a in sys.argv[1:] if a != "--steps"]:
        print(apply_to_steps(path) if "--steps" in sys.argv else apply_to_fixture(path))
