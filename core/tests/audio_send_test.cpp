// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_send_test.cpp
 * @brief Tests of audio sent to an address (j.send~): to an input, one block late in either order, and to a data node as the mean of a block.
 */

#include "jamoma/audio/send.hpp"

#include "jamoma/address.hpp"
#include "jamoma/audio/ports.hpp"
#include "jamoma/data.hpp"
#include "jamoma/namespace.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <atomic>
#include <cmath>
#include <limits>
#include <memory>
#include <thread>
#include <vector>

using jamoma::Address;
using jamoma::audio::AudioInput;
using jamoma::audio::AudioSend;
using jamoma::audio::SharedSignal;

namespace {

constexpr std::size_t kBlock = 64;    /**< The block size of these tests. */
constexpr double kRate = 48000.0;     /**< Their sample rate. */

/** An input registered at `/m/audio/in.L` and a sender. */
struct Rig {
    jamoma::Namespace ns;
    AudioInput in;
    AudioSend send{ns};
    jamoma::Subscription subscription = ns.subscribe(Address::parse("/m/audio/in.L"), in);
    std::vector<double> out = std::vector<double>(kBlock);   /**< What leaves the input. */

    Rig()
    {
        in.prepare(kBlock, kRate);
        send.prepare(kBlock, kRate);
    }

    /** One block. @param cord The constant on the cord into the input. @param sent The constant that is sent. @param send_first Whether the sender runs first. @return The last sample out. */
    double run(double cord, double sent, bool send_first)
    {
        const std::vector<double> a(kBlock, cord), b(kBlock, sent);
        const double* pa = a.data();
        const double* pb = b.data();
        double* po = out.data();
        if (send_first) {
            send.process(&pb, kBlock);
        }
        in.process(&pa, &po, kBlock);
        if (!send_first) {
            send.process(&pb, kBlock);
        }
        return out.back();
    }
};

} // namespace

/** A sent signal enters the input one block late, whichever object runs first. */
TEST_CASE("audio_send_enters_the_input_one_block_late_in_both_orders", "[audio]")
{
    for (const bool send_first : {true, false}) {
        Rig r;
        r.send.set_address(Address::parse("/m/audio/in.L"));
        for (int k = 0; k < 8; ++k) {
            const double v = r.run(0.0, static_cast<double>(k + 1), send_first);
            CHECK(v == static_cast<double>(k));   // the sender's block k - 1; silence before the first
        }
    }
}

/** Two senders add up, and the cord signal and a sender add up. */
TEST_CASE("audio_send_adds_to_other_senders_and_to_the_cord", "[audio]")
{
    Rig r;
    AudioSend second(r.ns);
    second.prepare(kBlock, kRate);
    r.send.set_address(Address::parse("/m/audio/in.L"));
    second.set_address(Address::parse("/m/audio/in.L"));
    const std::vector<double> a(kBlock, 1.0), b(kBlock, 10.0), c(kBlock, 100.0);
    const double* pa = a.data();
    const double* pb = b.data();
    const double* pc = c.data();
    double* po = r.out.data();
    for (int k = 0; k < 4; ++k) {
        r.send.process(&pb, kBlock);
        second.process(&pc, kBlock);
        r.in.process(&pa, &po, kBlock);
    }
    CHECK(r.out.back() == 111.0);
}

/** Mute and bypass silence the sum, the signals that were sent included. */
TEST_CASE("audio_send_is_silenced_by_mute_and_bypass", "[audio]")
{
    Rig r;
    r.send.set_address(Address::parse("/m/audio/in.L"));
    for (int k = 0; k < 4; ++k) {
        r.run(1.0, 10.0, true);
    }
    CHECK(r.out.back() == 11.0);
    r.in.set_mute(true);
    for (int k = 0; k < 20; ++k) {
        r.run(1.0, 10.0, true);
    }
    CHECK(r.out.back() == 0.0);
    r.in.set_mute(false);
    r.in.set_bypass(true);
    for (int k = 0; k < 20; ++k) {
        r.run(1.0, 10.0, true);
    }
    CHECK(r.out.back() == 0.0);
}

/** With no sender the input is what it was: the cord signal, bit for bit. */
TEST_CASE("audio_send_without_a_sender_changes_nothing", "[audio]")
{
    Rig r;
    std::vector<double> ramp(kBlock);
    for (std::size_t i = 0; i < kBlock; ++i) {
        ramp[i] = std::sin(0.1 * static_cast<double>(i)) + 1e-17 * static_cast<double>(i);
    }
    const double* p = ramp.data();
    double* po = r.out.data();
    for (int k = 0; k < 3; ++k) {
        r.in.process(&p, &po, kBlock);
        for (std::size_t i = 0; i < kBlock; ++i) {
            CHECK(r.out[i] == ramp[i]);
        }
    }
    r.send.set_address(Address::parse("/m/audio/in.L"));
    r.send.set_address(Address());   // taken away again
    r.in.process(&p, &po, kBlock);
    for (std::size_t i = 0; i < kBlock; ++i) {
        CHECK(r.out[i] == ramp[i]);
    }
}

