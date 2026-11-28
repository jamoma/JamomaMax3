// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file overdrive.cpp
 * @brief Implementation of the overdrive.
 */

#include "jamoma/audio/overdrive.hpp"

#include <algorithm>
#include <cmath>

namespace jamoma::audio {

Overdrive::Overdrive(std::size_t channels) : channels_(std::max<std::size_t>(channels, 1)), dc_(channels_) {}

void Overdrive::set_drive(double drive) noexcept
{
    if (!std::isnan(drive)) {
        drive_.store(std::clamp(drive, 1.0, 10.0));
    }
}

void Overdrive::set_preamp_db(double db) noexcept
{
    const double factor = std::pow(10.0, db * 0.05);
    if (std::isfinite(db) && std::isfinite(factor)) {
        preamp_.store(factor);
    }
}

void Overdrive::process(const double* const* in, double* const* out, std::size_t frames) noexcept
{
    if (clear_.exchange(false)) {
        dc_.clear();
    }
    const double drive = drive_.load();
    const double preamp = preamp_.load();
    const int mode = mode_.load();
    const bool block = block_.load();
    // The constants of the sine curve.
    const double f = (drive - 0.999) * 0.111;
    const double z = std::acos(-1.0) * f;
    const double s = 1.0 / std::sin(z);
    const double knee = std::clamp(1.0 / f, 0.0, 1.0);
    const double scale = f - std::floor(f) > 0.5 ? std::sin(z) : 1.0;
    for (std::size_t c = 0; c < channels_; ++c) {
        for (std::size_t i = 0; i < frames; ++i) {
            double x = in[c][i];
            if (!std::isfinite(x)) {
                x = 0.0;
            }
            if (block) {
                x = dc_.tick(c, x);
            }
            x *= preamp;
            double y;
            if (mode == 0) {
                const double magnitude = std::fabs(x);
                y = std::copysign(magnitude > 1.0 ? 1.0 : 1.0 - std::pow(1.0 - magnitude, drive), x);
            } else {
                y = (x > knee ? 1.0 : x < -knee ? -1.0 : std::sin(z * x) * s) * scale;
            }
            out[c][i] = y;
        }
    }
}

} // namespace jamoma::audio
