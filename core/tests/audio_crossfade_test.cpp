// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file audio_crossfade_test.cpp
 * @brief Tests of the crossfade (j.xfade~): each law and mode against the formulas of the old class, channels, the position, in-place use and the cost.
 */

#include "jamoma/audio/crossfade.hpp"

#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>

#include <chrono>
#include <cmath>
#include <limits>
#include <memory>
#include <vector>

using jamoma::audio::Crossfade;
using jamoma::audio::FadeMode;
using jamoma::audio::FadeShape;
using Catch::Approx;

namespace {

constexpr double kPi = 3.14159265358979323846;  /**< Pi. */

/** @param a A sample of the first signal. @param b Of the second. @param p The position. @param shape The law. @param mode The mode. @return The old formula's result. */
double expected(double a, double b, double p, FadeShape shape, FadeMode mode)
{
    const int i = static_cast<int>(p * 511.0);
    switch (shape) {
    case FadeShape::Linear:
        return b * p + a * (1.0 - p);
    case FadeShape::SquareRoot:
        if (mode == FadeMode::Lookup) {
            return b * std::sqrt(1.0 - (511 - i) / 511.0) + a * std::sqrt(1.0 - i / 511.0);
        }
        return b * std::sqrt(p) + a * std::sqrt(1.0 - p);
    case FadeShape::EqualPower:
        if (mode == FadeMode::Lookup) {
            return b * std::cos((511 - i) / 511.0 * kPi / 2) + a * std::cos(i / 511.0 * kPi / 2);
        }
        return b * std::sin(p * kPi / 2) + a * std::cos(p * kPi / 2);
    }
    return 0.0;
}

/** Fades one sample pair of one channel. @param x The crossfade. @param a The first sample. @param b The second. @return The result. */
double fade1(Crossfade& x, double a, double b)
{
    double ia[1] = {a}, ib[1] = {b}, o[1] = {0.0};
    const double* pa[1] = {ia};
    const double* pb[1] = {ib};
    double* po[1] = {o};
    x.process(pa, pb, po, 1);
    return o[0];
}

} // namespace

/** The fixed points: position 0 is the first signal, position 1 the second, in every law and mode. */
TEST_CASE("crossfade: position 0 gives the first signal and position 1 the second")
{
    for (auto shape : {FadeShape::EqualPower, FadeShape::SquareRoot, FadeShape::Linear}) {
        for (auto mode : {FadeMode::Lookup, FadeMode::Calculate}) {
            Crossfade x(1);
            x.set_shape(shape);
            x.set_mode(mode);
            x.set_position(0.0);
            CHECK(fade1(x, 0.8, 0.3) == Approx(0.8).margin(1e-9));
            x.set_position(1.0);
            CHECK(fade1(x, 0.8, 0.3) == Approx(0.3).margin(1e-9));
        }
    }
}

/** Each law and mode at 0, 0.25, 0.5, 1 against the formulas (equal power and linear at the half way point worked out by hand). */
TEST_CASE("crossfade: every law and mode against the formulas")
{
    for (auto shape : {FadeShape::EqualPower, FadeShape::SquareRoot, FadeShape::Linear}) {
        for (auto mode : {FadeMode::Lookup, FadeMode::Calculate}) {
            for (double p : {0.0, 0.25, 0.5, 1.0}) {
                Crossfade x(1);
                x.set_shape(shape);
                x.set_mode(mode);
                x.set_position(p);
                INFO("shape " << static_cast<int>(shape) << " mode " << static_cast<int>(mode) << " position " << p);
                CHECK(fade1(x, 0.8, 0.3) == Approx(expected(0.8, 0.3, p, shape, mode)).margin(1e-9));
            }
        }
    }
    Crossfade eq(1);
    eq.set_mode(FadeMode::Calculate);
    eq.set_position(0.5);
    CHECK(fade1(eq, 0.8, 0.3) == Approx((0.8 + 0.3) * std::sqrt(0.5)).margin(1e-9));
    Crossfade lin(1);
    lin.set_shape(FadeShape::Linear);
    lin.set_position(0.25);
    CHECK(fade1(lin, 0.8, 0.3) == Approx(0.3 * 0.25 + 0.8 * 0.75).margin(1e-12));
}

/** The lookup stays within one table step of the exact result (away from the end of the square root, where its slope is large). */
TEST_CASE("crossfade: lookup is within the table step of calculate")
{
    for (auto shape : {FadeShape::EqualPower, FadeShape::SquareRoot}) {
        for (double p : {0.1, 0.25, 0.5, 0.75, 0.9}) {
            Crossfade lookup(1), exact(1);
            lookup.set_shape(shape);
            exact.set_shape(shape);
            exact.set_mode(FadeMode::Calculate);
            lookup.set_position(p);
            exact.set_position(p);
            CHECK(std::abs(fade1(lookup, 0.8, 0.3) - fade1(exact, 0.8, 0.3)) < 0.01);
        }
    }
}

