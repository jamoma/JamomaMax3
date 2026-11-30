// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js mapper_view.js <scripting name of the small mapper view>
//
// `panel` presses the second panel button of the view's j.ui; `extras` outputs how many of the old helpers (pcontrol, p fake) the view has;
// a bang outputs 1 if the window of the large view in it is shown, else 0.

outlets = 1;

function view() {
    return this.patcher.getnamed(jsarguments[1]).subpatcher();
}

function find(test) {
    var found = [];
    view().apply(function (o) { if (test(o)) { found.push(o); } });
    return found;
}

function panel() {
    find(function (o) { return o.maxclass === "j.ui"; })[0].message("panel");
}

function extras() {
    outlet(0, find(function (o) { return (o.maxclass === "pcontrol" || (o.subpatcher() && o.subpatcher().name === "fake")); }).length);
}

function bang() {
    var large = find(function (o) { return o.subpatcher() && String(o.subpatcher().filepath).indexOf("mapper.view.large") >= 0; });
    outlet(0, large.length && large[0].subpatcher().wind.visible ? 1 : 0);
}
