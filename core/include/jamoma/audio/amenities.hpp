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

#include <memory>

namespace jamoma::audio {

/**
 * While a model has audio ports of the right kind, makes its parameters `audio/mute` (an input or an output), `audio/bypass` and `audio/mix`
 * (both) and `audio/gain` (an output; in dB), and hands their values to the model's own ports: mute to all, bypass to the inputs, mix and gain
 * (as a linear factor) to the outputs. They are ordinary parameters, tagged `generic`, that ramp when a ramp time is given. Main thread.
 */
class JAMOMA_API AudioAmenities {
public:
    /** @param ns The namespace. @param model The address of the model. @param clock Drives ramps (may be null: no ramps). */
    AudioAmenities(jamoma::Namespace& ns, const jamoma::Address& model, jamoma::Clock* clock);
    /** Removes the parameters. */
    ~AudioAmenities();
    AudioAmenities(const AudioAmenities&) = delete;            /**< Never copied. */
    AudioAmenities& operator=(const AudioAmenities&) = delete; /**< Never assigned. */

    struct Impl;                    /**< The state, defined in the source file. */

private:
    std::shared_ptr<Impl> impl_;    /**< The state (callbacks hold it weakly). */
};

} // namespace jamoma::audio
