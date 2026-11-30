// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js namespacebrowser_window.js <scripting name of a j.namespacebrowser.view>
//
// `press` presses the button of the view. Right after the browser has opened it is Max's front patcher: `choose <address>` chooses an address in it,
// `clear` presses its clear button and `empty` outputs 1 if that button is hidden (-1 without a browser in front). `type <text>` writes into the search field and tells the browser, as typing does, and `remove` deletes the view.

outlets = 1;

function view() {
    return this.patcher.getnamed(jsarguments[1]);
}

function browser() {
    var b = max.frontpatcher;
    return b && /\/j\.namespacebrowser\.maxpat$/.test(String(b.filepath)) ? b : null;
}

function empty() {
    var b = browser();
    outlet(0, b && b.getnamed("clearbutton") ? (b.getnamed("clearbutton").hidden ? 1 : 0) : -1);
}

function press() {
    view().subpatcher().getnamed("menuwidget").message("bang");
}

function choose(address) {
    var b = browser();
    if (b && b.getnamed("chooser")) {
        b.getnamed("chooser").message(address);
    }
}

function clear() {
    var b = browser();
    if (b && b.getnamed("clearbutton")) {
        b.getnamed("clearbutton").message("bang");
    }
}

function type(text) {
    var b = browser();
    if (!b || !b.getnamed("textedit") || !b.getnamed("typed")) {
        return;
    }
    var field = b.getnamed("textedit");
    field.message("set", text);
    // a script cannot press keys: send what the text field sends on a keystroke, from a message box made for it
    var message = b.newdefault(20, 20, "message");
    message.message("set", "textchanged");
    b.connect(message, 0, b.getnamed("typed"), 1);
    message.message("bang");
    b.remove(message);
}

function remove() {
    this.patcher.remove(view());
}
