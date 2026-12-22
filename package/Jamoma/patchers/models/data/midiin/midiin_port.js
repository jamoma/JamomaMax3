// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js midiin_port.js
//
// Sets the port of the midiin object named "midiin" in midiin.model. A port letter is then replaced by the name of the device midiin listens to,
// so that the device parameter, and the presets, hold names.
// In: the device parameter (a device name, a port letter a-z, or none).
// Left outlet: to midiin. Right outlet: the device name for a port letter.

outlets = 2;

var owner = this;

function anything() {
    var value = [messagename].concat(arrayfromargs(arguments)).join(" ");
    outlet(0, "port", value);
    if (!/^[a-z]$/.test(value)) { return; }
    var name = String(owner.patcher.getnamed("midiin").getattr("name"));
    if (name && name !== value) { outlet(1, name); }
}
