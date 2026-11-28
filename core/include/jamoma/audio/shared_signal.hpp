// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file shared_signal.hpp
 * @brief Audio that objects read by address: every source writes into a ring of its own, which others read without a patch cord.
 *
 * Positions count samples since the source's, or the reader's, signal chain was made. A reader is one block late whatever the processing order
 * (read through SignalReader), or takes the newest block (SharedSignal::latest), which is the same block when a cord path makes the source run first.
 */

#pragma once

#include "jamoma/export.hpp"

#include <atomic>
#include <cstddef>
#include <cstdint>
#include <vector>

namespace jamoma::audio {

/** The samples a ring holds for each channel. Blocks of up to half of it can be shared. */
inline constexpr std::size_t kRingFrames = 16384;

/** The ring of one source. One thread writes (the source's audio thread); readers hold it through a shared pointer, so it never goes while read. */
class JAMOMA_API SharedSignal {
public:
    /** @param channels How many channels, at least 1. */
    explicit SharedSignal(std::size_t channels);

    /** @return The number of channels. */
    std::size_t channels() const noexcept { return channels_; }

    /** When the source's chain is made: starts again at position 0. @param frames The block size. @param sample_rate Samples per second. */
    void restart(std::size_t frames, double sample_rate) noexcept;

    /** Audio thread. @param in One array of `frames` samples for each channel. @param frames The block length. */
    void write(const double* const* in, std::size_t frames) noexcept;

    /**
     * The newest block written. @param out One array per channel; channels the source lacks are silent. @param channels How many arrays.
     * @param frames The reader's block size. @param sample_rate The reader's rate.
     * @param seen When given: the reader's memory of the position, updated here; a source that has not written since is silent, not repeated.
     * @return False, with silence, if the source's block size or rate differs. Silence and true while nothing has been written.
     */
    bool latest(double* const* out, std::size_t channels, std::size_t frames, double sample_rate, std::uint64_t* seen = nullptr) const noexcept;

    /** @return The block size of the source's chain, 0 before it is made. */
    std::size_t frames() const noexcept { return frames_.load(); }
    /** @return The sample rate of the source's chain. */
    double sample_rate() const noexcept { return sample_rate_.load(); }
    /** @return Samples written since the chain was made. */
    std::uint64_t written() const noexcept { return written_.load(std::memory_order_acquire); }
    /** @param channel A channel. @param position A position still in the ring. @return That sample. */
    double sample(std::size_t channel, std::uint64_t position) const noexcept { return ring_[channel * kRingFrames + position % kRingFrames]; }

private:
    const std::size_t channels_;                 /**< The channel count. */
    std::vector<double> ring_;                   /**< The channels one after the other. */
    std::atomic<std::size_t> frames_{0};         /**< The block size. */
    std::atomic<double> sample_rate_{0.0};       /**< The rate. */
    std::atomic<std::uint64_t> written_{0};      /**< The position. */
};

/**
 * What a reader remembers about one source, to stay one block behind it also after either chain has stood still (muted). The distance between
 * their positions is 0 or one block, depending on which runs first, and stays so while both run. It is learned at the first block.
 */
struct Follow {
    std::int64_t shift = 0;          /**< Added to the reader's position. */
    std::int64_t distance = -1;      /**< The distance learned at the first block in step (-1: none yet). */
    std::uint64_t written = ~0ull;   /**< The source's position at the previous block: unchanged means it does not run. */
};

/** A reader that is one block late. One for each reading object; its memory of each source is a Follow that the caller keeps. */
class JAMOMA_API SignalReader {
public:
    /** When the reader's chain is made; the caller starts its Follows anew too. @param sample_rate Samples per second. */
    void restart(double sample_rate) noexcept;

    /**
     * Audio thread: adds the source's block that is one block old. A source with another block size or rate, or that does not run, adds nothing.
     * @param source The source. @param follow The memory of it. @param out One array per channel. @param channels How many. @param frames The block length.
     */
    void add(const SharedSignal& source, Follow& follow, double* const* out, std::size_t channels, std::size_t frames) noexcept;

    /** Audio thread: once per block, after every add(). @param frames The block length. */
    void advance(std::size_t frames) noexcept { position_ += frames; }

    /** @return True once after each restart if a source had another block size or rate (to tell the user). */
    bool take_mismatch() noexcept;

private:
    std::uint64_t position_ = 0;             /**< Samples since the restart. */
    double sample_rate_ = 48000.0;           /**< The reader's rate. */
    bool reported_ = false;                  /**< A mismatch has been noted since the restart. */
    std::atomic<bool> mismatch_{false};      /**< Not yet taken. */
};

} // namespace jamoma::audio
