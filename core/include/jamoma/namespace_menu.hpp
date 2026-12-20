// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file namespace_menu.hpp
 * @brief The menu of the namespace, as `j.namespace_menu` shows it: what can be chosen, in submenus that follow the addresses.
 */

#pragma once

#include <string>
#include <vector>

#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"

namespace jamoma {

/** What the chosen address is for, which decides what is listed. */
enum class MenuUse {
    All,   /**< Parameters, messages and returns. */
    Input, /**< Something to listen to: parameters and returns. */
    Output /**< Something to send to: parameters and messages. */
};

/** Which nodes are listed: the ports of the models that take or give video (by their tag) or audio (by what they are). */
enum class MenuFilter {
    None,  /**< Everything (the default). */
    Video, /**< Only the nodes tagged `video`: the `j.in` and `j.out` marked `@tags video`. */
    Audio  /**< Only the audio ports: `j.in~` and `j.out~` (`audio/in.1`, `audio/out.L` and so on), which are audio by definition and need no tag. */
};

/** A line of the menu: an item that can be chosen, or a submenu. */
struct MenuNode {
    std::string label;              /**< The name shown (with `.n` for an instance). */
    std::string address;            /**< The absolute address an item stands for; empty for a submenu. */
    std::vector<MenuNode> children; /**< The lines of a submenu; empty for an item. */
};

/**
 * @brief Builds the menu of the namespace.
 *
 * The first level is the nodes below the root. A node with nodes below it that are listed is a submenu; if it can be chosen itself it is the
 * first item of that submenu. A node that can be chosen and has nothing listed below it is an item. Other nodes are left out. Names are in
 * alphabetical order (upper and lower case alike), instances of a name in numerical order.
 * @param ns The namespace.
 * @param use What is listed.
 * @param filter Which ports; `video` needs the tag `video`, `audio` the node to be a `j.in~` or `j.out~`; with a filter the nodes are chosen by the tag alone and `use` makes no difference (the ports are returns, which an output use would hide).
 * @return The lines of the first level.
 */
JAMOMA_API std::vector<MenuNode> namespace_menu(const Namespace& ns, MenuUse use, MenuFilter filter = MenuFilter::None);

} // namespace jamoma
