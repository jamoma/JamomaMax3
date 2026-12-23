# SPDX-License-Identifier: AGPL-3.0-or-later
"""A shipped model has the parameter `data/active`, and so the active button of j.ui, only if its patcher listens to it.

The `data` amenity of j.model gives the parameter; it is part of `all`, the default. A model that listens (`j.receive data/active`) keeps it;
every other shipped model says `@amenities none`, or `@amenities audio` to keep its audio controls. The video controls come from the ports' tag, so a
model with tagged ports contains `j.video_controls`, which acts on them.

    python3 tools/package/check_amenities.py <package folder>
"""
import json
import pathlib
import sys


def texts(patcher):
    """The text of every box of a patcher and the patchers inside it."""
    for entry in patcher["boxes"]:
        box = entry["box"]
        yield box.get("text", "")
        if "patcher" in box:
            yield from texts(box["patcher"])


def has_parameter(words):
    """True if a j.model box with these words makes the parameter data/active."""
    if "@amenities" not in words:
        return True
    value = words[words.index("@amenities") + 1]
    return "all" in value or "data" in value


def problem(patcher):
    """What is wrong with the model in this patcher, or None."""
    boxes = [t.split() for t in texts(patcher)]
    models = [w for w in boxes if w[:1] == ["j.model"]]
    if not models:
        return None
    video = any(w[:1] in (["j.in"], ["j.out"]) and "video" in w for w in boxes)
    if video and not any(w[:1] == ["j.video_controls"] for w in boxes):
        return "has video ports tagged but no j.video_controls, so video/mute and video/freeze would do nothing"
    listens = any(w[:2] == ["j.receive", "data/active"] for w in boxes)
    has = [has_parameter(w) for w in models]
    if listens and not any(has):
        return "listens to data/active but has no data/active (@amenities leaves data out)"
    if not listens and any(has):
        return "has data/active but nothing listens to it: give j.model @amenities none, or audio for an audio model"
    return None


def main(argv):
    failures = 0
    for path in sorted(pathlib.Path(argv[1]).glob("patchers/models/**/*.model.maxpat")):
        found = problem(json.loads(path.read_text(encoding="utf-8"))["patcher"])
        if found:
            print(f"{path}: {found}")
            failures += 1
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
