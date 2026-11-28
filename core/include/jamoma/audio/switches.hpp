// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file switches.hpp
 * @brief The `mute` and `bypass` of the processing objects, faded over 10 ms.
 */

#pragma once

#include "jamoma/audio/ramped.hpp"
#include "jamoma/export.hpp"

#include <cstddef>
#include <vector>

namespace jamoma::audio {

/** Mutes or bypasses a processed signal without a click. Bypass wins over mute. Setters: any thread; prepare(): setup; apply(): audio. */
class JAMOMA_API Switches {
public:
    /** @param on Silence while on. */
    void set_mute(bool on) noexcept { mute_.set(on ? 0.0 : 1.0); }
    /** @param on The input passes while on. */
    void set_bypass(bool on) noexcept { bypass_.set(on ? 1.0 : 0.0); }

    /** When the chain is made. @param frames The block size. @param sample_rate Samples per second. */
    void prepare(std::size_t frames, double sample_rate);

    /**
     * Audio thread. @param dry The input, `dry_channels` arrays; an output channel without one is silent when bypassed. @param dry_channels Their count.
     * @param wet The processed signal, `channels` arrays, changed in place; must not be the arrays of `dry`. @param channels Their count. @param frames The block length.
     */
    void apply(const double* const* dry, std::size_t dry_channels, double* const* wet, std::size_t channels, std::size_t frames) noexcept;

private:
    Ramped mute_{1.0};               /**< 1 open, 0 muted. */
    Ramped bypass_{0.0};             /**< 1 bypassed. */
    std::vector<double> mutes_;      /**< Over the block. */
    std::vector<double> bypasses_;   /**< Over the block. */
};

} // namespace jamoma::audio
