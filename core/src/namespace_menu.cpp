// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file namespace_menu.cpp
 * @brief The menu of the namespace (see namespace_menu.hpp).
 */

#include "jamoma/namespace_menu.hpp"

#include <algorithm>
#include <cctype>
#include <cstddef>
#include <map>

#include "jamoma/audio/ports.hpp"
#include "jamoma/data.hpp"

namespace jamoma {

namespace {

/** A node on the way to something listed. */
struct Branch {
    std::string address;                     /**< Its address if it can be chosen, else empty. */
    std::map<std::string, Branch> branches;  /**< The nodes below it, by label. */
};

/** What a label is sorted by. */
struct SortKey {
    std::string folded;      /**< The name in lower case. */
    std::string name;        /**< The name. */
    bool numbered;           /**< Whether the instance is a number. */
    unsigned long long number; /**< The number of the instance (0 without one). */
    std::string instance;    /**< The instance as written. */
};

/** @param label A name, with `.instance` if it has one. @return What it is sorted by. */
SortKey sort_key(const std::string& label)
{
    const std::size_t dot = label.rfind('.');
    SortKey key{{}, label.substr(0, dot), false, 0, dot == std::string::npos ? std::string() : label.substr(dot + 1)};
    for (char c : key.name) {
        key.folded += static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
    }
    key.numbered = !key.instance.empty() && key.instance.size() < 19 &&
                   std::all_of(key.instance.begin(), key.instance.end(), [](unsigned char c) { return std::isdigit(c) != 0; });
    if (key.numbered) {
        key.number = std::stoull(key.instance);
    }
    return key;
}

/** @param a A label. @param b Another. @return True if `a` comes first. */
bool comes_before(const std::string& a, const std::string& b)
{
    const SortKey x = sort_key(a), y = sort_key(b);
    if (x.folded != y.folded) {
        return x.folded < y.folded;
    }
    if (x.name != y.name) {
        return x.name < y.name;
    }
    if (x.numbered && y.numbered && x.number != y.number) {
        return x.number < y.number;
    }
    return x.instance < y.instance;
}

/** @param branches Nodes by label. @return Their lines, in order. */
std::vector<MenuNode> lines_of(const std::map<std::string, Branch>& branches)
{
    std::vector<MenuNode> lines;
    for (const auto& [label, branch] : branches) {
        if (branch.branches.empty()) {
            lines.push_back({label, branch.address, {}});
            continue;
        }
        MenuNode submenu{label, {}, lines_of(branch.branches)};
        if (!branch.address.empty()) {
            submenu.children.insert(submenu.children.begin(), {label, branch.address, {}});
        }
        lines.push_back(std::move(submenu));
    }
    std::sort(lines.begin(), lines.end(), [](const MenuNode& a, const MenuNode& b) { return comes_before(a.label, b.label); });
    return lines;
}

/** @param service A service. @param use What the menu is for. @return True if such a node can be chosen. */
bool listed(Service service, MenuUse use)
{
    return use == MenuUse::All || (use == MenuUse::Input ? service != Service::Message : service != Service::Return);
}

/** @param data A node. @param filter The filter. @return True for a node that is an audio port (`audio` filter) or is tagged `video` (`video` filter). */
bool passes(const Data& data, MenuFilter filter)
{
    if (filter == MenuFilter::Audio) {
        return dynamic_cast<const audio::AudioInput*>(&data) != nullptr || dynamic_cast<const audio::AudioOutput*>(&data) != nullptr;
    }
    const auto tags = data.tags();
    return std::find(tags.begin(), tags.end(), "video") != tags.end();
}

} // namespace

std::vector<MenuNode> namespace_menu(const Namespace& ns, MenuUse use, MenuFilter filter)
{
    Branch root;
    ns.visit_below(Address::parse("/"), [&root, use, filter](const std::string& relative, const std::string&, const std::string&, Object* object) {
        const auto* data = dynamic_cast<const Data*>(object);
        if (data == nullptr || (filter == MenuFilter::None ? !listed(data->service(), use) : !passes(*data, filter))) {
            return;
        }
        Branch* branch = &root;
        for (std::size_t start = 0; start <= relative.size();) {
            const std::size_t slash = std::min(relative.find('/', start), relative.size());
            branch = &branch->branches[relative.substr(start, slash - start)];
            start = slash + 1;
        }
        branch->address = "/" + relative;
    });
    return lines_of(root.branches);
}

} // namespace jamoma
