// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file amenities.hpp
 * @brief The audio controls every model with audio gets: the parameters audio/mute, audio/bypass, audio/mix and audio/gain.
 */

#pragma once

#include "jamoma/address.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"
#include "jamoma/ramp.hpp"
#include "jamoma/atom.hpp"

#include <array>
#include <memory>
#include <optional>

namespace jamoma::audio {

/**
 * While a model has audio ports of the right kind, makes its parameters `audio/mute` (an input or an output), `audio/bypass` and `audio/mix`
 * (both) and `audio/gain` (an output; in dB), and hands their values to the model's own ports: mute to all, bypass to the inputs, mix and gain
 * (as a linear factor) to the outputs. They are ordinary parameters, tagged `generic`, that ramp when a ramp time is given. Main thread.
 */
class JAMOMA_API AudioAmenities {
public:
    /** One clock for each control, in the order mute, bypass, mix, gain: a clock holds one pending call, so ramps cannot share one. */
    using Clocks = std::array<jamoma::Clock*, 4>;
    /** The values of the controls, in the same order; empty for a control that does not exist. */
    using Levels = std::array<std::optional<jamoma::Value>, 4>;

    /**
     * @param ns The namespace. @param model The address of the model. @param clocks Drive the ramps (null: no ramps for that control).
     * @param kept Values to start with instead of the defaults, as soon as a control is made (what levels() of an earlier one gave).
     */
    AudioAmenities(jamoma::Namespace& ns, const jamoma::Address& model, const Clocks& clocks, const Levels& kept = {});
    /** Removes the parameters. */
    ~AudioAmenities();
    AudioAmenities(const AudioAmenities&) = delete;            /**< Never copied. */
    AudioAmenities& operator=(const AudioAmenities&) = delete; /**< Never assigned. */

    /** @return The values as they are, with those still waiting for their control: for a model that is made again. */
    Levels levels() const;

    struct Impl;                    /**< The state, defined in the source file. */

private:
    std::shared_ptr<Impl> impl_;    /**< The state (callbacks hold it weakly). */
};

} // namespace jamoma::audio
