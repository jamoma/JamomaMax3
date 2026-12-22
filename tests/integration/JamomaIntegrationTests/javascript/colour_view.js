// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js colour_view.js <scripting name of a view with the number boxes or sliders R, G and B and the swatch color>
//
// `pick r g b` chooses a colour in the swatch, as a click does. `model r g b` remembers the colour of the model.
// `fields r g b` and `is r g b` output 1 if the number boxes or sliders, or the remembered colour, are within 0.01 of r g b, else 0.

outlets = 1;

var remembered = [-1, -1, -1];

function inner() {
    return this.patcher.getnamed(jsarguments[1]).subpatcher();
}

// The value a number box or slider shows: banged into a number box made for the moment (a slider has no getvalueof).
function shown(patcher, box) {
    var probe = patcher.newdefault(0, 0, "flonum");
    patcher.connect(box, 0, probe, 0);
    box.message("bang");
    var value = [].concat(probe.getvalueof())[0];
    patcher.remove(probe);
    return value;
}

function close(have, want) {
    var ok = 1;
    for (var i = 0; i < 3; i++) {
        if (!(Math.abs(have[i] - want[i]) < 0.01)) { ok = 0; }
    }
    if (!ok) { post("colour is " + have.join(" ") + ", expected " + want.join(" ") + "\n"); }
    outlet(0, ok);
}

function pick(r, g, b) {
    inner().getnamed("color").message("list", r, g, b);
}

function model(r, g, b) {
    remembered = [r, g, b];
}

function fields(r, g, b) {
    close(["R", "G", "B"].map(function (n) { return shown(inner(), inner().getnamed(n)); }), [r, g, b]);
}

function is(r, g, b) {
    close(remembered, [r, g, b]);
}
