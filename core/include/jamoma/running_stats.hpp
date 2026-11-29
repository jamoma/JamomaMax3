// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file running_stats.hpp
 * @brief Count, extremes, mean and deviation of a stream of numbers (j.stats).
 */

#pragma once

#include "jamoma/export.hpp"

#include <cstddef>
#include <vector>

namespace jamoma {

/** Statistics over the last `window` numbers, or over all of them. Not thread safe. */
class JAMOMA_API RunningStats {
public:
    /** @param max_window The largest window (0: 500). @param window The window (0 or above the largest: the largest). */
    RunningStats(std::size_t max_window, std::size_t window);

    /** @param value The next number; not finite: ignored. */
    void add(double value) noexcept;
    /** Forgets every number. */
    void clear() noexcept;
    /** Sets the window and forgets. @param window Numbers; below 1 or above the largest: the largest. */
    void set_window(long window) noexcept;
    /** Sets the mode and forgets. @param on Over the window (true, the start) or over everything. */
    void set_windowed(bool on) noexcept;

    /** @return The window. */
    std::size_t window() const noexcept { return window_; }
    /** @return Whether the statistics are over the window. */
    bool windowed() const noexcept { return windowed_; }
    /** @return How many numbers are counted. */
    std::size_t count() const noexcept { return count_; }
    /** @return The smallest, 0 without numbers. */
    double minimum() const noexcept { return minimum_; }
    /** @return The largest, 0 without numbers. */
    double maximum() const noexcept { return maximum_; }
    /** @return The mean, 0 without numbers. */
    double mean() const noexcept;
    /** @return The standard deviation (divided by count - 1), 0 for fewer than two numbers. */
    double deviation() const noexcept;

private:
    std::vector<double> values_;    /**< The window. */
    std::size_t window_;            /**< Its size in use. */
    std::size_t index_ = 0;         /**< Where the next number goes. */
    std::size_t count_ = 0;         /**< Numbers counted. */
    bool windowed_ = true;          /**< The mode. */
    double sum_ = 0.0;              /**< Their sum. */
    double squares_ = 0.0;          /**< The sum of their squares. */
    double minimum_ = 0.0;          /**< The smallest. */
    double maximum_ = 0.0;          /**< The largest. */
};

} // namespace jamoma
