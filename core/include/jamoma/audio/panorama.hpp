// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file panorama.hpp
 * @brief The gains of the panner (j.stereo_balance~), as the old Jamoma panorama computed them.
 */

#pragma once

#include "jamoma/export.hpp"

namespace jamoma::audio {

/** The panning laws. */
enum class PanShape { EqualPower, SquareRoot, Linear };
/** Lookup: the position in the 511 steps of the old tables; calculate: exact. */
enum class PanMode { Lookup, Calculate };

/** The two gains. */
struct PanGains {
    double left;   /**< Of the first output. */
    double right;  /**< Of the second. */
};

/** @param position -1 (left) to 1 (right), clipped; not a number counts as 0. @param shape The law. @param mode The accuracy. @return The gains. */
JAMOMA_API PanGains pan_gains(double position, PanShape shape, PanMode mode) noexcept;

} // namespace jamoma::audio
