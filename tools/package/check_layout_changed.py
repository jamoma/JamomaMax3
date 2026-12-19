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
import layout_style  # noqa: E402

SUFFIXES = (".maxpat", ".maxhelp")


def git(*args):
    return subprocess.run(["git", "-C", str(ROOT), *args], capture_output=True, text=True)


def totals(patcher):
    """(overlaps, crossings, upward cords) summed over a patcher and all its subpatchers."""
    report = []
    layout_style.check_one(patcher, "", report)
    return tuple(sum(r[i] for r in report) for i in (2, 3, 4))


def totals_of_text(text):
    """The totals of the JSON text of a patcher file, or None if it is not a patcher."""
    try:
        return totals(json.loads(text)["patcher"])
    except (ValueError, KeyError, TypeError):
        return None


def verdict(before, after):
    """None if the file passes; a text if it does not. `before` is None for a new file."""
    if after is None:
        return "not a readable patcher"
    if before is None:
        return None if after == (0, 0, 0) else "new file with overlaps %d, crossings %d, upward cords %d (must be 0, 0, 0)" % after
    worse = [n for n, b, a in zip(("overlaps", "crossings", "upward cords"), before, after) if a > b]
    return None if not worse else "worse than before: " + ", ".join("%s %d to %d" % (n, b, a) for n, b, a in zip(("overlaps", "crossings", "upward cords"), before, after) if a > b)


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


def main(argv):
    failures = 0
    items = [i for i in changed(argv[1:]) if i[0].endswith(SUFFIXES)]
    for rel, now, old in items:
        problem = verdict(None if old is None else totals_of_text(old), totals_of_text(now))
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
