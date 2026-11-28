// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.overdrive~.cpp
 * @brief j.overdrive~: soft saturation.
 *
 * `j.overdrive~ [channels]` (2 without an argument), with one more signal inlet at the right that sets `drive` while a signal is connected. Attributes `drive` (1 to 10), `preamp` (dB), `mode` (0 power curve, 1 sine curve), `dcBlocker`,
 * and `mute` and `bypass` (faded over 10 ms); message `clear`.
 */

#include "c74_min.h"

#include "jamoma/audio/overdrive.hpp"

#include <algorithm>
#include "max_audio_object.hpp"
#include "max_queries.hpp"

#include <memory>

using namespace c74::min;

/** The j.overdrive~ external. */
class j_overdrive_tilde : public c74::min::object<j_overdrive_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma_max::ProcessingPorts ports_;                /**< Inlets, outlets, mute and bypass. */
    std::unique_ptr<jamoma::audio::Overdrive> overdrive_; /**< The processing. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the number of channels (2), then attributes. */
    explicit j_overdrive_tilde(const atoms& args = {})
    {
        const std::size_t channels = jamoma_max::channel_argument(args);
        overdrive_ = std::make_unique<jamoma::audio::Overdrive>(channels);
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        ports_.create(this, channels, channels, "drive");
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
    /** The strength of the curve, 1 to 10. */
    attribute<number, threadsafe::yes> drive{this, "drive", 3.0, setter{MIN_FUNCTION {
        const double v = std::clamp(static_cast<double>(args[0]), 1.0, 10.0);
        if (overdrive_) {
            overdrive_->set_drive(v);
        }
        return {v};
    }}, getter{MIN_GETTER_FUNCTION {
        return {overdrive_ ? overdrive_->drive() : 3.0}; // what a connected signal has set
    }}};
    /** Gain before the curve, in dB. */
    attribute<number, threadsafe::yes> preamp{this, "preamp", 0.0, setter{MIN_FUNCTION {
        if (overdrive_) {
            overdrive_->set_preamp_db(static_cast<double>(args[0]));
        }
        return args;
    }}};
    /** 0: a power curve; 1: a sine curve. */
    attribute<int, threadsafe::yes> mode{this, "mode", 1, setter{MIN_FUNCTION {
        const int v = static_cast<int>(args[0]) != 0 ? 1 : 0;
        if (overdrive_) {
            overdrive_->set_mode(v);
        }
        return {v};
    }}};
    /** Whether the DC blocker in front runs. */
    attribute<int, threadsafe::yes> dcBlocker{this, "dcBlocker", 1, style::onoff, setter{MIN_FUNCTION {
        if (overdrive_) {
            overdrive_->set_dc_blocker(static_cast<int>(args[0]) != 0);
        }
        return args;
    }}};

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        ports_.register_dump(maxobj());
        return {};
    }};

    /** `clear`: forgets the past of the filters. */
    message<threadsafe::yes> m_clear{this, "clear", MIN_FUNCTION {
        if (overdrive_) {
            overdrive_->clear();
        }
        return {};
    }};

    /** The signal chain is made: the rate and the block size are the first two arguments. */
    message<> dspsetup{this, "dspsetup", MIN_FUNCTION {
        ports_.prepare(static_cast<std::size_t>(static_cast<int>(args[1])), static_cast<double>(args[0]));
        return {};
    }};

    /** Processes a block. @param in The input. @param out The output. */
    void operator()(audio_bundle in, audio_bundle out) override
    {
        ports_.take(in, out);
        const auto frames = static_cast<std::size_t>(in.frame_count());
        // As the old object: a signal at the right inlet sets drive, with its first sample of each block.
        if (const double* amount = ports_.control(in); amount != nullptr && frames > 0) {
            overdrive_->set_drive(amount[0]);
        }
        overdrive_->process(ports_.in(), ports_.out(), frames);
        ports_.finish(frames);
    }

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_overdrive_tilde>(args[0], {"mute", "bypass", "drive", "preamp", "mode", "dcBlocker"});
        jamoma_max::answer_get_messages(args[0], {"mute", "bypass", "drive", "preamp", "mode", "dcBlocker"});
        return {};
    }};
};

MIN_EXTERNAL(j_overdrive_tilde);
