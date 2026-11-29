// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file max_audio_object.hpp
 * @brief What the processing objects (j.dcblock~, j.stereo_balance~, j.overdrive~, j.limiter~) share: the channel argument, a signal inlet and outlet for
 * each channel, the dump outlet at the right, and `mute` and `bypass` faded over 10 ms.
 */

#pragma once

#include "c74_min.h"

#include "jamoma/audio/switches.hpp"
#include "max_address.hpp"

#include <algorithm>
#include <memory>
#include <string>
#include <vector>

namespace jamoma_max {

/** The most channels a processing object takes. */
inline constexpr long kMaxChannels = 64;

/** @param args The creation atoms without attributes. @return The channel count the first one gives (2 without one), 1 to kMaxChannels. */
inline std::size_t channel_argument(const c74::min::atoms& args)
{
    long count = 2;
    if (!args.empty() && args[0].type() != c74::min::message_type::symbol_argument) {
        count = static_cast<long>(static_cast<double>(args[0]));
    }
    return static_cast<std::size_t>(std::clamp(count, 1L, kMaxChannels));
}

/** The inlets, outlets and switches of a processing object. */
class ProcessingPorts {
public:
    /**
     * Creates them; call in the constructor. @param owner The object. @param inputs Signal inlets. @param outputs Signal outlets.
     * @param control When not empty, one more signal inlet at the right of the inputs, for this setting; it is not part of the sound.
     */
    void create(c74::min::object_base* owner, std::size_t inputs, std::size_t outputs, const std::string& control = {})
    {
        for (std::size_t i = 0; i < inputs; ++i) {
            inlets_.push_back(std::make_unique<c74::min::inlet<>>(owner, "(signal) input " + std::to_string(i + 1)));
        }
        if (!control.empty()) {
            inlets_.push_back(std::make_unique<c74::min::inlet<>>(owner, "(signal) control signal for \"" + control + "\""));
        }
        for (std::size_t i = 0; i < outputs; ++i) {
            outlets_.push_back(std::make_unique<c74::min::outlet<>>(owner, "(signal) output " + std::to_string(i + 1), "signal"));
        }
        dump_ = std::make_unique<dump_outlet>(owner, "(anything) dump");
        in_.resize(inputs);
        out_.resize(outputs);
    }

    /** Registers the dump outlet (after construction). @param box The object. */
    void register_dump(c74::max::t_object* box)
    {
        if (dump_) {
            c74::max::object_obex_store(box, c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_->max_outlet()));
        }
    }

    /** When the chain is made. @param frames The block size. @param sample_rate Samples per second. */
    void prepare(std::size_t frames, double sample_rate) { switches.prepare(frames, sample_rate); }

    /** Audio thread: the arrays of a block. @param in The input. @param out The output. */
    void take(c74::min::audio_bundle& in, c74::min::audio_bundle& out) noexcept
    {
        for (std::size_t c = 0; c < in_.size(); ++c) {
            in_[c] = in.samples(c);
        }
        for (std::size_t c = 0; c < out_.size(); ++c) {
            out_[c] = out.samples(c);
        }
    }

    /** Audio thread. @param in The input. @return The block of the control inlet while a signal is connected to it, else null. */
    const double* control(c74::min::audio_bundle& in) const noexcept
    {
        return inlets_.size() > in_.size() && inlets_.back()->has_signal_connection() ? in.samples(in_.size()) : nullptr;
    }

    /** @return The input arrays of the block. */
    const double* const* in() const noexcept { return in_.data(); }
    /** @return The output arrays of the block. */
    double* const* out() noexcept { return out_.data(); }

    /** Fades the processed block with mute and bypass; the last step of a block. @param frames The block length. */
    void finish(std::size_t frames) noexcept { switches.apply(in_.data(), in_.size(), out_.data(), out_.size(), frames); }

    jamoma::audio::Switches switches;  /**< Mute and bypass. */

private:
    std::vector<std::unique_ptr<c74::min::inlet<>>> inlets_;    /**< The signal inlets. */
    std::vector<std::unique_ptr<c74::min::outlet<>>> outlets_;  /**< The signal outlets. */
    std::unique_ptr<dump_outlet> dump_;                         /**< The dump outlet, created last: at the right. */
    std::vector<const double*> in_;                             /**< The input of the block. */
    std::vector<double*> out_;                                  /**< The output of the block. */
};

} // namespace jamoma_max
