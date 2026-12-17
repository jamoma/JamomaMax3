// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// Pixels for the tests of the video models.
//   solid r g b                outputs a 16 x 16 picture of one colour (0-255) from outlet 0, as a jit_matrix
//   halves r g b r2 g2 b2      the same with a left and a right half
//   stacked r g b r2 g2 b2     the same with a top and a bottom half
//   sized w h r g b            a picture of one colour and another size
//   alpha a r g b              a 16 x 16 picture of one colour with that alpha
//   jit_matrix <name>          keeps a copy of the picture that comes in (put `jit.matrix @adapt 1` before, to read a texture back)
//   expect x y r g b           outlet 1: 1 if the kept picture has that colour at (x, y), within 3, else 0
//   near x y r g b             the same within 60, for pictures that have been through a video codec
//   size w h                   outlet 1: 1 if the kept picture has that size, else 0
//   grey / coloured            outlet 1: 1 if the kept picture has no colour in any pixel / has colour in some pixel
//   remember / differs         keeps the picture aside / outlet 1: 1 if the kept picture differs from the one put aside
//   clear                      forgets the picture: expect and size give 0 until the next one
// Behind outlet 0 put a `jit.gl.pix` where the object under test should get a texture. The patcher needs a `jit.world @visible 0 @enable 1`.
inlets = 1;
outlets = 2;

var source = new JitterMatrix(4, "char", 16, 16);
var kept = null;

function solid(r, g, b) {
    sized(16, 16, r, g, b);
}

function sized(w, h, r, g, b) {
    source.dim = [w, h];
    source.setall(255, r, g, b);
    outlet(0, "jit_matrix", source.name);
}

function alpha(a, r, g, b) {
    source.dim = [16, 16];
    source.setall(a, r, g, b);
    outlet(0, "jit_matrix", source.name);
}

function halves(r, g, b, r2, g2, b2) {
    source.dim = [16, 16];
    for (var x = 0; x < 16; x++) {
        for (var y = 0; y < 16; y++) {
            source.setcell2d(x, y, 255, x < 8 ? r : r2, x < 8 ? g : g2, x < 8 ? b : b2);
        }
    }
    outlet(0, "jit_matrix", source.name);
}

function stacked(r, g, b, r2, g2, b2) {
    source.dim = [16, 16];
    for (var x = 0; x < 16; x++) {
        for (var y = 0; y < 16; y++) {
            source.setcell2d(x, y, 255, y < 8 ? r : r2, y < 8 ? g : g2, y < 8 ? b : b2);
        }
    }
    outlet(0, "jit_matrix", source.name);
}

function jit_matrix(name) {
    var incoming = new JitterMatrix(name);
    kept = new JitterMatrix(incoming.planecount, incoming.type, incoming.dim);
    kept.frommatrix(incoming);
}

function expect(x, y, r, g, b) {
    compare(x, y, r, g, b, 3);
}

function near(x, y, r, g, b) {
    compare(x, y, r, g, b, 60);
}

function compare(x, y, r, g, b, tolerance) {
    if (kept === null) {
        outlet(1, 0);
        return;
    }
    var cell = kept.getcell([x, y]);
    var ok = Math.abs(cell[1] - r) <= tolerance && Math.abs(cell[2] - g) <= tolerance && Math.abs(cell[3] - b) <= tolerance;
    outlet(1, ok ? 1 : 0);
}

function size(w, h) {
    outlet(1, kept !== null && kept.dim[0] == w && kept.dim[1] == h ? 1 : 0);
}

compare.local = 1;

function clear() {
    kept = null;
}

function spread() {
    var most = 0;
    for (var x = 0; x < kept.dim[0]; x++) {
        for (var y = 0; y < kept.dim[1]; y++) {
            var c = kept.getcell([x, y]);
            most = Math.max(most, Math.abs(c[1] - c[2]), Math.abs(c[2] - c[3]));
        }
    }
    return most;
}
spread.local = 1;

function grey() {
    outlet(1, kept !== null && spread() <= 3 ? 1 : 0);
}

function coloured() {
    outlet(1, kept !== null && spread() > 30 ? 1 : 0);
}

var aside = null;

function remember() {
    aside = kept;
    kept = null;
}

function differs() {
    if (kept === null || aside === null) {
        outlet(1, 0);
        return;
    }
    for (var x = 0; x < kept.dim[0]; x++) {
        for (var y = 0; y < kept.dim[1]; y++) {
            if (String(kept.getcell([x, y])) != String(aside.getcell([x, y]))) {
                outlet(1, 1);
                return;
            }
        }
    }
    outlet(1, 0);
}
