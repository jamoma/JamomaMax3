// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file dc_blocker.cpp
 * @brief Implementation of the DC blocker.
 */

#include "jamoma/audio/dc_blocker.hpp"

#include <algorithm>
#include <cmath>

namespace jamoma::audio {

DcBlocker::DcBlocker(std::size_t channels) : in_(std::max<std::size_t>(channels, 1), 0.0), out_(in_.size(), 0.0) {}

void DcBlocker::clear() noexcept
{
    std::fill(in_.begin(), in_.end(), 0.0);
    std::fill(out_.begin(), out_.end(), 0.0);
}

double DcBlocker::tick(std::size_t channel, double x) noexcept
{
    if (!std::isfinite(x)) {
        x = 0.0;
    }
    double y = x - in_[channel] + out_[channel] * 0.9997;
    if (std::fabs(y) < 1e-15 || !std::isfinite(y)) {
        y = 0.0;
    }
    in_[channel] = x;
    out_[channel] = y;
    return y;
}

} // namespace jamoma::audio
