#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Checks the patchers that a change touches against docs/patching-style.md (rules 1 to 13: overlaps, crossing cords, upward cords).

A patcher file (.maxpat, which includes every test, and .maxhelp) that is new must have no overlap, crossing or upward cord, in any of its
subpatchers. One that is changed must not be worse than it was in the base. Whoever or whatever wrote the file (by hand, a script, a generator)
makes no difference.

    check_layout_changed.py --staged            the files in the index against HEAD (the pre-commit hook)
    check_layout_changed.py [--base REF]        the files that differ from REF (default HEAD), staged or not, and new files
    check_layout_changed.py FILE...             these files against HEAD
"""

import json
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import tidy_test
import layout_style  # noqa: E402

SUFFIXES = (".maxpat", ".maxhelp")


def git(*args):
    return subprocess.run(["git", "-C", str(ROOT), *args], capture_output=True, text=True)


ADVISORY = ("crossings",)  # reported, never blocking: straight cords and a clear flow come first (decided 20 December 2026)
NAMES = ("overlaps", "crossings", "upward cords", "scrolling", "assertion width", "windows exceeded")  # the last only decides the allowance of rule 20, it is not a check of its own


def extent(patcher):
    """(right edge, bottom edge) of the boxes of one patcher, or None if it has none."""
    rects = [e["box"]["patching_rect"] for e in patcher.get("boxes", []) if "patching_rect" in e["box"] and e["box"].get("id") != "scroll_padding"]
    if not rects:
        return None
    return max(r[0] + r[2] for r in rects), max(r[1] + r[3] for r in rects)


def scrolling(patcher, top):
    """Rule 39: the top level of a test must not extend beyond its window to the right, a subpatcher must not extend in both directions. Counts the violations."""
    n = 0
    for e in patcher.get("boxes", []):
        if "patcher" in e["box"]:
            n += scrolling(e["box"]["patcher"], False)
    ext = extent(patcher)
    rect = patcher.get("rect")
    if ext and rect:
        right, down = ext[0] > rect[2] + 1, ext[1] > rect[3] + 1
        n += int(right) if top else int(right and down)
        has_pad = any(e["box"].get("id") == "scroll_padding" for e in patcher.get("boxes", []))
        n += int((right or down) and not has_pad)  # rule 41: a scrolling patcher ends with blank space
    return n


def assertion_widths(patcher):
    """Rule 43: the number of test.assert boxes, in a patcher and the patchers inside it, that are narrower than their longest word needs or whose linecount does not match."""
    n = 0
    for e in patcher.get("boxes", []):
        b = e["box"]
        if "patcher" in b:
            n += assertion_widths(b["patcher"])
        if b.get("text", "").startswith("test.assert ") and "patching_rect" in b:
            width, _ = tidy_test.assertion_size(b["text"])
            lines = layout_style.wrapped_lines(b["text"], b["patching_rect"][2])  # a grid has one common width (rule 43), so only the box's own width counts
            if b["patching_rect"][2] < width - 1.0 or b.get("linecount", 1) != lines:
                n += 1
    return n


def exceeded(patcher):
    """Rule 20: the number of patchers, this one and those inside it, whose boxes reach beyond their window (in any direction; a window is clamped to the maximum size)."""
    n = 0
    for e in patcher.get("boxes", []):
        if "patcher" in e["box"]:
            n += exceeded(e["box"]["patcher"])
    ext, rect = extent(patcher), patcher.get("rect")
    if ext and rect:
        n += int(ext[0] > min(rect[2], layout_style.WINDOW_MAX_W) + 1 or ext[1] > min(rect[3], layout_style.WINDOW_MAX_H) + 1)
    return n


def totals(patcher, is_test=False, grid_exempt=True):
    """(overlaps, crossings, upward cords, scrolling violations) summed over a patcher and all its subpatchers (scrolling only for tests)."""
    report = []
    layout_style.check_one(patcher, "", report)
    # the top level of a test is a grid of assertions fed by a step or a router: its cords cross and run over boxes (rule 40), so only overlaps count there
    rows = [(r[2], 0, 0) if (is_test and grid_exempt and r[0] == "") else (r[2], r[3], r[4]) for r in report]
    return tuple(sum(r[i] for r in rows) for i in (0, 1, 2)) + ((scrolling(patcher, True), assertion_widths(patcher)) if is_test else (0, 0)) + (exceeded(patcher),)


def totals_of_text(text, is_test=False, grid_exempt=True):
    """The totals of the JSON text of a patcher file, or None if it is not a patcher."""
    try:
        return totals(json.loads(text)["patcher"], is_test, grid_exempt)
    except (ValueError, KeyError, TypeError):
        return None


def verdict(before, after):
    """None if the file passes; a text if it does not. `before` is None for a new file."""
    if after is None:
        return "not a readable patcher"
    if before is None:
        bad = [(n, a) for n, a in zip(NAMES[:5], after[:5]) if a and n not in ADVISORY]
        return None if not bad else "new file with " + ", ".join("%s %d" % w for w in bad) + " (must be 0)"
    # rule 20 (fit beats straight): each patcher that no longer exceeds its window buys up to FIT_ALLOWANCE more upward cords, never more overlaps or crossings
    allowance = layout_style.FIT_ALLOWANCE * max(0, before[5] - after[5])
    worse = [(n, b, a) for n, b, a in zip(NAMES[:5], before, after) if n not in ADVISORY and a > b + (allowance if n == "upward cords" else 0)]
    return None if not worse else "worse than before: " + ", ".join("%s %d to %d" % w for w in worse)


def port_order(patcher):
    """{kind: ids of the inlet / outlet boxes of one patcher, left to right}: Max numbers the ports of a subpatcher by their position."""
    order = {}
    for kind in ("inlet", "outlet"):
        ports = [e["box"] for e in patcher.get("boxes", []) if e["box"].get("maxclass") == kind and "patching_rect" in e["box"]]
        order[kind] = [b["id"] for b in sorted(ports, key=lambda b: b["patching_rect"][0])]
    return order


def port_problems(old, new, where=""):
    """Subpatchers (at any depth) whose inlets or outlets changed their left-to-right order: that rewires every cord to the box."""
    found = []
    before, after = port_order(old), port_order(new)
    for kind in before:
        same = [i for i in before[kind] if i in after[kind]]
        if same != [i for i in after[kind] if i in before[kind]]:
            found.append("%s: the order of the %ss changed" % (where or "top level", kind))
    boxes = {e["box"]["id"]: e["box"] for e in new.get("boxes", [])}
    for e in old.get("boxes", []):
        b = e["box"]
        if "patcher" in b and b["id"] in boxes and "patcher" in boxes[b["id"]]:
            found += port_problems(b["patcher"], boxes[b["id"]]["patcher"], (where + " / " if where else "") + str(b.get("text", b["id"])))
    return found


def port_problems_of_text(old, now):
    """The port-order problems between two file texts; [] if either is not a patcher."""
    try:
        return port_problems(json.loads(old)["patcher"], json.loads(now)["patcher"])
    except (ValueError, KeyError, TypeError):
        return []


def changed(argv):
    """[(path, text of the file now, text of the base or None)]"""
    staged = "--staged" in argv
    base = argv[argv.index("--base") + 1] if "--base" in argv else "HEAD"
    files = [a for a in argv if not a.startswith("--") and a != base]
    if not files:
        if staged:
            out = git("diff", "--cached", "--name-only", "--diff-filter=AM", base).stdout
        else:
            out = git("diff", "--name-only", "--diff-filter=AM", base).stdout + git("ls-files", "--others", "--exclude-standard").stdout
        files = sorted({f for f in out.splitlines() if f.endswith(SUFFIXES)})
    result = []
    for f in files:
        rel = str(pathlib.Path(f).resolve().relative_to(ROOT)) if pathlib.Path(f).is_absolute() else f
        if staged:
            now = git("show", ":" + rel)
            now = now.stdout if now.returncode == 0 else None
        else:
            p = ROOT / rel
            now = p.read_text(encoding="utf-8") if p.exists() else None
        old = git("show", base + ":" + rel)
        if now is not None:
            result.append((rel, now, old.stdout if old.returncode == 0 else None))
    return result


SPLIT_FROM = pathlib.Path(__file__).with_name("split_from.txt")


def parse_split_from(text):
    """{new test: the test it was split from} from lines `new = parent` (paths from the repository root; `#` starts a comment)."""
    table = {}
    for line in text.splitlines():
        line = line.split("#", 1)[0].strip()
        if "=" in line:
            new, parent = (s.strip() for s in line.split("=", 1))
            table[new] = parent
    return table


def baseline(rel, old, table, parent_text):
    """The text a file is compared with: its own earlier version, else the parent it was split from (see split_test.py), else none."""
    if old is not None:
        return old
    return parent_text(table[rel]) if rel in table else None


def main(argv):
    table = parse_split_from(SPLIT_FROM.read_text(encoding="utf-8")) if SPLIT_FROM.exists() else {}
    base_name = argv[argv.index("--base") + 1] if "--base" in argv else "HEAD"

    def parent_text(rel):
        shown = git("show", base_name + ":" + rel)
        return shown.stdout if shown.returncode == 0 else None

    failures = 0
    items = [i for i in changed(argv[1:]) if i[0].endswith(SUFFIXES)]
    for rel, now, old in items:
        old = baseline(rel, old, table, parent_text)
        is_test = rel.endswith(".maxtest.maxpat")
        problem = verdict(None if old is None else totals_of_text(old, is_test, False), totals_of_text(now, is_test))
        if old is not None and not problem:
            ports = port_problems_of_text(old, now)
            problem = "interface order changed: " + "; ".join(ports) if ports else None
        if problem:
            failures += 1
            print("%s: %s" % (rel, problem))
    if failures:
        print("\n%d patcher(s) break docs/patching-style.md. Lay them out by the guide (rules 1 to 13, 37 for help patchers) and run this check again." % failures)
        return 1
    print("patcher layout: %d changed patcher(s) checked, none is worse" % len(items))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
