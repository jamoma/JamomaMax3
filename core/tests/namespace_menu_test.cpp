// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file namespace_menu_test.cpp
 * @brief Unit tests for the menu of the namespace.
 */

#include <catch2/catch_test_macros.hpp>

#include <memory>
#include <string>
#include <vector>

#include "jamoma/data.hpp"
#include "jamoma/audio/ports.hpp"
#include "jamoma/model.hpp"
#include "jamoma/namespace_menu.hpp"

using jamoma::Address;
using jamoma::Data;
using jamoma::MenuNode;
using jamoma::MenuUse;
using jamoma::Service;

namespace {

/** A namespace with some data objects. */
struct Rig {
    jamoma::Namespace ns;                            /**< The namespace. */
    std::vector<std::unique_ptr<Data>> data;         /**< The data objects. */
    std::vector<jamoma::Subscription> subscriptions; /**< Their registrations. */

    /** Adds a data object. @param address Where. @param service Its service. */
    void add(const std::string& address, Service service = Service::Parameter)
    {
        data.push_back(std::make_unique<Data>(service));
        subscriptions.push_back(ns.subscribe(Address::parse(address), *data.back()));
    }

    /** @return The menu written out as `label=address` and `label[...]`, separated by spaces. @param use What is listed. */
    std::string menu(MenuUse use = MenuUse::All, jamoma::MenuFilter filter = jamoma::MenuFilter::None) const
    {
        return write(jamoma::namespace_menu(ns, use, filter));
    }

    /** @return Lines written out. @param lines The lines. */
    static std::string write(const std::vector<MenuNode>& lines)
    {
        std::string text;
        for (const MenuNode& line : lines) {
            if (!text.empty()) {
                text += " ";
            }
            text += line.label + (line.children.empty() ? "=" + line.address : "[" + write(line.children) + "]");
        }
        return text;
    }
};

} // namespace

/** Submenus follow the parts of the addresses and items carry the absolute address. */
TEST_CASE("namespace menu follows the addresses")
{
    Rig r;
    r.add("/degrade/audio/gain");
    r.add("/degrade/bitdepth");
    CHECK(r.menu() == "degrade[audio[gain=/degrade/audio/gain] bitdepth=/degrade/bitdepth]");
}

/** An input offers parameters and returns while an output offers parameters and messages. */
TEST_CASE("namespace menu lists what can be used")
{
    Rig r;
    r.add("/m/level");
    r.add("/m/go", Service::Message);
    r.add("/m/meter", Service::Return);
    r.add("/only/go", Service::Message);
    CHECK(r.menu() == "m[go=/m/go level=/m/level meter=/m/meter] only[go=/only/go]");
    CHECK(r.menu(MenuUse::Input) == "m[level=/m/level meter=/m/meter]");
    CHECK(r.menu(MenuUse::Output) == "m[go=/m/go level=/m/level] only[go=/only/go]");
}

/** A node with a value and nodes below it comes first in its own submenu. */
TEST_CASE("namespace menu puts a node before the nodes below it")
{
    Rig r;
    r.add("/m/threshold");
    r.add("/m/threshold/active");
    r.add("/m/out", Service::Return);
    r.add("/m/out/reset", Service::Message);
    CHECK(r.menu() == "m[out[out=/m/out reset=/m/out/reset] threshold[threshold=/m/threshold active=/m/threshold/active]]");
    CHECK(r.menu(MenuUse::Input) == "m[out=/m/out threshold[threshold=/m/threshold active=/m/threshold/active]]");
}

/** Names are sorted without regard to case and instances by their number. */
TEST_CASE("namespace menu sorts names and instances")
{
    Rig r;
    r.add("/m/band.10");
    r.add("/m/band.2");
    r.add("/m/Zoom");
    r.add("/m/mix");
    CHECK(r.menu() == "m[band.2=/m/band.2 band.10=/m/band.10 mix=/m/mix Zoom=/m/Zoom]");
}

/** Without anything to choose the menu is empty. */
TEST_CASE("namespace menu of an empty namespace is empty")
{
    Rig r;
    CHECK(r.menu().empty());
    jamoma::Model model(r.ns, Address::parse("/m"));
    CHECK(r.menu(MenuUse::Input).find("m[") == std::string::npos);
}

/** The filter lists only the video ports (by tag) or the audio ports (by what they are), whatever the use is; none lists everything. */
TEST_CASE("namespace menu filters video and audio ports")
{
    Rig r;
    r.add("/m/level");
    r.add("/m/video/in.1", Service::Return);
    r.add("/m/video/out.1", Service::Return);
    r.data[1]->set_tags({"video"});
    r.data[2]->set_tags({"video"});
    jamoma::audio::AudioInput audio_in;
    jamoma::audio::AudioOutput audio_out;
    const auto in_registration = r.ns.subscribe(Address::parse("/m/audio/in.L"), audio_in);
    const auto out_registration = r.ns.subscribe(Address::parse("/m/audio/out.1"), audio_out);
    CHECK(r.menu(MenuUse::All, jamoma::MenuFilter::Video) == "m[video[in.1=/m/video/in.1 out.1=/m/video/out.1]]");
    CHECK(r.menu(MenuUse::Output, jamoma::MenuFilter::Video) == "m[video[in.1=/m/video/in.1 out.1=/m/video/out.1]]");
    CHECK(r.menu(MenuUse::Input, jamoma::MenuFilter::Audio) == "m[audio[in.L=/m/audio/in.L out.1=/m/audio/out.1]]");
    CHECK(r.menu(MenuUse::All, jamoma::MenuFilter::None) == r.menu());
    CHECK(r.menu().find("level") != std::string::npos);
}
