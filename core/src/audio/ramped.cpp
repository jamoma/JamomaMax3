// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file ramped.cpp
 * @brief Implementation of Ramped.
 */

#include "jamoma/audio/ramped.hpp"

#include <algorithm>
#include <cmath>

namespace jamoma::audio {

Ramped::Ramped(double value) : target_(value), value_(value), goal_(value) {}

void Ramped::set(double target, double ms) noexcept
{
    if (!std::isfinite(target)) {
        return;
    }
    std::lock_guard<std::mutex> lock(writers_);
    sequence_.fetch_add(1);
    target_.store(target);
    ms_.store(std::isfinite(ms) ? std::max(ms, kSwitchMs) : kSwitchMs);
    sequence_.fetch_add(1);
}

double Ramped::target() const noexcept
{
    return target_.load();
}

void Ramped::prepare(double sample_rate) noexcept
{
    if (sample_rate > 0.0) {
        sample_rate_ = sample_rate;
    }
    seen_ = sequence_.load();
    value_ = goal_ = target_.load();
    remaining_ = 0;
}

void Ramped::follow(double target) noexcept
{
    if (std::isfinite(target) && target != goal_) {
        goal_ = target;
        remaining_ = static_cast<std::size_t>(std::max(1.0, std::round(kSwitchMs * sample_rate_ / 1000.0)));
        step_ = (goal_ - value_) / static_cast<double>(remaining_);
    }
}

void Ramped::arrive() noexcept
{
    value_ = goal_;
    remaining_ = 0;
}

void Ramped::fill(double* out, std::size_t frames) noexcept
{
    const std::uint32_t before = sequence_.load();
    if (before != seen_ && before % 2 == 0) {
        const double target = target_.load();
        const double ms = ms_.load();
        if (sequence_.load() == before) { // else a set() came in between: the next block takes it
            seen_ = before;
            goal_ = target;
            remaining_ = static_cast<std::size_t>(std::max(1.0, std::round(ms * sample_rate_ / 1000.0)));
            step_ = (goal_ - value_) / static_cast<double>(remaining_);
        }
    }
    for (std::size_t i = 0; i < frames; ++i) {
        if (remaining_ > 0) {
            value_ = --remaining_ == 0 ? goal_ : value_ + step_;
        }
        out[i] = value_;
    }
}

} // namespace jamoma::audio
