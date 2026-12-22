// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file slider_test.cpp
 * @brief Unit tests for the arithmetic of j.textslider (docs/inventory/j.textslider.md).
 */

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <cmath>
#include <limits>

#include "jamoma/slider.hpp"

using Catch::Approx;

/** Normalised places the value in the range. */
TEST_CASE("slider_normalised_places_the_value_in_the_range", "[slider]")
{
    CHECK(jamoma::slider_normalised(0.0, 0.0, 1.0) == Approx(0.0));
    CHECK(jamoma::slider_normalised(5.0, 0.0, 10.0) == Approx(0.5));
    CHECK(jamoma::slider_normalised(-3.0, 0.0, 10.0) == Approx(0.0));
    CHECK(jamoma::slider_normalised(30.0, 0.0, 10.0) == Approx(1.0));
    CHECK(jamoma::slider_normalised(2.5, 10.0, 0.0) == Approx(0.25)); // reversed ends are sorted, as the range attribute does
    CHECK(jamoma::slider_normalised(7.0, 3.0, 3.0) == Approx(0.5));
}

/** Click picks the value under the pointer. */
TEST_CASE("slider_click_picks_the_value_under_the_pointer", "[slider]")
{
    CHECK(jamoma::slider_value_at(1.0, 102.0, 0.0, 100.0) == Approx(0.0)); // one pixel of border
    CHECK(jamoma::slider_value_at(51.0, 102.0, 0.0, 100.0) == Approx(50.0));
    CHECK(jamoma::slider_value_at(-20.0, 102.0, 0.0, 100.0) == Approx(0.0));
    CHECK(jamoma::slider_value_at(500.0, 102.0, 0.0, 100.0) == Approx(99.0)); // the old limit: width - 3 pixels of (width - 2)
    CHECK(jamoma::slider_value_at(5.0, 102.0, 4.0, 4.0) == Approx(4.0));
}

/** Drag moves proportionally and is limited. */
TEST_CASE("slider_drag_moves_proportionally_and_is_limited", "[slider]")
{
    CHECK(jamoma::slider_drag(0.0, 50.0, 102.0, 0.0, 100.0, 1.0) == Approx(50.0)); // 50 pixels of 100: half the range
    CHECK(jamoma::slider_drag(50.0, -25.0, 102.0, 0.0, 100.0, 1.0) == Approx(25.0));
    CHECK(jamoma::slider_drag(50.0, 25.0, 102.0, 0.0, 100.0, 50.0) == Approx(50.5)); // fine: fifty times more pixels
    CHECK(jamoma::slider_drag(50.0, 1000.0, 102.0, 0.0, 100.0, 1.0) == Approx(100.0));
    CHECK(jamoma::slider_drag(50.0, -1000.0, 102.0, 0.0, 100.0, 1.0) == Approx(0.0));
}

/** Extremes never give anything that is not finite. */
TEST_CASE("slider_extremes_never_give_anything_that_is_not_finite", "[slider]")
{
    const double nan = std::numeric_limits<double>::quiet_NaN();
    const double inf = std::numeric_limits<double>::infinity();
    for (double a : {nan, inf, -inf, 0.0, 1.0}) {
        for (double w : {nan, 0.0, 1.0, 2.0, 100.0}) {
            CHECK(std::isfinite(jamoma::slider_normalised(a, 0.0, 1.0)));
            CHECK(std::isfinite(jamoma::slider_value_at(a, w, 0.0, 1.0)));
            CHECK(std::isfinite(jamoma::slider_drag(a, a, w, 0.0, 1.0, 1.0)));
        }
    }
    CHECK(std::isfinite(jamoma::slider_normalised(1.0, nan, inf)));
    CHECK(std::isfinite(jamoma::slider_drag(3.0, 5.0, 100.0, 3.0, 3.0, 1.0)));
    CHECK(jamoma::slider_drag(3.0, 5.0, 100.0, 3.0, 3.0, 1.0) == Approx(3.0));
    CHECK(std::isfinite(jamoma::slider_drag(0.0, 5.0, 100.0, 0.0, 1.0, 0.0)));
}

/** Value text has three decimals and the unit. */
TEST_CASE("slider_value_text_has_three_decimals_and_the_unit", "[slider]")
{
    CHECK(jamoma::slider_value_text(0.5, "") == "0.500");
    CHECK(jamoma::slider_value_text(-12.3456, "dB") == "-12.346 dB");
    CHECK(jamoma::slider_value_text(std::numeric_limits<double>::quiet_NaN(), "ms") == "nan ms");
}

