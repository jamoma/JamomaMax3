// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.dcblock~.cpp
 * @brief j.dcblock~: removes a constant offset from each channel (y = x - x1 + 0.9997 y1).
 *
 * `j.dcblock~ [channels]`: a signal inlet and outlet for each channel (2 without an argument), a dump outlet. Attributes `mute` and `bypass` (faded over
 * 10 ms); message `clear`.
 */

#include "c74_min.h"

#include "jamoma/audio/dc_blocker.hpp"

#include <atomic>
#include "max_audio_object.hpp"
#include "max_queries.hpp"

#include <memory>

using namespace c74::min;

/** The j.dcblock~ external. */
class j_dcblock_tilde : public c74::min::object<j_dcblock_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma_max::ProcessingPorts ports_;                /**< Inlets, outlets, mute and bypass. */
    std::unique_ptr<jamoma::audio::DcBlocker> filter_; /**< The filter. */
    std::atomic<bool> clear_{false};                   /**< A clear is asked for. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the number of channels (2), then attributes. */
    explicit j_dcblock_tilde(const atoms& args = {})
    {
        const std::size_t channels = jamoma_max::channel_argument(args);
        filter_ = std::make_unique<jamoma::audio::DcBlocker>(channels);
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

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        ports_.register_dump(maxobj());
        return {};
    }};

    /** `clear`: forgets the past of the filters. */
    message<threadsafe::yes> m_clear{this, "clear", MIN_FUNCTION {
        clear_.store(true);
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
        if (clear_.exchange(false)) {
            filter_->clear();
        }
        for (std::size_t c = 0; c < static_cast<std::size_t>(out.channel_count()); ++c) {
            for (std::size_t i = 0; i < frames; ++i) {
                ports_.out()[c][i] = filter_->tick(c, ports_.in()[c][i]);
            }
        }
        ports_.finish(frames);
    }

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_dcblock_tilde>(args[0], {"mute", "bypass"});
        jamoma_max::answer_get_messages(args[0], {"mute", "bypass"});
        return {};
    }};
};

MIN_EXTERNAL(j_dcblock_tilde);
