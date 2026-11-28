// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file shared_signal.cpp
 * @brief Implementation of the shared rings and the reader that is one block late.
 */

#include "jamoma/audio/shared_signal.hpp"

#include <algorithm>

namespace jamoma::audio {

SharedSignal::SharedSignal(std::size_t channels) : channels_(std::max<std::size_t>(channels, 1)), ring_(channels_ * kRingFrames, 0.0) {}

void SharedSignal::restart(std::size_t frames, double sample_rate) noexcept
{
    written_.store(0);
    std::fill(ring_.begin(), ring_.end(), 0.0);
    sample_rate_.store(sample_rate);
    frames_.store(frames <= kRingFrames / 2 ? frames : 0);
}

void SharedSignal::write(const double* const* in, std::size_t frames) noexcept
{
    if (frames > kRingFrames / 2) {
        return;
    }
    const std::uint64_t at = written_.load(std::memory_order_relaxed);
    for (std::size_t c = 0; c < channels_; ++c) {
        for (std::size_t i = 0; i < frames; ++i) {
            ring_[c * kRingFrames + (at + i) % kRingFrames] = in[c][i];
        }
    }
    written_.store(at + frames, std::memory_order_release);
}

bool SharedSignal::latest(double* const* out, std::size_t channels, std::size_t frames, double sample_rate, std::uint64_t* seen) const noexcept
{
    for (std::size_t c = 0; c < channels; ++c) {
        std::fill_n(out[c], frames, 0.0);
    }
    const std::size_t own = frames_.load();
    if (own == 0) {
        return true;
    }
    if (own != frames || sample_rate_.load() != sample_rate) {
        return false;
    }
    const std::uint64_t end = written();
    if (seen != nullptr) {
        const bool stood_still = *seen == end;
        *seen = end;
        if (stood_still) {
            return true;
        }
    }
    if (end >= frames) {
        for (std::size_t c = 0; c < std::min(channels, channels_); ++c) {
            for (std::size_t i = 0; i < frames; ++i) {
                out[c][i] = sample(c, end - frames + i);
            }
        }
    }
    return true;
}

void SignalReader::restart(double sample_rate) noexcept
{
    position_ = 0;
    sample_rate_ = sample_rate;
    reported_ = false;
    mismatch_.store(false);
}

void SignalReader::add(const SharedSignal& source, Follow& follow, double* const* out, std::size_t channels, std::size_t frames) noexcept
{
    const std::size_t own = source.frames();
    if (own == 0) {
        return; // its chain has not been made
    }
    if (own != frames || source.sample_rate() != sample_rate_) {
        if (!reported_) {
            reported_ = true;
            mismatch_.store(true);
        }
        return;
    }
    const std::uint64_t written = source.written();
    const bool stands_still = written == follow.written;
    follow.written = written;
    if (stands_still) {
        return;
    }
    const auto block = static_cast<std::int64_t>(frames);
    const std::int64_t distance = static_cast<std::int64_t>(written) - (static_cast<std::int64_t>(position_) + follow.shift);
    if (follow.distance < 0 && (distance == 0 || distance == block)) {
        follow.distance = distance; // the first look: this is the distance their processing order gives
    } else if (distance != follow.distance) { // one of the two stood still: back to that distance (one block if none was seen yet)
        // (a pause of exactly one block changes the distance from one to the other value, so only the learned one counts)
        follow.shift += distance - (follow.distance < 0 ? block : follow.distance);
    }
    const std::int64_t end = static_cast<std::int64_t>(position_) + follow.shift;
    if (end < block || static_cast<std::uint64_t>(end) > written || written - static_cast<std::uint64_t>(end - block) > kRingFrames) {
        return;
    }
    for (std::size_t c = 0; c < std::min(channels, source.channels()); ++c) {
        for (std::size_t i = 0; i < frames; ++i) {
            out[c][i] += source.sample(c, static_cast<std::uint64_t>(end - block) + i);
        }
    }
}

bool SignalReader::take_mismatch() noexcept
{
    return mismatch_.exchange(false);
}

} // namespace jamoma::audio
