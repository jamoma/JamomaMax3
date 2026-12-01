// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
// For cue_script_save.maxtest: sends how many of the externals are boxes of a saved patcher file.
autowatch = 0;
function read(path) {
    var file = new File(path, "read");
    var text = "";
    while (file.isopen && file.position < file.eof) text += file.readstring(32000);
    file.close();
    return text;
}
function copy(from, to) {
    var text = read(this.patcher.filepath.replace(/[^\/]*$/, from));
    var file = new File(to, "write");
    file.eof = 0;
    for (var at = 0; at < text.length; at += 16000) file.writestring(text.substr(at, 16000));
    file.close();
}
var externals = ["j.cue", "j.cue_script", "j.dcblock~", "j.in", "j.init", "j.inspector", "j.in~", "j.limiter~", "j.map", "j.message", "j.message_array", "j.model", "j.namespace", "j.namespace_menu", "j.node", "j.oscinstance", "j.oscroute", "j.out", "j.out~", "j.overdrive~", "j.parameter", "j.parameter_array", "j.pass", "j.receive", "j.receive~", "j.remote", "j.remote_array", "j.return", "j.return_array", "j.route", "j.savebang", "j.send", "j.stats", "j.stereo_balance~", "j.textslider", "j.ui", "j.unit", "j.view"];
function check(path) {
    var text = read(path);
    var found = 0;
    if (text.indexOf("appversion") >= 0) { // only a file that Max has written has this
        var boxes = JSON.parse(text).patcher.boxes;
        for (var i = 0; i < externals.length; i++) {
            for (var k = 0; k < boxes.length; k++) {
                var box = boxes[k].box;
                if (box.maxclass == externals[i] || box.text == externals[i]) { found++; break; }
            }
        }
    }
    outlet(0, "found", found);
}
