// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js wait_for_master.js [name] [max_polls]
//
// For the driver patcher of tools/maxtest/run_maxtests.py. On every bang (from a metro) it looks for an object bound to the
// name (default test.master), so the driver sends its run message as soon as the test framework exists and not after a
// fixed delay. When the object is found: outlet 1 sends "stop" (to the metro), then outlet 0 sends a bang. After max_polls
// bangs (default 400) it posts an error and does the same, so the run ends as "did not start" instead of waiting for ever.

outlets = 2;

var name = jsarguments.length > 1 ? jsarguments[1] : "test.master";
var maxPolls = jsarguments.length > 2 ? parseInt(jsarguments[2], 10) : 400;
var polls = 0;
var done = false;

function bang() {
    if (done) {
        return;
    }
    polls++;
    var found = messnamed(name);
    if (!found && polls < maxPolls) {
        return;
    }
    done = true;
    if (!found) {
        error("wait_for_master: no object named " + name + " after " + polls + " polls\n");
    }
    outlet(1, "stop");
    outlet(0, "bang");
}
