// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.namespace_menu.cpp
 * @brief j.namespace_menu: a native menu of the namespace, to choose an address from.
 *
 * `j.namespace_menu [input|output]`. `bang` opens the menu at the mouse: the nodes of the namespace in submenus that follow their addresses;
 * for an input parameters and returns, for an output parameters and messages, without an argument all three. `@filter video` or `@filter audio`
 * lists only the ports (`@tags video`; `j.in~` and `j.out~`, which need no tag), whatever the argument; the default `none` lists everything. The chosen address leaves the left
 * outlet; closing the menu in any other way sends nothing. `set <address>` says which item has the tick. For patches and tests, `menu:list`
 * answers every item as `menu:item <address> <ticked>` on the dump outlet and `menu:choose <address>` chooses one without opening the menu.
 */

#include "c74_min.h"
#include "jgraphics.h"
#include "jpatcher_api.h"

#include <string>
#include <vector>

#include "jamoma/namespace_menu.hpp"
#include "jamoma/registry.hpp"
#include "max_context.hpp"
#include "max_queries.hpp"

using namespace c74::min;

/** The j.namespace_menu external. */
class j_namespace_menu : public c74::min::object<j_namespace_menu> {
public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: `input` or `output` (anything else lists everything). */
    explicit j_namespace_menu(const atoms& args = {})
    {
        if (!args.empty() && args[0].type() == message_type::symbol_argument) {
            const std::string use = static_cast<symbol>(args[0]).c_str();
            use_ = use == "input" ? jamoma::MenuUse::Input : use == "output" ? jamoma::MenuUse::Output : jamoma::MenuUse::All;
        }
    }

    inlet<> input{this, "(bang) open the menu, (set) the ticked address"};  /**< The inlet. */
    outlet<> chosen_out{this, "(symbol) the chosen address"};              /**< Outlet 0. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump"};             /**< Outlet 1: the dump outlet. */

    /** Which ports are listed: `none` (everything, the default), `video` (what is tagged `video`) or `audio` (`j.in~` and `j.out~`). */
    attribute<symbol> filter{this, "filter", "none", description{"Lists only the ports of video or audio: none, video or audio."}, setter{MIN_FUNCTION {
        const std::string wanted = args.empty() ? "" : static_cast<symbol>(args[0]).c_str();
        if (wanted != "none" && wanted != "video" && wanted != "audio") {
            cerr << "filter: " << wanted << " is not none, video or audio" << endl;
            return {symbol("none")};
        }
        return args;
    }}};

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        return {};
    }};

    /** Which address has the tick. */
    message<> set{this, "set", MIN_FUNCTION {
        current_ = args.empty() ? std::string() : std::string(static_cast<symbol>(args[0]).c_str());
        return {};
    }};

    /** Opens the menu. */
    message<threadsafe::yes> bang{this, "bang", MIN_FUNCTION {
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this] { open(); });
        return {};
    }};

    /** `menu:list`: answers `menu:item <address> <ticked>` for every item, in the order of the menu. */
    message<> menu_list{this, "menu:list", MIN_FUNCTION {
        for (const std::string& address : addresses(lines())) {
            c74::max::t_atom a[2];
            c74::max::atom_setsym(&a[0], c74::max::gensym(address.c_str()));
            c74::max::atom_setlong(&a[1], address == current_ ? 1 : 0);
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("menu:item"), 2, a);
        }
        return {};
    }};

    /** `menu:choose <address>`: does what choosing the item of that address does (nothing for an address that is not in the menu). */
    message<> menu_choose{this, "menu:choose", MIN_FUNCTION {
        if (args.empty()) {
            return {};
        }
        const std::string wanted = static_cast<symbol>(args[0]).c_str();
        for (const std::string& address : addresses(lines())) {
            if (address == wanted) {
                choose(address);
                break;
            }
        }
        return {};
    }};

private:
    /** @return The menu as it is now. */
    std::vector<jamoma::MenuNode> lines() { return jamoma::namespace_menu(jamoma::Registry::instance().names(), use_, menu_filter()); }

    /** @return The filter as the attribute says. */
    jamoma::MenuFilter menu_filter()
    {
        const std::string name = static_cast<symbol>(filter.get()).c_str();
        return name == "video" ? jamoma::MenuFilter::Video : name == "audio" ? jamoma::MenuFilter::Audio : jamoma::MenuFilter::None;
    }

    /** @return The addresses of all items, in the order of the menu. @param lines The menu. */
    static std::vector<std::string> addresses(const std::vector<jamoma::MenuNode>& lines)
    {
        std::vector<std::string> found;
        for (const jamoma::MenuNode& line : lines) {
            if (line.children.empty()) {
                found.push_back(line.address);
            } else {
                const std::vector<std::string> below = addresses(line.children);
                found.insert(found.end(), below.begin(), below.end());
            }
        }
        return found;
    }

    /**
     * Fills a menu. @param menu The menu. @param lines Its lines. @param items Gets the address of every item added: item number n is at n - 1.
     */
    void fill(c74::max::t_jpopupmenu* menu, const std::vector<jamoma::MenuNode>& lines, std::vector<std::string>& items) const
    {
        for (const jamoma::MenuNode& line : lines) {
            if (line.children.empty()) {
                items.push_back(line.address);
                c74::max::jpopupmenu_additem(menu, static_cast<int>(items.size()), line.label.c_str(), nullptr, line.address == current_ ? 1 : 0, 0, nullptr);
            } else {
                c74::max::t_jpopupmenu* below = c74::max::jpopupmenu_create();
                fill(below, line.children, items);
                c74::max::jpopupmenu_addsubmenu(menu, line.label.c_str(), below, 0);
                c74::max::jpopupmenu_destroy(below); // the menu has taken a copy
            }
        }
    }

    /** Shows the menu at the mouse and sends what is chosen. */
    void open()
    {
        std::vector<std::string> items;
        c74::max::t_jpopupmenu* menu = c74::max::jpopupmenu_create();
        fill(menu, lines(), items);
        if (items.empty()) {
            c74::max::jpopupmenu_additem(menu, 1, "nothing to choose", nullptr, 0, 1, nullptr);
        }
        int x = 0, y = 0;
        c74::max::jmouse_getposition_global(&x, &y);
        c74::max::t_pt point{};
        point.x = x;
        point.y = y;
        const std::weak_ptr<int> alive = alive_.weak(); // the menu runs its own event loop: this object may be deleted meanwhile
        const int choice = c74::max::jpopupmenu_popup(menu, point, 0);
        c74::max::jpopupmenu_destroy(menu);
        if (!alive.expired() && choice >= 1 && choice <= static_cast<int>(items.size())) {
            choose(items[static_cast<std::size_t>(choice - 1)]);
        }
    }

    /** Ticks an address and sends it out. @param address The address. */
    void choose(const std::string& address)
    {
        current_ = address;
        chosen_out.send(atoms{symbol(address)});
    }

    jamoma::MenuUse use_ = jamoma::MenuUse::All; /**< What is listed. */
    std::string current_;                        /**< The address with the tick. */
    jamoma_max::Alive alive_;                    /**< Lets calls see that the object is gone. */
};

MIN_EXTERNAL(j_namespace_menu);
