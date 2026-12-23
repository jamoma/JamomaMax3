# SPDX-License-Identifier: AGPL-3.0-or-later
"""Rule 19: every object and message box is as wide as its text in Arial 12 plus `PADDING` ("Fix Width"), at least `MIN_WIDTH`.

Boxes of `layout_style.LONG_BOXES` (they wrap at a fixed width), comments and everything that is not an object or message box keep their width.
Only the width changes; the left edge stays, so the cords of the outlets move a little and nothing is rearranged.

    python3 tools/package/fix_widths.py <patcher> ...
"""
import json
import math
import struct
import sys

PADDING = 8.0
MIN_WIDTH = 29.5
ARIAL = "/System/Library/Fonts/Supplemental/Arial.ttf"
_METRICS = None


def _load():
    """Reads the advance widths of Arial (cmap format 4, hmtx); None if the font is not there."""
    global _METRICS
    if _METRICS is not None:
        return _METRICS or None
    try:
        d = open(ARIAL, "rb").read()
        n = struct.unpack(">H", d[4:6])[0]
        t = {d[12 + 16 * i:16 + 16 * i].decode(): struct.unpack(">I", d[20 + 16 * i:24 + 16 * i])[0] for i in range(n)}
        u = lambda o: struct.unpack(">H", d[o:o + 2])[0]
        em, nm, c = u(t["head"] + 18), u(t["hhea"] + 34), t["cmap"]
        s = next(c + struct.unpack(">I", d[c + 8 + 8 * i:c + 12 + 8 * i])[0] for i in range(u(c + 2)) if u(c + struct.unpack(">I", d[c + 8 + 8 * i:c + 12 + 8 * i])[0]) == 4)
        k = u(s + 6) // 2

        def glyph(ch):
            o = ord(ch)
            for i in range(k):
                if u(s + 14 + 2 * i) >= o:
                    start = u(s + 16 + 2 * k + 2 * i)
                    if start > o:
                        return 0
                    delta, ro = u(s + 16 + 4 * k + 2 * i), u(s + 16 + 6 * k + 2 * i)
                    if not ro:
                        return (o + delta) & 0xffff
                    g = u(s + 16 + 6 * k + 2 * i + ro + 2 * (o - start))
                    return (g + delta) & 0xffff if g else 0
            return 0
        _METRICS = lambda text, size: sum(u(t["hmtx"] + 4 * min(glyph(ch), nm - 1)) for ch in text) * size / em
    except (OSError, StopIteration, struct.error, KeyError):
        _METRICS = False
    return _METRICS or None


def text_width(text, size=12):
    """Width of `text` in Arial `size` (an estimate from `layout_style.char_width` if the font is missing)."""
    m = _load()
    if m:
        return m(text, size)
    import layout_style as L
    return sum(L.char_width(c) for c in text) * size / 12


def fix_widths(patcher):
    """Sets the width of every plain object and message box; returns how many changed."""
    import layout_style as L
    changed = 0
    for e in patcher.get("boxes", []):
        b = e["box"]
        text = b.get("text")
        if b.get("maxclass") not in ("newobj", "message") or not text or "patching_rect" not in b or text.split(" ")[0] in L.LONG_BOXES or "\n" in text:
            continue
        w = max(MIN_WIDTH, math.ceil(text_width(text, b.get("fontsize", 12))) + PADDING)
        if abs(b["patching_rect"][2] - w) > 0.05:
            b["patching_rect"][2] = float(w)
            changed += 1
    return changed


if __name__ == "__main__":
    for path in sys.argv[1:]:
        data = json.load(open(path))
        print(path, fix_widths(data["patcher"]))
        json.dump(data, open(path, "w"), indent=1)
