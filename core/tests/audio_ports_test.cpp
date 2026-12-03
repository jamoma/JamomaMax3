// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_ports_test.cpp
 * @brief Tests of the audio input and output of a model: mute, bypass, mix and gain, their ramps, and the link between the two.
 */

#include "jamoma/audio/ports.hpp"
#include "jamoma/dataspace.hpp"

#include "jamoma/address.hpp"
#include "jamoma/namespace.hpp"
#include "jamoma/sender.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <algorithm>
#include <cmath>
#include <limits>
#include <memory>
#include <vector>

using jamoma::Address;
using jamoma::Value;
using jamoma::audio::AudioInput;
using jamoma::audio::AudioOutput;
using jamoma::audio::OutputLink;

namespace {

constexpr std::size_t kBlock = 64;       /**< The block size of these tests. */
constexpr double kRate = 48000.0;        /**< Their sample rate. */

/** An input and an output fed with constants: `raw` into the input, `wet` (as the algorithm's result) into the output. */
struct Pair {
    AudioInput input;
    AudioOutput output;
    double raw = 1.0;
    double wet = 0.5;
    std::vector<double> sent = std::vector<double>(kBlock);  /**< What the input sends to the algorithm. */
    std::vector<double> out = std::vector<double>(kBlock);   /**< What leaves the output. */

    explicit Pair(bool linked = true)
    {
        input.prepare(kBlock, kRate);
        output.prepare(kBlock, kRate);
        if (linked) {
            output.link(input.feed());
        }
    }

    /** One block, the input first. */
    void run()
    {
        const std::vector<double> a(kBlock, raw), b(kBlock, wet);
        const double* in = a.data();
        double* to_algorithm = sent.data();
        input.process(&in, &to_algorithm, kBlock);
        const double* from_algorithm = b.data();
        double* result = out.data();
        output.process(&from_algorithm, &result, kBlock);
    }

    /** Long enough for every ramp. @return The last sample out. */
    double settle()
    {
        for (int i = 0; i < 20; ++i) {
            run();
        }
        return out.back();
    }
};

const double kDry50 = 0.708193; /**< Equal power at 50 %: the dry gain. */
const double kWet50 = 0.706019; /**< The wet gain. */

} // namespace

/** Audio ports attributes. */
TEST_CASE("audio_ports_attributes", "[audio]")
{
    AudioInput input;
    AudioOutput output;
    CHECK(input.get_attribute("mute") == Value{0});
    CHECK(input.get_attribute("bypass") == Value{0});
    CHECK(output.get_attribute("mute") == Value{0});
    CHECK(output.get_attribute("mix") == Value{100.0});
    CHECK(output.get_attribute("gain") == Value{1.0});
    CHECK_FALSE(input.has_attribute("mix"));
    CHECK(output.has_attribute("description")); // what every node has
    std::vector<Value> seen;
    const auto watch = output.observe("gain", [&seen](const Value& v) { seen.push_back(v); });
    REQUIRE(watch);
    CHECK(output.set_attribute("gain", Value{0.25}));
    output.set_gain(0.5);
    CHECK(seen == std::vector<Value>{Value{0.25}, Value{0.5}});
    CHECK(output.set_attribute("mix", Value{-5.0}));
    CHECK(output.get_attribute("mix") == Value{0.0});
    output.set_mix(500.0);
    CHECK(output.get_attribute("mix") == Value{100.0});
    output.set_gain(-1.0);
    CHECK(output.get_attribute("gain") == Value{0.0});
    output.set_gain(std::numeric_limits<double>::quiet_NaN());
    output.set_mix(std::numeric_limits<double>::quiet_NaN());
    CHECK(output.get_attribute("gain") == Value{0.0});
    CHECK(output.get_attribute("mix") == Value{100.0});
}

/** Audio ports reached by address. */
TEST_CASE("audio_ports_reached_by_address", "[audio]")
{
    jamoma::Namespace ns;
    AudioInput l, r;
    AudioOutput o;
    const auto a = ns.subscribe(Address::parse("/m/audio/in.L"), l);
    const auto b = ns.subscribe(Address::parse("/m/audio/in.R"), r);
    const auto c = ns.subscribe(Address::parse("/m/audio/out.L"), o);
    jamoma::Sender sender(ns);
    sender.set_address(Address::parse("/m/audio/*.*:mute"));
    CHECK(sender.send(Value{1}));
    CHECK(l.get_attribute("mute") == Value{1});
    CHECK(r.get_attribute("mute") == Value{1});
    CHECK(o.get_attribute("mute") == Value{1});
}

