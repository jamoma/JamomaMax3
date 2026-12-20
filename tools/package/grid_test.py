# SPDX-License-Identifier: AGPL-3.0-or-later
"""Rules 38 and 40 for a test made of steps: the flow (about, starter, steps, terminate) is one column at the left; beside each step stand the
toggles and assertions of its results in a grid under the step's outlets, the first to run at the top right and each row filling from right to
left; whatever else the test holds (the objects under test) is shelf-packed below, within the window. Boxes are moved and assertion boxes sized
(rule 43); no box is added or removed and no cord changes. A test of another shape raises `Skip` and is left as it was.

    python3 tools/package/grid_test.py <test.maxtest.maxpat> ...
"""
import collections
import json
import re
import sys

import layout_style as L

WRAP = 230.0


class Skip(Exception):
    """The test is not a chain of steps with a toggle and an assertion for each result."""


def tw(text):
    """Width of a box that holds one line of `text`."""
    return round(sum(L.char_width(c) for c in text) + 8, 1)


def components(boxes, lines, ids):
    """The connected groups of boxes (cords in either direction)."""
    parent = {i: i for i in ids}

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    for ln in lines:
        a, b = ln["patchline"]["source"][0], ln["patchline"]["destination"][0]
        if a in parent and b in parent:
            parent[find(a)] = find(b)
    groups = collections.defaultdict(list)
    for i in ids:
        groups[find(i)].append(i)
    return list(groups.values())


def prelude(byid, inl, first, used, most=8):
    """The boxes that feed `first` (directly or through each other), in the order they run, or [] if there are none or too many."""
    seen, todo = set(), [first]
    while todo:
        for p in inl[todo.pop()]:
            s = p["source"][0]
            if s not in seen and s not in used and byid[s]["maxclass"] != "comment":
                seen.add(s); todo.append(s)
    if not seen or len(seen) > most:
        return []
    order, left = [], set(seen)
    while left:
        ready = [i for i in left if not any(p["source"][0] in left for p in inl[i])]
        if not ready:
            return []
        ready.sort(key=lambda i: (byid[i]["patching_rect"][1], byid[i]["patching_rect"][0]))
        order.append(ready[0]); left.discard(ready[0])
    return order


def relayout(byid, lines, ids):
    """Lays the boxes of one group out again by the layout rules (a fixture chain spread over several columns of the old layout)."""
    group = set(ids)
    sub = {"rect": [0, 0, 1200.0, 800.0], "boxes": [{"box": byid[i]} for i in ids],
           "lines": [l for l in lines if l["patchline"]["source"][0] in group and l["patchline"]["destination"][0] in group]}
    L.layout_one(sub, [], "fixture")


