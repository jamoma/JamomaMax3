// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file version_test.cpp
 * @brief Unit tests for the version functions of the core library.
 */

#include <catch2/catch_test_macros.hpp>

#include "jamoma/version.hpp"

#include <string>

/** The core library reports version 3.0.0-alpha.1. */
TEST_CASE("version is 3.0.0-alpha.1")
{
    const jamoma::Version v = jamoma::version();
    REQUIRE(v.major == 3);
    REQUIRE(v.minor == 0);
    REQUIRE(v.patch == 0);
    REQUIRE(std::string(v.prerelease) == "alpha.1");
    REQUIRE(jamoma::version_string() == "3.0.0-alpha.1");
}

/** The binary interface of the core library is version 2 (Version gained its pre-release label). */
TEST_CASE("abi version is 2")
{
    REQUIRE(jamoma::abi_version() == 2);
}

/** The constant that externals compile in equals what the installed library reports. */
TEST_CASE("abi constant matches the library")
{
    REQUIRE(jamoma::kAbiVersion == jamoma::abi_version());
}
