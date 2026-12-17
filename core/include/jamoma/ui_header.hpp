// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file ui_header.hpp
 * @brief The places in the header of the panel (j.ui), as the old object had them.
 */

#pragma once

namespace jamoma {

inline constexpr double kHeaderHeight = 20.0;   /**< The height of the header, in pixels. */
inline constexpr double kHeaderIconEnd = 18.0;  /**< The circle with the triangle ends here. */
inline constexpr double kHeaderAddressX = 20.0; /**< Where the address is written. */
inline constexpr double kHeaderAddressEnd = 100.0; /**< Clicks on the address up to here open its menu. */
inline constexpr double kHeaderButtonStep = 16.0;  /**< From one round button to the next. */
inline constexpr double kUnsavedMarkX = 16.0;      /**< The middle of the mark of unsaved presets, at the upper right of the circle: from the left. */
inline constexpr double kUnsavedMarkY = 4.0;       /**< The same from the top. */
inline constexpr double kUnsavedMarkRadius = 3.0;  /**< Its radius. */

/** What a click on the header reaches. */
enum class HeaderPart { Nothing, PresetMenu, ModelMenu, Active, Panel, Bypass, Freeze, Mute, Mix, Gain };

/** Which of the controls at the right end of the header are shown. */
struct HeaderControls {
    bool gain = false;    /**< The dial of audio/gain. */
    bool mix = false;     /**< The dial of audio/mix. */
    bool mute = false;    /**< The button of audio/mute. */
    bool bypass = false;  /**< The button of audio/bypass. */
    bool active = false;  /**< The button of data/active. */
    bool panel = false;   /**< The button of the second panel. */
    bool freeze = false;  /**< The button of video/freeze. */
};

/**
 * @param width The width of the panel. @param shown The controls shown. @param part A control among them.
 * @return The x position of its middle. From the right end: active, panel, bypass, freeze, mute, mix, gain, one step for each that is shown.
 */
inline double control_x(double width, const HeaderControls& shown, HeaderPart part) noexcept
{
    const HeaderPart order[] = {HeaderPart::Active, HeaderPart::Panel, HeaderPart::Bypass, HeaderPart::Freeze, HeaderPart::Mute, HeaderPart::Mix, HeaderPart::Gain};
    const bool present[] = {shown.active, shown.panel, shown.bypass, shown.freeze, shown.mute, shown.mix, shown.gain};
    double x = width - 12.0;
    for (int i = 0; i < 7 && order[i] != part; ++i) {
        if (present[i]) {
            x -= kHeaderButtonStep;
        }
    }
    return x;
}

/**
 * @brief Tells what a click reaches.
 * @param x The position from the left. @param y The position from the top. @param width The width of the panel. @param shown The controls shown.
 * @return The part.
 */
inline HeaderPart header_part(double x, double y, double width, const HeaderControls& shown) noexcept
{
    if (y < 0.0 || y >= kHeaderHeight || x < 0.0 || x > width) {
        return HeaderPart::Nothing;
    }
    if (x <= kHeaderIconEnd) {
        return HeaderPart::PresetMenu;
    }
    const double half = kHeaderButtonStep / 2.0;
    const HeaderPart parts[] = {HeaderPart::Active, HeaderPart::Panel, HeaderPart::Bypass, HeaderPart::Freeze, HeaderPart::Mute, HeaderPart::Mix, HeaderPart::Gain};
    const bool present[] = {shown.active, shown.panel, shown.bypass, shown.freeze, shown.mute, shown.mix, shown.gain};
    for (int i = 0; i < 7; ++i) {
        const double middle = control_x(width, shown, parts[i]);
        if (present[i] && x >= middle - half && x < middle + half) {
            return parts[i];
        }
    }
    return x < kHeaderAddressEnd ? HeaderPart::ModelMenu : HeaderPart::Nothing;
}

} // namespace jamoma
