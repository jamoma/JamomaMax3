// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js list_has.js <word> [ms]
//
// Remembers whether the last list it got holds the word (for example the children of a j.namespace). On `wait`: looks every 50 ms,
// for at most `ms` (default 3000) from then, and answers 1 as soon as the last list holds the word, else 0 (and posts the list).

outlets = 1;

var word = jsarguments[1];
var limit = jsarguments.length > 2 ? parseInt(jsarguments[2], 10) : 3000;
var has = false;
var last = "";
var task = null;
var deadline = 0;

function take(items) {
    last = items.join(" ");
    has = items.indexOf(word) >= 0;
}

function anything() {
    take([messagename].concat(arrayfromargs(arguments)));
}

function list() {
    take(arrayfromargs(arguments));
}

function poll() {
    if (has) {
        outlet(0, 1);
    } else if (new Date().getTime() >= deadline) {
        error("list_has: no " + word + " in: " + last + "\n");
        outlet(0, 0);
    } else {
        task = new Task(poll, this);
        task.schedule(50);
    }
}

function wait() {
    if (task) {
        task.cancel();
    }
    deadline = new Date().getTime() + limit;
    poll();
}
