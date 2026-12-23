# SPDX-License-Identifier: AGPL-3.0-or-later
"""Splits a test that is a chain of steps into pieces that each run within the runner's time limit.

A test is `loadbang -> p start -> step -> step -> ... -> p stop -> test.terminate` with a `p fixture`; a step's outlet 0 goes to the next step and its
other outlets go to a toggle and a `test.assert` each. A piece keeps the start, the stop, the terminate, the fixture and the named consecutive steps with
their toggles and assertions; the chain is joined again around the steps that are gone. Assertion names do not change. The pieces are laid out afterwards
(`grid_test.py`, `common_grid.py`).

    python3 tools/package/split_test.py <test> <new name>=<step>,<step>... [<new name>=...]   (the name of a piece is the file name without .maxtest.maxpat)
"""
import copy
import json
import os
import sys


class SplitError(Exception):
    """The steps named do not exist or do not follow each other."""


def chain_of(patcher):
    """The ids of the steps in the order of the chain: from `p start` along outlet 0 to `p stop`."""
    by = {e["box"]["id"]: e["box"] for e in patcher["boxes"]}
    start = next(i for i, b in by.items() if b.get("text") == "p start")
    nxt = {}
    for e in patcher["lines"]:
        s, d = e["patchline"]["source"], e["patchline"]["destination"]
        if s[1] == 0 and (by[s[0]].get("text") or "").startswith("p ") and (by[d[0]].get("text") or "").startswith("p "):
            nxt.setdefault(s[0], d[0])
    order, here = [], nxt.get(start)
    while here is not None and by[here].get("text") != "p stop":
        order.append(here)
        here = nxt.get(here)
    return order, start


def split(patcher, steps):
    """A copy of the test patcher that holds only the named steps (names without the `p `), which must be consecutive in the chain."""
    patcher = copy.deepcopy(patcher)
    by = {e["box"]["id"]: e["box"] for e in patcher["boxes"]}
    order, start = chain_of(patcher)
    name_of = {i: by[i]["text"][2:] for i in order}
    wanted = []
    for n in steps:
        found = [i for i in order if name_of[i] == n]
        if not found:
            raise SplitError("no step named %s" % n)
        wanted.append(found[0])
    positions = [order.index(i) for i in wanted]
    if positions != list(range(positions[0], positions[0] + len(positions))):
        raise SplitError("the steps do not follow each other in the chain")
    gone = {i for i in order if i not in wanted}
    stop = next(i for i, b in by.items() if b.get("text") == "p stop")
    removed = set(gone)
    for e in patcher["lines"]:  # the toggles and assertions that hang on a removed step
        s, d = e["patchline"]["source"][0], e["patchline"]["destination"][0]
        if s in gone and by[d].get("maxclass") == "toggle":
            removed.add(d)
    for e in patcher["lines"]:
        s, d = e["patchline"]["source"][0], e["patchline"]["destination"][0]
        if s in removed and s not in gone and (by[d].get("text") or "").startswith("test.assert"):
            removed.add(d)
    patcher["boxes"] = [e for e in patcher["boxes"] if e["box"]["id"] not in removed]
    lines = [e for e in patcher["lines"] if e["patchline"]["source"][0] not in removed and e["patchline"]["destination"][0] not in removed]
    lines = [e for e in lines if not (e["patchline"]["source"][1] == 0 and e["patchline"]["source"][0] in (start, *order) and e["patchline"]["destination"][0] in (*order, stop))]
    lines.append({"patchline": {"source": [start, 0], "destination": [wanted[0], 0]}})
    for a, b in zip(wanted, wanted[1:]):
        lines.append({"patchline": {"source": [a, 0], "destination": [b, 0]}})
    lines.append({"patchline": {"source": [wanted[-1], 0], "destination": [stop, 0]}})
    patcher["lines"] = lines
    return patcher


def main(argv):
    """Writes each piece next to the test, lays it out and keeps nothing but the pieces."""
    path = argv[0]
    data = json.load(open(path))
    folder, base = os.path.dirname(path), os.path.basename(path)
    for spec in argv[1:]:
        name, steps = spec.split("=")
        out = copy.deepcopy(data)
        out["patcher"] = split(data["patcher"], steps.split(","))
        target = os.path.join(folder, name + ".maxtest.maxpat")
        json.dump(out, open(target, "w"), indent=1)
        print("wrote", target)


if __name__ == "__main__":
    main(sys.argv[1:])
