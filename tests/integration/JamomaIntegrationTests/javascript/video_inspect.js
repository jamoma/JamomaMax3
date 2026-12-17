// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// For the tests of the video models: reads an attribute of an object inside a model.
//   is <model> <object> <attribute> <values...>   outputs 1 if the attribute of the object with that scripting name, in the abstraction with that
//                                                 scripting name in the test patcher, has those values, else 0
function is() {
    var a = arrayfromargs(arguments);
    var model = this.patcher.getnamed(a[0]);
    var object = model ? model.subpatcher().getnamed(a[1]) : null;
    if (!object) {
        outlet(0, 0);
        return;
    }
    var have = [].concat(object.getattr(a[2])), want = a.slice(3);
    var ok = have.length === want.length;
    for (var k = 0; ok && k < want.length; k++) {
        ok = have[k] == want[k];
    }
    outlet(0, ok ? 1 : 0);
}

//   pixel <model> <object> <x> <y> <r> <g> <b>    outputs 1 if the jit.matrix with that scripting name, in the abstraction, holds that colour at
//                                                 (x, y), within 3, else 0
function pixel(model, object, x, y, r, g, b) {
    var holder = this.patcher.getnamed(model);
    var box = holder ? holder.subpatcher().getnamed(object) : null;
    var ok = false;
    if (box) {
        var cell = new JitterMatrix(String(box.getattr("name"))).getcell([x, y]);
        ok = cell && Math.abs(cell[1] - r) <= 3 && Math.abs(cell[2] - g) <= 3 && Math.abs(cell[3] - b) <= 3;
    }
    outlet(0, ok ? 1 : 0);
}
