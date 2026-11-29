// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file overdrive.hpp
 * @brief Soft saturation (j.overdrive~), as the old Jamoma overdrive: a DC blocker, a preamplifier and one of two curves.
 */

#pragma once

#include "jamoma/audio/dc_blocker.hpp"
#include "jamoma/export.hpp"

#include <atomic>
#include <cstddef>

namespace jamoma::audio {

/** An overdrive for any number of channels. Setters: any thread; process(): audio. */
class JAMOMA_API Overdrive {
public:
    /** @param channels How many channels, at least 1. */
    explicit Overdrive(std::size_t channels);

    /** @param drive The strength, 1 to 10 (clipped; default 3; not a number is ignored). */
    void set_drive(double drive) noexcept;
    /** @return The drive in use. */
    double drive() const noexcept { return drive_.load(); }
    /** @param db Gain before the curve, in dB (default 0; not finite is ignored). */
    void set_preamp_db(double db) noexcept;
    /** @param mode 0: a power curve; anything else: the sine curve (default). */
    void set_mode(int mode) noexcept { mode_.store(mode != 0 ? 1 : 0); }
    /** @param on The DC blocker in front (default on). */
    void set_dc_blocker(bool on) noexcept { block_.store(on); }
    /** Forgets the past of the DC blocker (at the next block). */
    void clear() noexcept { clear_.store(true); }

    /** Audio thread. @param in One array per channel. @param out The same; may be `in`. @param frames The block length. */
    void process(const double* const* in, double* const* out, std::size_t frames) noexcept;

private:
    const std::size_t channels_;            /**< The channel count. */
    DcBlocker dc_;                          /**< The DC blocker. */
    std::atomic<double> drive_{3.0};        /**< The drive. */
    std::atomic<double> preamp_{1.0};       /**< The preamplifier, a linear factor. */
    std::atomic<int> mode_{1};              /**< The curve. */
    std::atomic<bool> block_{true};         /**< Whether the DC blocker runs. */
    std::atomic<bool> clear_{false};        /**< A clear is asked for. */
};

} // namespace jamoma::audio
