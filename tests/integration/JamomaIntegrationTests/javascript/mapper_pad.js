// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js mapper_pad.js <scripting name of the large mapper view>
//
// `bind <address>` turns the view to a model, as using its window does. `value <name>` outputs the value of the number box of that scripting name in the view (-999 without one); `pad` outputs 1 if the plot and both
// layers of position lines above it can be seen: the layers are transparent and their lines red, and the plot holds the curve, solid behind a line that
// stands out from it (both colours come from the Max theme).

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

// `choose <function>` chooses a function in the view's menu, as a user does: the view then also asks for the values of its parameters.
function choose(name) {
    this.patcher.getnamed(jsarguments[1]).subpatcher().apply(function (o) {
        if (o.maxclass === "umenu" && !o.getboxattr("hidden") && o.getboxattr("presentation_rect")[0] < 200) {
            o.message("setsymbol", name);
            o.message("bang");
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
    if (!plot) {
        outlet(0, 0);
        return;
    }
    var back = plot.getattr("bgcolor"), curve = plot.getattr("linecolor"), points = plot.getvalueof();
    // a `function` object's value is its domain, range and mode, then x and y of each point: two points at least
    var drawn = points && points.length >= 8;
    var contrast = Math.abs(brightness(curve) - brightness(back));
    outlet(0, ok && back[3] > 0.9 && contrast > 0.3 && drawn ? 1 : 0);
}

function brightness(colour) {
    return 0.299 * colour[0] + 0.587 * colour[1] + 0.114 * colour[2];
}

// `row none` outputs 1 if the function row shows that there are no parameters, `row one` if it shows a first parameter, `row two` if it shows two; in both cases no panel of the row has a border.
function row(expected) {
    var shown = function (name) {
        return named(name).getattr("hidden") == 0;
    };
    var framed = 0;
    this.patcher.getnamed(jsarguments[1]).subpatcher().apply(function (o) {
        var at = o.getboxattr("presentation_rect");
        if (o.maxclass === "panel" && o.getboxattr("presentation") && at[1] >= 90 && at[1] <= 120 && at[0] <= 500 && o.getattr("border") > 0) {
            framed++;
        }
    });
    var ok = framed === 0;
    if (expected === "none") {
        ok = ok && !shown("parameter[1]_label") && !shown("parameter[1]_numbox") && !shown("parameter[1]_panel") && shown("no_parameter_label");
    } else {
        ok = ok && shown("parameter[1]_label") && shown("parameter[1]_numbox") && !shown("no_parameter_label");
    }
    if (expected === "two") {
        ok = ok && shown("parameter[2]_label") && (shown("parameter[2]_numbox") || shown("parameter[2]_umenu"));
    }
    outlet(0, ok ? 1 : 0);
}
