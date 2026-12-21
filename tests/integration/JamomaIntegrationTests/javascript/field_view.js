// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js field_view.js <scripting name of a view>
//
// `shows <field> <value>` outputs 1 if the number box with that scripting name is within 0.001 of the value, else 0.
// `enter <field> <value>` puts the value into the number box, as typing does.
// `model <value>` remembers a value of the model; `is <value>` outputs 1 if the remembered value is within 0.001 of the value.

outlets = 1;

var remembered = null;

function field(name) {
    return this.patcher.getnamed(jsarguments[1]).subpatcher().getnamed(name);
}

function close(have, want) {
    var ok = Math.abs(have - want) < 0.001 ? 1 : 0;
    if (!ok) { post("value is " + have + ", expected " + want + "\n"); }
    outlet(0, ok);
}

function shows(name, value) {
    close([].concat(field(name).getvalueof())[0], value);
}

function enter(name, value) {
    field(name).message("float", value);
}

function model(value) {
    remembered = value;
}

function is(value) {
    close(remembered, value);
}
