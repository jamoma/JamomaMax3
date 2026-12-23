// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js hi_device_menu.js
//
// The device menu of hi.view. The first entry is "Select device", shown while no device is chosen; choosing it sets the device to none. A chosen
// device that is not in the list shows as "Not connected: <name>". The current device has a check mark.
// In: "clear" and "append <name>" (the device list of hi.model), "device <name>" (its device parameter), and the index chosen in the menu.
// Left outlet: to the menu. Right outlet: the device to set.

outlets = 2;

var NONE = "none";
var names = [];
var current = NONE;

function missing() { return current !== NONE && names.indexOf(current) < 0; }

function show() {
    var entries = ["Select device"];
    if (missing()) { entries.push("Not connected: " + current); }
    entries = entries.concat(names);
    var selected = current === NONE ? 0 : missing() ? 1 : 1 + names.indexOf(current);
    outlet(0, "clear");
    for (var i = 0; i < entries.length; i++) { outlet(0, "append", entries[i]); }
    outlet(0, "set", selected);
    if (current !== NONE && !missing()) { outlet(0, "checkitem", selected, 1); }
}

function clear() { names = []; show(); }

function append(name) { names.push(String(name)); show(); }

function device(name) {
    current = name === undefined || String(name) === "" ? NONE : String(name);
    show();
}

function msg_int(index) {
    var first = missing() ? 2 : 1;
    if (index === 0) { current = NONE; }
    else if (index >= first && index < first + names.length) { current = names[index - first]; }
    else { show(); return; }
    outlet(1, current);
    show();
}
