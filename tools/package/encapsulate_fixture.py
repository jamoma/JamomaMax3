#!/usr/bin/env python3
"""Rule 42: the top level of a test shows the outcome of its assertions.

Everything that is not a toggle, an assertion, a step, a starter, `test.terminate` or a comment (the
fixture: the model under test, the sends and receives around it, the audio or video plumbing) goes
into one subpatcher `p fixture`, placed below `test.terminate`. Cords between the fixture and the
rest are not allowed (the fixture talks through `send` and `receive`); the tool stops if there are any.
The fixture is laid out by the style guide and packed in rows within the window, and the patchers
that scroll get their padding (rule 41).

    python3 tools/package/encapsulate_fixture.py <test.maxtest.maxpat> ...
"""
import collections
import copy
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import layout_style as L  # noqa: E402
import pad_scrolling as P  # noqa: E402


def make_sub(template, boxes, lines):
    """A subpatcher with the settings of `template` and the given boxes and lines."""
    sub = {k: v for k, v in copy.deepcopy(template).items() if k not in ("boxes", "lines")}
    sub["boxes"], sub["lines"] = boxes, lines
    return sub


def pack(sub,width=1160.0,gap=40.0):
    ids=[b['box']['id'] for b in sub['boxes'] if 'patching_rect' in b['box']]
    adj=collections.defaultdict(set)
    for l in sub['lines']:
        a,b=l['patchline']['source'][0],l['patchline']['destination'][0]; adj[a].add(b); adj[b].add(a)
    seen=set(); groups=[]
    for i in ids:
        if i in seen: continue
        st=[i]; seen.add(i); g=[]
        while st:
            x=st.pop(); g.append(x)
            for y in adj[x]:
                if y not in seen: seen.add(y); st.append(y)
        groups.append(g)
    by={b['box']['id']:b['box'] for b in sub['boxes']}
    def bb(g):
        r=[by[i]['patching_rect'] for i in g]
        return min(a[0] for a in r),min(a[1] for a in r),max(a[0]+a[2] for a in r),max(a[1]+a[3] for a in r)
    groups.sort(key=lambda g:(-len(g)>-6 and 0 or 1,bb(g)[0]))
    big=[g for g in groups if len(g)>=6]; small=[g for g in groups if len(g)<6]
    y=20.0
    for g in big:
        x0,y0,x1,y1=bb(g)
        for i in g: by[i]['patching_rect'][0]+=20-x0; by[i]['patching_rect'][1]+=y-y0
        y+=y1-y0+gap
    x=20.0; rowh=0.0
    for g in small:
        x0,y0,x1,y1=bb(g); w=x1-x0; h=y1-y0
        if x>20 and x+w>width: x=20.0; y+=rowh+gap; rowh=0.0
        for i in g: by[i]['patching_rect'][0]+=x-x0; by[i]['patching_rect'][1]+=y-y0
        x+=w+gap; rowh=max(rowh,h)


def is_kept(box):
    """True for what stays on the top level: toggles, assertions, steps and starters (a subpatcher with an outlet; one without, such as `p view`, is part of the fixture), terminate, comments, the padding."""
    text = box.get("text", "")
    return (box.get("id") == P.PAD_ID or box["maxclass"] in ("toggle", "comment") or text.startswith(("test.assert", "test.terminate", "j.initialized", "j.init"))
            or text == "loadbang" or ("patcher" in box and text.startswith("p ") and text != "p fixture" and box.get("numoutlets", 0) > 0))


def encapsulate(path):
    """Move the fixture of one test into `p fixture`. Returns a one-line report."""
    name = "fixture"
    data = json.load(open(path))
    top = data["patcher"]
    by = {e["box"]["id"]: e["box"] for e in top["boxes"]}
    if name in by:
        return "%s: already has p %s" % (os.path.basename(path), name)
    fixture = {i for i, b in by.items() if not is_kept(b)}
    if not fixture:
        return "%s: no fixture" % os.path.basename(path)
    for line in top["lines"]:
        a, b = line["patchline"]["source"][0], line["patchline"]["destination"][0]
        if (a in fixture) != (b in fixture):
            return "%s: NOT changed, a cord joins the fixture and the rest (%s to %s)" % (os.path.basename(path), a, b)
    template = next((b["patcher"] for b in by.values() if "patcher" in b), {"fileversion": 1, "rect": [100.0, 100.0, 600.0, 400.0]})
    sub = make_sub(template, [{"box": by[i]} for i in fixture], [l for l in top["lines"] if l["patchline"]["source"][0] in fixture])
    L.layout_one(sub, [], name)
    pack(sub)
    rects = [e["box"]["patching_rect"] for e in sub["boxes"]]
    sub["rect"] = [100.0, 100.0, round(min(1200.0, max(r[0] + r[2] for r in rects) + 20), 1), round(min(800.0, max(r[1] + r[3] for r in rects) + 20), 1)]
    kept = [e for e in top["boxes"] if e["box"]["id"] in by and not (e["box"]["id"] in fixture) and e["box"]["id"] != P.PAD_ID]
    y = max(e["box"]["patching_rect"][1] + e["box"]["patching_rect"][3] for e in kept) + 44
    kept.append({"box": {"id": name, "maxclass": "newobj", "text": "p " + name, "numinlets": 0, "numoutlets": 0,
                         "patching_rect": [30.0, round(y, 1), 70.0, 22.0], "patcher": sub}})
    top["boxes"] = kept
    top["lines"] = [l for l in top["lines"] if l["patchline"]["source"][0] not in fixture]
    P.pad_all(top)
    json.dump(data, open(path, "w"), indent=1)
    return "%s: %d boxes into p %s, metrics %s" % (os.path.basename(path), len(fixture), name, L.metrics(sub))


if __name__ == "__main__":
    for p in sys.argv[1:]:
        print(encapsulate(p))