/** Text and value are both shown, left and right with the padding, when there is room. */
TEST_CASE("slider_shows_text_and_value_when_there_is_room", "[slider]")
{
    const jamoma::SliderLayout l = jamoma::slider_layout(160.0, 40.0, 30.0, true, false);
    CHECK(l.text);
    CHECK(l.value);
    CHECK(l.text_left == Approx(10.0));
    CHECK(l.text_width == Approx(140.0 - 30.0 - 8.0)); // up to the gap before the value
    CHECK(l.value_left == Approx(120.0));              // ends 10 from the right
    CHECK(l.value_width == Approx(30.0));
    CHECK(jamoma::slider_layout(98.0, 40.0, 30.0, true, false).value); // 10 + 40 + 8 + 30 + 10: just fits
    CHECK(jamoma::slider_layout(160.0, 40.0, 30.0, true, true).text);  // the mouse changes nothing here
}

/** Without room for both the text stays; while the mouse is over the slider the value takes its place. */
TEST_CASE("slider_without_room_shows_the_text_or_under_the_mouse_the_value", "[slider]")
{
    const jamoma::SliderLayout idle = jamoma::slider_layout(97.0, 40.0, 30.0, true, false);
    CHECK(idle.text);
    CHECK_FALSE(idle.value);
    CHECK(idle.text_left == Approx(10.0));
    CHECK(idle.text_width == Approx(77.0));
    const jamoma::SliderLayout over = jamoma::slider_layout(97.0, 40.0, 30.0, true, true);
    CHECK_FALSE(over.text);
    CHECK(over.value);
    CHECK(over.value_left == Approx(10.0)); // in the place of the text
    CHECK(over.value_width == Approx(77.0));
}

/** The value can be switched off; an empty text leaves the room to the value; a tiny slider gives no negative widths. */
TEST_CASE("slider_layout_without_value_or_text_or_room", "[slider]")
{
    const jamoma::SliderLayout hidden = jamoma::slider_layout(160.0, 40.0, 30.0, false, true);
    CHECK(hidden.text);
    CHECK_FALSE(hidden.value);
    const jamoma::SliderLayout only_value = jamoma::slider_layout(50.0, 0.0, 30.0, true, false);
    CHECK(only_value.value); // no text, so no gap either
    CHECK(only_value.value_left == Approx(10.0));
    const jamoma::SliderLayout tiny = jamoma::slider_layout(5.0, 40.0, 30.0, true, true);
    CHECK(tiny.text_width == 0.0);
    CHECK(tiny.value_width == 0.0);
}

/** The bar fills from the left to the value, with its line, and nothing is drawn at the low end. */
TEST_CASE("slider_bar_fills_from_the_left", "[slider]")
{
    const jamoma::SliderBar half = jamoma::slider_bar(5.0, 0.0, 10.0, false);
    CHECK(half.shown);
    CHECK(half.begin == Approx(0.0));
    CHECK(half.end == Approx(0.5));
    CHECK(half.line == Approx(0.5));
    CHECK_FALSE(jamoma::slider_bar(0.0, 0.0, 10.0, false).shown);
}

/** With fill from zero the bar runs between zero and the value, to either side, and the line marks the value. */
TEST_CASE("slider_bar_fills_from_zero", "[slider]")
{
    const jamoma::SliderBar below = jamoma::slider_bar(-25.0, -100.0, 100.0, true);
    CHECK(below.shown);
    CHECK(below.begin == Approx(0.375));
    CHECK(below.end == Approx(0.5));
    CHECK(below.line == Approx(0.375));
    const jamoma::SliderBar above = jamoma::slider_bar(25.0, -100.0, 100.0, true);
    CHECK(above.begin == Approx(0.5));
    CHECK(above.end == Approx(0.625));
    CHECK(above.line == Approx(0.625));
    const jamoma::SliderBar at_zero = jamoma::slider_bar(0.0, -100.0, 100.0, true);
    CHECK(at_zero.shown); // the line is still there to show where the value is
    CHECK(at_zero.begin == Approx(at_zero.end));
    CHECK(at_zero.line == Approx(0.5));
}

/** A range without zero fills from the end nearest to it, and odd numbers give nothing that is not finite. */
TEST_CASE("slider_bar_from_zero_outside_the_range", "[slider]")
{
    CHECK(jamoma::slider_bar(15.0, 10.0, 20.0, true).begin == Approx(0.0));
    CHECK(jamoma::slider_bar(-15.0, -20.0, -10.0, true).begin == Approx(0.5));
    CHECK(jamoma::slider_bar(-15.0, -20.0, -10.0, true).end == Approx(1.0));
    const jamoma::SliderBar odd = jamoma::slider_bar(std::numeric_limits<double>::quiet_NaN(), -1.0, 1.0, true);
    CHECK(std::isfinite(odd.begin));
    CHECK(std::isfinite(odd.end));
    CHECK(std::isfinite(odd.line));
}
