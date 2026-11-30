// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
// For cue_script_model.maxtest: sends the items of the menu in the cue_script view that offers the cues, as one list.
autowatch = 0;
function find(p) {
    for (var o = p.firstobject; o; o = o.nextobject) {
        if (o.maxclass == "umenu") {
            var items = [].concat(o.getattr("items"));
            if (items[0] == "Select" || items[0] == "Select cue") return items;
        }
        var inner = o.subpatcher ? o.subpatcher() : null;
        if (inner) {
            var found = find(inner);
            if (found) return found;
        }
    }
    return null;
}
function bang() {
    var items = find(this.patcher);
    var words = [];
    if (items) for (var i = 0; i < items.length; i++) if (items[i] != ",") words.push(items[i]);
    outlet(0, "items", words);
}
