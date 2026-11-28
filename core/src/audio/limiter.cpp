// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file limiter.cpp
 * @brief Implementation of the limiter.
 */

#include "jamoma/audio/limiter.hpp"

#include <algorithm>
#include <cmath>

namespace jamoma::audio {

namespace {

/** Sets a gain given in dB, unless it is not a number. @param target Where the linear factor goes. @param db The level. */
void set_db(std::atomic<double>& target, double db) noexcept
{
    const double factor = std::pow(10.0, db * 0.05);
    if (std::isfinite(db) && std::isfinite(factor)) {
        target.store(factor);
    }
}

} // namespace

Limiter::Limiter(std::size_t channels) : channels_(std::max<std::size_t>(channels, 1)), dc_(channels_), delayed_(channels_ * kRing, 0.0)
{
    gain_.fill(1.0);
}

void Limiter::set_threshold_db(double db) noexcept { set_db(threshold_, db); }

void Limiter::set_preamp_db(double db) noexcept { set_db(preamp_, db); }

void Limiter::set_postamp_db(double db) noexcept { set_db(postamp_, db); }

void Limiter::set_lookahead(std::size_t samples) noexcept { lookahead_.store(std::clamp<std::size_t>(samples, 1, kMaxLookahead)); }

void Limiter::set_release_ms(double ms) noexcept
{
    if (!std::isnan(ms)) {
        release_.store(ms);
    }
}

void Limiter::prepare(double sample_rate)
{
    if (sample_rate > 0.0) {
        sample_rate_ = sample_rate;
    }
    reset();
}

void Limiter::reset() noexcept
{
    std::fill(delayed_.begin(), delayed_.end(), 0.0);
    gain_.fill(1.0);
    index_ = 0;
    last_ = 1.0;
    dc_.clear();
}

void Limiter::process(const double* const* in, double* const* out, std::size_t frames) noexcept
{
    if (clear_.exchange(false)) {
        reset();
    }
    const double threshold = threshold_.load();
    const double preamp = preamp_.load();
    const double postamp = postamp_.load();
    const std::size_t look = lookahead_.load();
    const bool linear = linear_.load();
    const bool block = block_.load();
    const double release = release_.load();
    const double recover = release > 0.0 ? 1000.0 / (release * sample_rate_) * (linear ? 0.5 : 0.707) : 1.0;
    const double step = 1.0 / static_cast<double>(look);
    for (std::size_t i = 0; i < frames; ++i) {
        double peak = 0.0;
        for (std::size_t c = 0; c < channels_; ++c) {
            double x = in[c][i];
            if (!std::isfinite(x)) {
                x = 0.0;
            }
            if (block) {
                x = dc_.tick(c, x);
            }
            x *= preamp;
            peak = std::max(peak, std::fabs(x));
            delayed_[c * kRing + index_] = x * postamp;
        }
        // The gain of this sample recovers from the last one, up to 1.
        const double rising = linear ? last_ + recover : last_ + recover * (last_ > 0.01 ? last_ : 1.0);
        gain_[index_] = std::min(rising, 1.0);
        // A peak: this sample gets the gain that holds it at the threshold, and the waiting ones before it ease down to that.
        if (peak * gain_[index_] > threshold) {
            const double low = threshold / peak;
            const double span = 1.0 - low;
            double along = 0.0;
            for (std::size_t j = 0; j <= look; ++j) {
                const std::size_t at = (index_ + kRing - j) % kRing;
                const double eased = low + span * (linear ? along : along * along);
                if (!(eased < gain_[at])) {
                    break;
                }
                gain_[at] = eased;
                along += step;
            }
        }
        last_ = gain_[index_];
        const std::size_t from = (index_ + kRing - look) % kRing;
        for (std::size_t c = 0; c < channels_; ++c) {
            out[c][i] = delayed_[c * kRing + from] * gain_[from];
        }
        index_ = (index_ + 1) % kRing;
    }
}

} // namespace jamoma::audio
