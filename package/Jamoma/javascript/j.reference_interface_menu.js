// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// Between the inspector and its menus. Passes `clear` and `append` on. `setsymbol` first adds a value the menu does not list, so that what the node
// holds is shown as it is (a unit by another of its names, millisecond for ms). `gone` shows `-` in place of any choice; the next value removes it.

outlets = 1;
var names = [];
var EMPTY = "-";

function clear() {
    names = [];
    outlet(0, "clear");
}

function append(name) {
    names.push(String(name));
    outlet(0, "append", name);
}

function setsymbol(name) {
    var empty = names.indexOf(EMPTY);
    if (empty >= 0 && String(name) !== EMPTY) {
        names.splice(empty, 1);
        outlet(0, "delete", empty);
    }
    if (names.indexOf(String(name)) < 0) {
        append(name);
    }
    outlet(0, "setsymbol", name);
}

function gone() {
    setsymbol(EMPTY);
}
