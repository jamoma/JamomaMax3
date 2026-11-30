// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js mapper_pad.js <scripting name of the large mapper view>
//
// `bind <address>` turns the view to a model, as using its window does. `value <name>` outputs the value of the number box of that scripting name in the view (-999 without one); `pad` outputs 1 if the plot and both
// layers of position lines above it can be seen: the layers are transparent and their lines red, and the plot has a light background.

outlets = 1;

function named(name) {
    return this.patcher.getnamed(jsarguments[1]).subpatcher().getnamed(name);
}

function bind(address) {
    this.patcher.getnamed(jsarguments[1]).subpatcher().apply(function (o) {
        if (o.maxclass === "j.view") {
            o.message("model:address", address);
        }
    });
}

function value(name) {
    var box = named(name);
    outlet(0, box ? Number(box.getvalueof()) : -999);
}

function pad() {
    var ok = 1;
    var layers = ["pad_input", "pad_output"];
    for (var i = 0; i < layers.length; i++) {
        var box = named(layers[i]);
        if (!box || box.getattr("bgcolor")[3] !== 0) {
            ok = 0;
        } else {
            var line = box.getattr("slidercolor");
            if (!(line[0] > 0.9 && line[1] < 0.1 && line[2] < 0.1)) {
                ok = 0;
            }
        }
    }
    var plot = named("plot");
    var back = plot ? plot.getattr("bgcolor") : [0, 0, 0, 0];
    outlet(0, ok && back[0] > 0.8 && back[3] > 0.9 ? 1 : 0);
}
