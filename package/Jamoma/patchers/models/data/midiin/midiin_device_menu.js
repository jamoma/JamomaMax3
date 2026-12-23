// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js midiin_device_menu.js
//
// The device menu of midiin.view. It shows what the midiin object of midiin.model listens to, with a check mark. The first entry is "None", which
// stops receiving. A device that is not in the list shows as "Not connected: <name>". A port letter is not shown, as
// midiin.model replaces it with the name of its device.
// In: "clear" and "append <name>" (the input list of midiinfo), "device <value>" (the model's device parameter), and the index chosen in the menu.
// Left outlet: to the menu. Right outlet: the device to set.

outlets = 2;

var NONE = "none";
var names = [];
var current = "";   // not known yet

// true for a value that does not name a device: not known yet, or a port letter the model has yet to replace
function pending() { return current === "" || /^[a-z]$/.test(current); }

// the entry for a named device that is not in the list, or ""
function extra() {
    if (pending() || current === NONE || names.length === 0 || names.indexOf(current) >= 0) { return ""; }
    return "Not connected: " + current;
}

function show() {
    var other = extra();
    var entries = ["None"].concat(other ? [other] : [], names);
    outlet(0, "clear");
    for (var i = 0; i < entries.length; i++) { outlet(0, "append", entries[i]); }
    if (pending()) { return; }
    var selected = current === NONE ? 0 : other ? 1 : 1 + names.indexOf(current);
    outlet(0, "set", selected);
    if (!other) { outlet(0, "checkitem", selected, 1); }
}

function clear() { names = []; show(); }

function append(name) { names.push(String(name)); show(); }

function device(value) {
    current = value === undefined ? "" : String(value);
    show();
}

function msg_int(index) {
    var first = extra() ? 2 : 1;
    if (index === 0) { current = NONE; }
    else if (index >= first && index < first + names.length) { current = names[index - first]; }
    else { show(); return; }
    outlet(1, current);
    show();
}
