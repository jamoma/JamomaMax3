// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js scope_view.js <scripting name of a scope~.view>
//
// A bang outputs what the view's scope~ and its two j.receive~ objects are set to: calccount (buffers per pixel) on outlet 0, bufsize (samples per buffer) on
// outlet 1, the low and the high end of the range on outlets 2 and 3, and the addresses of the two j.receive~ objects (in alphabetical order) on outlets 4 and 5.

outlets = 6;

function inner() {
    return this.patcher.getnamed(jsarguments[1]).subpatcher();
}

function bang() {
    var scope = null;
    var addresses = [];
    inner().apply(function (o) {
        if (o.maxclass === "scope~") { scope = o; }
        if (o.maxclass === "j.receive~") { addresses.push(String(o.getattr("address"))); }
        return true;
    });
    if (scope === null) { return; }
    addresses.sort();
    outlet(5, addresses.length > 1 ? addresses[1] : "none");
    outlet(4, addresses.length > 0 ? addresses[0] : "none");
    var range = [].concat(scope.getattr("range"));
    outlet(3, range[1]);
    outlet(2, range[0]);
    outlet(1, scope.getattr("bufsize"));
    outlet(0, scope.getattr("calccount"));
}
