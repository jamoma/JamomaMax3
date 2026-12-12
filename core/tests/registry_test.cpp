// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file registry_test.cpp
 * @brief Unit tests for the process-wide registry of the core library.
 *
 * The registry is one object per process and its loader state is never undone by
 * the library. The cases that need the start state reset it themselves, so they
 * pass in any order, also when all tests run in one process.
 */

#include <catch2/catch_test_macros.hpp>

#include "jamoma/registry.hpp"
#include "jamoma/version.hpp"

namespace jamoma {

/** Test access to the registry's private loader state. */
struct RegistryTestAccess {
    /** Puts the registry back to where no loader has attached and nobody has warned about it. */
    static void forget_loader()
    {
        Registry::instance().loader_attached_ = false;
        Registry::instance().missing_loader_warned_ = false;
    }
};

} // namespace jamoma

/** There is exactly one registry in a process. */
TEST_CASE("instance is a singleton")
{
    REQUIRE(&jamoma::Registry::instance() == &jamoma::Registry::instance());
}

/** The instance id identifies this load of the library: non-zero and constant. */
TEST_CASE("instance id is stable and non-zero")
{
    const std::uint64_t first = jamoma::Registry::instance().instance_id();
    REQUIRE(first != 0);
    REQUIRE(jamoma::Registry::instance().instance_id() == first);
}

/** The ABI check accepts the library's own version and rejects any other. */
TEST_CASE("check_abi accepts current and rejects other")
{
    REQUIRE(jamoma::Registry::check_abi(jamoma::abi_version()));
    REQUIRE_FALSE(jamoma::Registry::check_abi(jamoma::abi_version() + 1));
    REQUIRE_FALSE(jamoma::Registry::check_abi(0));
}

/** An external may run before the loader did: the registry works and reports that no loader attached. */
TEST_CASE("usable without loader")
{
    jamoma::RegistryTestAccess::forget_loader();
    REQUIRE_FALSE(jamoma::Registry::instance().loader_attached());
    REQUIRE(jamoma::Registry::instance().instance_id() != 0);
}

/** A loader built against another ABI is refused and nothing is attached. */
TEST_CASE("try_attach_loader rejects an ABI mismatch")
{
    jamoma::RegistryTestAccess::forget_loader();
    REQUIRE_FALSE(jamoma::Registry::instance().try_attach_loader(jamoma::kAbiVersion + 1));
    REQUIRE_FALSE(jamoma::Registry::instance().loader_attached());
}

/** A loader built against this ABI is accepted and attached. */
TEST_CASE("try_attach_loader accepts the current ABI")
{
    jamoma::RegistryTestAccess::forget_loader();
    REQUIRE(jamoma::Registry::instance().try_attach_loader(jamoma::kAbiVersion));
    REQUIRE(jamoma::Registry::instance().loader_attached());
}

/** The missing-loader warning is claimed by exactly one caller in the process, however many externals ask. */
TEST_CASE("claim_missing_loader_warning is granted once")
{
    jamoma::RegistryTestAccess::forget_loader();
    REQUIRE(jamoma::Registry::instance().claim_missing_loader_warning());
    REQUIRE_FALSE(jamoma::Registry::instance().claim_missing_loader_warning());
    REQUIRE_FALSE(jamoma::Registry::instance().claim_missing_loader_warning());
}

/** With the loader attached there is nothing to warn about, and the claim is refused. */
TEST_CASE("claim_missing_loader_warning is refused when the loader attached")
{
    jamoma::RegistryTestAccess::forget_loader();
    jamoma::Registry::instance().attach_loader();
    REQUIRE_FALSE(jamoma::Registry::instance().claim_missing_loader_warning());
}

/** Attaching the loader twice changes nothing the second time. */
TEST_CASE("attach_loader is idempotent")
{
    const std::uint64_t id = jamoma::Registry::instance().instance_id();
    jamoma::Registry::instance().attach_loader();
    jamoma::Registry::instance().attach_loader();
    REQUIRE(jamoma::Registry::instance().loader_attached());
    REQUIRE(jamoma::Registry::instance().instance_id() == id);
}
