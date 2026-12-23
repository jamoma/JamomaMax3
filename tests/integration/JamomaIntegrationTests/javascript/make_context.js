// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// make: adds a hidden jit.world to the patcher, so that a test can give a model its OpenGL context late.
function make() {
    this.patcher.newdefault(600, 600, "jit.world", "@visible", 0, "@enable", 1);
}
