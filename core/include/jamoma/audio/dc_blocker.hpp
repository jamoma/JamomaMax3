// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file dc_blocker.hpp
 * @brief Removes a constant offset from a signal: y = x - x1 + 0.9997 y1 (the old Jamoma filter).
 */

#pragma once

#include "jamoma/export.hpp"

#include <cstddef>
#include <vector>

namespace jamoma::audio {

/** A DC blocker for any number of channels. One thread (audio) runs it. */
class JAMOMA_API DcBlocker {
public:
    /** @param channels How many channels, at least 1. */
    explicit DcBlocker(std::size_t channels);

    /** Forgets the past. */
    void clear() noexcept;

    /** @param channel The channel. @param x A sample (not finite counts as 0). @return The filtered sample. */
    double tick(std::size_t channel, double x) noexcept;

private:
    std::vector<double> in_;     /**< The last input of each channel. */
    std::vector<double> out_;    /**< The last output of each channel. */
};

} // namespace jamoma::audio
