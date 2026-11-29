// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js panel_window.js <scripting name of the view> <scripting name of the subpatcher in it>
//
// On a bang: for the subpatcher inside the view outputs `<shown> <title> <width> <height> <changed>`: whether its window is shown, the title,
// the size of the patcher area, and whether the patcher counts as changed (Max would ask to save it).

outlets = 1;

// `shut` closes that window, as its close button does.
function shut() {
    var view = this.patcher.getnamed(jsarguments[1]);
    view.subpatcher().getnamed(jsarguments[2]).subpatcher().message("wclose");
}

function bang() {
    var view = this.patcher.getnamed(jsarguments[1]);
    var box = view ? view.subpatcher().getnamed(jsarguments[2]) : null;
    var p = box ? box.subpatcher() : null;
    if (!p) {
        outlet(0, 0, "none", 0, 0, 0);
        return;
    }
    var rect = p.getattr("rect"); // left, top, width and height of the patcher area (the toolbars of the window come on top of it)
    outlet(0, p.wind.visible ? 1 : 0, String(p.wind.title), rect[2], rect[3], p.getattr("dirty") ? 1 : 0);
}
