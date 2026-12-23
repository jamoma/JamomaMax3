# SPDX-License-Identifier: AGPL-3.0-or-later
"""Revises one test patcher by the rules for tests (38 to 43, 22, "Fit beats straight") in one go, and keeps the result only if it is not worse than before:

1. `grid_test`: a chain of steps gets the grid of rule 40 on its top level (anything else is left alone).
2. `encapsulate_fixture`: the objects under test go into `p fixture` (rule 42). If that makes the layout worse, the fixture stays on top, in
   the area the grid gave it (or where it was), with a comment that says so (rule 42).
3. In every step: watch blocks and their min / max pairs become subpatchers (rule 22), and the step is laid out again.
4. `tidy_test`: assertion boxes sized (rule 43), cords straightened, padding added (rule 41).
5. A top level that is still crowded after the assertions were widened is laid out again.
If the result is worse than the file was (`check_layout_changed.verdict`), the file is restored.

    python3 tools/package/revise_test.py <test.maxtest.maxpat> ...
"""
import json
import sys

import check_layout_changed as C
import encapsulate_fixture as E
import encapsulate_repeats as R
import grid_test as G
import layout_style as L
import pad_scrolling as P
import tidy_test as T

NOTE_ID = "fixture_note"
NOTE_TEXT = "The objects under test stay on this level, in the area below, because they are wired to the steps and the assertions."
ORDER = (0, 1, 2)  # overlaps, crossings, upward cords: what the fixture may not make worse


def totals(path, grid_exempt):
    """The check's totals of a file."""
    return C.totals(json.load(open(path))["patcher"], True, grid_exempt)


def add_note(path):
    """Rule 42: a comment under everything that says the fixture stays on the top level."""
    data = json.load(open(path))
    top = data["patcher"]
    boxes = [e["box"]["patching_rect"] for e in top["boxes"] if "patching_rect" in e["box"] and e["box"].get("id") != P.PAD_ID]
    y = max(r[1] + r[3] for r in boxes) + 20
    top["boxes"].append({"box": {"id": NOTE_ID, "maxclass": "comment", "text": NOTE_TEXT, "numinlets": 1, "numoutlets": 0,
                                 "patching_rect": [30.0, round(y, 1), 640.0, 20.0], "linecount": 1}})
    json.dump(data, open(path, "w"), indent=1)


def needs_fixture_on_top(data):
    """`j.init` initialises the models of its own patcher level only: a test with a `j.init` on its top level keeps the Jamoma objects
    under test there, because inside `p fixture` they would never be initialised."""
    texts = [(e["box"].get("text") or "").split(" ")[0] for e in data["patcher"]["boxes"]]
    return "j.init" in texts and any(t.startswith("j.") and t != "j.init" for t in texts)


def revise(path, move_fixture=True):
    """Revises the file in place; returns a one-line report. move_fixture=False leaves the fixture on top
    (with the comment), for tests that break when it is moved."""
    original = open(path).read()
    before = totals(path, False)
    steps = []
    try:
        if move_fixture and needs_fixture_on_top(json.loads(original)):
            move_fixture = False
        try:
            out = G.grid_test(json.load(open(path)))
            json.dump(out, open(path, "w"), indent=1)
            steps.append("grid")
        except G.Skip as why:
            if "wider than the window" in str(why) and move_fixture:
                # the fixture is what makes the test wide: once it is inside `p fixture` the steps and results can be a grid
                E.encapsulate(path)
                try:
                    out = G.grid_test(json.load(open(path)))
                    json.dump(out, open(path, "w"), indent=1)
                    steps.append("fixture moved first, then grid")
                except G.Skip as again:
                    steps.append("no grid (%s)" % again)
            else:
                steps.append("no grid (%s)" % why)
        after_grid = open(path).read()
        report = E.encapsulate(path) if move_fixture else "NOT changed (kept on top)"
        if "into p fixture" in report:
            if any(a > b for a, b in zip(totals(path, True)[:3], before[:3])):
                open(path, "w").write(after_grid)
                add_note(path)
                steps.append("fixture stays on top")
            else:
                steps.append("fixture moved")
        else:
            if "NOT changed" in report:
                add_note(path)
            steps.append("fixture stays on top" if "NOT changed" in report else "fixture already there")
        data = json.load(open(path))
        for e in data["patcher"]["boxes"]:
            b = e["box"]
            if "patcher" in b and b.get("text") != "p fixture":
                if R.encapsulate_watch_blocks(b["patcher"]) > 0:
                    R.group_pairs(b["patcher"])
                L.layout_one(b["patcher"], [], b.get("text", ""))
        json.dump(data, open(path, "w"), indent=1)
        T.tidy(path)
        if totals(path, True)[0] > before[0]:
            data = json.load(open(path))
            L.layout_one(data["patcher"], [], "top")
            json.dump(data, open(path, "w"), indent=1)
            T.tidy(path)
            steps.append("top level laid out again")
        after = totals(path, True)
        why = C.verdict(before, after)
        ports = C.port_problems_of_text(original, open(path).read())
        if not why and ports:
            why = "interface order changed: " + "; ".join(ports)
        if why:
            open(path, "w").write(original)
            return "%s: kept as it was (%s)" % (path, why)
        return "%s: %s; %s -> %s" % (path, ", ".join(steps), before, after)
    except Exception as error:
        open(path, "w").write(original)
        return "%s: kept as it was (%r)" % (path, error)


if __name__ == "__main__":
    stay = "--keep-fixture" in sys.argv
    for p in [a for a in sys.argv[1:] if not a.startswith("--")]:
        print(revise(p, move_fixture=not stay))
