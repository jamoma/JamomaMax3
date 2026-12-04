// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file crossfade.cpp
 * @brief The crossfade of two signals (j.xfade~).
 */

#include "jamoma/audio/crossfade.hpp"

#include <algorithm>
#include <array>
#include <cmath>

namespace jamoma::audio {

namespace {

constexpr int kLast = 511;            /**< The last index of the tables (512 points). */
constexpr double kHalfPi = 1.57079632679489661923; /**< Pi over two. */

/** The two 512 point tables of the old library, made from their formulas: equal power `cos(i/511 pi/2)` and square root `sqrt(1 - i/511)`. */
struct Tables {
    std::array<double, kLast + 1> equal_power; /**< `T[i] = cos(i/511 pi/2)`, 1 down to 0. */
    std::array<double, kLast + 1> square_root; /**< `T[i] = sqrt(1 - i/511)`, 1 down to 0. */
    Tables()
    {
        for (int i = 0; i <= kLast; ++i) {
            equal_power[static_cast<std::size_t>(i)] = std::cos(static_cast<double>(i) / kLast * kHalfPi);
            square_root[static_cast<std::size_t>(i)] = std::sqrt(1.0 - static_cast<double>(i) / kLast);
        }
        equal_power[kLast] = 0.0; // exactly: the cosine of pi/2 is a rounding error
    }
};

/** @return The tables, made once (thread-safe). */
const Tables& tables() noexcept
{
    static const Tables t;
    return t;
}

} // namespace

std::size_t Crossfade::channel_count(double requested) noexcept
{
    if (!std::isfinite(requested)) {
        return 1;
    }
    return static_cast<std::size_t>(std::clamp(requested, 1.0, 32.0));
}

Crossfade::Crossfade(std::size_t channels) : channels_(std::clamp<std::size_t>(channels, 1, 32))
{
    (void)tables(); // made here, so that the audio thread never makes them
}

void Crossfade::set_position(double position) noexcept
{
    if (std::isnan(position)) {
        return;
    }
    position_.store(std::clamp(position, 0.0, 1.0), std::memory_order_relaxed);
}

void Crossfade::process(const double* const* a, const double* const* b, double* const* out, std::size_t frames) noexcept
{
    const double p = position_.load(std::memory_order_relaxed);
    const FadeShape shape = shape_.load(std::memory_order_relaxed);
    const bool lookup = mode_.load(std::memory_order_relaxed) == FadeMode::Lookup;
    double ga = 0.0; // the gain of the first signal
    double gb = 0.0; // and of the second
    switch (shape) {
    case FadeShape::Linear:
        ga = 1.0 - p;
        gb = p;
        break;
    case FadeShape::SquareRoot:
        if (lookup) {
            const int i = static_cast<int>(p * kLast);
            ga = tables().square_root[static_cast<std::size_t>(i)];
            gb = tables().square_root[static_cast<std::size_t>(kLast - i)];
        } else {
            ga = std::sqrt(1.0 - p);
            gb = std::sqrt(p);
        }
        break;
    case FadeShape::EqualPower:
        if (lookup) {
            const int i = static_cast<int>(p * kLast);
            ga = tables().equal_power[static_cast<std::size_t>(i)];
            gb = tables().equal_power[static_cast<std::size_t>(kLast - i)];
        } else {
            ga = std::cos(p * kHalfPi);
            gb = std::sin(p * kHalfPi);
        }
        break;
    }
    for (std::size_t c = 0; c < channels_; ++c) {
        const double* in_a = a[c];
        const double* in_b = b[c];
        double* result = out[c];
        for (std::size_t n = 0; n < frames; ++n) {
            result[n] = in_b[n] * gb + in_a[n] * ga;
        }
    }
}

} // namespace jamoma::audio
