// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_shared_signal_test.cpp
 * @brief Tests of the audio that objects read by address: the ring of a source, the reader that is one block late, and the lock-free hand-off.
 */

#include "jamoma/audio/handoff.hpp"
#include "jamoma/audio/shared_signal.hpp"

#include <catch2/catch_test_macros.hpp>

#include <algorithm>
#include <atomic>
#include <memory>
#include <thread>
#include <vector>

using jamoma::audio::Follow;
using jamoma::audio::Handoff;
using jamoma::audio::SharedSignal;
using jamoma::audio::SignalReader;

namespace {

constexpr std::size_t kBlock = 64; /**< The block size of these tests. */

/** A source that sends the number of the tick's sample, and a reader, run tick by tick as Max would run two objects of one chain. */
struct Chain {
    SharedSignal source{1};
    SignalReader reader;
    Follow follow;
    std::size_t tick = 0;
    std::vector<double> in = std::vector<double>(kBlock);
    std::vector<double> out = std::vector<double>(kBlock);

    Chain()
    {
        source.restart(kBlock, 48000.0);
        reader.restart(48000.0);
    }

    /** One tick: the counter goes on whether or not the two objects run. @param source_first Their order. @param source_runs False while muted. @param reader_runs False while muted. */
    void run(bool source_first, bool source_runs = true, bool reader_runs = true)
    {
        for (std::size_t i = 0; i < kBlock; ++i) {
            in[i] = static_cast<double>(tick * kBlock + i + 1);
        }
        std::fill(out.begin(), out.end(), 0.0);
        const auto write = [&] {
            if (source_runs) {
                const double* channel = in.data();
                source.write(&channel, kBlock);
            }
        };
        const auto read = [&] {
            if (reader_runs) {
                double* channel = out.data();
                reader.add(source, follow, &channel, 1, kBlock);
                reader.advance(kBlock);
            }
        };
        if (source_first) {
            write();
            read();
        } else {
            read();
            write();
        }
        ++tick;
    }

    /** @return How many samples late every sample of the last block was, or -1 if they differ or the block is silent. */
    long delay() const
    {
        const double d = in[0] - out[0];
        if (out[0] == 0.0) {
            return -1;
        }
        for (std::size_t i = 0; i < kBlock; ++i) {
            if (in[i] - out[i] != d) {
                return -1;
            }
        }
        return static_cast<long>(d);
    }

    /** @return True if the last block read is silence. */
    bool silent() const
    {
        return std::all_of(out.begin(), out.end(), [](double v) { return v == 0.0; });
    }
};

} // namespace

/** Audio shared one block late in both orders. */
TEST_CASE("audio_shared_one_block_late_in_both_orders", "[audio]")
{
    for (bool source_first : {true, false}) {
        Chain c;
        for (int i = 0; i < 600; ++i) { // past the length of the ring
            c.run(source_first);
            if (i >= 2) {
                INFO("order " << source_first << " tick " << i);
                REQUIRE(c.delay() == static_cast<long>(kBlock));
            }
        }
    }
}

/** Audio shared recovers after either side stood still. */
TEST_CASE("audio_shared_recovers_after_either_side_stood_still", "[audio]")
{
    for (bool source_first : {true, false}) {
        for (int stall : {1, 100, 1000}) {
            for (bool stall_source : {true, false}) {
                INFO("order " << source_first << " stall " << stall << " of the source " << stall_source);
                Chain c;
                for (int i = 0; i < 5; ++i) {
                    c.run(source_first);
                }
                for (int i = 0; i < stall; ++i) {
                    c.run(source_first, !stall_source, stall_source);
                    if (stall_source && i >= 1) {
                        REQUIRE(c.silent());
                    }
                }
                c.run(source_first);
                c.run(source_first);
                for (int i = 0; i < 5; ++i) {
                    c.run(source_first);
                    REQUIRE(c.delay() == static_cast<long>(kBlock));
                }
            }
        }
    }
}

/** Audio shared muted from the start. */
TEST_CASE("audio_shared_muted_from_the_start", "[audio]")
{
    // The processing order is not known yet: a source that runs first is read one block late, one that runs last two blocks late (documented).
    for (bool source_first : {true, false}) {
        Chain c;
        for (int i = 0; i < 50; ++i) {
            c.run(source_first, true, false);
        }
        for (int i = 0; i < 5; ++i) {
            c.run(source_first);
        }
        CHECK(c.delay() == static_cast<long>(source_first ? kBlock : 2 * kBlock));
    }
}

/** Audio shared other block size or rate is silent and reported once. */
TEST_CASE("audio_shared_other_block_size_or_rate_is_silent_and_reported_once", "[audio]")
{
    for (bool other_rate : {false, true}) {
        Chain c;
        c.source.restart(other_rate ? kBlock : 32, other_rate ? 96000.0 : 48000.0);
        for (int i = 0; i < 5; ++i) {
            c.run(true);
            CHECK(c.silent());
        }
        CHECK(c.reader.take_mismatch());
        c.run(true);
        CHECK_FALSE(c.reader.take_mismatch());
        c.reader.restart(48000.0);
        c.run(true);
        CHECK(c.reader.take_mismatch());
    }
}

