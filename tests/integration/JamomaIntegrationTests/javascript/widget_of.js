// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js widget_of.js <scripting name of an abstraction>
//
// Reads what a widget inside it shows: `item <menu>` outputs the text of the chosen item of a umenu, `quotes <textedit>` the number of quotation
// marks in a text field (-1 if it is empty or missing).

outlets = 1;

function widget(name) {
    var box = this.patcher.getnamed(jsarguments[1]);
    return box ? box.subpatcher().getnamed(name) : null;
}

function item(name) {
    var w = widget(name);
    if (!w) {
        outlet(0, "nothing");
        return;
    }
    // the items come with the separator between them
    var all = [].concat(w.getattr("items")).filter(function (x, i) { return i % 2 === 0; });
    var index = [].concat(w.getvalueof())[0];
    var shown = index >= 0 && index < all.length ? String(all[index]) : "nothing";
    outlet(0, shown);
}

function quotes(name) {
    var w = widget(name);
    var text = w ? [].concat(w.getvalueof()).join(" ") : "";
    outlet(0, "quotes", text.length ? text.split('"').length - 1 : -1);
}
