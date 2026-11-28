// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file switches.cpp
 * @brief Implementation of the switches.
 */

#include "jamoma/audio/switches.hpp"

#include <algorithm>

namespace jamoma::audio {

void Switches::prepare(std::size_t frames, double sample_rate)
{
    mutes_.assign(frames, 1.0);
    bypasses_.assign(frames, 0.0);
    mute_.prepare(sample_rate);
    bypass_.prepare(sample_rate);
}

void Switches::apply(const double* const* dry, std::size_t dry_channels, double* const* wet, std::size_t channels, std::size_t frames) noexcept
{
    if (frames > mutes_.size()) {
        for (std::size_t c = 0; c < channels; ++c) {
            std::fill_n(wet[c], frames, 0.0);
        }
        return;
    }
    mute_.fill(mutes_.data(), frames);
    bypass_.fill(bypasses_.data(), frames);
    for (std::size_t c = 0; c < channels; ++c) {
        for (std::size_t i = 0; i < frames; ++i) {
            const double b = bypasses_[i];
            const double through = c < dry_channels ? dry[c][i] : 0.0;
            const double processed = mutes_[i] == 0.0 ? 0.0 : wet[c][i] * mutes_[i];
            wet[c][i] = b == 0.0 ? processed : (1.0 - b) * processed + b * through;
        }
    }
}

} // namespace jamoma::audio
