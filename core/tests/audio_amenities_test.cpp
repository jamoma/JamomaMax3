// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_amenities_test.cpp
 * @brief Tests of the audio controls a model gets: audio/mute, audio/bypass, audio/mix and audio/gain.
 */

#include "jamoma/audio/amenities.hpp"

#include "jamoma/address.hpp"
#include "jamoma/audio/ports.hpp"
#include "jamoma/data.hpp"
#include "jamoma/namespace.hpp"
#include "jamoma/preset.hpp"

#include "manual_clock.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <array>
#include <atomic>
#include <chrono>
#include <thread>
#include <vector>

using jamoma::Address;
using jamoma::Atom;
using jamoma::Data;
using jamoma::Value;
using jamoma::audio::AudioAmenities;
using jamoma::audio::AudioInput;
using jamoma::audio::AudioOutput;

namespace {

/** A namespace with the controls of a model at /m. */
struct Rig {
    jamoma::Namespace ns;
    std::array<ManualClock, 4> clocks;
    AudioInput in;
    AudioOutput out;
    AudioAmenities amenities{ns, Address::parse("/m"), {&clocks[0], &clocks[1], &clocks[2], &clocks[3]}};

    /** @param name A control, such as gain. @return The parameter, or null. */
    Data* parameter(const std::string& name) const
    {
        jamoma::Node* node = ns.lookup(Address::parse("/m/audio/" + name));
        return node != nullptr ? dynamic_cast<Data*>(node->object()) : nullptr;
    }

    /** @return Which controls exist. */
    std::vector<bool> has() const
    {
        return {parameter("mute") != nullptr, parameter("bypass") != nullptr, parameter("mix") != nullptr, parameter("gain") != nullptr};
    }

    /** Lets time pass. @param ms How long. */
    void advance(double ms)
    {
        for (double t = 0.0; t < ms; t += 1.0) { // together, in small steps
            for (ManualClock& c : clocks) {
                c.advance(1.0);
            }
        }
    }

    /** @param o A port. @param name An attribute. @return It as a number. */
    static double number(const Data& o, const char* name) { return o.get_attribute(name)->at(0).as_double(); }
};

} // namespace

/** Audio amenities follow the ports. */
TEST_CASE("audio_amenities_follow_the_ports", "[audio]")
{
    Rig r;
    CHECK(r.has() == std::vector<bool>{false, false, false, false});
    {
        const auto in = r.ns.subscribe(Address::parse("/m/audio/in"), r.in);
        CHECK(r.has() == std::vector<bool>{true, false, false, false});
        {
            const auto out = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
            CHECK(r.has() == std::vector<bool>{true, true, true, true});
        }
        CHECK(r.has() == std::vector<bool>{true, false, false, false});
    }
    CHECK(r.has() == std::vector<bool>{false, false, false, false});
    const auto out = r.ns.subscribe(Address::parse("/m/audio/out"), r.out);
    CHECK(r.has() == std::vector<bool>{true, false, false, true});
}

/** Audio amenities of ports that are there already. */
TEST_CASE("audio_amenities_of_ports_that_are_there_already", "[audio]")
{
    jamoma::Namespace ns;
    AudioOutput out;
    const auto sub = ns.subscribe(Address::parse("/m/audio/out.L"), out);
    AudioAmenities amenities(ns, Address::parse("/m"), {nullptr, nullptr, nullptr, nullptr});
    CHECK(ns.lookup(Address::parse("/m/audio/gain")) != nullptr);
}

/** Audio amenities types ranges and defaults. */
TEST_CASE("audio_amenities_types_ranges_and_defaults", "[audio]")
{
    Rig r;
    const auto in = r.ns.subscribe(Address::parse("/m/audio/in"), r.in);
    const auto out = r.ns.subscribe(Address::parse("/m/audio/out"), r.out);
    for (const char* name : {"mute", "bypass", "mix", "gain"}) {
        INFO(name);
        Data* p = r.parameter(name);
        REQUIRE(p != nullptr);
        CHECK(p->service() == jamoma::Service::Parameter);
        CHECK(p->tags() == std::vector<std::string>{"generic"});
        CHECK(p->ramp_drive() == "max");
        CHECK(p->initialized());
    }
    CHECK(r.parameter("mute")->type() == jamoma::DataType::Boolean);
    CHECK(r.parameter("bypass")->type() == jamoma::DataType::Boolean);
    CHECK(r.parameter("mix")->range() == Value{0.0, 100.0});
    CHECK(r.parameter("mix")->clipmode() == jamoma::ClipMode::Both);
    CHECK(r.parameter("mix")->value() == Value{100.0});
    CHECK(r.parameter("gain")->range() == Value{-96.0, 12.0});
    CHECK(r.parameter("gain")->clipmode() == jamoma::ClipMode::Low);
    CHECK(r.parameter("gain")->dataspace() == "gain");
    CHECK(r.parameter("gain")->unit() == "dB");
    CHECK(r.parameter("gain")->value() == Value{0.0});
}