/** One, two, four and thirty-two channels: each channel is mixed on its own with the same position. */
TEST_CASE("crossfade: channels")
{
    for (std::size_t n : {std::size_t{1}, std::size_t{2}, std::size_t{4}, std::size_t{32}}) {
        Crossfade x(n);
        x.set_shape(FadeShape::Linear);
        x.set_position(0.5);
        std::vector<std::vector<double>> a(n, std::vector<double>(8)), b = a, o = a;
        std::vector<const double*> pa, pb;
        std::vector<double*> po;
        for (std::size_t c = 0; c < n; ++c) {
            for (std::size_t i = 0; i < 8; ++i) {
                a[c][i] = static_cast<double>(c + 1);
                b[c][i] = static_cast<double>(-static_cast<int>(i));
            }
            pa.push_back(a[c].data());
            pb.push_back(b[c].data());
            po.push_back(o[c].data());
        }
        x.process(pa.data(), pb.data(), po.data(), 8);
        for (std::size_t c = 0; c < n; ++c) {
            for (std::size_t i = 0; i < 8; ++i) {
                REQUIRE(o[c][i] == Approx(0.5 * a[c][i] + 0.5 * b[c][i]).margin(1e-12));
            }
        }
    }
    CHECK(Crossfade(0).channels() == 1);
    CHECK(Crossfade(100).channels() == 32);
}

/** The position: not a number is ignored, above 1 counts as 1, below 0 as 0. */
TEST_CASE("crossfade: the position is clipped and a non-number is ignored")
{
    Crossfade x(1);
    x.set_shape(FadeShape::Linear);
    x.set_position(0.25);
    x.set_position(std::numeric_limits<double>::quiet_NaN());
    CHECK(x.position() == Approx(0.25));
    x.set_position(5.0);
    CHECK(x.position() == 1.0);
    CHECK(fade1(x, 0.8, 0.3) == Approx(0.3));
    x.set_position(-1.0);
    CHECK(x.position() == 0.0);
    CHECK(fade1(x, 0.8, 0.3) == Approx(0.8));
    CHECK(Crossfade(1).position() == 0.5);
}

/** The output may be the array of an input. */
TEST_CASE("crossfade: the output can be one of the inputs")
{
    Crossfade x(1);
    x.set_shape(FadeShape::Linear);
    x.set_position(0.25);
    std::vector<double> a{1.0, 2.0, 3.0, 4.0}, b{4.0, 3.0, 2.0, 1.0};
    const double* pa[1] = {a.data()};
    const double* pb[1] = {b.data()};
    double* po[1] = {a.data()};
    x.process(pa, pb, po, 4);
    CHECK(a[0] == Approx(0.75 * 1.0 + 0.25 * 4.0));
    CHECK(a[3] == Approx(0.75 * 4.0 + 0.25 * 1.0));
    double* pb_out[1] = {b.data()};
    const double* pa2[1] = {a.data()};
    const double* pb2[1] = {b.data()};
    x.process(pa2, pb2, pb_out, 4);
    CHECK(b[0] == Approx(0.75 * a[0] + 0.25 * 4.0));
}

/** A finite signal gives a finite result for every position, law and mode. */
TEST_CASE("crossfade: the result is finite")
{
    for (auto shape : {FadeShape::EqualPower, FadeShape::SquareRoot, FadeShape::Linear}) {
        for (auto mode : {FadeMode::Lookup, FadeMode::Calculate}) {
            Crossfade x(1);
            x.set_shape(shape);
            x.set_mode(mode);
            for (int k = 0; k <= 100; ++k) {
                x.set_position(k / 100.0);
                REQUIRE(std::isfinite(fade1(x, 1e6, -1e6)));
            }
        }
    }
}

/** Four instances of two channels over blocks of 512 samples: a generous bound for use inside pfft~. */
TEST_CASE("crossfade: four instances are cheap")
{
    std::vector<std::unique_ptr<Crossfade>> xs;
    for (int k = 0; k < 4; ++k) {
        xs.push_back(std::make_unique<Crossfade>(2));
    }
    std::vector<double> a(512, 0.5), b(512, -0.25), o(512);
    const double* pa[2] = {a.data(), a.data()};
    const double* pb[2] = {b.data(), b.data()};
    double* po[2] = {o.data(), o.data()};
    const auto start = std::chrono::steady_clock::now();
    for (int block = 0; block < 2000; ++block) {
        for (auto& x : xs) {
            x->set_position((block % 100) / 100.0);
            x->process(pa, pb, po, 512);
        }
    }
    const double seconds = std::chrono::duration<double>(std::chrono::steady_clock::now() - start).count();
    CHECK(seconds < 2.0);
}

/** The channel argument of j.xfade~ is any number a patcher may give: it is brought into 1 to 32 without an undefined conversion. */
TEST_CASE("crossfade channel count from any number")
{
    using jamoma::audio::Crossfade;
    CHECK(Crossfade::channel_count(2.0) == 2);
    CHECK(Crossfade::channel_count(3.9) == 3);
    CHECK(Crossfade::channel_count(0.0) == 1);
    CHECK(Crossfade::channel_count(-1e300) == 1);
    CHECK(Crossfade::channel_count(1e300) == 32);
    CHECK(Crossfade::channel_count(std::numeric_limits<double>::infinity()) == 1);
    CHECK(Crossfade::channel_count(std::numeric_limits<double>::quiet_NaN()) == 1);
}
