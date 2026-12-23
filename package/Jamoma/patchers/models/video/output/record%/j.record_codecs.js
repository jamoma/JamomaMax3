// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js j.record_codecs.js
//
// The codec menu of record%.view: of all the codecs the computer offers, only the common ones. A codec of the model that is not among them is
// shown as well, so that the menu always tells what will be recorded.
//   codeclist <names>   what the computer offers
//   codec <name>        the codec of the model
// outlet 0: to the live.menu
outlets = 1;

// Each entry of the menu, and the names in the codeclist that show it can be recorded: on Windows the list has the FFmpeg names, which lack
// jpeg, prores422 and prores4444 although jit.record takes them.
var preferred = [
    ["jpeg", "mjpeg"],
    ["h264"],
    ["prores422", "prores_ks"],
    ["prores4444", "prores_ks"],
    ["png"],
    ["qtrle"],
];

var offered = [];
var current = "";
var shown = "";

function codeclist() {
    offered = arrayfromargs(arguments).map(String);
    show();
}

function codec(name) {
    // photojpeg is the old name of jpeg, and the default
    current = String(name) === "photojpeg" ? "jpeg" : String(name);
    show();
}

function show() {
    var entries = preferred.filter(function (names) {
        return names.some(function (name) { return offered.indexOf(name) >= 0; });
    }).map(function (names) { return names[0]; });
    if (current !== "" && entries.indexOf(current) < 0) {
        entries.push(current);
    }
    if (entries.length === 0) {
        return;
    }
    if (entries.join(" ") !== shown) {
        shown = entries.join(" ");
        outlet(0, ["_parameter_range"].concat(entries));
    }
    if (current !== "") {
        outlet(0, "setsymbol", current);
    }
}
show.local = 1;
