// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.limiter~.cpp
 * @brief j.limiter~: a look-ahead limiter.
 *
 * `j.limiter~ [channels]` (2 without an argument), one gain for all channels. Attributes `preamp`, `postamp`, `threshold` (dB), `lookahead` (1 to 511
 * samples, also the delay of the output), `release` (ms), `mode` (exponential, linear), `dcBlocker`, and `mute` and `bypass` (faded over 10 ms; the
 * bypassed signal is not delayed); message `clear`.
 */

#include "c74_min.h"

#include "jamoma/audio/limiter.hpp"

#include <algorithm>
#include "max_audio_object.hpp"
#include "max_queries.hpp"

#include <memory>

using namespace c74::min;

/** The j.limiter~ external. */
class j_limiter_tilde : public c74::min::object<j_limiter_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma_max::ProcessingPorts ports_;                /**< Inlets, outlets, mute and bypass. */
    std::unique_ptr<jamoma::audio::Limiter> limiter_; /**< The processing. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the number of channels (2), then attributes. */
    explicit j_limiter_tilde(const atoms& args = {})
    {
        const std::size_t channels = jamoma_max::channel_argument(args);
        limiter_ = std::make_unique<jamoma::audio::Limiter>(channels);
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        ports_.create(this, channels, channels);
    }

    /** When on, silence. */
    attribute<int, threadsafe::yes> mute{this, "mute", 0, style::onoff, setter{MIN_FUNCTION {
        ports_.switches.set_mute(static_cast<int>(args[0]) != 0);
        return args;
    }}};
    /** When on, the input passes unprocessed. */
    attribute<int, threadsafe::yes> bypass{this, "bypass", 0, style::onoff, setter{MIN_FUNCTION {
        ports_.switches.set_bypass(static_cast<int>(args[0]) != 0);
        return args;
    }}};
    /** Gain before limiting, in dB. */
    attribute<number, threadsafe::yes> preamp{this, "preamp", 0.0, setter{MIN_FUNCTION {
        if (limiter_) {
            limiter_->set_preamp_db(static_cast<double>(args[0]));
        }
        return args;
    }}};
    /** Gain after limiting, in dB. */
    attribute<number, threadsafe::yes> postamp{this, "postamp", 0.0, setter{MIN_FUNCTION {
        if (limiter_) {
            limiter_->set_postamp_db(static_cast<double>(args[0]));
        }
        return args;
    }}};
    /** The level not to exceed, in dB. */
    attribute<number, threadsafe::yes> threshold{this, "threshold", 0.0, setter{MIN_FUNCTION {
        if (limiter_) {
            limiter_->set_threshold_db(static_cast<double>(args[0]));
        }
        return args;
    }}};
    /** The look-ahead in samples, 1 to 511: how long the output is delayed. */
    attribute<int, threadsafe::yes> lookahead{this, "lookahead", 100, setter{MIN_FUNCTION {
        const int v = std::clamp(static_cast<int>(args[0]), 1, static_cast<int>(jamoma::audio::kMaxLookahead));
        if (limiter_) {
            limiter_->set_lookahead(static_cast<std::size_t>(v));
        }
        return {v};
    }}};
    /** The recovery time in ms. */
    attribute<number, threadsafe::yes> release{this, "release", 1000.0, setter{MIN_FUNCTION {
        if (limiter_) {
            limiter_->set_release_ms(static_cast<double>(args[0]));
        }
        return args;
    }}};
    /** exponential or linear: the shape of attack and recovery. */
    attribute<symbol, threadsafe::yes> mode{this, "mode", "exponential", setter{MIN_FUNCTION {
        const bool linear = static_cast<symbol>(args[0]) == symbol("linear");
        if (limiter_) {
            limiter_->set_linear(linear);
        }
        return {symbol(linear ? "linear" : "exponential")};
    }}};
    /** Whether the DC blocker in front runs. */
    attribute<int, threadsafe::yes> dcBlocker{this, "dcBlocker", 1, style::onoff, setter{MIN_FUNCTION {
        if (limiter_) {
            limiter_->set_dc_blocker(static_cast<int>(args[0]) != 0);
        }
        return args;
    }}};

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        ports_.register_dump(maxobj());
        return {};
    }};

    /** `clear`: forgets the delayed samples and the gain. */
    message<threadsafe::yes> m_clear{this, "clear", MIN_FUNCTION {
        if (limiter_) {
            limiter_->clear();
        }
        return {};
    }};

    /** The signal chain is made: the rate and the block size are the first two arguments. */
    message<> dspsetup{this, "dspsetup", MIN_FUNCTION {
        limiter_->prepare(static_cast<double>(args[0])); // the release time depends on the rate
        ports_.prepare(static_cast<std::size_t>(static_cast<int>(args[1])), static_cast<double>(args[0]));
        return {};
    }};

    /** Processes a block. @param in The input. @param out The output. */
    void operator()(audio_bundle in, audio_bundle out) override
    {
        ports_.take(in, out);
        const auto frames = static_cast<std::size_t>(in.frame_count());
        limiter_->process(ports_.in(), ports_.out(), frames);
        ports_.finish(frames);
    }

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_limiter_tilde>(args[0], {"mute", "bypass", "preamp", "postamp", "threshold", "lookahead", "release", "mode", "dcBlocker"});
        jamoma_max::answer_get_messages(args[0], {"mute", "bypass", "preamp", "postamp", "threshold", "lookahead", "release", "mode", "dcBlocker"});
        return {};
    }};
};

MIN_EXTERNAL(j_limiter_tilde);
