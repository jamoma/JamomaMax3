// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file ramped.hpp
 * @brief A value that glides to each new target, so that switching and gain changes make no clicks.
 */

#pragma once

#include "jamoma/export.hpp"

#include <atomic>
#include <cstddef>
#include <cstdint>
#include <mutex>

namespace jamoma::audio {

/** The time in which a switch (mute, bypass) or a new gain or mix is reached, in milliseconds. No change is faster. */
inline constexpr double kSwitchMs = 10.0;

/**
 * A value that moves linearly to each new target. set() may be called from any thread; prepare() belongs to the thread that sets up the audio
 * chain; fill() to the audio thread, which neither locks nor allocates.
 */
class JAMOMA_API Ramped {
public:
    /** @param value The start value. */
    explicit Ramped(double value = 0.0);

    /**
     * Sets a new target, reached from the value at which the audio is when it picks the target up.
     * @param target The value; ignored if it is not finite. @param ms The time to reach it; less than kSwitchMs (or not a number) counts as kSwitchMs.
     */
    void set(double target, double ms = kSwitchMs) noexcept;

    /** @return The latest target. */
    double target() const noexcept;

    /** Called when the signal chain is made: the value is at its target at once. @param sample_rate Samples per second. */
    void prepare(double sample_rate) noexcept;

    /** Audio thread: a new target that the audio thread finds itself, reached as with set(); nothing happens if it is the target already. @param target The value. */
    void follow(double target) noexcept;

    /** Audio thread: at the target given to follow() at once. */
    void arrive() noexcept;

    /** Audio thread: the values of the next samples. @param out Where to write. @param frames How many. */
    void fill(double* out, std::size_t frames) noexcept;

private:
    mutable std::mutex writers_;              /**< Only one set() at a time. */
    std::atomic<std::uint32_t> sequence_{0};  /**< Odd while a set() writes; changes with every new target. */
    std::atomic<double> target_;              /**< The target. */
    std::atomic<double> ms_{kSwitchMs};       /**< Its time. */
    double value_;                            /**< Audio thread: the value reached. */
    double goal_;                             /**< Audio thread: the target being moved to. */
    double step_ = 0.0;                       /**< Audio thread: the change per sample. */
    std::size_t remaining_ = 0;               /**< Audio thread: samples left to move. */
    std::uint32_t seen_ = 0;                  /**< Audio thread: the sequence number of that target. */
    double sample_rate_ = 48000.0;            /**< Samples per second. */
};

} // namespace jamoma::audio
