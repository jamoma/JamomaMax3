// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file registry.hpp
 * @brief The process-wide registry: the one place all externals share state.
 */

#pragma once

#include <atomic>
#include <cstdint>

#include "jamoma/export.hpp"
#include "jamoma/model.hpp"
#include "jamoma/namespace.hpp"

namespace jamoma {

/**
 * @brief The registry that every external in a Max process shares.
 *
 * It lives in the shared core library, so there is exactly one instance per
 * process however many externals link to the library. The start-up loader
 * attaches to it when Max launches; externals work without the loader too.
 */
class JAMOMA_API Registry {
public:
    /**
     * @brief The one registry of this process.
     *
     * The registry is created on first use and deliberately never destroyed, so externals that unsubscribe while
     * Max quits (after ordinary static destruction) always find it intact.
     * @return A reference that stays valid until the process ends.
     */
    static Registry& instance() noexcept;

    /** @return The process-wide namespace tree. */
    Namespace& names() noexcept { return names_; }

    /** @return The map from patchers to the models in them. */
    ContextMap& contexts() noexcept { return contexts_; }
    /** @return The map from patchers to the views in them. */
    ViewMap& views() noexcept { return views_; }

    /**
     * @brief Identifies this load of the library in this process.
     * @return A non-zero value that never changes during the life of the registry.
     */
    std::uint64_t instance_id() const noexcept;

    /**
     * @brief Tells whether the start-up loader has attached.
     * @return True once attach_loader() has been called.
     */
    bool loader_attached() const noexcept;

    /** @brief Records that the start-up loader attached. Calling it again changes nothing. */
    void attach_loader() noexcept;

    /**
     * @brief Lets exactly one caller per process warn that the start-up loader is missing.
     *
     * Every external calls this when it starts without the loader; only the first call
     * (and only while no loader is attached) returns true, so the user sees one warning
     * however many externals are created.
     * @return True for the one caller that should log the warning; false for all others.
     */
    bool claim_missing_loader_warning() noexcept;

    /**
     * @brief Attaches the start-up loader if it was built against this library's ABI.
     * @param caller_abi The ABI version the loader was built with (jamoma::kAbiVersion).
     * @return True if the loader is now attached; false if the ABI differs, in which case nothing is attached.
     */
    bool try_attach_loader(int caller_abi) noexcept;

    /**
     * @brief Checks that a caller was built against this library's binary interface.
     * @param caller_abi The ABI version the caller was built with.
     * @return True if it equals abi_version().
     */
    static bool check_abi(int caller_abi) noexcept;

    Registry(const Registry&) = delete;            /**< A registry is never copied. */
    Registry& operator=(const Registry&) = delete; /**< A registry is never assigned. */

private:
    /** The unit tests put the loader state back to its start with this; the library itself never does. */
    friend struct RegistryTestAccess;

    /** Creates the registry and its instance id. Only instance() calls it. */
    Registry() noexcept;

    Namespace names_;                        /**< The process-wide namespace tree. */
    ContextMap contexts_;                    /**< The patcher-to-model map. */
    ViewMap views_;                          /**< The patcher-to-view map. */
    std::uint64_t id_;                       /**< The instance id. */
    std::atomic<bool> loader_attached_{false}; /**< Whether the start-up loader attached. */
    std::atomic<bool> missing_loader_warned_{false}; /**< Whether a caller has claimed the missing-loader warning. */
};

} // namespace jamoma
