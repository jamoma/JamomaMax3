// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file limiter.hpp
 * @brief The look-ahead limiter of j.limiter~.
 *
 * Built as the old Jamoma limiter documented itself (the curves and recovery of its code), with two decided differences: the signal is delayed by the
 * look-ahead, so the gain eases down before a peak comes out, and sound below the threshold passes unchanged (the old code also capped the gain at
 * the threshold, and did not delay).
 */

#pragma once

#include "jamoma/audio/dc_blocker.hpp"
#include "jamoma/export.hpp"

#include <array>
#include <atomic>
#include <cstddef>
#include <vector>

namespace jamoma::audio {

/** The longest look-ahead, in samples. */
inline constexpr std::size_t kMaxLookahead = 511;

/**
 * A limiter for any number of channels with one gain for all. Per sample: DC blocker, preamplifier, a delay of `lookahead` samples (times the
 * postamplifier); the output never exceeds the threshold raised by the postamplifier (after a change of the threshold: from `lookahead` samples
 * on). Setters: any thread; prepare(): setup; process(): audio. Settings that are not numbers are ignored.
 */
class JAMOMA_API Limiter {
public:
    /** @param channels How many channels, at least 1. */
    explicit Limiter(std::size_t channels);

    /** @param db The level not to exceed (default 0 dB). */
    void set_threshold_db(double db) noexcept;
    /** @param db Gain before limiting (default 0 dB). */
    void set_preamp_db(double db) noexcept;
    /** @param db Gain after limiting (default 0 dB). */
    void set_postamp_db(double db) noexcept;
    /** @param samples The look-ahead and delay, 1 to kMaxLookahead (clipped; default 100). */
    void set_lookahead(std::size_t samples) noexcept;
    /** @param ms The recovery time (default 1000; 0 or less: at once). */
    void set_release_ms(double ms) noexcept;
    /** @param on Recovery and attack on straight lines; off (default): exponential. */
    void set_linear(bool on) noexcept { linear_.store(on); }
    /** @param on The DC blocker in front (default on). */
    void set_dc_blocker(bool on) noexcept { block_.store(on); }

    /** When the chain is made: forgets the past. @param sample_rate Samples per second. */
    void prepare(double sample_rate);
    /** Forgets the past (at the next block). */
    void clear() noexcept { clear_.store(true); }
    /** @return The delay in samples. */
    std::size_t latency() const noexcept { return lookahead_.load(); }

    /** Audio thread. @param in One array per channel. @param out The same; may be `in`. @param frames The block length. */
    void process(const double* const* in, double* const* out, std::size_t frames) noexcept;

private:
    static constexpr std::size_t kRing = kMaxLookahead + 1; /**< The places of the delay line. */

    /** Empties the delay line and sets the gains to 1. */
    void reset() noexcept;

    const std::size_t channels_;               /**< The channel count. */
    DcBlocker dc_;                             /**< The DC blocker. */
    std::vector<double> delayed_;              /**< The delay lines, channel after channel. */
    std::array<double, kRing> gain_{};         /**< The gain of each waiting sample. */
    std::size_t index_ = 0;                    /**< Where the next sample goes. */
    double last_ = 1.0;                        /**< The gain of the last sample. */
    double sample_rate_ = 48000.0;             /**< Samples per second. */
    std::atomic<double> threshold_{1.0};       /**< Linear. */
    std::atomic<double> preamp_{1.0};          /**< Linear. */
    std::atomic<double> postamp_{1.0};         /**< Linear. */
    std::atomic<std::size_t> lookahead_{100};  /**< Samples. */
    std::atomic<double> release_{1000.0};      /**< Milliseconds. */
    std::atomic<bool> linear_{false};          /**< The mode. */
    std::atomic<bool> block_{true};            /**< Whether the DC blocker runs. */
    std::atomic<bool> clear_{false};           /**< A clear is asked for. */
};

} // namespace jamoma::audio
