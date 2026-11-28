// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_ramped_test.cpp
 * @brief Tests of Ramped, a value that glides to each new target.
 */

#include "jamoma/audio/ramped.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <limits>
#include <vector>

using jamoma::audio::Ramped;

namespace {

/** @param r The value. @param n Samples. @param block Block size. @return The next n samples, filled in blocks. */
std::vector<double> take(Ramped& r, std::size_t n, std::size_t block)
{
    std::vector<double> out(n);
    for (std::size_t at = 0; at < n; at += block) {
        r.fill(out.data() + at, std::min(block, n - at));
    }
    return out;
}

} // namespace

/** Audio ramped glides over ten milliseconds. */
TEST_CASE("audio_ramped_glides_over_ten_milliseconds", "[audio]")
{
    for (std::size_t block : {std::size_t{64}, std::size_t{3}, std::size_t{1}}) {
        Ramped r(0.0);
        r.prepare(1000.0);
        r.set(1.0);
        const auto out = take(r, 14, block);
        for (std::size_t i = 0; i < 14; ++i) {
            INFO("block " << block << " sample " << i);
            CHECK(out[i] == Catch::Approx(i < 10 ? 0.1 * static_cast<double>(i + 1) : 1.0));
        }
        CHECK(out[9] == 1.0);
    }
}

/** Audio ramped starts from the value reached. */
TEST_CASE("audio_ramped_starts_from_the_value_reached", "[audio]")
{
    Ramped r(0.0);
    r.prepare(1000.0);
    r.set(1.0);
    CHECK(take(r, 5, 5).back() == Catch::Approx(0.5));
    r.set(0.0);
    const auto out = take(r, 10, 4);
    CHECK(out[0] == Catch::Approx(0.45));
    CHECK(out[9] == 0.0);
}

/** Audio ramped times. */
TEST_CASE("audio_ramped_times", "[audio]")
{
    Ramped r(0.0);
    r.prepare(1000.0);
    r.set(1.0, 100.0);
    const auto slow = take(r, 100, 64);
    CHECK(slow[49] == Catch::Approx(0.5));
    CHECK(slow[98] < 1.0);
    CHECK(slow[99] == 1.0);
    r.set(0.0, 0.0); // a shorter time still takes ten milliseconds
    const auto fast = take(r, 10, 10);
    CHECK(fast[0] == Catch::Approx(0.9));
    CHECK(fast[9] == 0.0);
}

/** Audio ramped prepare jumps and nonsense is ignored. */
TEST_CASE("audio_ramped_prepare_jumps_and_nonsense_is_ignored", "[audio]")
{
    Ramped r(0.25);
    CHECK(r.target() == 0.25);
    r.set(0.75);
    r.prepare(48000.0);
    CHECK(take(r, 2, 2).front() == 0.75);
    r.set(std::numeric_limits<double>::quiet_NaN());
    r.set(std::numeric_limits<double>::infinity());
    r.set(0.5, std::numeric_limits<double>::quiet_NaN()); // a time that is not a number counts as the shortest
    CHECK(r.target() == 0.5);
    CHECK(take(r, 480, 64).back() == 0.5);
}
