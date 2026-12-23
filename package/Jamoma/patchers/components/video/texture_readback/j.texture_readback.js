// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// Lets one frame of jit.gl.asyncread through for each texture that arrives. asyncread outputs on every frame its world renders, and what it
// outputs first is not the texture: the framebuffer and a black frame before the first one, previous textures for two frames before each later one.
// Inlet 0: bang when a texture has arrived. Inlet 1: what asyncread outputs. Outlet: the frame that answers the texture.
inlets = 2;
outlets = 1;

var wait = 0;     // frames from asyncread until the answer; 0 when nothing is waited for

function bang() {
    if (inlet === 0 && wait === 0) {
        wait = 3;
    }
}

function jit_matrix(name) {
    if (inlet !== 1 || wait === 0) {
        return;
    }
    wait--;
    if (wait === 0) {
        outlet(0, "jit_matrix", name);
    }
}
