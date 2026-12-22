// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js window_screen.js
//
// Places the window of window%.model on a screen chosen by where it is, not by its resolution: "choose left", "choose right", or "choose <n>" with
// n counted from the left. jit.window goes fullscreen on the screen it is on, so a fullscreen window leaves fullscreen, moves and enters it again.
// It sits between the parameters and the window: "screen <which>" moves the window, everything else is passed on to it, and "fullscreen" and "size"
// are noted on the way. The right outlet asks a jit.displays for the screens as they are now; its answers come back into the right inlet.

inlets = 2;
outlets = 2;

var screens = [];
var howMany = 0;
var isFullscreen = 0;
var width = 320;
var height = 240;

function fullscreen(on) { isFullscreen = on; outlet(0, "fullscreen", on); }

function size(w, h) { width = w; height = h; outlet(0, "size", w, h); }

function anything() { outlet(0, [messagename].concat(arrayfromargs(arguments))); }

function count(n) { howMany = n; }

function coords(index, left, top, right, bottom) { screens[index] = { left: left, top: top, width: right - left, height: bottom - top }; }

function screen(which) {
    // the parameter before any screen is chosen
    if (which === undefined || which === "" || which === "none") { return; }
    screens = [];
    outlet(1, "count");
    for (var i = 0; i < howMany; i++) { outlet(1, "coords", i); }
    if (!screens.length) { return; }
    screens.sort(function (a, b) { return a.left - b.left || a.top - b.top; });

    var at;
    if (which === "left") { at = 0; }
    else if (which === "right") { at = screens.length - 1; }
    else if (!isNaN(Number(which)) && Number(which) >= 1) { at = Math.min(Math.floor(Number(which)), screens.length) - 1; }
    else {
        error("window%: screen is left, right or a number counted from the left, not " + which + "\n");
        return;
    }
    var target = screens[at];
    var wasFullscreen = isFullscreen;

    if (wasFullscreen) { outlet(0, "fullscreen", 0); }
    // a window larger than the screen would count as being on its neighbour
    if (width > target.width || height > target.height) { outlet(0, "size", Math.min(width, target.width), Math.min(height, target.height)); }
    outlet(0, "pos", target.left, target.top + 45);
    if (wasFullscreen) { outlet(0, "fullscreen", 1); }
}
