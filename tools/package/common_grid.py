# SPDX-License-Identifier: AGPL-3.0-or-later
"""Rule 43: all the assertions of a test have the same width (the widest one's) and the columns of the grid stand at the same x in every step.

The x of an assertion is grouped into columns (a new column where the next x is more than `COLUMN_SPLIT` of a box width away); column k stands at the left edge of the
first column plus k times (width + `COLUMN_GAP`). A toggle that feeds an assertion moves with it. Heights follow the number of lines the name takes at the new width;
nothing moves vertically. `python3 tools/package/common_grid.py <test> ...` applies it and keeps the file only if the layout check does not call it worse.
"""
import copy
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import check_layout_changed as C  # noqa: E402
import layout_style as L  # noqa: E402
import pad_scrolling as P  # noqa: E402
import tidy_test as T  # noqa: E402

COLUMN_SPLIT = 0.6
COLUMN_GAP = 60.0


def common_grid(patcher, per_column=False):
    """Gives every `test.assert` box of the patcher the width of the widest one and puts the columns of the grid at fixed x. Returns the number of assertions.
    With `per_column` each column has the width of its widest box instead (for a grid that would scroll sideways with one width for all)."""
    boxes = [e["box"] for e in patcher["boxes"] if "patching_rect" in e["box"]]
    by = {b["id"]: b for b in boxes}
    asserts = [b for b in boxes if (b.get("text") or "").startswith("test.assert ")]
    if not asserts:
        return 0
    width = max(b["patching_rect"][2] for b in asserts)
    xs = sorted({round(b["patching_rect"][0], 1) for b in asserts})
    columns, start = [], [xs[0]]
    for x in xs[1:]:
        if x - start[-1] > COLUMN_SPLIT * width:
            columns.append(start)
            start = [x]
        else:
            start.append(x)
    columns.append(start)
    first = min(columns[0])
    column_of = {x: k for k, col in enumerate(columns) for x in col}
    widths = [max(b["patching_rect"][2] for b in asserts if round(b["patching_rect"][0], 1) in col) if per_column else width for col in columns]
    slots = [first]
    for w in widths[:-1]:
        slots.append(slots[-1] + w + COLUMN_GAP)
    feeders = {}
    for e in patcher["lines"]:
        s, t = e["patchline"]["source"][0], e["patchline"]["destination"][0]
        if t in by and s in by and by[s].get("maxclass") == "toggle" and (by[t].get("text") or "").startswith("test.assert "):
            feeders[t] = s
    for b in asserts:
        r = b["patching_rect"]
        k = column_of[round(r[0], 1)]
        dx = slots[k] - r[0]
        lines = L.wrapped_lines(b["text"], widths[k])
        r[0], r[2], r[3] = round(r[0] + dx, 1), widths[k], round(22.0 + L.LINE_HEIGHT * (lines - 1), 1)
        if lines > 1:
            b["linecount"] = lines
        else:
            b.pop("linecount", None)
        if b["id"] in feeders:
            by[feeders[b["id"]]]["patching_rect"][0] = round(by[feeders[b["id"]]]["patching_rect"][0] + dx, 1)
    for e in patcher["lines"]:
        e["patchline"].pop("midpoints", None)
    return len(asserts)


def apply(path):
    """Applies common_grid to the top level of a test file (one width for all, else one width per column); keeps a result only if the check passes. Returns a report line."""
    import fit_width as F
    import reflow as R
    original = open(path).read()
    data = json.loads(original)
    before = C.totals(data["patcher"], True, True)
    reasons = []
    for per_column in (False, True):
        trial = copy.deepcopy(data)
        top = trial["patcher"]
        top["boxes"] = [e for e in top["boxes"] if e["box"].get("id") != P.PAD_ID]
        if not common_grid(top, per_column):
            return "%s: no assertions" % os.path.basename(path)
        R.make_room(top)  # wider boxes may reach their neighbours: spread them apart, then narrow the empty gaps again
        F.fit(top, wrap=False)
        P.pad_all(top)
        text = json.dumps(trial, indent=1)
        after = C.totals(json.loads(text)["patcher"], True, True)
        why = C.verdict(before, after) or (None if after[3] <= before[3] else "scrolling more than before")
        if not why:
            open(path, "w").write(text)
            return "%s: common width%s, %s -> %s" % (os.path.basename(path), " per column" if per_column else "", before[:5], after[:5])
        reasons.append(why)
    return "%s: kept as it was (%s)" % (os.path.basename(path), "; ".join(reasons))


if __name__ == "__main__":
    for p in sys.argv[1:]:
        print(apply(p))
