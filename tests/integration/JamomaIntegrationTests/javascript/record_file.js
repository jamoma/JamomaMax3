// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js record_file.js <tag>
//
// The movie file for a test of record%: a new name each time the patcher is opened, so that a file left by an earlier run cannot pass the test.
//   path      outlet 0: the path of the file
//   read      outlet 1: read <path>, for a jit.movie
//   exists    outlet 2: 1 if there is a file with something in it, else 0
//   has <s>   outlet 2: 1 if the file holds the text (a codec's four characters), else 0
outlets = 3;

var file = "/tmp/jamoma_record_" + jsarguments[1] + "_" + new Date().getTime() + ".mov";

function path() {
    outlet(0, file);
}

function read() {
    outlet(1, "read", file);
}

function exists() {
    var f = new File(file, "read");
    var found = f.isopen && f.eof > 0 ? 1 : 0;
    f.close();
    outlet(2, found);
}

function has(text) {
    var f = new File(file, "read");
    var found = 0;
    var matched = 0;
    while (f.isopen && !found && f.position < f.eof) {
        var bytes = f.readbytes(Math.min(1024, f.eof - f.position));
        for (var i = 0; i < bytes.length && !found; i++) {
            matched = bytes[i] === text.charCodeAt(matched) ? matched + 1 : (bytes[i] === text.charCodeAt(0) ? 1 : 0);
            found = matched === text.length ? 1 : 0;
        }
    }
    f.close();
    outlet(2, found);
}
