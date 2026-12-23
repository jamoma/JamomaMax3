// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// The record button in the view of record%.module.
//   make          adds a record%.module named viewfx to the patcher, fed by the object with the scripting name up
//   on            outlet 0: the value of the button (1 while it is on)
//   shows <text>  outlet 0: 1 if that text is on the button, else 0
//   press n       sets the button as a click does, so that it outputs
outlets = 1;

var module = null;

function make() {
    module = this.patcher.newdefault(600, 600, "bpatcher", "@name", "record%.module.maxpat", "@args", "viewfx");
    this.patcher.connect(this.patcher.getnamed("up"), 0, module, 0);
}

function find(patcher, test) {
    for (var o = patcher.firstobject; o !== null; o = o.nextobject) {
        if (test(o)) {
            return o;
        }
        var sub = o.subpatcher();
        var inner = sub ? find(sub, test) : null;
        if (inner !== null) {
            return inner;
        }
    }
    return null;
}

function button() {
    return find(module.subpatcher(), function (o) { return o.maxclass === "live.text" && o.varname === "record% record"; });
}

function on() {
    outlet(0, Number(button().getvalueof()));
}

function shows(text) {
    outlet(0, String(button().getattr("texton")) === text ? 1 : 0);
}

function press(n) {
    button().message("int", n);
}

// The codec menu of the view. take <name>: the module is the object with that scripting name, not one made here.
//   offers <codec>...   outlet 0: 1 if the menu holds all of them, else 0
//   only <codec>...     outlet 0: 1 if the menu holds nothing but these, else 0
//   chosen <codec>      outlet 0: 1 if the menu shows that one, else 0
function take(name) {
    module = this.patcher.getnamed(name);
}

function codecs() {
    return find(module.subpatcher(), function (o) { return o.varname === "record% codec"; });
}

function entries() {
    return [].concat(codecs().getattr("_parameter_range")).map(String);
}
entries.local = 1;

function offers() {
    var have = entries();
    outlet(0, arrayfromargs(arguments).every(function (name) { return have.indexOf(name) >= 0; }) ? 1 : 0);
}

function only() {
    var wanted = arrayfromargs(arguments);
    outlet(0, entries().every(function (name) { return wanted.indexOf(name) >= 0; }) ? 1 : 0);
}

function chosen(name) {
    outlet(0, entries()[Number(codecs().getvalueof())] === name ? 1 : 0);
}
