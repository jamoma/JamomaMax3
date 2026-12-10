// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file version.cpp
 * @brief Implementation of the version functions.
 */

#include "jamoma/version.hpp"

namespace jamoma {

Version version() noexcept
{
    return Version{3, 0, 0, "alpha.1"};
}

std::string version_string()
{
    const Version v = version();
    std::string text = std::to_string(v.major) + "." + std::to_string(v.minor) + "." + std::to_string(v.patch);
    if (v.prerelease != nullptr && v.prerelease[0] != '\0') {
        text += "-";
        text += v.prerelease;
    }
    return text;
}

int abi_version() noexcept
{
    return kAbiVersion;
}

} // namespace jamoma
