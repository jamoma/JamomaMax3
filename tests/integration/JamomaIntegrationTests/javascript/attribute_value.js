// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js attribute_value.js <scripting name> <attribute>
//
// On a bang: outputs the value of that attribute of the named object, or `missing` if the object does not have the attribute.

outlets = 1;

function bang() {
    var o = this.patcher.getnamed(jsarguments[1]);
    var name = jsarguments[2];
    if (!o || o.getattrnames().indexOf(name) < 0) {
        outlet(0, "missing");
        return;
    }
    outlet(0, o.getattr(name));
}