/** Audio ports pass mix and gain. */
TEST_CASE("audio_ports_pass_mix_and_gain", "[audio]")
{
    Pair p;
    CHECK(p.settle() == Catch::Approx(0.5));   // mix 100: what the algorithm made
    CHECK(p.sent.back() == 1.0);
    p.output.set_mix(0.0);
    CHECK(p.settle() == Catch::Approx(1.0));
    p.output.set_mix(50.0);
    CHECK(p.settle() == Catch::Approx(kDry50 * 1.0 + kWet50 * 0.5).margin(1e-5));
    p.output.set_mix(25.0);
    CHECK(p.settle() == Catch::Approx(0.924759 * 1.0 + 0.380552 * 0.5).margin(1e-5));
    p.output.set_mix(100.0);
    p.output.set_gain(0.5);
    CHECK(p.settle() == Catch::Approx(0.25));
}

/** Audio ports mute and bypass. */
TEST_CASE("audio_ports_mute_and_bypass", "[audio]")
{
    Pair p;
    p.output.set_mix(0.0);
    p.input.set_mute(true);
    CHECK(p.settle() == Catch::Approx(0.0).margin(1e-12)); // the dry signal is silent
    CHECK(p.sent.back() == 0.0);
    p.input.set_mute(false);
    p.output.set_mix(37.0);
    p.input.set_bypass(true);
    CHECK(p.settle() == Catch::Approx(1.0)); // what entered, whatever the mix
    CHECK(p.sent.back() == 0.0);             // the algorithm gets silence
    p.output.set_gain(0.5);
    CHECK(p.settle() == Catch::Approx(0.5)); // gain still acts
    p.output.set_mute(true);
    CHECK(p.settle() == 0.0);
    p.output.set_mute(false);
    p.input.set_bypass(false);
    p.output.set_mix(100.0);
    CHECK(p.settle() == Catch::Approx(0.25));
}

/** Audio ports changes take ten milliseconds. */
TEST_CASE("audio_ports_changes_take_ten_milliseconds", "[audio]")
{
    for (int what = 0; what < 4; ++what) {
        INFO("change " << what);
        Pair p;
        p.settle();
        const double before = p.out.back();
        switch (what) {
        case 0: p.output.set_mute(true); break;
        case 1: p.input.set_bypass(true); break;
        case 2: p.output.set_mix(0.0); break;
        default: p.output.set_gain(0.0); break;
        }
        std::vector<double> after;
        for (int i = 0; i < 10; ++i) {
            p.run();
            after.insert(after.end(), p.out.begin(), p.out.end());
        }
        const double final = after.back();
        CHECK(after[0] != final);
        CHECK(std::abs(after[240] - final) > 0.05);          // half way
        CHECK(after[479] == Catch::Approx(final).margin(1e-9)); // 10 ms at 48 kHz
        CHECK(std::abs(after[0] - before) < 0.01);
        double largest = 0.0;
        for (std::size_t i = 1; i < after.size(); ++i) {
            largest = std::max(largest, std::abs(after[i] - after[i - 1]));
        }
        CHECK(largest < 0.01); // no step
    }
}

/** Audio ports values apply at once when the chain is made. */
TEST_CASE("audio_ports_values_apply_at_once_when_the_chain_is_made", "[audio]")
{
    Pair p(false);
    p.output.set_gain(0.5);
    p.output.set_mix(0.0);
    p.input.set_bypass(true);
    p.input.prepare(kBlock, kRate);
    p.output.prepare(kBlock, kRate);
    p.output.link(p.input.feed());
    p.run();
    CHECK(p.out.front() == Catch::Approx(0.5));
    CHECK(p.sent.front() == 0.0);
}

/** Audio ports unlinked output is a gain. */
TEST_CASE("audio_ports_unlinked_output_is_a_gain", "[audio]")
{
    Pair p(false);
    p.output.set_mix(0.0);
    p.output.set_gain(3.0);
    CHECK(p.settle() == Catch::Approx(1.5));
    p.output.set_mute(true);
    CHECK(p.settle() == 0.0);
}

/** Audio ports what others read. */
TEST_CASE("audio_ports_what_others_read", "[audio]")
{
    Pair p;
    p.output.set_gain(0.5);
    p.settle();
    std::vector<double> got(kBlock);
    double* g = got.data();
    REQUIRE(p.output.signal()->latest(&g, 1, kBlock, kRate));
    CHECK(got.back() == Catch::Approx(0.25)); // after gain
    REQUIRE(p.input.feed()->dry->latest(&g, 1, kBlock, kRate));
    CHECK(got.back() == 1.0);
}

