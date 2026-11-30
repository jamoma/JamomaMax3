// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file inspector.hpp
 * @brief The inspector: the attributes of one parameter, message or return as rows, each with its possible values where they are fixed.
 */

#pragma once

#include <functional>
#include <memory>
#include <string>
#include <string_view>
#include <vector>

#include "jamoma/address.hpp"
#include "jamoma/atom.hpp"
#include "jamoma/data.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"

namespace jamoma {

/** One attribute as the inspector shows it. */
struct InspectorRow {
    std::string name;                 /**< The attribute. */
    Value value;                      /**< What it holds now (may be empty). */
    std::vector<std::string> choices; /**< What it may hold, for an attribute with a fixed set of values; else empty. */
};

/**
 * @param data A data object. @param attribute An attribute name.
 * @return The values the attribute may hold: for `type`, `clipmode`, `dataspace`, `unit` (those of the dataspace of the object),
 * `ramp/drive` and `ramp/function`; empty for any other.
 */
JAMOMA_API std::vector<std::string> attribute_choices(const Data& data, std::string_view attribute);

/**
 * @brief Follows the node at an address and tells what its attributes hold.
 *
 * The callback runs on the thread that made the change; it may destroy the inspector. rows() reads the node as it is, so call it on the main
 * thread.
 */
class JAMOMA_API Inspector {
public:
    /** @param ns The namespace (it must outlive the inspector). @param on_change Called when the node or one of its attributes changed. */
    Inspector(Namespace& ns, std::function<void()> on_change);
    ~Inspector();
    Inspector(const Inspector&) = delete;            /**< An inspector is never copied. */
    Inspector& operator=(const Inspector&) = delete; /**< An inspector is never assigned. */

    /** @brief Follows another node; the empty address follows nothing. @param address The absolute address. */
    void set_address(const Address& address);
    /** @return The address that is followed. */
    Address address() const;
    /** @return True while there is a parameter, message or return at the address. */
    bool present() const;
    /** @return The attributes of the node, the value first; empty while there is none. */
    std::vector<InspectorRow> rows() const;
    /** @return The address, followed by ` (gone)` while there is no node; `no address` without one. */
    std::string title() const;

private:
    struct State;                  /**< The state, shared weakly with the observers. */
    std::shared_ptr<State> state_; /**< The state. */
};

} // namespace jamoma
