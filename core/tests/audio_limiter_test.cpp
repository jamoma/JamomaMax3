// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_limiter_test.cpp
 * @brief Tests of the look-ahead limiter of j.limiter~.
 */

#include "jamoma/audio/limiter.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <algorithm>
#include <cmath>
#include <limits>
#include <random>
#include <vector>

using jamoma::audio::Limiter;
using Catch::Approx;

namespace {

/** @param l A limiter. @param in One channel of input. @param block Block size. @return Its output. */
std::vector<double> run(Limiter& l, const std::vector<double>& in, std::size_t block = 64)
{
    std::vector<double> out(in.size());
    for (std::size_t at = 0; at < in.size(); at += block) {
        const std::size_t n = std::min(block, in.size() - at);
        const double* i = in.data() + at;
        double* o = out.data() + at;
        l.process(&i, &o, n);
    }
    return out;
}

/** @param n Samples. @param peak Largest magnitude. @return Noise. */
std::vector<double> noise(std::size_t n, double peak)
{
    std::mt19937 random(7);
    std::uniform_real_distribution<double> d(-peak, peak);
    std::vector<double> out(n);
    for (double& v : out) {
        v = d(random);
    }
    return out;
}

/** @return A limiter of one channel at 48 kHz without the DC blocker. */
std::unique_ptr<Limiter> make()
{
    auto l = std::make_unique<Limiter>(1);
    l->set_dc_blocker(false);
    l->prepare(48000.0);
    return l;
}

} // namespace

/** Audio limiter below the threshold only delays. */
TEST_CASE("audio_limiter_below_the_threshold_only_delays", "[audio]")
{
    for (std::size_t look : {std::size_t{1}, std::size_t{100}, std::size_t{511}}) {
        for (double threshold : {0.0, -6.0, 6.0}) {
            INFO("lookahead " << look << " threshold " << threshold);
            auto l = make();
            l->set_lookahead(look);
            l->set_threshold_db(threshold);
            CHECK(l->latency() == look);
            const auto in = noise(2000, 0.5);
            const auto out = run(*l, in);
            for (std::size_t i = 0; i < in.size(); ++i) {
                REQUIRE(out[i] == (i < look ? 0.0 : in[i - look]));
            }
        }
    }
}

/** Audio limiter never above its ceiling. */
TEST_CASE("audio_limiter_never_above_its_ceiling", "[audio]")
{
    for (double threshold : {0.0, -6.0, -24.0}) {
        for (double postamp : {0.0, 6.0}) {
            for (bool linear : {false, true}) {
                for (std::size_t look : {std::size_t{1}, std::size_t{100}, std::size_t{511}}) {
                    INFO(threshold << " " << postamp << " " << linear << " " << look);
                    auto l = make();
                    l->set_threshold_db(threshold);
                    l->set_postamp_db(postamp);
                    l->set_linear(linear);
                    l->set_lookahead(look);
                    l->set_release_ms(5.0);
                    const double ceiling = std::pow(10.0, (threshold + postamp) * 0.05);
                    auto in = noise(4000, 4.0);
                    for (std::size_t i = 600; i < in.size(); i += 37) {
                        in[i] = i % 2 ? 40.0 : -40.0; // peaks closer together than the look-ahead
                    }
                    const auto out = run(*l, in);
                    double largest = 0.0;
                    for (double v : out) {
                        largest = std::max(largest, std::fabs(v));
                    }
                    CHECK(largest <= ceiling * (1.0 + 1e-12));
                    CHECK(largest > 0.5 * ceiling);
                }
            }
        }
    }
}

/** Audio limiter eases down before a peak and recovers. */
TEST_CASE("audio_limiter_eases_down_before_a_peak_and_recovers", "[audio]")
{
    auto l = make();
    l->set_lookahead(100);
    l->set_release_ms(10.0);
    std::vector<double> in(3000, 0.4);
    in[500] = 4.0;
    const auto out = run(*l, in);
    CHECK(out[499] == 0.4);                       // long before the peak comes out (at 600): untouched
    CHECK(out[580] < 0.4);                        // eased down ahead of it
    CHECK(out[599] < out[580]);
    CHECK(out[600] == Approx(1.0));               // the peak, held at the threshold
    for (std::size_t i = 601; i + 1 < 2999; ++i) {
        REQUIRE(out[i + 1] >= out[i] - 1e-15);    // and a steady way back
    }
    CHECK(out.back() == Approx(0.4));
    auto slow = make();
    slow->set_lookahead(100);
    slow->set_release_ms(1000.0);
    CHECK(run(*slow, in)[1500] < out[1500]);
}

/** Audio limiter channels share the gain and gains apply. */
TEST_CASE("audio_limiter_channels_share_the_gain_and_gains_apply", "[audio]")
{
    Limiter l(2);
    l.set_dc_blocker(false);
    l.set_lookahead(10);
    l.prepare(48000.0);
    const std::vector<double> loud(200, 2.0), quiet(200, 0.1);
    std::vector<double> a(200), b(200);
    const double* in[] = {loud.data(), quiet.data()};
    double* out[] = {a.data(), b.data()};
    l.process(in, out, 200);
    CHECK(a[199] == Approx(1.0));
    CHECK(b[199] == Approx(0.05));
    auto pre = make();
    pre->set_lookahead(1);
    pre->set_preamp_db(6.0);
    pre->set_postamp_db(-6.0);
    CHECK(run(*pre, std::vector<double>(10, 0.25))[9] == Approx(0.25));
}

/** Audio limiter dc blocker and clear. */
TEST_CASE("audio_limiter_dc_blocker_and_clear", "[audio]")
{
    Limiter l(1);
    l.set_lookahead(1);
    l.prepare(48000.0);
    const std::vector<double> in(100, 0.5);
    const auto out = run(l, in);
    CHECK(out[1] == 0.5);
    CHECK(out[99] == Approx(0.5 * std::pow(0.9997, 98)));
    l.clear();
    const auto again = run(l, in);
    CHECK(again[0] == 0.0);
    CHECK(again[1] == 0.5);
}

/** Audio limiter nonsense is harmless. */
TEST_CASE("audio_limiter_nonsense_is_harmless", "[audio]")
{
    auto l = make();
    const double nan = std::numeric_limits<double>::quiet_NaN(), inf = std::numeric_limits<double>::infinity();
    l->set_release_ms(0.0);
    l->set_release_ms(nan);
    l->set_threshold_db(nan);
    l->set_preamp_db(inf);
    l->set_postamp_db(nan);
    l->set_lookahead(0);
    CHECK(l->latency() == 1);
    l->set_lookahead(100000);
    CHECK(l->latency() == 511);
    auto in = noise(3000, 2.0);
    in[100] = nan;
    in[101] = inf;
    const double* i = in.data();
    std::vector<double> out(in.size());
    double* o = out.data();
    for (std::size_t at = 0; at < in.size(); at += 100) { // the look-ahead changes while it runs
        l->set_lookahead(1 + at % 511);
        i = in.data() + at;
        o = out.data() + at;
        l->process(&i, &o, 100);
    }
    for (double v : out) {
        REQUIRE(std::isfinite(v));
        REQUIRE(std::fabs(v) <= 1.0 + 1e-12);
    }
}
