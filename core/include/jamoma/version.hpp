// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file version.hpp
 * @brief Version and binary-interface (ABI) version of the core library.
 */

#pragma once

#include "jamoma/export.hpp"

#include <string>

namespace jamoma {

/**
 * The binary-interface version this header describes.
 *
 * It is compiled into every external that includes the header, so an external
 * built against an older header reports an older value than the installed library.
 */
inline constexpr int kAbiVersion = 1;

/** A semantic version number. */
struct Version {
    int major; /**< Incremented for incompatible changes. */
    int minor; /**< Incremented for compatible additions. */
    int patch; /**< Incremented for compatible fixes. */
    const char* prerelease; /**< Pre-release label such as "alpha.1"; empty for a final release. */
};

/**
 * @brief The version of the core library.
 * @return The library's semantic version.
 */
JAMOMA_API Version version() noexcept;

/**
 * @brief The version of the core library as text.
 * @return The version in semantic-versioning form, such as "3.0.0-alpha.1"
 *         (no hyphen and label for a final release).
 */
JAMOMA_API std::string version_string();

/**
 * @brief The binary-interface version of the core library.
 *
 * Externals compare their own value with the one of the installed library
 * and refuse to run when they differ.
 * @return The ABI version.
 */
JAMOMA_API int abi_version() noexcept;

} // namespace jamoma
