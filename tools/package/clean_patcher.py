#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Brings a patcher imported from the old Jamoma repository to the look of this package.

    clean_patcher.py <patcher>...

* Custom colours go: of comments, objects, messages, panels and every other box, and of the patcher backgrounds (subpatchers too). Jamoma objects
  (`j.…` boxes and bpatchers) keep theirs, except `j.textslider` and
  `j.ui`, which get their default colours (they follow the Max theme). `filtergraph~` keeps its colours too: views stack several of them, and
  transparent backgrounds and curves of their own colour are what make each one visible.
* Every font is Arial; a bold variant (`Lato Black`, `… Heavy`, `… Bold`) becomes Arial with the bold face.
* Font size 13 becomes 12.
* A module under its name from before Jamoma 0.6, `jmod.<name>` (a bpatcher, an object or a dependency), gets its present name `<name>.module`.
* In help patchers (`.maxhelp`) a default font size of 10 becomes 12.
* In help patchers every pane has the header of Max: the first tab (the leftmost; the patcher itself if there are no tabs) `jsui helpdetails.js`,
  every other tab but `p ?` `jsui helpname.js`, with the name of the patcher as argument. The old header (the bpatcher `j.maxhelpui.maxpat`) is
  replaced. A pane that had no header has its content moved down where it would lie under the new one.

Run it only on patchers that are being imported: it rewrites the whole file, so a patcher that has been arranged in Max by hand and saved is not
to be run through it without being asked.
"""

import json
import os
import sys

#: Jamoma objects whose custom colours go like those of other boxes.
DEFAULT_COLOURS = {"j.textslider", "j.ui"}

#: The header of the old help patchers.
OLD_HEADER = "j.maxhelpui.maxpat"

def module_name(name) -> str:
    """The present name of a module for its old one (`jmod.<name>`, with or without `.maxpat`); other names are returned as they are."""
    if not name.startswith("jmod."):
        return name
    stem, suffix = (name[: -len(".maxpat")], ".maxpat") if name.endswith(".maxpat") else (name, "")
    stem = stem[len("jmod."):]
    return (stem if stem.endswith(".module") else stem + ".module") + suffix


def _modules(patcher) -> None:
    """Gives the bpatchers, objects and dependencies of one patcher the present names of modules."""
    for entry in patcher.get("boxes", []):
        box = entry["box"]
        if box.get("maxclass") == "bpatcher" and "name" in box:
            box["name"] = module_name(str(box["name"]))
        elif box.get("maxclass") == "newobj" and str(box.get("text", "")).startswith("jmod."):
            first, space, rest = str(box["text"]).partition(" ")
            box["text"] = module_name(first) + space + rest
    for dependency in patcher.get("dependency_cache", []):
        if "name" in dependency:
            dependency["name"] = module_name(str(dependency["name"]))


#: Max objects whose colours are part of how a patcher works, and stay.
KEEP_COLOURS = {"filtergraph~"}

#: Words in a font name that mean bold.
BOLD = ("bold", "black", "heavy")


def _is_jamoma(box) -> bool:
    """True for a Jamoma object: its class, the object in its text, or the patcher a bpatcher loads starts with `j.`."""
    words = str(box.get("text", "")).split()
    if str(box.get("maxclass", "")).startswith("j."):
        return True
    if box.get("maxclass") == "newobj" and words and words[0].startswith("j."):
        return True
    return box.get("maxclass") == "bpatcher" and str(box.get("name", "")).startswith("j.")


def _drop_colours(keys) -> None:
    """Removes every colour key (and the switches that turn a custom colour on) from a box or patcher dictionary."""
    for key in [k for k in keys if "color" in k]:
        del keys[key]


def _fonts(keys, name_key, size_key) -> None:
    """Arial (bold for a bold variant) and no size 13, for the font keys of a box or patcher dictionary."""
    name = keys.get(name_key)
    if name is not None:
        if any(word in str(name).lower() for word in BOLD) and name_key == "fontname":
            keys["fontface"] = 1
        keys[name_key] = "Arial"
    if keys.get(size_key) == 13:
        keys[size_key] = 12.0


def _is_header(box) -> bool:
    """True for a header of a help patcher: the old bpatcher or a jsui running one of Max's header scripts."""
    if box.get("name") == OLD_HEADER:
        return True
    return box.get("maxclass") == "jsui" and str(box.get("filename", "")).startswith(("helpname", "helpdetails"))


