// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file amenities.hpp
 * @brief The video controls every model with video gets: the parameters video/mute, video/freeze and video/bypass.
 */

#pragma once

#include "jamoma/address.hpp"
#include "jamoma/atom.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"

#include <array>
#include <memory>
#include <optional>

namespace jamoma::video {

/**
 * While a model has a port `video/in.N` or `video/out.N` (a `j.in` or `j.out` with `@tags video`), makes its parameters `video/mute` and `video/freeze`, and with such an input
 * also `video/bypass`. They are ordinary boolean parameters, tagged `generic`; what they do to the picture is up to the model's patcher. Main thread.
 */
class JAMOMA_API VideoAmenities {
public:
    /** The values of the controls, in the order mute, freeze, bypass; empty for a control that does not exist. */
    using Levels = std::array<std::optional<jamoma::Value>, 3>;

    /**
     * @param ns The namespace. @param model The address of the model.
     * @param kept Values to start with instead of the defaults, as soon as a control is made (what levels() of an earlier one gave).
     */
    VideoAmenities(jamoma::Namespace& ns, const jamoma::Address& model, const Levels& kept = {});
    /** Removes the parameters. */
    ~VideoAmenities();
    VideoAmenities(const VideoAmenities&) = delete;            /**< Never copied. */
    VideoAmenities& operator=(const VideoAmenities&) = delete; /**< Never assigned. */

    /** @return The values as they are, with those still waiting for their control: for a model that is made again. */
    Levels levels() const;

    struct Impl;                    /**< The state, defined in the source file. */

private:
    std::shared_ptr<Impl> impl_;    /**< The state (callbacks hold it weakly). */
};

} // namespace jamoma::video