def grid_test(data):
    """Lays out the top level of a chain test by rules 38 and 40 and returns the data; raises Skip for another shape."""
    top=data["patcher"]
    byid={b["box"]["id"]:b["box"] for b in top["boxes"]}
    ids=list(byid)
    steps=sorted([i for i,b in byid.items() if re.fullmatch(r"step\d+",i) and "patcher" in b],key=lambda s:int(s[4:]))
    if not steps: raise Skip("no steps")
    inl=collections.defaultdict(list); outl=collections.defaultdict(list)
    for l in top["lines"]:
        p=l["patchline"]; inl[p["destination"][0]].append(p); outl[p["source"][0]].append(p)
    cells={}   # step -> list of (toggle id, assert id) in outlet order
    used=set()
    for s in steps:
        cs=[]
        for p in sorted(outl[s],key=lambda q:q["source"][1]):
            if p["source"][1]==0: continue
            t=byid[p["destination"][0]]
            if t["maxclass"]!="toggle": raise Skip("outlet not to toggle")
            nxt=outl[t["id"]]
            if len(nxt)!=1 or not (byid[nxt[0]["destination"][0]].get("text") or "").startswith("test.assert"): raise Skip("toggle not to assert")
            cs.append((t["id"],nxt[0]["destination"][0]))
        cells[s]=cs
        for t,a in cs: used|={t,a}
    # flow order
    cur=[i for i in ids if not inl[i] and i not in used and not (byid[i]["maxclass"]=="comment")]
    start=[i for i in cur if any(q["destination"][0]=="step0" for q in outl[i])]
    if len(start)==1: order=[start[0]]
    else:
        order=prelude(byid,inl,"step0",used)   # several starters, a counter, a selector: the boxes before the first step are one flow
        if not order: raise Skip("no single starter")
    while True:
        nxt=[q["destination"][0] for q in outl[order[-1]] if (q["source"][1]==0 or len(order)==1) and q["destination"][0] not in used]
        nxt=[n for n in nxt if n in steps or byid[n].get("text")=="test.terminate"]
        if not nxt: break
        if len(set(nxt))!=1: raise Skip("flow branches")
        if nxt[0] in order: raise Skip("loop")
        order.append(nxt[0])
    if order[-1] in steps or len(order)<3: raise Skip("no terminate")
    flowset=set(order)|used
    if "about" in byid and byid["about"]["maxclass"]=="comment": flowset.add("about")
    # widths
    for s in steps:
        b=byid[s]; K=len(cells[s]); b["patching_rect"][2]=max(tw(b["text"]),14.0*(K+1)+20)
    fw=max(byid[i]["patching_rect"][2] for i in order)
    AX=30+fw+60
    y=20.0
    if "about" in byid and byid["about"]["maxclass"]=="comment":
        b=byid["about"]; b["patching_rect"][0]=30.0; b["patching_rect"][1]=y; b["patching_rect"][2]=min(b["patching_rect"][2],640.0)
        y+=b["patching_rect"][3]+24
    XR=1180.0
    bottom=y
    for i in order:
        b=byid[i]; b["patching_rect"][0]=30.0; b["patching_rect"][1]=round(y,1)
        H=0
        if i in steps and cells[i]:
            cx=AX; cy=y+44; rowh=0
            WR=230.0
            for cand in (300.0,):
                WR=cand; tot=0
                for t,a in cells[i]:
                    w=tw(byid[a]["text"]); tot+=(min(w,cand) if w>cand else w)+24
                if AX+tot-24<=XR: break
            # cells in the order they run: outlets fire right to left, so the last outlet runs first; the first cell is at the top right,
            # a row fills right to left, then the next row below
            rows=[[]]; used_w=0.0
            for t,a in reversed(cells[i]):
                ab=byid[a]; text=ab["text"]; w=tw(text); lines=1
                tokw=max(sum(L.char_width(c) for c in x) for x in text.split(' '))+16
                if w>WR: w=max(WR,tokw); lines=L.wrapped_lines(text,w)
                ab["patching_rect"][2]=round(w,1); ab["patching_rect"][3]=22 if lines==1 else 22+13*(lines-1)
                if lines>1: ab["linecount"]=lines
                else: ab.pop("linecount",None)
                cw=max(w,24.0)
                if rows[-1] and AX+used_w+cw>XR: rows.append([]); used_w=0.0
                rows[-1].append((t,a,cw)); used_w+=cw+24
            rowwidth=[sum(c[2]+24 for c in r)-24 for r in rows]
            Rg=AX+max(rowwidth)
            for r in rows:
                x=Rg; rowh=0
                for t,a,cw in r:
                    ab=byid[a]; x-=cw
                    tb=byid[t]; tb["patching_rect"][0]=round(x,1); tb["patching_rect"][1]=round(cy,1)
                    ab["patching_rect"][0]=round(x,1); ab["patching_rect"][1]=round(cy+44,1)
                    x-=24; rowh=max(rowh,44+ab["patching_rect"][3])
                cy+=rowh+16
            cy-=16
            H=cy-y
        y+=max(44.0,H+24.0 if H else 44.0)
        bottom=y
    rest=[c for c in components(top["boxes"],top["lines"],ids) if not (set(c)&flowset)]
    def bbox(c):
        r=[byid[i]["patching_rect"] for i in c]
        return min(a[0] for a in r),min(a[1] for a in r),max(a[0]+a[2] for a in r),max(a[1]+a[3] for a in r)
    rest.sort(key=lambda c:(bbox(c)[1]//200,bbox(c)[0],bbox(c)[1]))
    for c in rest:
        x0,y0,x1,y1=bbox(c)
        if x1-x0>XR-30:
            relayout(byid,top["lines"],c); x0,y0,x1,y1=bbox(c)
        if x1-x0>XR-30: raise Skip("a fixture is wider than the window")
    sx=30.0; sy=bottom+30; shelf=0
    for c in rest:
        x0,y0,x1,y1=bbox(c); w=x1-x0; h=y1-y0
        if sx+w>XR and sx>30: sx=30.0; sy+=shelf+30; shelf=0
        dx=sx-x0; dy=sy-y0
        for i in c:
            r=byid[i]["patching_rect"]; r[0]=round(r[0]+dx,1); r[1]=round(r[1]+dy,1)
        sx+=w+30; shelf=max(shelf,h)
    W=max(b["patching_rect"][0]+b["patching_rect"][2] for b in byid.values()); H=max(b["patching_rect"][1]+b["patching_rect"][3] for b in byid.values())
    r=top["rect"]; top["rect"]=[r[0],r[1],round(min(1200.0,max(500.0,W+20)),1),round(min(800.0,H+30),1)]
    return {"patcher":top}


if __name__ == "__main__":
    for path in sys.argv[1:]:
        data = json.load(open(path))
        try:
            out = grid_test(data)
        except Skip as why:
            print("%s: kept (%s)" % (path, why))
            continue
        json.dump(out, open(path, "w"), indent=1)
        print("%s: grid laid out, metrics %s" % (path, L.metrics(out["patcher"])))