/** Audio amenities reach the ports of their model only. */
TEST_CASE("audio_amenities_reach_the_ports_of_their_model_only", "[audio]")
{
    Rig r;
    AudioInput other_in;
    AudioOutput other_out, nested;
    const auto in = r.ns.subscribe(Address::parse("/m/audio/in.L"), r.in);
    const auto out = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    const auto a = r.ns.subscribe(Address::parse("/n/audio/in.L"), other_in);
    const auto b = r.ns.subscribe(Address::parse("/n/audio/out.L"), other_out);
    const auto c = r.ns.subscribe(Address::parse("/m/sub/audio/out.L"), nested);
    r.parameter("mute")->command({1});
    CHECK(Rig::number(r.in, "mute") == 1.0);
    CHECK(Rig::number(r.out, "mute") == 1.0);
    r.parameter("bypass")->command({1});
    CHECK(Rig::number(r.in, "bypass") == 1.0);
    r.parameter("mix")->command({25.0});
    CHECK(Rig::number(r.out, "mix") == 25.0);
    r.parameter("gain")->command({-6.0});
    CHECK(Rig::number(r.out, "gain") == Catch::Approx(0.501187).margin(1e-6));
    r.parameter("gain")->command({100.0, Atom(std::string("midigain"))});
    CHECK(Rig::number(r.out, "gain") == Catch::Approx(1.0));
    r.parameter("gain")->command({-96.0});
    CHECK(Rig::number(r.out, "gain") == Catch::Approx(0.0).margin(1e-6));
    r.parameter("gain")->command({20.0}); // only the lower end is clipped
    CHECK(Rig::number(r.out, "gain") == Catch::Approx(10.0));
    for (const Data* other : {static_cast<const Data*>(&other_out), static_cast<const Data*>(&nested)}) {
        CHECK(Rig::number(*other, "mute") == 0.0);
        CHECK(Rig::number(*other, "gain") == 1.0);
        CHECK(Rig::number(*other, "mix") == 100.0);
    }
    CHECK(Rig::number(other_in, "mute") == 0.0);
}

/** Audio amenities a new port takes the current values. */
TEST_CASE("audio_amenities_a_new_port_takes_the_current_values", "[audio]")
{
    Rig r;
    const auto out = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    r.parameter("gain")->command({-6.0});
    AudioOutput later;
    const auto sub = r.ns.subscribe(Address::parse("/m/audio/out.R"), later);
    CHECK(Rig::number(later, "gain") == Catch::Approx(0.501187).margin(1e-6));
}

/** Audio amenities ramps arrive. */
TEST_CASE("audio_amenities_ramps_arrive", "[audio]")
{
    Rig r;
    const auto out = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    std::vector<double> seen;
    const auto watch = r.out.observe("gain", [&seen](const Value& v) { seen.push_back(v[0].as_double()); });
    r.parameter("gain")->command({-12.0, Atom(std::string("ramp")), 100.0});
    r.advance(200.0);
    REQUIRE(seen.size() >= 5);
    for (std::size_t i = 1; i < seen.size(); ++i) {
        CHECK(seen[i] <= seen[i - 1]);
    }
    CHECK(seen.back() == Catch::Approx(0.251189).margin(1e-6));
}

/** Audio amenities presets store and recall. */
TEST_CASE("audio_amenities_presets_store_and_recall", "[audio]")
{
    Rig r;
    const auto in = r.ns.subscribe(Address::parse("/m/audio/in.L"), r.in);
    auto out = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    jamoma::PresetManager presets(r.ns, Address::parse("/m"));
    r.parameter("gain")->command({-6.0});
    r.parameter("mix")->command({50.0});
    REQUIRE(presets.new_preset("one"));
    r.parameter("gain")->command({0.0});
    r.parameter("mix")->command({100.0});
    presets.recall("one");
    CHECK(Rig::number(r.out, "mix") == 50.0);
    CHECK(Rig::number(r.out, "gain") == Catch::Approx(0.501187).margin(1e-6));
    out = jamoma::Subscription(); // without an output two of the controls are gone: the preset still loads
    CHECK_NOTHROW(presets.recall("one"));
    CHECK(r.parameter("gain") == nullptr);
}

