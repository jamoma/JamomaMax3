// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js band_view.js <scripting name of the large equalizer view>
//
// `choose <n>` selects band n (from 1) in its tabs, `add` and `remove` press its buttons; each, and a bang, outputs the number of the band shown.

outlets = 1;

function inner() {
    return this.patcher.getnamed(jsarguments[1]).subpatcher();
}

function tabs() {
    var found = null;
    inner().apply(function (o) { if (o.maxclass === "tab") { found = o; } });
    return found;
}

function bang() {
    outlet(0, [].concat(tabs().getvalueof())[0] + 1);
}

function choose(n) {
    tabs().message("int", n - 1);
}

function add() {
    inner().getnamed("live.text").message("bang");
}

function remove() {
    inner().getnamed("live.text[1]").message("bang");
}
