// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_effects_test.cpp
 * @brief Tests of the DC blocker, the mute and bypass switches, the panner and the overdrive.
 */

#include "jamoma/audio/dc_blocker.hpp"
#include "jamoma/audio/overdrive.hpp"
#include "jamoma/audio/panorama.hpp"
#include "jamoma/audio/switches.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <cmath>
#include <limits>
#include <vector>

using namespace jamoma::audio;
using Catch::Approx;

/** Audio dc blocker. */
TEST_CASE("audio_dc_blocker", "[audio]")
{
    DcBlocker dc(2);
    CHECK(dc.tick(0, 1.0) == 1.0);
    CHECK(dc.tick(0, 1.0) == Approx(0.9997));
    CHECK(dc.tick(0, 1.0) == Approx(0.9997 * 0.9997));
    CHECK(dc.tick(1, 2.0) == 2.0); // each channel on its own
    dc.clear();
    CHECK(dc.tick(0, 1.0) == 1.0);
    dc.tick(0, std::numeric_limits<double>::quiet_NaN());
    CHECK(std::isfinite(dc.tick(0, 0.5)));
    dc.tick(0, std::numeric_limits<double>::infinity());
    CHECK(std::isfinite(dc.tick(0, 0.5)));
    double y = 0.0;
    for (int i = 0; i < 200000; ++i) {
        y = dc.tick(1, 0.0);
    }
    CHECK(y == 0.0); // nothing tiny stays
}

/** Audio switches fade over ten milliseconds. */
TEST_CASE("audio_switches_fade_over_ten_milliseconds", "[audio]")
{
    Switches s;
    s.prepare(10, 1000.0);
    const std::vector<double> dry(10, 1.0);
    std::vector<double> wet(10, 0.5);
    const double* d = dry.data();
    double* w = wet.data();
    const auto run = [&] {
        wet.assign(10, 0.5);
        w = wet.data();
        s.apply(&d, 1, &w, 1, 10);
    };
    run();
    CHECK(wet == std::vector<double>(10, 0.5));
    s.set_mute(true);
    run();
    CHECK(wet[4] == Approx(0.25));
    CHECK(wet[9] == 0.0);
    s.set_bypass(true); // bypass wins over mute, as before
    run();
    CHECK(wet[4] == Approx(0.5));
    CHECK(wet[9] == 1.0);
    s.set_mute(false);
    s.set_bypass(false);
    run();
    CHECK(wet[9] == Approx(0.5));
}

/** Audio switches a channel without input is silent when bypassed. */
TEST_CASE("audio_switches_a_channel_without_input_is_silent_when_bypassed", "[audio]")
{
    Switches s;
    s.set_bypass(true);
    s.prepare(4, 48000.0);
    const std::vector<double> dry(4, 1.0);
    std::vector<double> left(4, 0.3), right(4, 0.3);
    const double* d = dry.data();
    double* wet[] = {left.data(), right.data()};
    s.apply(&d, 1, wet, 2, 4);
    CHECK(left == std::vector<double>(4, 1.0));
    CHECK(right == std::vector<double>(4, 0.0));
}