def _move_down(pane, distance) -> None:
    """Moves everything in a pane down: the boxes and the bends of the patch cords."""
    for entry in pane["boxes"]:
        rect = entry["box"]["patching_rect"]
        rect[1] += distance
    for line in pane.get("lines", []):
        points = line["patchline"].get("midpoints", [])
        points[1::2] = [y + distance for y in points[1::2]]


def _header(pane, script, name) -> None:
    """Gives a pane exactly one header, running this script for this name."""
    found = [e for e in pane["boxes"] if _is_header(e["box"])]
    rest = [e for e in pane["boxes"] if not _is_header(e["box"])]
    width = 700.0 if script == "helpdetails.js" else 23.0 * len(name)
    height = 74.0 if script == "helpdetails.js" else 58.0
    old = found[0]["box"] if found else None
    if old is not None and old.get("filename") == script:
        rect = old["patching_rect"]
    else:
        rect = [10.0, 10.0, width, height]
        pane["boxes"] = rest
        covered = [e["box"]["patching_rect"][1] for e in rest
                   if e["box"]["patching_rect"][0] < rect[0] + width and e["box"]["patching_rect"][1] < rect[1] + height + 4]
        if covered:
            _move_down(pane, rect[1] + height + 7 - min(covered))
    if old is not None:
        ident = old["id"]
    else:
        used = {e["box"]["id"] for e in rest}
        ident = next(f"obj-{n}" for n in range(900, 10000) if f"obj-{n}" not in used)
    new = {"box": {"border": 0, "filename": script, "id": ident, "ignoreclick": 1, "jsarguments": [name], "maxclass": "jsui",
                   "numinlets": 1, "numoutlets": 1, "outlettype": [""], "parameter_enable": 0, "patching_rect": rect}}
    for key in ("presentation", "presentation_rect"):
        if old is not None and key in old:
            new["box"][key] = old[key]
    pane["boxes"] = [new] + rest
    ids = {e["box"]["id"] for e in pane["boxes"]}
    pane["lines"] = [l for l in pane.get("lines", []) if l["patchline"]["source"][0] in ids and l["patchline"]["destination"][0] in ids]


def help_headers(patcher, name) -> None:
    """Puts the headers of a help patcher right (see the module description); name is the object or model the help is about."""
    tabs = [e["box"] for e in patcher.get("boxes", [])
            if "patcher" in e["box"] and e["box"]["patcher"].get("showontab") and e["box"].get("text") != "p ?"]
    tabs.sort(key=lambda b: b["patching_rect"][0])
    for number, pane in enumerate([b["patcher"] for b in tabs] or [patcher]):
        _header(pane, "helpdetails.js" if number == 0 else "helpname.js", name)
    if "dependency_cache" in patcher:
        patcher["dependency_cache"] = [d for d in patcher["dependency_cache"] if not str(d.get("name", "")).startswith("j.maxhelpui")]


def clean(patcher, help_patcher=False, help_name=None) -> None:
    """Cleans a patcher dictionary (and the patchers inside it) in place; help_patcher raises a default font size of 10 to 12, and
    help_name (the object or model of a help patcher, given for the outermost patcher only) puts its headers right."""
    if help_name:
        help_headers(patcher, help_name)
    _modules(patcher)
    _drop_colours(patcher)
    _fonts(patcher, "default_fontname", "default_fontsize")
    if help_patcher and patcher.get("default_fontsize") == 10:
        patcher["default_fontsize"] = 12.0
    for entry in patcher.get("boxes", []):
        box = entry["box"]
        if box.get("maxclass") not in KEEP_COLOURS and (not _is_jamoma(box) or box.get("maxclass") in DEFAULT_COLOURS):
            _drop_colours(box)
        _fonts(box, "fontname", "fontsize")
        if "patcher" in box:
            clean(box["patcher"], help_patcher)


def main(paths) -> int:
    """Cleans each file in place (written with tabs, as the migration tool writes); returns 0."""
    for path in paths:
        with open(path, encoding="utf-8") as f:
            data = json.load(f)
        is_help = path.endswith(".maxhelp")
        clean(data["patcher"], is_help, os.path.basename(path)[: -len(".maxhelp")] if is_help else None)
        with open(path, "w", encoding="utf-8") as f:
            json.dump(data, f, indent="\t")
            f.write("\n")
        print(f"cleaned {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
