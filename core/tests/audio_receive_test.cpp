// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_receive_test.cpp
 * @brief Tests of audio received by address (j.receive~).
 */

#include "jamoma/audio/receive.hpp"

#include "jamoma/address.hpp"
#include "jamoma/audio/ports.hpp"
#include "jamoma/data.hpp"
#include "jamoma/namespace.hpp"

#include <catch2/catch_test_macros.hpp>

#include <atomic>
#include <thread>
#include <vector>

using jamoma::Address;
using jamoma::audio::AudioInput;
using jamoma::audio::AudioOutput;
using jamoma::audio::AudioReceive;

namespace {

constexpr std::size_t kBlock = 64; /**< The block size of these tests. */

/** A receiver, an output and an input fed with constants. */
struct Rig {
    jamoma::Namespace ns;
    AudioOutput out;
    AudioInput in;
    AudioReceive receive{ns};
    std::vector<double> result = std::vector<double>(kBlock);

    Rig()
    {
        out.prepare(kBlock, 48000.0);
        in.prepare(kBlock, 48000.0);
        receive.prepare(kBlock, 48000.0);
    }

    /** Runs blocks: 10 into the output, 100 into the input, 1 into the receiver's own inlet. @return The last sample received. */
    double run(int blocks = 4)
    {
        const std::vector<double> a(kBlock, 10.0), b(kBlock, 100.0), c(kBlock, 1.0);
        std::vector<double> sink(kBlock);
        double* s = sink.data();
        for (int i = 0; i < blocks; ++i) {
            const double* pa = a.data();
            const double* pb = b.data();
            out.process(&pa, &s, kBlock);
            in.process(&pb, &s, kBlock);
            receive.process(c.data(), result.data(), kBlock);
        }
        return result.back();
    }
};

} // namespace

/** Audio receive ports and its own input. */
TEST_CASE("audio_receive_ports_and_its_own_input", "[audio]")
{
    Rig r;
    const auto a = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    const auto b = r.ns.subscribe(Address::parse("/m/audio/in.L"), r.in);
    CHECK(r.run() == 1.0); // no address
    r.receive.set_address(Address::parse("/m/audio/out.L"));
    CHECK(r.run() == 11.0);
    r.receive.set_address(Address::parse("/m/audio/out.L:signal"));
    CHECK(r.run() == 11.0);
    r.receive.set_address(Address::parse("/m/audio/in.L"));
    CHECK(r.run() == 101.0);
    r.receive.set_address(Address::parse("/m/audio/*.*"));
    CHECK(r.run() == 111.0);
    r.receive.set_address(Address());
    CHECK(r.run() == 1.0);
}

/** Audio receive an output after gain an input after mute. */
TEST_CASE("audio_receive_an_output_after_gain_an_input_after_mute", "[audio]")
{
    Rig r;
    const auto a = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    const auto b = r.ns.subscribe(Address::parse("/m/audio/in.L"), r.in);
    r.out.set_gain(0.5);
    r.in.set_mute(true);
    r.receive.set_address(Address::parse("/m/audio/*.*"));
    CHECK(r.run(20) == 6.0);
}

/** Audio receive values as signals. */
TEST_CASE("audio_receive_values_as_signals", "[audio]")
{
    Rig r;
    jamoma::Data level(jamoma::Service::Parameter);
    level.set_type(jamoma::DataType::Decimal);
    level.command({0.25});
    const auto sub = r.ns.subscribe(Address::parse("/m/level"), level);
    r.receive.set_address(Address::parse("/m/level"));
    CHECK(r.run() == 1.25);
    level.command({2.0});
    CHECK(r.run() == 3.0);
    const auto a = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    r.receive.set_address(Address::parse("/m/audio/out.L:gain"));
    CHECK(r.run() == 2.0); // an attribute is its value, not the signal
}

/** Audio receive follows sources. */
TEST_CASE("audio_receive_follows_sources", "[audio]")
{
    Rig r;
    r.receive.set_address(Address::parse("/m/audio/out.L"));
    CHECK(r.run() == 1.0);
    {
        const auto a = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
        CHECK(r.run() == 11.0);
    }
    CHECK(r.run() == 1.0);
    const auto again = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    CHECK(r.run() == 11.0);
}

/** Audio receive inactive is silent. */
TEST_CASE("audio_receive_inactive_is_silent", "[audio]")
{
    Rig r;
    const auto a = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    r.receive.set_address(Address::parse("/m/audio/out.L"));
    r.receive.set_active(false);
    CHECK(r.run() == 0.0);
    r.receive.set_active(true);
    CHECK(r.run() == 11.0);
}

/** Audio receive other block size. */
TEST_CASE("audio_receive_other_block_size", "[audio]")
{
    Rig r;
    const auto a = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    r.out.prepare(32, 48000.0);
    r.receive.set_address(Address::parse("/m/audio/out.L"));
    const std::vector<double> c(kBlock, 1.0);
    for (int i = 0; i < 3; ++i) {
        r.receive.process(c.data(), r.result.data(), kBlock);
    }
    CHECK(r.result.back() == 1.0);
    CHECK(r.receive.take_mismatch());
}

/** Audio receive address changes while audio runs. */
TEST_CASE("audio_receive_address_changes_while_audio_runs", "[audio]")
{
    Rig r;
    const auto a = r.ns.subscribe(Address::parse("/m/audio/out.L"), r.out);
    const auto b = r.ns.subscribe(Address::parse("/m/audio/in.L"), r.in);
    std::atomic<bool> stop{false};
    std::atomic<long> blocks{0};
    std::atomic<bool> wrong{false};
    std::thread audio([&] {
        while (!stop) {
            const double v = r.run(1);
            if (v != 1.0 && v != 11.0 && v != 101.0 && v != 111.0) {
                wrong = true;
            }
            ++blocks;
        }
    });
    while (blocks == 0) {
        std::this_thread::yield();
    }
    for (int i = 0; i < 2000; ++i) {
        r.receive.set_address(Address::parse(i % 3 == 0 ? "/m/audio/out.L" : i % 3 == 1 ? "/m/audio/in.L" : "/m/audio/*.*"));
    }
    stop = true;
    audio.join();
    CHECK_FALSE(wrong);
}
