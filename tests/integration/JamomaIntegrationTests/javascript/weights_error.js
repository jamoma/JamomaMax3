// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// The arguments are the expected weights. A list of weights comes in; outlet 0 gives the largest difference between one of them and its expected
// value (9 if the two lists have another length).

outlets = 1;

function list() {
    var a = arrayfromargs(arguments);
    var expected = jsarguments.slice(1);
    var largest = a.length == expected.length ? 0 : 9;
    for (var i = 0; i < a.length && i < expected.length; i++) {
        largest = Math.max(largest, Math.abs(a[i] - expected[i]));
    }
    outlet(0, largest);
}