/** A sender with another block size adds silence, and the input says so once. */
TEST_CASE("audio_send_with_another_block_size_adds_silence", "[audio]")
{
    Rig r;
    r.send.prepare(32, kRate);
    r.send.set_address(Address::parse("/m/audio/in.L"));
    const std::vector<double> b(32, 10.0);
    const double* pb = b.data();
    for (int k = 0; k < 6; ++k) {
        r.send.process(&pb, 32);
        r.run(1.0, 0.0, false);   // the sender's own block is not written by run(): it ran above
    }
    CHECK(r.out.back() == 1.0);
    CHECK(r.in.take_mismatch());
    CHECK_FALSE(r.in.take_mismatch());
}

/** A block longer than prepared is not sent, and the sender says so once. */
TEST_CASE("audio_send_longer_than_prepared_is_dropped", "[audio]")
{
    Rig r;
    const std::vector<double> b(kBlock * 2, 3.0);
    const double* pb = b.data();
    r.send.process(&pb, kBlock * 2);
    CHECK(r.send.take_mismatch());
    CHECK_FALSE(r.send.take_mismatch());
}

/** A data node gets the mean of each block as a command; no address, nothing. */
TEST_CASE("audio_send_gives_a_data_node_the_mean_of_a_block", "[audio]")
{
    Rig r;
    jamoma::Data level(jamoma::Service::Parameter);
    level.set_type(jamoma::DataType::Decimal);
    level.command({0.0});
    const auto sub = r.ns.subscribe(Address::parse("/m/level"), level);
    std::vector<double> b(kBlock, 0.0);
    for (std::size_t i = 0; i < kBlock; ++i) {
        b[i] = i % 2 == 0 ? 1.0 : 0.5;   // mean 0.75
    }
    const double* pb = b.data();
    r.send.process(&pb, kBlock);
    CHECK_FALSE(r.send.deliver());   // no address yet
    r.send.set_address(Address::parse("/m/level"));
    r.send.process(&pb, kBlock);
    CHECK(r.send.deliver());
    CHECK_FALSE(r.send.deliver());   // once for each block
    CHECK(level.get_attribute("value").value()[0].as_double() == Catch::Approx(0.75));
    // An address that is the signal of an input does not reach a data node, and an input is not given a command.
    r.send.set_address(Address::parse("/m/audio/in.L"));
    r.send.process(&pb, kBlock);
    CHECK_FALSE(r.send.deliver());
}

/** A sample that is not a number does not reach the mean. */
TEST_CASE("audio_send_mean_ignores_samples_that_are_not_numbers", "[audio]")
{
    Rig r;
    jamoma::Data level(jamoma::Service::Parameter);
    level.set_type(jamoma::DataType::Decimal);
    const auto sub = r.ns.subscribe(Address::parse("/m/level"), level);
    r.send.set_address(Address::parse("/m/level"));
    std::vector<double> b(kBlock, 1.0);
    b[3] = std::numeric_limits<double>::quiet_NaN();
    b[9] = std::numeric_limits<double>::infinity();
    const double* pb = b.data();
    r.send.process(&pb, kBlock);
    CHECK(r.send.deliver());
    const double mean = level.get_attribute("value").value()[0].as_double();
    CHECK(std::isfinite(mean));
    CHECK(mean == Catch::Approx(static_cast<double>(kBlock - 2) / static_cast<double>(kBlock)));
}

/** The input takes in 64 senders; the 65th is ignored. */
TEST_CASE("audio_send_the_sixty_fifth_sender_is_ignored", "[audio]")
{
    AudioInput in;
    in.prepare(kBlock, kRate);
    std::vector<std::shared_ptr<SharedSignal>> signals;
    for (std::size_t i = 0; i < jamoma::audio::kMaxInputSources + 1; ++i) {
        auto s = std::make_shared<SharedSignal>(1);
        s->restart(kBlock, kRate);
        signals.push_back(s);
        in.add_source(s);
    }
    std::vector<double> out(kBlock);
    const std::vector<double> cord(kBlock, 0.0), one(kBlock, 1.0);
    const double* pc = cord.data();
    const double* p1 = one.data();
    double* po = out.data();
    for (int k = 0; k < 4; ++k) {
        for (const auto& s : signals) {
            s->write(&p1, kBlock);
        }
        in.process(&pc, &po, kBlock);
    }
    CHECK(out.back() == static_cast<double>(jamoma::audio::kMaxInputSources));
    in.remove_source(signals.front().get());   // a place is free again, but the 65th was never added
    for (int k = 0; k < 4; ++k) {
        for (const auto& s : signals) {
            s->write(&p1, kBlock);
        }
        in.process(&pc, &po, kBlock);
    }
    CHECK(out.back() == static_cast<double>(jamoma::audio::kMaxInputSources - 1));
}