/** Audio ports other block size gives a silent dry signal. */
TEST_CASE("audio_ports_other_block_size_gives_a_silent_dry_signal", "[audio]")
{
    Pair p;
    p.input.prepare(32, kRate);
    p.output.set_mix(0.0);
    const std::vector<double> b(kBlock, 0.5);
    const double* in = b.data();
    double* out = p.out.data();
    p.output.prepare(kBlock, kRate);
    p.output.process(&in, &out, kBlock);
    CHECK(p.out.back() == Catch::Approx(0.0).margin(1e-12));
    CHECK(p.output.take_mismatch());
    p.output.process(&in, &out, kBlock);
    CHECK_FALSE(p.output.take_mismatch());
}

/** Audio ports longer block than prepared is silent. */
TEST_CASE("audio_ports_longer_block_than_prepared_is_silent", "[audio]")
{
    Pair p;
    p.output.prepare(32, kRate);
    const std::vector<double> b(kBlock, 0.5);
    const double* in = b.data();
    double* out = p.out.data();
    std::fill(p.out.begin(), p.out.end(), 7.0);
    p.output.process(&in, &out, kBlock);
    CHECK(p.out == std::vector<double>(kBlock, 0.0));
}

/** Audio ports output follows the input of its instance. */
TEST_CASE("audio_ports_output_follows_the_input_of_its_instance", "[audio]")
{
    jamoma::Namespace ns;
    Pair p(false);
    Pair other(false);
    p.output.set_mix(0.0);
    auto out_sub = ns.subscribe(Address::parse("/a/audio/out.L"), p.output);
    OutputLink link(ns, p.output, Address::parse("/a/audio/in.L"));
    CHECK(p.settle() == Catch::Approx(0.5)); // no input yet
    const auto wrong_instance = ns.subscribe(Address::parse("/a/audio/in.R"), other.input);
    const auto no_instance = ns.subscribe(Address::parse("/a/audio/in"), other.input);
    const auto wrong_model = ns.subscribe(Address::parse("/b/audio/in.L"), other.input);
    CHECK(p.settle() == Catch::Approx(0.5));
    {
        const auto in_sub = ns.subscribe(Address::parse("/a/audio/in.L"), p.input);
        CHECK(p.settle() == Catch::Approx(1.0));
    }
    CHECK(p.settle() == Catch::Approx(0.5)); // gone again
}

/** Audio ports link finds an input that is there already. */
TEST_CASE("audio_ports_link_finds_an_input_that_is_there_already", "[audio]")
{
    jamoma::Namespace ns;
    Pair p(false);
    p.output.set_mix(0.0);
    const auto in_sub = ns.subscribe(Address::parse("/m/audio/in"), p.input);
    OutputLink link(ns, p.output, Address::parse("/m/audio/in"));
    CHECK(p.settle() == Catch::Approx(1.0));
}

/** An input that stops running is not repeated: its block is passed on once. */
TEST_CASE("audio_ports_a_stopped_input_is_not_repeated", "[audio]")
{
    AudioInput in;
    AudioOutput out;
    out.link(in.feed());
    in.set_bypass(true);
    in.prepare(64, 48000.0);
    out.prepare(64, 48000.0);
    std::vector<double> entering(64, 0.5), algorithm(64, 0.0), left(64, 0.0), sent(64, 0.0);
    const double* in_p[1] = {entering.data()};
    double* in_out[1] = {sent.data()};
    const double* out_in[1] = {algorithm.data()};
    double* out_p[1] = {left.data()};
    in.process(in_p, in_out, 64);
    out.process(out_in, out_p, 64);
    CHECK(left[10] == 0.5);
    out.process(out_in, out_p, 64); // the input did not run
    CHECK(left[10] == 0.0);
    CHECK(left[63] == 0.0);
    in.process(in_p, in_out, 64); // it runs again
    out.process(out_in, out_p, 64);
    CHECK(left[10] == 0.5);
}

/** Starting the audio chain sets the sample rate that the sample unit of the time dataspace converts with, from either port. */
TEST_CASE("audio_ports_prepare_sets_the_sample_rate_of_the_sample_unit", "[audio]")
{
    jamoma::Dataspace::set_sample_rate(44100.0);
    AudioInput input;
    input.prepare(kBlock, 96000.0);
    CHECK(jamoma::Dataspace::sample_rate() == 96000.0);
    AudioOutput output;
    output.prepare(kBlock, kRate);
    CHECK(jamoma::Dataspace::sample_rate() == kRate);
    jamoma::Dataspace::set_sample_rate(44100.0);
}
