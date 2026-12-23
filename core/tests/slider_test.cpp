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

namespace {

/** @brief Types a text into an entry, one character at a time. @param entry The entry. @param text The characters. */
void type_into(jamoma::SliderEntry& entry, const char* text)
{
    for (const char* c = text; *c != '\0'; ++c)
        entry.type(*c);
}

} // namespace

/** Typing a number starts on a digit, a minus sign or a point, and on no other key. */
TEST_CASE("slider_entry_starts_on_a_digit_minus_or_point_only", "[slider]")
{
    for (const char first : {'0', '7', '-', '.'}) {
        jamoma::SliderEntry entry;
        entry.focus();
        CHECK(entry.type(first));
        CHECK(entry.active());
        CHECK(entry.text() == std::string(1, first));
    }
    for (const long other : {static_cast<long>('a'), static_cast<long>(','), static_cast<long>(' '), static_cast<long>('+'), 0L, 13L, 0x663L}) {
        jamoma::SliderEntry entry;
        entry.focus();
        CHECK_FALSE(entry.type(other));
        CHECK_FALSE(entry.active());
    }
}

/** While typing, a key that would not leave a well formed number is not taken. */
TEST_CASE("slider_entry_keeps_a_number_well_formed_while_typing", "[slider]")
{
    jamoma::SliderEntry entry;
    entry.focus();
    type_into(entry, "-1.");
    CHECK(entry.type('.')); // taken, but not added: the key must not act elsewhere
    CHECK(entry.type('-'));
    CHECK(entry.type('x'));
    CHECK(entry.type(','));
    type_into(entry, "5");
    CHECK(entry.text() == "-1.5");
}

/** Backspace takes back the last character typed. */
TEST_CASE("slider_entry_takes_back_the_last_character", "[slider]")
{
    jamoma::SliderEntry entry;
    entry.focus();
    CHECK_FALSE(entry.erase()); // nothing to erase: the key stays free
    type_into(entry, "12");
    CHECK(entry.erase());
    CHECK(entry.text() == "1");
    CHECK(entry.erase());
    CHECK(entry.active()); // an emptied field stays open
    CHECK(entry.text().empty());
    type_into(entry, "4");
    CHECK(entry.text() == "4");
}

/** Return gives the typed number, limited to the range, and ends the typing. */
TEST_CASE("slider_entry_gives_the_number_limited_to_the_range_and_closes", "[slider]")
{
    jamoma::SliderEntry entry;
    entry.focus();
    type_into(entry, "42.5");
    CHECK(entry.commit(0.0, 100.0) == std::optional<double>(42.5));
    CHECK_FALSE(entry.active());
    CHECK(entry.text().empty());
    type_into(entry, "999");
    CHECK(entry.commit(0.0, 100.0) == std::optional<double>(100.0));
    type_into(entry, "-7");
    CHECK(entry.commit(100.0, -5.0) == std::optional<double>(-5.0)); // reversed ends
    type_into(entry, std::string(400, '9').c_str());
    CHECK(entry.commit(0.0, 1.0) == std::optional<double>(1.0));
    type_into(entry, ".5");
    CHECK(entry.commit(0.0, 1.0) == std::optional<double>(0.5));
}

/** Ending the typing without a complete number gives no value. */
TEST_CASE("slider_entry_without_a_number_gives_nothing", "[slider]")
{
    for (const char* text : {"-", ".", "-."}) {
        jamoma::SliderEntry entry;
        entry.focus();
        type_into(entry, text);
        CHECK_FALSE(entry.commit(0.0, 1.0).has_value());
        CHECK_FALSE(entry.active());
    }
    jamoma::SliderEntry idle;
    CHECK_FALSE(idle.commit(0.0, 1.0).has_value());
}

/** Cancelling ends the typing and gives no value. */
TEST_CASE("slider_entry_cancel_closes_without_a_number", "[slider]")
{
    jamoma::SliderEntry entry;
    entry.focus();
    type_into(entry, "12");
    entry.cancel();
    CHECK_FALSE(entry.active());
    CHECK_FALSE(entry.commit(0.0, 100.0).has_value());
}

/** No key is taken by a slider that does not have the keyboard. */
TEST_CASE("slider_entry_takes_no_keys_without_the_keyboard", "[slider]")
{
    jamoma::SliderEntry entry;
    CHECK_FALSE(entry.focused());
    CHECK_FALSE(entry.type('4'));
    CHECK_FALSE(entry.escape());
    CHECK_FALSE(entry.active());
    entry.focus();
    CHECK(entry.focused());
    type_into(entry, "4");
    entry.release();
    CHECK_FALSE(entry.focused());
    CHECK_FALSE(entry.active()); // what was typed is forgotten
    CHECK_FALSE(entry.type('4'));
    CHECK_FALSE(entry.erase());
}

/** The first Escape cancels the typing, the second releases the slider. */
TEST_CASE("slider_entry_escape_cancels_the_typing_first_and_releases_second", "[slider]")
{
    jamoma::SliderEntry entry;
    entry.focus();
    type_into(entry, "12");
    CHECK(entry.escape());
    CHECK_FALSE(entry.active());
    CHECK(entry.focused());
    CHECK(entry.escape());
    CHECK_FALSE(entry.focused());
    CHECK_FALSE(entry.escape()); // the key is free again
}
