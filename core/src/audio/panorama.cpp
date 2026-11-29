// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file panorama.cpp
 * @brief Implementation of the panning gains.
 */

#include "jamoma/audio/panorama.hpp"

#include <algorithm>
#include <cmath>

namespace jamoma::audio {

PanGains pan_gains(double position, PanShape shape, PanMode mode) noexcept
{
    if (std::isnan(position)) {
        position = 0.0;
    }
    double s = 0.5 * (std::clamp(position, -1.0, 1.0) + 1.0);
    if (shape == PanShape::Linear) {
        return {1.0 - s, s};
    }
    if (mode == PanMode::Lookup) {
        s = std::floor(s * 510.0) / 510.0; // the old tables: 511 entries, exactly these formulas
    }
    if (shape == PanShape::SquareRoot) {
        return {std::sqrt(1.0 - s), std::sqrt(s)};
    }
    const double quarter = std::acos(0.0);
    return {s >= 1.0 ? 0.0 : std::cos(s * quarter), s <= 0.0 ? 0.0 : std::cos((1.0 - s) * quarter)};
}

} // namespace jamoma::audio
