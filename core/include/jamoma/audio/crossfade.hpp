// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file crossfade.hpp
 * @brief The crossfade of two signals (j.xfade~), with the laws and the lookup tables of the old Jamoma crossfade.
 */

#pragma once

#include "jamoma/export.hpp"

#include <atomic>
#include <cstddef>

namespace jamoma::audio {

/** The crossfade laws. */
enum class FadeShape { EqualPower, SquareRoot, Linear };
/** Lookup: the 512 points of the old tables; calculate: exact. The mode makes no difference to the linear law. */
enum class FadeMode { Lookup, Calculate };

/**
 * Mixes two signals (one array per channel) with one position for the whole block: 0 is all the first signal, 1 all the second. Equal power is
 * `b sin(p pi/2) + a cos(p pi/2)` (as a lookup, `b T[511 - i] + a T[i]` with `i = int(p 511)` and `T[i] = cos(i/511 pi/2)`), square root
 * `b sqrt(p) + a sqrt(1 - p)` (the table `T[i] = sqrt(1 - i/511)`), linear `b p + a (1 - p)`. There is no mute, bypass or smoothing of the position.
 * The setters belong to the main thread and process() to the audio thread; neither locks or allocates.
 */
class JAMOMA_API Crossfade {
public:
    /** @param channels The channels of each signal, 1 to 32 (clipped). */
    explicit Crossfade(std::size_t channels);

    /** @param requested Any number, as an argument of the object gives it. @return The channels it stands for: 1 to 32; not a finite number gives 1. */
    static std::size_t channel_count(double requested) noexcept;

    /** @return The channels. */
    std::size_t channels() const noexcept { return channels_; }

    /** @param position 0 to 1 (clipped); not a number is ignored. */
    void set_position(double position) noexcept;
    /** @return The position. */
    double position() const noexcept { return position_.load(std::memory_order_relaxed); }
    /** @param shape The law. */
    void set_shape(FadeShape shape) noexcept { shape_.store(shape, std::memory_order_relaxed); }
    /** @return The law. */
    FadeShape shape() const noexcept { return shape_.load(std::memory_order_relaxed); }
    /** @param mode Lookup or calculate. */
    void set_mode(FadeMode mode) noexcept { mode_.store(mode, std::memory_order_relaxed); }
    /** @return The mode. */
    FadeMode mode() const noexcept { return mode_.load(std::memory_order_relaxed); }

    /**
     * Crossfades a block.
     * @param a The first signal, one array of `frames` samples for each channel. @param b The second. @param out The result; a channel may be the same array as the one of
     * `a` or `b`. @param frames The samples in each array.
     */
    void process(const double* const* a, const double* const* b, double* const* out, std::size_t frames) noexcept;

private:
    std::size_t channels_;                                       /**< The channels. */
    std::atomic<double> position_{0.5};                          /**< The position (the old default). */
    std::atomic<FadeShape> shape_{FadeShape::EqualPower};        /**< The law. */
    std::atomic<FadeMode> mode_{FadeMode::Lookup};               /**< The mode. */
};

} // namespace jamoma::audio
