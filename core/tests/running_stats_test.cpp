// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file running_stats_test.cpp
 * @brief Tests of the running statistics of j.stats.
 */

#include "jamoma/running_stats.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <limits>

using jamoma::RunningStats;
using Catch::Approx;

/** Running stats over a window. */
TEST_CASE("running_stats_over_a_window", "[stats]")
{
    RunningStats s(3, 3);
    CHECK(s.count() == 0);
    CHECK(s.minimum() == 0.0);
    CHECK(s.maximum() == 0.0);
    CHECK(s.mean() == 0.0);
    CHECK(s.deviation() == 0.0);
    s.add(1.0);
    CHECK(s.count() == 1);
    CHECK(s.deviation() == 0.0);
    CHECK(s.minimum() == 1.0);
    for (double v : {2.0, 3.0, 4.0}) {
        s.add(v);
    }
    CHECK(s.count() == 3);
    CHECK(s.minimum() == 2.0); // the smallest left the window
    CHECK(s.maximum() == 4.0);
    CHECK(s.mean() == Approx(3.0));
    CHECK(s.deviation() == Approx(1.0));
    s.add(0.0);
    s.add(0.0);
    s.add(0.0);
    CHECK(s.maximum() == 0.0); // and the largest
}

/** Running stats over everything. */
TEST_CASE("running_stats_over_everything", "[stats]")
{
    RunningStats s(3, 3);
    s.set_windowed(false);
    for (double v : {1.0, 2.0, 3.0, 4.0}) {
        s.add(v);
    }
    CHECK(s.count() == 4);
    CHECK(s.minimum() == 1.0);
    CHECK(s.maximum() == 4.0);
    CHECK(s.mean() == Approx(2.5));
    CHECK(s.deviation() == Approx(1.290994));
    s.set_windowed(true); // a change of mode starts again
    CHECK(s.count() == 0);
}

/** Running stats sizes. */
TEST_CASE("running_stats_sizes", "[stats]")
{
    RunningStats s(4, 100);
    for (int i = 1; i <= 10; ++i) {
        s.add(i);
    }
    CHECK(s.count() == 4);
    s.set_window(2);
    CHECK(s.count() == 0);
    s.add(1.0);
    s.add(2.0);
    s.add(3.0);
    CHECK(s.count() == 2);
    s.set_window(0); // the largest window
    s.add(5.0);
    CHECK(s.window() == 4);
    s.set_window(-3);
    CHECK(s.window() == 4);
    s.set_window(100);
    CHECK(s.window() == 4);
    RunningStats defaults(0, 0);
    CHECK(defaults.window() == 500);
}

/** Running stats ignores what is not a number. */
TEST_CASE("running_stats_ignores_what_is_not_a_number", "[stats]")
{
    RunningStats s(3, 3);
    s.add(1.0);
    s.add(std::numeric_limits<double>::quiet_NaN());
    s.add(std::numeric_limits<double>::infinity());
    CHECK(s.count() == 1);
    CHECK(s.mean() == 1.0);
}
