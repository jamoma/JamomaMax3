// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js file_has.js <path> <text>
//
// On a bang: 1 if the file at the path can be read and holds the text, else 0.

outlets = 1;

function bang() {
    var f = new File(jsarguments[1], "read");
    var found = 0;
    if (f.isopen) {
        var all = "";
        while (f.position < f.eof) {
            all += f.readline(32000) + "\n";
        }
        f.close();
        found = all.indexOf(jsarguments[2]) >= 0 ? 1 : 0;
    }
    outlet(0, found);
}
