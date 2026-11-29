// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js window_of.js <scripting name of a subpatcher or abstraction>
//
// On a bang: 1 if the window of that patcher is shown, else 0. `shut` closes it, as its close button does.

outlets = 1;

function inner() {
    var box = this.patcher.getnamed(jsarguments[1]);
    return box ? box.subpatcher() : null;
}

function bang() {
    var p = inner();
    outlet(0, p && p.wind && p.wind.visible ? 1 : 0);
}

function shut() {
    var p = inner();
    if (p) {
        p.message("wclose");
    }
}
