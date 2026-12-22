// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js envelope.js <buffer~ name>
//
// A bang looks at the level of the buffer~ in frames of 5 ms. Outlet 0: the length in ms of the shortest stretch above 30 % of the loudest frame,
// not counting stretches cut off by the start or the end (-1 if there is none). Outlet 1: the quietest frame relative to the loudest one.

outlets = 2;

function bang() {
    var buffer = new Buffer(jsarguments[1]);
    var length = buffer.framecount();
    var frame = Math.round(length / buffer.length() * 5.0);
    var levels = [];
    for (var at = 0; at + frame <= length; at += frame) {
        var samples = [].concat(buffer.peek(1, at, frame));
        var peak = 0.0;
        for (var i = 0; i < samples.length; i++) { peak = Math.max(peak, Math.abs(samples[i])); }
        levels.push(peak);
    }
    var loudest = Math.max.apply(null, levels);
    var shortest = -1;
    var run = 0;
    var cut = true;
    for (var j = 0; j < levels.length; j++) {
        if (levels[j] > 0.3 * loudest) {
            run++;
        } else {
            if (run > 0 && !cut && (shortest < 0 || run * 5 < shortest)) { shortest = run * 5; }
            run = 0;
            cut = false;
        }
    }
    var quietest = loudest > 0.0 ? Math.min.apply(null, levels) / loudest : 1.0;
    post("envelope: shortest loud stretch " + shortest + " ms, quietest / loudest " + quietest + "\n");
    outlet(1, quietest);
    outlet(0, shortest);
}