/** Audio panorama. */
TEST_CASE("audio_panorama", "[audio]")
{
    struct Case {
        double position;
        PanShape shape;
        double left, right;
    };
    const Case cases[] = {
        {0.0, PanShape::EqualPower, 0.707107, 0.707107}, {0.0, PanShape::SquareRoot, 0.707107, 0.707107}, {0.0, PanShape::Linear, 0.5, 0.5},
        {-0.5, PanShape::EqualPower, 0.924468, 0.381260}, {-0.5, PanShape::SquareRoot, 0.866591, 0.499019}, {-0.5, PanShape::Linear, 0.75, 0.25},
        {-1.0, PanShape::EqualPower, 1.0, 0.0}, {1.0, PanShape::EqualPower, 0.0, 1.0}, {-1.0, PanShape::SquareRoot, 1.0, 0.0},
        {1.0, PanShape::Linear, 0.0, 1.0}, {-7.0, PanShape::Linear, 1.0, 0.0}, {7.0, PanShape::Linear, 0.0, 1.0}};
    for (const Case& c : cases) {
        INFO(c.position << " " << static_cast<int>(c.shape));
        const PanGains g = pan_gains(c.position, c.shape, PanMode::Lookup);
        CHECK(g.left == Approx(c.left).margin(2e-6));
        CHECK(g.right == Approx(c.right).margin(2e-6));
    }
    const PanGains exact = pan_gains(-0.5, PanShape::EqualPower, PanMode::Calculate);
    CHECK(exact.left == Approx(std::cos(0.25 * std::acos(0.0))));
    CHECK(exact.right == Approx(std::sin(0.25 * std::acos(0.0))));
    const PanGains root = pan_gains(-0.5, PanShape::SquareRoot, PanMode::Calculate);
    CHECK(root.left == Approx(std::sqrt(0.75)));
    const PanGains nan = pan_gains(std::numeric_limits<double>::quiet_NaN(), PanShape::Linear, PanMode::Lookup);
    CHECK(nan.left == 0.5);
}

namespace {

/** @param od The overdrive. @param x A sample. @return What comes out of channel 0. */
double drive_one(Overdrive& od, double x)
{
    double y = 0.0;
    const double* in = &x;
    double* out = &y;
    od.process(&in, &out, 1);
    return y;
}

} // namespace

/** Audio overdrive modes. */
TEST_CASE("audio_overdrive_modes", "[audio]")
{
    Overdrive od(1);
    od.set_dc_blocker(false);
    CHECK(drive_one(od, 0.5) == Approx(0.532055).margin(1e-6)); // mode 1, drive 3: the defaults
    CHECK(drive_one(od, -0.5) == Approx(-0.532055).margin(1e-6));
    CHECK(drive_one(od, 1.0) == Approx(1.0));
    CHECK(drive_one(od, 5.0) == Approx(1.0));
    CHECK(drive_one(od, -5.0) == Approx(-1.0));
    od.set_mode(0);
    CHECK(drive_one(od, 0.5) == Approx(0.875));
    CHECK(drive_one(od, -0.5) == Approx(-0.875));
    CHECK(drive_one(od, 2.0) == 1.0);
    CHECK(drive_one(od, -2.0) == -1.0);
    od.set_drive(100.0); // clipped to 10
    CHECK(drive_one(od, 0.5) == Approx(1.0 - std::pow(0.5, 10.0)));
    od.set_drive(0.0); // clipped to 1
    CHECK(drive_one(od, 0.5) == Approx(0.5));
    od.set_preamp_db(6.0);
    CHECK(drive_one(od, 0.25) == Approx(0.25 * std::pow(10.0, 0.3)));
    od.set_drive(std::numeric_limits<double>::quiet_NaN());
    od.set_preamp_db(std::numeric_limits<double>::quiet_NaN());
    CHECK(std::isfinite(drive_one(od, 0.25)));
    CHECK(std::isfinite(drive_one(od, std::numeric_limits<double>::quiet_NaN())));
}

/** Audio overdrive dc blocker and channels. */
TEST_CASE("audio_overdrive_dc_blocker_and_channels", "[audio]")
{
    Overdrive od(2);
    od.set_mode(0);
    od.set_drive(1.0);
    const std::vector<double> a(4, 0.5), b(4, -0.5);
    std::vector<double> x(4), y(4);
    const double* in[] = {a.data(), b.data()};
    double* out[] = {x.data(), y.data()};
    od.process(in, out, 4);
    CHECK(x[0] == Approx(0.5));
    CHECK(x[3] == Approx(0.5 * std::pow(0.9997, 3)));
    CHECK(y[3] == Approx(-0.5 * std::pow(0.9997, 3)));
    od.clear();
    od.process(in, out, 4);
    CHECK(x[0] == Approx(0.5));
}
