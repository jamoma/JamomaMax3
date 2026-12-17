// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file ui_header_test.cpp
 * @brief Unit tests for what a click on the header of the panel reaches (the places of the old j.ui).
 */

#include <catch2/catch_test_macros.hpp>

#include "jamoma/ui_header.hpp"

using jamoma::HeaderPart;
using jamoma::HeaderControls;

namespace {

/** The call as it was before the audio controls: only the active and the panel button. */
jamoma::HeaderPart header_part(double x, double y, double width, bool has_active, bool has_panel)
{
    HeaderControls controls;
    controls.active = has_active;
    controls.panel = has_panel;
    return jamoma::header_part(x, y, width, controls);
}

} // namespace

/** The circle with the triangle at the far left opens the menu of the model and its presets, the address next to it the menu of what is below. */
TEST_CASE("the header of the panel has its menus at the left")
{
    REQUIRE(header_part(0.0, 9.0, 300.0, true, true) == HeaderPart::PresetMenu);
    REQUIRE(header_part(18.0, 9.0, 300.0, true, true) == HeaderPart::PresetMenu);
    REQUIRE(header_part(19.0, 9.0, 300.0, true, true) == HeaderPart::ModelMenu);
    REQUIRE(header_part(99.0, 9.0, 300.0, true, true) == HeaderPart::ModelMenu);
    REQUIRE(header_part(100.0, 9.0, 300.0, true, true) == HeaderPart::Nothing);
    REQUIRE(header_part(295.0, 9.0, 300.0, false, false) == HeaderPart::Nothing);
    REQUIRE(header_part(10.0, 20.0, 300.0, true, true) == HeaderPart::Nothing); // below the header
}

/** The round buttons are at the right end: the active button, and left of it the panel button; they win over the address. */
TEST_CASE("the buttons of the header are at the right")
{
    REQUIRE(header_part(288.0, 9.0, 300.0, true, true) == HeaderPart::Active);
    REQUIRE(header_part(272.0, 9.0, 300.0, true, true) == HeaderPart::Panel);
    REQUIRE(header_part(288.0, 9.0, 300.0, false, true) == HeaderPart::Panel); // without an active button it moves to the end
    REQUIRE(header_part(288.0, 9.0, 300.0, false, false) == HeaderPart::Nothing);
    REQUIRE(header_part(59.0, 9.0, 80.0, true, false) == HeaderPart::ModelMenu);
    REQUIRE(header_part(68.0, 9.0, 80.0, true, false) == HeaderPart::Active);
}

/** The audio controls stand left of the two buttons, in the old order from the right: bypass, mute, mix, gain. */
TEST_CASE("the audio controls of the header")
{
    HeaderControls all{true, true, true, true, true, true}; // gain, mix, mute, bypass, active, panel
    const double w = 300.0;
    const HeaderPart order[] = {HeaderPart::Active, HeaderPart::Panel, HeaderPart::Bypass, HeaderPart::Mute, HeaderPart::Mix, HeaderPart::Gain};
    for (int i = 0; i < 6; ++i) {
        const double x = w - 12.0 - 16.0 * i;
        REQUIRE(jamoma::control_x(w, all, order[i]) == x);
        REQUIRE(jamoma::header_part(x, 9.0, w, all) == order[i]);
        REQUIRE(jamoma::header_part(x - 8.0, 9.0, w, all) == order[i]);
        REQUIRE(jamoma::header_part(x + 7.9, 9.0, w, all) == order[i]);
    }
    HeaderControls output_only{true, false, true, false, false, false};
    REQUIRE(jamoma::header_part(288.0, 9.0, w, output_only) == HeaderPart::Mute);
    REQUIRE(jamoma::header_part(272.0, 9.0, w, output_only) == HeaderPart::Gain);
    REQUIRE(jamoma::header_part(256.0, 9.0, w, output_only) == HeaderPart::Nothing);
    REQUIRE(jamoma::header_part(288.0, 25.0, w, all) == HeaderPart::Nothing);
    REQUIRE(jamoma::header_part(10.0, 9.0, 60.0, all) == HeaderPart::PresetMenu); // a narrow panel: the menu at the left wins
}

/** The freeze button of a video model stands between bypass and mute. */
TEST_CASE("the video controls of the header")
{
    HeaderControls video;
    video.mute = video.freeze = video.bypass = true;
    const double w = 300.0;
    REQUIRE(jamoma::control_x(w, video, HeaderPart::Bypass) == 288.0);
    REQUIRE(jamoma::control_x(w, video, HeaderPart::Freeze) == 272.0);
    REQUIRE(jamoma::control_x(w, video, HeaderPart::Mute) == 256.0);
    REQUIRE(jamoma::header_part(288.0, 9.0, w, video) == HeaderPart::Bypass);
    REQUIRE(jamoma::header_part(272.0, 9.0, w, video) == HeaderPart::Freeze);
    REQUIRE(jamoma::header_part(256.0, 9.0, w, video) == HeaderPart::Mute);
    REQUIRE(jamoma::header_part(240.0, 9.0, w, video) == HeaderPart::Nothing);
}