/** Audio amenities leave with their owner. */
TEST_CASE("audio_amenities_leave_with_their_owner", "[audio]")
{
    jamoma::Namespace ns;
    ManualClock clock;
    AudioOutput out;
    const auto sub = ns.subscribe(Address::parse("/m/audio/out"), out);
    {
        AudioAmenities amenities(ns, Address::parse("/m"), {&clock, &clock, &clock, &clock});
        jamoma::Node* node = ns.lookup(Address::parse("/m/audio/gain"));
        REQUIRE(node != nullptr);
        dynamic_cast<Data*>(node->object())->command({-12.0, Atom(std::string("ramp")), 100.0});
    }
    CHECK(ns.lookup(Address::parse("/m/audio/gain")) == nullptr);
    clock.advance(500.0); // a pending tick finds nobody
}

/** A ramp of one control, and commands to another, leave a running ramp alone. */
TEST_CASE("audio_amenities_two_ramps_run_together", "[audio]")
{
    Rig r;
    const auto in = r.ns.subscribe(Address::parse("/m/audio/in.L"), r.in);
    const auto out = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    r.parameter("gain")->command({-12.0, Atom(std::string("ramp")), 1000.0});
    r.parameter("mix")->command({50.0, Atom(std::string("ramp")), 1000.0});
    r.advance(500.0);
    r.parameter("mix")->command({80.0}); // a plain command during the gain ramp
    r.parameter("mute")->command({0});
    r.advance(3000.0);
    CHECK(r.parameter("gain")->value()[0].as_double() == Catch::Approx(-12.0));
    CHECK_FALSE(r.parameter("gain")->ramp_running());
    CHECK(Rig::number(r.out, "gain") == Catch::Approx(0.251189).margin(1e-6));
    CHECK(Rig::number(r.out, "mix") == 80.0);
}

/** A port cannot go while the controls are telling it a value. */
TEST_CASE("audio_amenities_a_port_stays_while_it_is_told", "[audio]")
{
    Rig r;
    AudioOutput port;
    auto sub = r.ns.subscribe(Address::parse("/m/audio/out.L"), port);
    std::atomic<bool> armed{false};
    std::atomic<bool> left{false};
    bool left_while_told = false;
    std::thread deleter;
    const auto watch = port.observe("gain", [&](const Value&) {
        if (armed.exchange(false)) {
            deleter = std::thread([&] {
                sub = jamoma::Subscription(); // what happens before the port is destroyed
                left = true;
            });
            std::this_thread::sleep_for(std::chrono::milliseconds(200));
            left_while_told = left;
        }
    });
    armed = true;
    r.parameter("gain")->command({-6.0});
    REQUIRE(deleter.joinable());
    deleter.join();
    CHECK_FALSE(left_while_told);
    CHECK(left.load());
}

/** Controls made again, as when a model moves below a parent, keep their values, also those whose ports come later. */
TEST_CASE("audio_amenities_keep_their_values_when_made_again", "[audio]")
{
    Rig r;
    auto entering = r.ns.subscribe(Address::parse("/m/audio/in.L"), r.in); // mix needs both kinds
    auto sub = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    REQUIRE(r.parameter("mix") != nullptr);
    r.parameter("gain")->command({-20.0});
    r.parameter("mix")->command({40.0});
    const AudioAmenities::Levels levels = r.amenities.levels();
    sub = jamoma::Subscription();
    entering = jamoma::Subscription();
    AudioAmenities again(r.ns, Address::parse("/p/m"), {nullptr, nullptr, nullptr, nullptr}, levels);
    CHECK(again.levels()[3].has_value()); // waiting for a port
    AudioOutput port;
    AudioInput other;
    const auto moved_in = r.ns.subscribe(Address::parse("/p/m/audio/in.L"), other);
    const auto moved = r.ns.subscribe(Address::parse("/p/m/audio/out.L"), port);
    CHECK(Rig::number(port, "gain") == Catch::Approx(0.1).margin(1e-6));
    CHECK(Rig::number(port, "mix") == 40.0);
}
