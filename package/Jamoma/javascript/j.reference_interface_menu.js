// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// Between the inspector and its unit menu: passes `clear`, `append` and `setsymbol` on, and first adds a unit the menu does not list, so that a
// unit given by another of its names (millisecond for ms) is shown as it is.

outlets = 1;
var names = [];

function clear() {
    names = [];
    outlet(0, "clear");
}

function append(name) {
    names.push(String(name));
    outlet(0, "append", name);
}

function setsymbol(name) {
    if (names.indexOf(String(name)) < 0) {
        append(name);
    }
    outlet(0, "setsymbol", name);
}
