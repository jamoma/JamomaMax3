// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file
 * @brief j.xfade~: the crossfade of two signals.
 *
 * `j.xfade~ [channels]` (1 without an argument, 1 to 32): the first N inlets are the channels of the first signal (A), the next N those of the second (B), and the
 * last one the position, a float or a signal (the first sample of each block is the position of the whole block). The N signal outlets carry the mix, and the
 * dump outlet is at the right. Attributes `shape` (equalPower 0, linear 1, squareRoot 2), `mode` (lookupTable 0, calculate 1) and `position` (0 to 1, 0.5).
 * There are no `mute`, `bypass` or smoothing of the position.
 */

#include "c74_min.h"

#include "jamoma/audio/crossfade.hpp"

#include <algorithm>
#include <cmath>
#include "max_audio_object.hpp"
#include "max_queries.hpp"

#include <atomic>
#include <memory>
#include <string>
#include <vector>

using namespace c74::min;

/** The shapes of the crossfade, in the order of the old attribute. */
enum class xfade_shape { equal_power, linear, square_root, enum_count };
/** The modes of the crossfade, in the order of the old attribute. */
enum class xfade_mode { lookup_table, calculate, enum_count };

namespace {

/**
 * The index an enumerated attribute is set to: a number is the index, a name is looked up (case as written).
 * @param value What was sent. @param names The names in index order. @return The index, or -1 for a name that is not there.
 */
int enum_index(const c74::min::atom& value, const std::vector<std::string>& names)
{
    if (value.type() == c74::min::message_type::symbol_argument) {
        const std::string text = static_cast<std::string>(value);
        for (std::size_t i = 0; i < names.size(); ++i) {
            if (names[i] == text) {
                return static_cast<int>(i);
            }
        }
        return -1;
    }
    const double number = static_cast<double>(value);
    if (!std::isfinite(number)) {
        return -1;
    }
    return std::clamp(static_cast<int>(number), 0, static_cast<int>(names.size()) - 1);
}

} // namespace

/** The j.xfade~ external. */
class j_xfade_tilde : public c74::min::object<j_xfade_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma_max::ProcessingPorts ports_;                      /**< The inlets (2N and the position), the N outlets and the dump outlet. */
    std::unique_ptr<jamoma::audio::Crossfade> fade_;         /**< The processing. */
    std::vector<const double*> first_;                       /**< The arrays of the first signal in a block. */
    std::vector<const double*> second_;                      /**< The arrays of the second. */
    std::size_t channels_{1};                                /**< N. */
    std::atomic<int> shape_index_{0};                        /**< The shape, as an index (what a setter returns when a name is not known). */
    std::atomic<int> mode_index_{0};                         /**< The mode, as an index. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the number of channels (1), then attributes. */
    explicit j_xfade_tilde(const atoms& args = {})
    {
        long count = 1;
        if (!args.empty() && args[0].type() != c74::min::message_type::symbol_argument) {
            count = static_cast<long>(static_cast<double>(args[0]));
        }
        channels_ = static_cast<std::size_t>(std::clamp(count, 1L, 32L));
        fade_ = std::make_unique<jamoma::audio::Crossfade>(channels_);
        first_.resize(channels_);
        second_.resize(channels_);
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        ports_.create(this, 2 * channels_, channels_, "position");
    }

    /** The law: equalPower (0), linear (1) or squareRoot (2). */
    attribute<xfade_shape, threadsafe::yes> shape{this, "shape", xfade_shape::equal_power, c74::min::enum_map{"equalPower", "linear", "squareRoot"}, style::enum_symbol, setter{MIN_FUNCTION {
        static constexpr jamoma::audio::FadeShape order[] = {jamoma::audio::FadeShape::EqualPower, jamoma::audio::FadeShape::Linear, jamoma::audio::FadeShape::SquareRoot};
        const int index = enum_index(args[0], {"equalPower", "linear", "squareRoot"});
        if (index < 0) { // a name that is not one: the shape stays as it was
            c74::max::object_error(maxobj(), "shape: unknown name (equalPower, linear or squareRoot, or 0 to 2)");
            return {shape_index_.load()};
        }
        shape_index_.store(index);
        if (fade_) {
            fade_->set_shape(order[index]);
        }
        return args;
    }}};
    /** The accuracy: lookupTable (0, the 512 points of the old tables) or calculate (1). */
    attribute<xfade_mode, threadsafe::yes> mode{this, "mode", xfade_mode::lookup_table, c74::min::enum_map{"lookupTable", "calculate"}, style::enum_symbol, setter{MIN_FUNCTION {
        const int index = enum_index(args[0], {"lookupTable", "calculate"});
        if (index < 0) { // a name that is not one: the mode stays as it was
            c74::max::object_error(maxobj(), "mode: unknown name (lookupTable or calculate, or 0 or 1)");
            return {mode_index_.load()};
        }
        mode_index_.store(index);
        if (fade_) {
            fade_->set_mode(index == 1 ? jamoma::audio::FadeMode::Calculate : jamoma::audio::FadeMode::Lookup);
        }
        return args;
    }}};
    /** 0 (all of the first signal) to 1 (all of the second); a signal at the right inlet takes over. */
    attribute<number, threadsafe::yes> position{this, "position", 0.5, setter{MIN_FUNCTION {
        const double requested = static_cast<double>(args[0]);
        if (!std::isfinite(requested)) { // not a number: the position stays as it was
            return {fade_ ? fade_->position() : 0.5};
        }
        const double v = std::clamp(requested, 0.0, 1.0);
        if (fade_) {
            fade_->set_position(v);
        }
        return {v};
    }}};

    /** A float at the position inlet sets the position, as the old object did; at another inlet it is ignored. */
    message<threadsafe::yes> float_in{this, "float", MIN_FUNCTION {
        if (inlet == static_cast<int>(2 * channels_)) {
            position = std::clamp(static_cast<double>(args[0]), 0.0, 1.0);
        }
        return {};
    }};

    /** An integer at the position inlet is a position too. */
    message<threadsafe::yes> int_in{this, "int", MIN_FUNCTION {
        if (inlet == static_cast<int>(2 * channels_)) {
            position = std::clamp(static_cast<double>(args[0]), 0.0, 1.0);
        }
        return {};
    }};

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
        // As the old object: a signal at the position inlet gives the position of the whole block with its first sample.
        if (const double* signal = ports_.control(in); signal != nullptr && frames > 0) {
            fade_->set_position(signal[0]);
        }
        for (std::size_t c = 0; c < channels_; ++c) {
            first_[c] = ports_.in()[c];
            second_[c] = ports_.in()[channels_ + c];
        }
        fade_->process(first_.data(), second_.data(), ports_.out(), frames);
    }

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_xfade_tilde>(args[0], {"shape", "mode", "position"});
        jamoma_max::answer_get_messages(args[0], {"shape", "mode", "position"});
        return {};
    }};
};

MIN_EXTERNAL(j_xfade_tilde);
