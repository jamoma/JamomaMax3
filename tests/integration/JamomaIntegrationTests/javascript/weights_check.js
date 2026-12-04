// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// A list of weights comes in; outlet 0 gives the sum of weight(i) * (i + 1), outlet 1 the sum of the weights, outlet 2 the number of weights.

outlets = 3;

function list() {
    var a = arrayfromargs(arguments);
    var dot = 0;
    var sum = 0;
    for (var i = 0; i < a.length; i++) {
        dot += a[i] * (i + 1);
        sum += a[i];
    }
    outlet(2, a.length);
    outlet(1, sum);
    outlet(0, dot);
}
