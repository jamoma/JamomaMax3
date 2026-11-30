// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js window_titled.js <title>
//
// On a bang: 1 if Max shows a patcher window with that title, else 0. `shut` closes it.

outlets = 1;

function find() {
    for (var w = max.frontpatcher ? max.frontpatcher.wind : null; w; w = w.next) {
        if (String(w.title) === String(jsarguments[1]) && w.visible) {
            return w;
        }
    }
    return null;
}

function bang() {
    outlet(0, find() ? 1 : 0);
}

function shut() {
    var w = find();
    if (w) {
        w.assoc.message("wclose");
    }
}
