// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file video_amenities_test.cpp
 * @brief Tests of the video controls of a model: video/mute, video/freeze and video/bypass.
 */

#include "jamoma/video/amenities.hpp"

#include "jamoma/data.hpp"
#include "jamoma/namespace.hpp"
#include "jamoma/preset.hpp"

#include <catch2/catch_test_macros.hpp>

#include <vector>

using jamoma::Address;
using jamoma::Data;
using jamoma::Value;
using jamoma::video::VideoAmenities;

namespace {

/** A namespace with the controls of the model /m, and a tagged input and output to register. */
struct Rig {
    jamoma::Namespace ns;                      /**< The namespace. */
    Data in{jamoma::Service::Return};          /**< A video input. */
    Data out{jamoma::Service::Return};         /**< A video output. */
    VideoAmenities amenities{ns, Address::parse("/m")}; /**< The controls under test. */

    /** Tags the two ports as video. */
    Rig()
    {
        in.set_tags({"video"});
        out.set_tags({"video"});
    }
    /** @param name A control. @return Its parameter, or null. */
    Data* parameter(const char* name) const
    {
        jamoma::Node* node = ns.lookup(Address::parse(std::string("/m/video/") + name));
        return node != nullptr ? dynamic_cast<Data*>(node->object()) : nullptr;
    }
    /** @return Which of mute, freeze and bypass exist. */
    std::vector<bool> has() const { return {parameter("mute") != nullptr, parameter("freeze") != nullptr, parameter("bypass") != nullptr}; }
};

} // namespace

/** Video amenities follow the ports. */
TEST_CASE("video_amenities_follow_the_ports", "[video]")
{
    Rig r;
    CHECK(r.has() == std::vector<bool>{false, false, false});
    {
        const auto in = r.ns.subscribe(Address::parse("/m/video/in.1"), r.in);
        const auto out = r.ns.subscribe(Address::parse("/m/video/out.1"), r.out);
        CHECK(r.has() == std::vector<bool>{true, true, true});
        for (const char* name : {"mute", "freeze", "bypass"}) {
            CHECK(r.parameter(name)->type() == jamoma::DataType::Boolean);
            CHECK(r.parameter(name)->tags() == std::vector<std::string>{"generic"});
            CHECK(r.parameter(name)->value().at(0).as_double() == 0.0);
        }
    }
    CHECK(r.has() == std::vector<bool>{false, false, false});
}

/** Video amenities a source has no bypass. */
TEST_CASE("video_amenities_a_source_has_no_bypass", "[video]")
{
    Rig r;
    const auto out = r.ns.subscribe(Address::parse("/m/video/out.1"), r.out);
    CHECK(r.has() == std::vector<bool>{true, true, false});
}

/** Video amenities an input alone has all three. */
TEST_CASE("video_amenities_an_input_alone_has_all_three", "[video]")
{
    Rig r;
    const auto in = r.ns.subscribe(Address::parse("/m/video/in.1"), r.in);
    CHECK(r.has() == std::vector<bool>{true, true, true});
}

/** Video amenities untagged ports make nothing. */
TEST_CASE("video_amenities_untagged_ports_make_nothing", "[video]")
{
    Rig r;
    Data in{jamoma::Service::Return}, out{jamoma::Service::Return};
    const auto a = r.ns.subscribe(Address::parse("/m/video/in.1"), in);
    const auto b = r.ns.subscribe(Address::parse("/m/video/out.1"), out);
    CHECK(r.has() == std::vector<bool>{false, false, false});
}

/** Video amenities ports there already. */
TEST_CASE("video_amenities_ports_there_already", "[video]")
{
    jamoma::Namespace ns;
    Data out{jamoma::Service::Return};
    out.set_tags({"video"});
    const auto sub = ns.subscribe(Address::parse("/m/video/out.1"), out);
    VideoAmenities amenities(ns, Address::parse("/m"));
    CHECK(ns.lookup(Address::parse("/m/video/mute")) != nullptr);
}

/** Video amenities presets store and recall. */
TEST_CASE("video_amenities_presets_store_and_recall", "[video]")
{
    Rig r;
    const auto in = r.ns.subscribe(Address::parse("/m/video/in.1"), r.in);
    const auto out = r.ns.subscribe(Address::parse("/m/video/out.1"), r.out);
    jamoma::PresetManager presets(r.ns, Address::parse("/m"));
    r.parameter("mute")->command({1});
    r.parameter("freeze")->command({1});
    REQUIRE(presets.new_preset("one"));
    r.parameter("mute")->command({0});
    r.parameter("freeze")->command({0});
    presets.recall("one");
    CHECK(r.parameter("mute")->value().at(0).as_double() == 1.0);
    CHECK(r.parameter("freeze")->value().at(0).as_double() == 1.0);
}

/** Video amenities keep values when made again. */
TEST_CASE("video_amenities_keep_values_when_made_again", "[video]")
{
    jamoma::Namespace ns;
    Data out{jamoma::Service::Return};
    out.set_tags({"video"});
    VideoAmenities::Levels kept;
    {
        const auto sub = ns.subscribe(Address::parse("/m/video/out.1"), out);
        VideoAmenities first(ns, Address::parse("/m"));
        dynamic_cast<Data*>(ns.lookup(Address::parse("/m/video/freeze"))->object())->command({1});
        kept = first.levels();
    }
    VideoAmenities second(ns, Address::parse("/n"), kept);
    const auto sub = ns.subscribe(Address::parse("/n/video/out.1"), out);
    CHECK(dynamic_cast<Data*>(ns.lookup(Address::parse("/n/video/freeze"))->object())->value().at(0).as_double() == 1.0);
}

/** Video amenities reach their model only. */
TEST_CASE("video_amenities_reach_their_model_only", "[video]")
{
    Rig r;
    const auto a = r.ns.subscribe(Address::parse("/n/video/out.1"), r.out);
    Data nested{jamoma::Service::Return};
    nested.set_tags({"video"});
    const auto b = r.ns.subscribe(Address::parse("/m/sub/video/out.1"), nested);
    CHECK(r.has() == std::vector<bool>{false, false, false});
}
