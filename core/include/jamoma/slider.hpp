// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file slider.hpp
 * @brief The arithmetic of `j.textslider`: where the bar ends, what a drag and typing give, and the text that shows the value.
 *
 * The rules are those of the old object (docs/inventory/j.textslider.md). A range whose ends are equal, reversed ends and numbers that are not
 * finite never divide by zero or give anything that is not finite.
 */

#pragma once

#include <optional>
#include <string>
#include <string_view>

#include "jamoma/export.hpp"

namespace jamoma {

/**
 * @brief How far along the range a value is.
 * @param value The value. @param low One end of the range. @param high The other end.
 * @return 0 at the low end to 1 at the high end, limited to that; 0.5 if the ends are equal.
 */
JAMOMA_API double slider_normalised(double value, double low, double high);

/**
 * @brief The value after a drag: the pointer moved, the value moves by a part of the range.
 * @param anchor The value before the move. @param pixels How far the pointer moved (right or up is positive). @param width The width of the box.
 * @param low The low end. @param high The high end. @param fineness How many pixels more than the width it takes to cross the range
 *        (1: normal; 0.8 with Command; 50 with Shift).
 * @return The new value, limited to the range.
 */
JAMOMA_API double slider_drag(double anchor, double pixels, double width, double low, double high, double fineness);

/** @return The text that shows a value: three decimals and, if there is one, the unit. @param value The value. @param unit The unit. */
JAMOMA_API std::string slider_value_text(double value, std::string_view unit);

/** The bar of a slider, as parts of its width from the left (0 to 1). */
struct SliderBar {
    bool shown = false; /**< Whether the bar and its line are drawn. */
    double begin = 0;   /**< Where the bar begins. */
    double end = 0;     /**< Where the bar ends. */
    double line = 0;    /**< Where the line that marks the value stands. */
};

/**
 * @brief Where the bar of a value goes. From the left: the bar runs to the value and nothing is drawn at the low end. From zero (`fromzero`):
 * the bar runs between zero (limited to the range) and the value, to either side, and the line is always drawn.
 * @param value The value. @param low One end of the range. @param high The other end. @param from_zero Whether the bar begins at zero.
 * @return The bar.
 */
JAMOMA_API SliderBar slider_bar(double value, double low, double high, bool from_zero);

/** The room left at each side of the text and the value of a slider, in pixels. */
constexpr double kSliderPadding = 10.0;
/** The room left between the text and the value, in pixels. */
constexpr double kSliderGap = 8.0;

/** Where the text and the value of a slider go, from the left of the box. A part that is not shown has no meaningful place. */
struct SliderLayout {
    bool text = false;      /**< Whether the text is drawn (from the left). */
    bool value = false;     /**< Whether the value is drawn (to the right if the text is drawn too, else in the place of the text). */
    double text_left = 0;   /**< Where the room for the text begins. */
    double text_width = 0;  /**< The room for the text; a longer one is cut off. */
    double value_left = 0;  /**< Where the room for the value begins. */
    double value_width = 0; /**< The room for the value. */
};

/**
 * @brief Places the text and the value: both if there is room for them with the padding and a gap; otherwise the text alone, or, while the mouse is
 * over the slider, the value alone.
 * @param width The width of the box. @param text_width The width of the text as drawn. @param value_width The width of the value as drawn.
 * @param show_value Whether the value is to be shown at all. @param pointing Whether the mouse is over the slider or drags it.
 * @return The places.
 */
JAMOMA_API SliderLayout slider_layout(double width, double text_width, double value_width, bool show_value, bool pointing);

/**
 * @brief The keyboard of a slider and the number being typed into it. A slider takes keys only between focus() and release(). Then typing a
 * digit, a minus sign or a point opens the entry; it is closed by taking the number (commit) or by giving it up (cancel). The decimal
 * separator is the point, as in Max.
 */
class JAMOMA_API SliderEntry {
public:
    /** @return Whether the slider takes keys. */
    bool focused() const { return focused_; }

    /** @brief The slider takes keys from now on. */
    void focus() { focused_ = true; }

    /** @brief The slider takes no more keys; what was typed and not committed is forgotten. */
    void release();

    /** @brief Escape: cancels the typing, or releases the slider if nothing is being typed. @return Whether the key was for the slider. */
    bool escape();

    /** @return Whether a number is being typed. */
    bool active() const { return active_; }

    /** @return What has been typed so far. */
    const std::string& text() const { return text_; }

    /**
     * @brief Takes a typed character.
     * @param character Its code.
     * @return Whether the entry took it: a digit, a minus sign or a point opens the entry, and while it is open every printable character is
     * taken, though one that would not keep the text a number is not added.
     */
    bool type(long character);

    /** @brief Removes the last character. @return Whether the entry is open (the key was for it). */
    bool erase();

    /** @brief Closes the entry and forgets what was typed. */
    void cancel();

    /**
     * @brief Closes the entry.
     * @param low One end of the range. @param high The other end.
     * @return The number typed, limited to the range; nothing if the entry was closed or did not hold a number.
     */
    std::optional<double> commit(double low, double high);

private:
    bool focused_ = false; /**< Whether the slider takes keys. */
    bool active_ = false;  /**< Whether a number is being typed. */
    std::string text_;    /**< What has been typed. */
};

} // namespace jamoma