/** Audio shared a source that never ran is silent without a report. */
TEST_CASE("audio_shared_a_source_that_never_ran_is_silent_without_a_report", "[audio]")
{
    SharedSignal source(1);
    SignalReader reader;
    reader.restart(48000.0);
    Follow follow;
    std::vector<double> out(kBlock, 0.0);
    double* channel = out.data();
    reader.add(source, follow, &channel, 1, kBlock);
    CHECK(out == std::vector<double>(kBlock, 0.0));
    CHECK_FALSE(reader.take_mismatch());
}

/** Audio shared sources add and channels are matched. */
TEST_CASE("audio_shared_sources_add_and_channels_are_matched", "[audio]")
{
    SharedSignal one(1), two(2);
    one.restart(kBlock, 48000.0);
    two.restart(kBlock, 48000.0);
    SignalReader reader;
    reader.restart(48000.0);
    Follow f1, f2;
    const std::vector<double> a(kBlock, 1.0), b(kBlock, 10.0), c(kBlock, 100.0);
    std::vector<double> left(kBlock), right(kBlock);
    double* out[] = {left.data(), right.data()};
    for (int i = 0; i < 3; ++i) {
        const double* in1[] = {a.data()};
        const double* in2[] = {b.data(), c.data()};
        one.write(in1, kBlock);
        two.write(in2, kBlock);
        std::fill(left.begin(), left.end(), 0.0);
        std::fill(right.begin(), right.end(), 0.0);
        reader.add(one, f1, out, 2, kBlock);
        reader.add(two, f2, out, 2, kBlock);
        reader.advance(kBlock);
    }
    CHECK(left == std::vector<double>(kBlock, 11.0));
    CHECK(right == std::vector<double>(kBlock, 100.0)); // one channel into two adds to the first only
}

/** Audio shared latest is the block just written. */
TEST_CASE("audio_shared_latest_is_the_block_just_written", "[audio]")
{
    SharedSignal s(1);
    s.restart(kBlock, 48000.0);
    std::vector<double> in(kBlock), out(kBlock, 5.0);
    double* o = out.data();
    CHECK(s.latest(&o, 1, kBlock, 48000.0)); // nothing written yet: silence
    CHECK(out == std::vector<double>(kBlock, 0.0));
    for (int block = 0; block < 400; ++block) {
        for (std::size_t i = 0; i < kBlock; ++i) {
            in[i] = block * 1000.0 + static_cast<double>(i);
        }
        const double* c = in.data();
        s.write(&c, kBlock);
        REQUIRE(s.latest(&o, 1, kBlock, 48000.0));
        REQUIRE(out == in);
    }
    CHECK_FALSE(s.latest(&o, 1, 32, 48000.0));
    CHECK_FALSE(s.latest(&o, 1, kBlock, 96000.0));
    CHECK(std::all_of(out.begin(), out.end(), [](double v) { return v == 0.0; }));
}

/** Audio handoff never frees what is held. */
TEST_CASE("audio_handoff_never_frees_what_is_held", "[audio]")
{
    Handoff<std::vector<int>> handoff;
    CHECK(handoff.acquire() == nullptr);
    handoff.release();
    auto first = std::make_shared<const std::vector<int>>(100, 1);
    std::weak_ptr<const std::vector<int>> watch = first;
    handoff.publish(std::move(first));
    const std::vector<int>* held = handoff.acquire();
    handoff.publish(std::make_shared<const std::vector<int>>(100, 2));
    handoff.collect();
    CHECK_FALSE(watch.expired());
    CHECK(held->front() == 1);
    handoff.release();
    handoff.collect();
    CHECK(watch.expired());
    handoff.publish(nullptr);
    CHECK(handoff.acquire() == nullptr);
    handoff.release();
}

/** Audio handoff between two threads. */
TEST_CASE("audio_handoff_between_two_threads", "[audio]")
{
    Handoff<std::vector<int>> handoff;
    std::atomic<bool> stop{false};
    std::atomic<long> reads{0};
    std::atomic<bool> torn{false};
    std::thread reader([&] {
        while (!stop) {
            if (const std::vector<int>* v = handoff.acquire()) {
                if (v->front() != v->back()) {
                    torn = true;
                }
                ++reads;
            }
            handoff.release();
        }
    });
    handoff.publish(std::make_shared<const std::vector<int>>(64, 0));
    while (reads == 0) {
        std::this_thread::yield();
    }
    for (int i = 1; i <= 10000; ++i) {
        handoff.publish(std::make_shared<const std::vector<int>>(64, i));
    }
    stop = true;
    reader.join();
    CHECK_FALSE(torn);
}