/** A sender that an input has no place for says so, once; the senders that were taken in do not. */
TEST_CASE("audio_send_says_when_an_input_has_no_place_for_it", "[audio]")
{
    Rig r;
    std::vector<std::unique_ptr<AudioSend>> senders;
    for (std::size_t i = 0; i < jamoma::audio::kMaxInputSources; ++i) {
        senders.push_back(std::make_unique<AudioSend>(r.ns));
        senders.back()->set_address(Address::parse("/m/audio/in.L"));
        CHECK_FALSE(senders.back()->take_refused());
    }
    r.send.set_address(Address::parse("/m/audio/in.L"));
    CHECK(r.send.take_refused());
    CHECK_FALSE(r.send.take_refused());
    senders.front()->set_address(Address::parse("/m/audio/in.L"));   // one that has its place asks again
    CHECK_FALSE(senders.front()->take_refused());
    senders.pop_back();
    r.send.set_address(Address::parse("/m/audio/in.L"));
    CHECK_FALSE(r.send.take_refused());
}

/** A data node that comes, goes and comes back after the address was set gets the mean while it is there. */
TEST_CASE("audio_send_follows_a_data_node_that_comes_and_goes", "[audio]")
{
    Rig r;
    r.send.set_address(Address::parse("/m/level"));
    const std::vector<double> b(kBlock, 0.25);
    const double* pb = b.data();
    r.send.process(&pb, kBlock);
    CHECK_FALSE(r.send.deliver());
    jamoma::Data level(jamoma::Service::Parameter);
    level.set_type(jamoma::DataType::Decimal);
    for (int round = 0; round < 2; ++round) {
        {
            const auto sub = r.ns.subscribe(Address::parse("/m/level"), level);
            level.command({0.0});
            r.send.process(&pb, kBlock);
            CHECK(r.send.deliver());
            CHECK(level.get_attribute("value").value()[0].as_double() == Catch::Approx(0.25));
        }
        r.send.process(&pb, kBlock);
        CHECK_FALSE(r.send.deliver());
    }
}

/** Senders are added and removed from another thread while the audio runs; the sum is always one of the possible ones. */
TEST_CASE("audio_send_changes_while_audio_runs", "[audio]")
{
    Rig r;
    std::atomic<bool> stop{false};
    std::atomic<long> blocks{0};
    std::atomic<bool> wrong{false};
    std::thread audio([&] {
        while (!stop) {
            const double v = r.run(1.0, 10.0, true);
            if (v != 1.0 && v != 11.0) {
                wrong = true;
            }
            ++blocks;
        }
    });
    while (blocks == 0) {
        std::this_thread::yield();
    }
    for (int i = 0; i < 2000; ++i) {
        r.send.set_address(i % 2 == 0 ? Address::parse("/m/audio/in.L") : Address());
    }
    stop = true;
    audio.join();
    CHECK_FALSE(wrong);
}

/** An input that is registered again at another address no longer gets the signal of a sender that addressed the first one (a `j.in~` whose model changes). */
TEST_CASE("audio_send_stops_feeding_an_input_that_moved_to_another_address", "[audio]")
{
    Rig r;
    r.send.set_address(Address::parse("/m/audio/in.L"));
    CHECK(r.run(0.0, 5.0, true) == 0.0);
    CHECK(r.run(0.0, 5.0, true) == 5.0);   // it arrives, one block late
    r.subscription = jamoma::Subscription();   // the input leaves /m ...
    r.subscription = r.ns.subscribe(Address::parse("/other/audio/in.L"), r.in);   // ... and joins another model
    CHECK(r.run(0.0, 5.0, true) == 0.0);   // the sender addresses /m: nothing arrives any more
    CHECK(r.run(0.0, 5.0, true) == 0.0);
    // a sender that addresses the new place feeds it
    AudioSend second(r.ns);
    second.prepare(kBlock, kRate);
    second.set_address(Address::parse("/other/audio/in.L"));
    const std::vector<double> a(kBlock, 0.0), b(kBlock, 7.0);
    const double* pa = a.data();
    const double* pb = b.data();
    double* po = r.out.data();
    for (int k = 0; k < 3; ++k) {
        second.process(&pb, kBlock);
        r.in.process(&pa, &po, kBlock);
    }
    CHECK(r.out.back() == 7.0);
    // and when /m has an input again the first sender feeds that one
    AudioInput again;
    again.prepare(kBlock, kRate);
    auto sub = r.ns.subscribe(Address::parse("/m/audio/in.L"), again);
    std::vector<double> out2(kBlock);
    double* po2 = out2.data();
    for (int k = 0; k < 3; ++k) {
        const std::vector<double> five(kBlock, 5.0);
        const double* p5 = five.data();
        r.send.process(&p5, kBlock);
        again.process(&pa, &po2, kBlock);
    }
    CHECK(out2.back() == 5.0);
}
