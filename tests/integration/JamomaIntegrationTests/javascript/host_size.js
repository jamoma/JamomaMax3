// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// Test helper for the way j.ui sizes what hosts its view or module. Every message outputs 1 if the answer is yes, 0 if not.
//   box <width> <height> <name> ...   the box with that scripting name (more names: a path into bpatchers) has that size
//   open <name> / shut <name>         opens / closes the window of the object box with that scripting name (no output)
//   window <name> <width> <height>    the patcher of that object box has that size
//   bare <name> <title>               that patcher has no toolbar and the window has that title
//   clean <name> ...                  the patcher at that path (no name: this one) does not count as changed
inlets = 1;
outlets = 1;

function find(names) {
    var p = this.patcher, b = null;
    for (var i = 0; i < names.length; i++) {
        b = p ? p.getnamed(names[i]) : null;
        if (!b) return null;
        p = b.subpatcher();
    }
    return b;
}
find.local = 1;

function box(width, height) {
    var b = find(arrayfromargs(arguments).slice(2));
    var r = b ? b.rect : null;
    outlet(0, r && r[2] - r[0] == width && r[3] - r[1] == height ? 1 : 0);
}

function open(name) {
    find([name]).subpatcher().front();
}

function shut(name) {
    find([name]).subpatcher().message("wclose");
}

function window(name, width, height) {
    var b = find([name]);
    var r = b ? b.subpatcher().getattr("rect") : null;
    outlet(0, r && r[2] == width && r[3] == height ? 1 : 0);
}

function bare(name, title) {
    var p = find([name]).subpatcher();
    outlet(0, p.getattr("toolbarvisible") == 0 && String(p.wind.title) == title ? 1 : 0);
}

function clean() {
    var names = arrayfromargs(arguments);
    var p = names.length ? find(names).subpatcher() : this.patcher;
    outlet(0, p.getattr("dirty") ? 0 : 1);
}
