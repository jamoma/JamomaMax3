// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file running_stats.cpp
 * @brief Implementation of the running statistics.
 */

#include "jamoma/running_stats.hpp"

#include <algorithm>
#include <cmath>

namespace jamoma {

RunningStats::RunningStats(std::size_t max_window, std::size_t window) : values_(max_window == 0 ? 500 : max_window, 0.0), window_(values_.size())
{
    if (window > 0 && window < values_.size()) {
        window_ = window;
    }
}

void RunningStats::add(double value) noexcept
{
    if (!std::isfinite(value)) {
        return;
    }
    if (!windowed_) {
        ++count_;
        sum_ += value;
        squares_ += value * value;
        minimum_ = count_ == 1 ? value : std::min(minimum_, value);
        maximum_ = count_ == 1 ? value : std::max(maximum_, value);
        return;
    }
    const bool full = count_ == window_;
    const double old = full ? values_[index_] : 0.0;
    values_[index_] = value;
    index_ = (index_ + 1) % window_;
    if (!full) {
        ++count_;
    }
    sum_ += value - old;
    squares_ += value * value - old * old;
    if (count_ == 1) {
        minimum_ = maximum_ = value;
        return;
    }
    minimum_ = std::min(minimum_, value);
    maximum_ = std::max(maximum_, value);
    if (full && (old == minimum_ || old == maximum_)) { // an extreme left the window: look again
        const auto [lo, hi] = std::minmax_element(values_.begin(), values_.begin() + static_cast<std::ptrdiff_t>(count_));
        minimum_ = *lo;
        maximum_ = *hi;
    }
}

void RunningStats::clear() noexcept
{
    std::fill(values_.begin(), values_.end(), 0.0);
    index_ = count_ = 0;
    sum_ = squares_ = minimum_ = maximum_ = 0.0;
}

void RunningStats::set_window(long window) noexcept
{
    window_ = window >= 1 && static_cast<std::size_t>(window) <= values_.size() ? static_cast<std::size_t>(window) : values_.size();
    clear();
}

void RunningStats::set_windowed(bool on) noexcept
{
    windowed_ = on;
    clear();
}

double RunningStats::mean() const noexcept
{
    return count_ == 0 ? 0.0 : sum_ / static_cast<double>(count_);
}

double RunningStats::deviation() const noexcept
{
    if (count_ < 2) {
        return 0.0;
    }
    return std::sqrt(std::max(0.0, (squares_ - sum_ * mean()) / static_cast<double>(count_ - 1)));
}

} // namespace jamoma
