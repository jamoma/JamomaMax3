#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Checks that no test waits a fixed time for set-up (docs/patching-style.md, rules 26, 27 and 29).

A fixed time that is long enough on one computer is too short on another. Two things are reported:

1. A `delay` whose comment gives a set-up reason (something loads, is made or is initialised).
2. A test that holds a model, has no `j.initialized`, and whose first step opens with a `delay`.

A test that is new must have neither. One that is changed must not get more of them.

    check_waits.py --staged          the tests in the index against HEAD (the pre-commit hook)
    check_waits.py [--base REF]      the tests that differ from REF (default HEAD), and new ones
    check_waits.py --all             every test of the tree
"""

import json
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import check_layout_changed as C  # noqa: E402

SETUP = re.compile(r"\b(load(s|ed|ing)?|made|creat(e|ed|es|ing)|initiali[sz]\w*|set[ -]?up)\b|context is", re.IGNORECASE)
MODEL = re.compile(r"^(j\.model\b|\S+\.model(\s|$))")
TESTS = "tests/integration/JamomaIntegrationTests/patchers/tests"


def boxes_of(patcher):
    return {e["box"]["id"]: e["box"] for e in patcher.get("boxes", [])}


def texts(patcher):
    for box in boxes_of(patcher).values():
        yield box.get("text") or ""
        if "patcher" in box:
            yield from texts(box["patcher"])


def is_delay(box):
    return box.get("maxclass") == "newobj" and (box.get("text") or "").split(" ")[0] == "delay"


def reasons(patcher, where=""):
    """(where, delay, comment) for every delay whose nearest comment gives a set-up reason."""
    boxes = boxes_of(patcher).values()
    delays = [b for b in boxes if is_delay(b)]
    found = []
    for comment in (b for b in boxes if b.get("maxclass") == "comment" and delays):
        nearest = min(delays, key=lambda d: abs(d["patching_rect"][1] - comment["patching_rect"][1]))
        if SETUP.search(comment.get("text", "")):
            found.append((where or "top level", nearest["text"], comment["text"]))
    for box in boxes:
        if "patcher" in box:
            found += reasons(box["patcher"], (where + " / " if where else "") + box.get("text", ""))
    return found


def opening_wait(patcher):
    """[(step, delay, comment)] if a test with a model, and no ready signal, opens with a delay."""
    all_texts = list(texts(patcher))
    if not any(MODEL.match(t) for t in all_texts) or any(t.startswith("j.initialized") for t in all_texts):
        return []
    boxes = boxes_of(patcher)
    lines = [(e["patchline"]["source"][0], e["patchline"]["destination"][0]) for e in patcher.get("lines", [])]
    for source, destination in lines:
        step = boxes.get(destination, {})
        if boxes.get(source, {}).get("text") != "loadbang" or "patcher" not in step:
            continue
        inner = boxes_of(step["patcher"])
        for e in step["patcher"].get("lines", []):
            a, b = e["patchline"]["source"][0], e["patchline"]["destination"][0]
            if inner[a].get("maxclass") == "inlet" and is_delay(inner[b]):
                return [(step.get("text", ""), inner[b]["text"], "the test opens with it")]
    return []


def problems(patcher):
    """Every timed wait for set-up of a patcher, one for each delay."""
    found = reasons(patcher)
    named = {(where, delay) for where, delay, _ in found}
    return found + [p for p in opening_wait(patcher) if (p[0], p[1]) not in named]


def verdict(before, after):
    """None if the test passes; a text if it does not. `before` is None for a new test."""
    now = problems(after)
    if len(now) <= (0 if before is None else len(problems(before))):
        return None
    return "a fixed wait for set-up: " + "; ".join("%s in %s (%s)" % (delay, where, why) for where, delay, why in now)


KNOWN = pathlib.Path(__file__).with_name("known_waits.txt")


def listed():
    """{test below the tests folder: the number of its waits} as known_waits.txt has them."""
    rows = (line.split(" ", 1) for line in KNOWN.read_text(encoding="utf-8").splitlines() if line and not line.startswith("#"))
    return {name: int(count) for count, name in rows}


def counted():
    """The same, as the tests of the tree have them now."""
    found = {}
    for path in (C.ROOT / TESTS).rglob("*.maxtest.maxpat"):
        count = len(problems(json.loads(path.read_text(encoding="utf-8"))["patcher"]))
        if count:
            found[path.relative_to(C.ROOT / TESTS).as_posix()] = count
    return found


def main(argv):
    everything = "--all" in argv
    if everything:
        items = [(str(p.relative_to(C.ROOT)), p.read_text(encoding="utf-8"), None) for p in sorted((C.ROOT / TESTS).rglob("*.maxtest.maxpat"))]
    else:
        items = [i for i in C.changed(argv[1:]) if i[0].endswith(".maxtest.maxpat")]
    failures = 0
    for rel, now, old in items:
        problem = verdict(None if old is None else json.loads(old)["patcher"], json.loads(now)["patcher"])
        if problem:
            failures += 1
            print("%s: %s" % (rel, problem))
    if failures:
        print("\n%d test(s) wait a fixed time for set-up. Start from j.initialized (rules 26 and 27 of docs/patching-style.md)." % failures)
        return 1
    print("timed waits: %d test(s) checked, none waits for set-up" % len(items))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
