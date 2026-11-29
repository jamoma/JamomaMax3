// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.stereo_balance~.cpp
 * @brief j.stereo_balance~ (formerly j.panorama~, still an alias): the balance of a stereo signal, or the panning of a single one.
 *
 * `j.stereo_balance~ [inputs]` (2 without an argument): with one input it feeds both outputs, with more the first goes left and the second right, each times
 * its gain. Attributes `position` (-1 to 1), `shape` (equalPower, squareRoot, linear), `mode` (lookup, calculate), `mute` and `bypass` (faded over 10 ms).
 */

#include "c74_min.h"

#include "jamoma/audio/panorama.hpp"

#include <algorithm>
#include <atomic>
#include "max_audio_object.hpp"
#include "max_queries.hpp"

#include <memory>

using namespace c74::min;

/** The j.stereo_balance~ external. */
class j_stereo_balance_tilde : public c74::min::object<j_stereo_balance_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma_max::ProcessingPorts ports_;                /**< Inlets, outlets, mute and bypass. */
    std::atomic<double> position_{0.0};                /**< The attribute position. */
    std::atomic<int> shape_{0};                        /**< 0 equalPower, 1 squareRoot, 2 anything else (linear). */
    std::atomic<int> mode_{0};                         /**< 0 lookup, 1 calculate, 2 anything else (linear). */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the number of channels (2), then attributes. */
    explicit j_stereo_balance_tilde(const atoms& args = {})
    {
        const std::size_t channels = jamoma_max::channel_argument(args);
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        ports_.create(this, channels, 2);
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
    /** -1 (left) to 1 (right). */
    attribute<number, threadsafe::yes> position{this, "position", 0.0, setter{MIN_FUNCTION {
        const double v = std::clamp(static_cast<double>(args[0]), -1.0, 1.0);
        position_.store(v);
        return {v};
    }}};
    /** equalPower, squareRoot or linear. */
    attribute<symbol, threadsafe::yes> shape{this, "shape", "equalPower", setter{MIN_FUNCTION {
        const symbol s = static_cast<symbol>(args[0]);
        shape_.store(s == symbol("equalPower") ? 0 : s == symbol("squareRoot") ? 1 : 2);
        return args;
    }}};
    /** lookup (the 511 steps of the old tables) or calculate. */
    attribute<symbol, threadsafe::yes> mode{this, "mode", "lookup", setter{MIN_FUNCTION {
        const symbol s = static_cast<symbol>(args[0]);
        mode_.store(s == symbol("lookup") ? 0 : s == symbol("calculate") ? 1 : 2);
        return args;
    }}};

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        ports_.register_dump(maxobj());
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
        // As the old object: the curves of equalPower and squareRoot need a known mode; anything else pans linearly.
        const int shape_now = shape_.load(), mode_now = mode_.load();
        const auto law = shape_now == 2 || mode_now == 2 ? jamoma::audio::PanShape::Linear
                         : shape_now == 0                ? jamoma::audio::PanShape::EqualPower
                                                         : jamoma::audio::PanShape::SquareRoot;
        const jamoma::audio::PanGains g =
            jamoma::audio::pan_gains(position_.load(), law, mode_now == 1 ? jamoma::audio::PanMode::Calculate : jamoma::audio::PanMode::Lookup);
        const double* left = ports_.in()[0];
        const double* right = in.channel_count() > 1 ? ports_.in()[1] : left; // one input feeds both
        for (std::size_t i = 0; i < frames; ++i) {
            ports_.out()[0][i] = left[i] * g.left;
            ports_.out()[1][i] = right[i] * g.right;
        }
        ports_.finish(frames);
    }

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_stereo_balance_tilde>(args[0], {"mute", "bypass", "position", "shape", "mode"});
        jamoma_max::answer_get_messages(args[0], {"mute", "bypass", "position", "shape", "mode"});
        return {};
    }};
};

MIN_EXTERNAL(j_stereo_balance_tilde);
