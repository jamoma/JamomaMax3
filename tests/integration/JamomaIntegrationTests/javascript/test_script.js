// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// test_script.js: plays a test that is written as a script (the "script" shape of a Max test, tests/integration/README.md).
//
// The script is made of comments in the patcher (read from the saved file of the patcher), one comment for each step, read from top to bottom:
//     step alpha_64 | to_input 2 | px clear | px solid 10 220 60 | to_input 1 | px alpha 64 200 40 100 | px expect 8 8 152 85 90
// The first part names the step, every other part is one command: the name of a target, then the message that is sent to it.
// The targets are the arguments of this object, in the order of its outlets:  [js test_script.js to_input px set_alpha_mode]  
//
// Outlets, from the left:
//   0  the control outlet: "bang" means "play the next command" (patch it through two [deferlow] objects back to the left inlet, the pace of the
//      old tests), "done" comes when the last step is done: [route done] sends that to test.terminate and the rest to the loop
//   1 and up  the targets, one outlet each, in the order of the arguments: a command "px solid 10 220 60" comes out of the outlet of "px" as "solid 10 220 60"
//   last  list <step number from 0> <1 or 0>: the result of a step; patch it to [route 0 1 2 ...] and on to the toggles and test.assert objects
// One inlet:
//   bang: the first one starts the script (from [loadbang]), every later one plays the next command (what comes through the [deferlow] loop)
//   a number: an answer of the object under test; the last one that arrives during a step is its result (1 passes, anything else, or none, fails)
//
// A step is done when its last command has been sent and one more round has gone through the loop (what an object under test does in answer to a
// message happens in that time, as in the old steps that waited with two [deferlow] after the last message). No time is waited for.
inlets = 1;

var targets = [];
var steps = [];
var cur = 0;
var idx = 0;
var phase = "idle";   // idle, play, settle, done
var last = null;

for (var a = 1; a < jsarguments.length; a++) {
    if (typeof jsarguments[a] === "string") {
        targets.push(jsarguments[a]);
    }
}
outlets = 2 + targets.length;
var RESULT_OUTLET = 1 + targets.length;

function numberOrWord(token) {
    var n = Number(token);
    return (token !== "" && !isNaN(n)) ? n : token;
}

// The text of the comments of this patcher. A js object cannot read the text of a comment from its box (getattr and getboxattr
// of "text" give null, measured in Max 9.2), so the saved file of the patcher is read: its boxes are the same as the open ones,
// because a test patcher is not changed before it is run.
function commentsFromFile() {
    var found = [];
    // The js object may sit in a subpatcher (`p script`): go up to the patcher that has the file and keep the names of the
    // subpatchers on the way, to find the boxes of this one in the saved file.
    var names = [];
    var owner = this.patcher;
    while (owner && !owner.filepath && owner.parentpatcher) {
        names.unshift(owner.name);
        owner = owner.parentpatcher;
    }
    var path = owner ? owner.filepath : "";
    if (!path) { return found; }
    var f = new File(path, "read");
    if (!f.isopen) { return found; }
    var text = "";
    while (f.position < f.eof) {
        text += f.readstring(32768);
    }
    f.close();
    var inner = JSON.parse(text).patcher;
    for (var k = 0; k < names.length; k++) {
        var next = null;
        for (var j = 0; j < inner.boxes.length && !next; j++) {
            var cand = inner.boxes[j].box;
            if (cand.patcher && /^p\s/.test(cand.text || "") && cand.text.replace(/^p\s+/, "").split(/\s+/)[0] === names[k]) { next = cand.patcher; }
        }
        if (!next) { return found; }
        inner = next;
    }
    var boxes = inner.boxes;
    for (var i = 0; i < boxes.length; i++) {
        var b = boxes[i].box;
        if (b.maxclass === "comment" && /^\s*step\s/.test(b.text)) {
            found.push({ top: b.patching_rect[1], left: b.patching_rect[0], text: b.text });
        }
    }
    return found;
}

// The steps of the patcher: the comments that start with the word "step", from top to bottom (then left to right).
function collect() {
    var found = commentsFromFile();
    found.sort(function (p, q) { return (p.top - q.top) || (p.left - q.left); });
    var list = [];
    for (var i = 0; i < found.length; i++) {
        var parts = found[i].text.split("|");
        var name = parts[0].replace(/^\s*step\s+/, "").replace(/\s+$/, "");
        var cmds = [];
        for (var j = 1; j < parts.length; j++) {
            var words = parts[j].replace(/^\s+|\s+$/g, "").split(/\s+/);
            if (words[0] === "") { continue; }
            var tokens = [];
            for (var k = 0; k < words.length; k++) { tokens.push(numberOrWord(words[k])); }
            cmds.push(tokens);
        }
        list.push({ name: name, cmds: cmds });
    }
    return list;
}

function targetOutlet(name) {
    for (var i = 0; i < targets.length; i++) {
        if (targets[i] === name) { return 1 + i; }
    }
    return -1;
}

function send(tokens) {
    var o = targetOutlet(String(tokens[0]));
    if (o < 0) {
        error("test_script: no target named '" + tokens[0] + "' (the targets are: " + targets.join(" ") + ")\n");
        return;
    }
    outlet.apply(this, [o].concat(tokens.slice(1)));
}

function more() {
    outlet(0, "bang");
}

function start() {
    steps = collect();
    if (steps.length === 0) {
        error("test_script: no comment that starts with 'step' in the patcher\n");
    }
    cur = 0;
    idx = 0;
    last = null;
    phase = "play";
    more();
}

function tick() {
    if (cur >= steps.length) {
        phase = "done";
        outlet(0, "done");
        return;
    }
    var s = steps[cur];
    if (phase === "play" && idx < s.cmds.length) {
        var c = s.cmds[idx];
        idx++;
        if (idx >= s.cmds.length) { phase = "settle"; }   // before the send: an answer can come back at once
        send(c);
        more();
        return;
    }
    // settle (or a step without commands): the step is done, its result goes out
    outlet(RESULT_OUTLET, cur, last === 1 ? 1 : 0);
    cur++;
    idx = 0;
    last = null;
    phase = "play";
    more();
}

function bang() {
    if (phase === "idle") { start(); } else { tick(); }
}

function msg_int(v) {
    last = v;
}

function msg_float(v) {
    last = v;
}
