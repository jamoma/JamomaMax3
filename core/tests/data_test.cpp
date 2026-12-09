// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file data_test.cpp
 * @brief Unit tests for the data object (parameter, message, return).
 *
 * The expectations come from the old Jamoma code (TTData.cpp and TTDataTypedMethods.cpp, read for this milestone) and from the
 * old integration tests. Defaults per type (setType): decimal and array: value and default 0. (float), range 0. 1., step 0.1;
 * integer: 0, range 0 1, step 1; boolean: 0, range 0 1, step 1; string: the symbol none, no range; none: empty value;
 * generic: 0. Numeric types take a symbol as 0; the boolean type rejects a symbol (no change, no output).
 */

#include <catch2/catch_test_macros.hpp>

#include <cmath>
#include <cstdint>
#include <limits>
#include <memory>
#include <vector>

#include "jamoma/data.hpp"
#include "jamoma/dataspace.hpp"
#include "manual_clock.hpp"

using jamoma::Atom;
using jamoma::ClipMode;
using jamoma::Data;
using jamoma::DataType;
using jamoma::Service;
using jamoma::Value;

namespace {

/** A data object of a given type that records every output. */
struct Fixture {
    /** @param type The data type. */
    explicit Fixture(DataType type, Service service = Service::Parameter) : data(service)
    {
        data.set_type(type);
        data.set_output([this](const Value& v) { outputs.push_back(v); });
    }
    Data data;                   /**< The object under test. */
    std::vector<Value> outputs;  /**< Everything the object has output. */
};

/** A float atom. @param v The value. @return The atom. */
Atom f(double v) { return Atom(v); }
/** An integer atom. @param v The value. @return The atom. */
Atom i(std::int64_t v) { return Atom(v); }

} // namespace

/** Decimal defaults. */
TEST_CASE("decimal defaults")
{
    Data d;
    d.set_type(DataType::Decimal);
    REQUIRE(d.value() == Value{f(0.0)});
    REQUIRE(d.default_value() == Value{f(0.0)});
    REQUIRE(d.range() == Value{f(0.0), f(1.0)});
    REQUIRE(d.stepsize() == 0.1);
    REQUIRE_FALSE(d.initialized());
}

/** Integer defaults. */
TEST_CASE("integer defaults")
{
    Data d;
    d.set_type(DataType::Integer);
    REQUIRE(d.value() == Value{i(0)});
    REQUIRE(d.range() == Value{i(0), i(1)});
    REQUIRE(d.stepsize() == 1.0);
}

/** Array, boolean, string, none and generic defaults. */
TEST_CASE("other type defaults")
{
    Data a;
    a.set_type(DataType::Array);
    REQUIRE(a.value() == Value{f(0.0)});
    Data b;
    b.set_type(DataType::Boolean);
    REQUIRE(b.value() == Value{i(0)});
    REQUIRE(b.stepsize() == 1.0);
    Data s;
    s.set_type(DataType::String);
    REQUIRE(s.value() == Value{Atom("none")});
    REQUIRE(s.range().empty());
    Data n;
    n.set_type(DataType::None);
    REQUIRE(n.value().empty());
    Data g;
    g.set_type(DataType::Generic);
    REQUIRE(g.value() == Value{f(0.0)});
}

/** Type names map both ways; an unknown name is generic. */
TEST_CASE("type names round trip and unknown is generic")
{
    for (DataType t : {DataType::None, DataType::Generic, DataType::String, DataType::Boolean, DataType::Integer, DataType::Decimal, DataType::Array}) {
        REQUIRE(jamoma::data_type_from_name(jamoma::data_type_name(t)) == t);
    }
    REQUIRE(jamoma::data_type_from_name("nonsense") == DataType::Generic);
}

/** An integer sent to a decimal comes out as a float. */
TEST_CASE("decimal converts int input")
{
    Fixture x(DataType::Decimal);
    x.data.command(Value{i(3)});
    REQUIRE(x.outputs.size() == 1);
    REQUIRE(x.outputs[0] == Value{f(3.0)});
    REQUIRE(x.data.value() == Value{f(3.0)});
}

/** A float sent to an integer is truncated. */
TEST_CASE("integer truncates float input")
{
    Fixture x(DataType::Integer);
    x.data.command(Value{f(3.75)});
    REQUIRE(x.outputs.back() == Value{i(3)});
    x.data.command(Value{f(-3.75)});
    REQUIRE(x.outputs.back() == Value{i(-3)});
}

/** A decimal or integer keeps only the first atom of a list. */
TEST_CASE("decimal keeps the first atom of a list")
{
    Fixture x(DataType::Decimal);
    x.data.command(Value{f(1.5), f(2.5), f(3.5)});
    REQUIRE(x.outputs.back() == Value{f(1.5)});
}

/** A symbol sent to a decimal or integer becomes 0 (old behaviour). */
TEST_CASE("symbol to numeric type is zero")
{
    Fixture x(DataType::Decimal);
    x.data.command(Value{f(3.0)});
    x.data.command(Value{Atom("foo")});
    REQUIRE(x.outputs.back() == Value{f(0.0)});
    Fixture y(DataType::Integer);
    y.data.command(Value{i(7)});
    y.data.command(Value{Atom("foo")});
    REQUIRE(y.outputs.back() == Value{i(0)});
}

/** A command with no value outputs the current value and changes nothing. */
TEST_CASE("bang outputs current value")
{
    Fixture x(DataType::Decimal);
    x.data.command(Value{f(2.5)});
    x.data.command(Value{});
    REQUIRE(x.outputs.size() == 2);
    REQUIRE(x.outputs[1] == Value{f(2.5)});
    REQUIRE(x.data.value() == Value{f(2.5)});
}

/** Inc and dec move by the step size times the argument; without argument by the step size. */
TEST_CASE("inc and dec use the step size")
{
    Fixture x(DataType::Decimal);
    x.data.inc(Value{i(2)});
    REQUIRE(x.outputs.back() == Value{f(0.2)});
    x.data.dec(Value{i(4)});
    REQUIRE(std::fabs(x.outputs.back()[0].as_double() - (-0.2)) < 1e-12);
    Fixture y(DataType::Decimal);
    y.data.inc(Value{});
    REQUIRE(y.outputs.back() == Value{f(0.1)});
    y.data.dec(Value{});
    REQUIRE(std::fabs(y.outputs.back()[0].as_double()) < 1e-12);
    Fixture z(DataType::Integer);
    z.data.inc(Value{});
    REQUIRE(z.outputs.back() == Value{i(1)});
}

/** The range clips with the clip mode (old test: range 3..4, mode both). */
TEST_CASE("clipmode both clips to the range")
{
    Fixture x(DataType::Decimal);
    x.data.set_range(Value{f(3.0), f(4.0)});
    x.data.set_clipmode(ClipMode::Both);
    x.data.command(Value{f(-9.5)});
    REQUIRE(x.outputs.back() == Value{f(3.0)});
    x.data.command(Value{f(4.5)});
    REQUIRE(x.outputs.back() == Value{f(4.0)});
    x.data.command(Value{f(3.5)});
    REQUIRE(x.outputs.back() == Value{f(3.5)});
}

/** An array clips every element. */
TEST_CASE("array clips every element")
{
    Fixture x(DataType::Array);
    x.data.set_range(Value{f(0.0), f(1.0)});
    x.data.set_clipmode(ClipMode::Both);
    x.data.command(Value{f(-1.0), f(0.5), f(2.0)});
    REQUIRE(x.outputs.back() == Value{f(0.0), f(0.5), f(1.0)});
}

/** Old behaviour: an array takes the length of the list it is sent. */
TEST_CASE("array takes the length of the new list")
{
    Fixture x(DataType::Array);
    x.data.command(Value{i(1), i(2), i(3)});
    REQUIRE(x.data.value() == Value{f(1.0), f(2.0), f(3.0)});
    x.data.command(Value{i(5)});
    REQUIRE(x.data.value() == Value{f(5.0)});
}

/** The repetition filter drops a value equal to the current one once initialised; off it repeats. */
TEST_CASE("repetition filter drops equal value")
{
    Fixture on(DataType::Decimal);
    on.data.set_repetitions_filter(true);
    on.data.command(Value{f(3.14)});
    on.data.command(Value{f(3.14)});
    on.data.command(Value{f(3.14)});
    REQUIRE(on.outputs.size() == 1);
    on.data.command(Value{f(2.0)});
    REQUIRE(on.outputs.size() == 2);

    Fixture off(DataType::Decimal);
    off.data.set_repetitions_filter(false);
    off.data.command(Value{f(3.14)});
    off.data.command(Value{f(3.14)});
    REQUIRE(off.outputs.size() == 2);
}

/** The first value is always output, even if equal to the initial value. */
TEST_CASE("first value passes the repetition filter")
{
    Fixture x(DataType::Decimal);
    x.data.set_repetitions_filter(true);
    x.data.command(Value{f(0.0)});
    REQUIRE(x.outputs.size() == 1);
    REQUIRE(x.data.initialized());
}

/** Old quirk: the filter compares the unclipped new value with the previous (clipped) one. */
TEST_CASE("repetition filter compares before clipping")
{
    Fixture x(DataType::Decimal);
    x.data.set_repetitions_filter(true);
    x.data.set_range(Value{f(0.0), f(1.0)});
    x.data.set_clipmode(ClipMode::Both);
    x.data.command(Value{f(5.0)});
    x.data.command(Value{f(5.0)});
    REQUIRE(x.outputs.size() == 2);
    REQUIRE(x.outputs[1] == Value{f(1.0)});
}

/** Integers: the filter compares the truncated value. */
TEST_CASE("repetition filter on integers compares truncated values")
{
    Fixture x(DataType::Integer);
    x.data.set_repetitions_filter(true);
    x.data.command(Value{f(3.2)});
    x.data.command(Value{f(3.9)});
    REQUIRE(x.outputs.size() == 1);
}

/** An inactive object ignores commands. */
TEST_CASE("inactive ignores command")
{
    Fixture x(DataType::Decimal);
    x.data.set_active(false);
    x.data.command(Value{f(2.0)});
    REQUIRE(x.outputs.empty());
    REQUIRE(x.data.value() == Value{f(0.0)});
    x.data.set_active(true);
    x.data.command(Value{f(2.0)});
    REQUIRE(x.outputs.size() == 1);
}

/** A command issued from inside the output callback of the same object is dropped, not recursed. */
TEST_CASE("reentrant command from output is dropped")
{
    Data d;
    d.set_type(DataType::Decimal);
    int calls = 0;
    d.set_output([&](const Value&) {
        ++calls;
        d.command(Value{f(9.0)});
    });
    d.command(Value{f(1.0)});
    REQUIRE(calls == 1);
    REQUIRE(d.value() == Value{f(1.0)});
}

/** The output callback runs without the object's lock: it may read the object. */
TEST_CASE("output callback may read the object")
{
    Data d;
    d.set_type(DataType::Decimal);
    Value seen;
    d.set_output([&](const Value&) { seen = d.value(); });
    d.command(Value{f(4.0)});
    REQUIRE(seen == Value{f(4.0)});
}

/** Boolean: nonzero is 1; a symbol is rejected silently; a list of two leaves the value and outputs it. */
TEST_CASE("boolean maps nonzero to one and rejects symbols")
{
    Fixture x(DataType::Boolean);
    x.data.command(Value{i(5)});
    REQUIRE(x.outputs.back() == Value{i(1)});
    x.data.command(Value{f(0.0)});
    REQUIRE(x.outputs.back() == Value{i(0)});
    const std::size_t before = x.outputs.size();
    x.data.command(Value{Atom("foo")});
    REQUIRE(x.outputs.size() == before);
    x.data.command(Value{i(1)});
    x.data.command(Value{i(0), i(1)});
    REQUIRE(x.outputs.back() == Value{i(1)});
}

/** String: only the first atom counts; a number becomes its text. */
TEST_CASE("string keeps the first atom only")
{
    Fixture x(DataType::String);
    x.data.command(Value{Atom("a"), Atom("b")});
    REQUIRE(x.data.value() == Value{Atom("a")});
    x.data.command(Value{i(3)});
    REQUIRE(x.data.value() == Value{Atom("3")});
}

/** String: the range is a list of allowed symbols; a value outside is ignored but the current one is output. */
TEST_CASE("string range is an enumeration")
{
    Fixture x(DataType::String);
    x.data.set_range(Value{Atom("a"), Atom("b")});
    x.data.command(Value{Atom("b")});
    REQUIRE(x.data.value() == Value{Atom("b")});
    x.data.command(Value{Atom("c")});
    REQUIRE(x.data.value() == Value{Atom("b")});
    REQUIRE(x.outputs.back() == Value{Atom("b")});
}

/** String: the repetition filter compares the input with the current value. */
TEST_CASE("string repetition filter")
{
    Fixture x(DataType::String);
    x.data.set_repetitions_filter(true);
    x.data.command(Value{Atom("a")});
    x.data.command(Value{Atom("a")});
    REQUIRE(x.outputs.size() == 1);
}

/** Generic: any list is accepted as it is. */
TEST_CASE("generic accepts any list")
{
    Fixture x(DataType::Generic);
    x.data.command(Value{i(1), Atom("x"), f(2.5)});
    REQUIRE(x.data.value() == Value{i(1), Atom("x"), f(2.5)});
    REQUIRE(x.outputs.back() == Value{i(1), Atom("x"), f(2.5)});
}

/** None: every command outputs an empty value. */
TEST_CASE("none outputs an empty value")
{
    Fixture x(DataType::None);
    x.data.command(Value{f(3.0)});
    REQUIRE(x.outputs.size() == 1);
    REQUIRE(x.outputs[0].empty());
}

/** Init sends the default through the normal pipeline (so it is clipped) and sets initialised. */
TEST_CASE("init outputs the default through the pipeline")
{
    Fixture x(DataType::Decimal);
    x.data.set_default(Value{f(0.5)});
    REQUIRE_FALSE(x.data.initialized());
    x.data.init();
    REQUIRE(x.outputs.size() == 1);
    REQUIRE(x.outputs[0] == Value{f(0.5)});
    REQUIRE(x.data.initialized());

    Fixture y(DataType::Decimal);
    y.data.set_range(Value{f(0.0), f(1.0)});
    y.data.set_clipmode(ClipMode::Both);
    y.data.set_default(Value{f(5.0)});
    y.data.init();
    REQUIRE(y.outputs.back() == Value{f(1.0)});
}

/** Init resets the initialised flag before it sends the default. */
TEST_CASE("init clears initialised first")
{
    Fixture x(DataType::Decimal);
    x.data.set_repetitions_filter(true);
    x.data.set_default(Value{f(0.5)});
    x.data.command(Value{f(0.5)});
    REQUIRE(x.outputs.size() == 1);
    x.data.init();
    REQUIRE(x.outputs.size() == 2);
}

/** Changing the type resets the value and the untouched defaults; an explicit step size is kept. */
TEST_CASE("type change resets value and untouched defaults")
{
    Data d;
    d.set_type(DataType::Decimal);
    d.command(Value{f(0.7)});
    d.set_type(DataType::Integer);
    REQUIRE(d.value() == Value{i(0)});
    REQUIRE(d.stepsize() == 1.0);
    REQUIRE(d.range() == Value{i(0), i(1)});

    Data e;
    e.set_type(DataType::Decimal);
    e.set_stepsize(0.5);
    e.set_type(DataType::Integer);
    REQUIRE(e.stepsize() == 0.5);
}

/** Review Focus 5: range and clip mode may be set in either order. */
TEST_CASE("range then clipmode equals clipmode then range")
{
    Data a;
    a.set_type(DataType::Decimal);
    a.set_range(Value{f(3.0), f(4.0)});
    a.set_clipmode(ClipMode::Both);
    Data b;
    b.set_type(DataType::Decimal);
    b.set_clipmode(ClipMode::Both);
    b.set_range(Value{f(3.0), f(4.0)});
    Value out_a;
    Value out_b;
    a.set_output([&](const Value& v) { out_a = v; });
    b.set_output([&](const Value& v) { out_b = v; });
    a.command(Value{f(9.0)});
    b.command(Value{f(9.0)});
    REQUIRE(out_a == out_b);
    REQUIRE(out_a == Value{f(4.0)});
}

/** Review Focus 3: NaN sent to an integer is 0 and never undefined behaviour. */
TEST_CASE("nan to integer is zero")
{
    Fixture x(DataType::Integer);
    x.data.command(Value{f(std::nan(""))});
    REQUIRE(x.outputs.back() == Value{i(0)});
}

/** Review Focus 3: the largest 64-bit integer survives the integer type. */
TEST_CASE("int64 max survives the integer type")
{
    Fixture x(DataType::Integer);
    x.data.command(Value{i(std::numeric_limits<std::int64_t>::max())});
    REQUIRE(x.outputs.back() == Value{i(std::numeric_limits<std::int64_t>::max())});
}

/** Review Focus 3: infinity sent to a decimal with both clipping lands on the bound. */
TEST_CASE("infinity is clipped to the bound")
{
    Fixture x(DataType::Decimal);
    x.data.set_range(Value{f(0.0), f(1.0)});
    x.data.set_clipmode(ClipMode::Both);
    x.data.command(Value{f(std::numeric_limits<double>::infinity())});
    REQUIRE(x.outputs.back() == Value{f(1.0)});
}

/** Review Focus 3: a range with low above high is accepted and the bounds are swapped. */
TEST_CASE("range with low above high does not crash")
{
    Fixture x(DataType::Decimal);
    x.data.set_range(Value{f(10.0), f(0.0)});
    x.data.set_clipmode(ClipMode::Both);
    x.data.command(Value{f(5.0)});
    REQUIRE(x.outputs.back() == Value{f(5.0)});
    x.data.command(Value{f(15.0)});
    REQUIRE(x.outputs.back() == Value{f(10.0)});
}

/** Review Focus 3: a range with fewer than two bounds means no clipping. */
TEST_CASE("range with one bound means no clipping")
{
    Fixture x(DataType::Decimal);
    x.data.set_range(Value{f(3.0)});
    x.data.set_clipmode(ClipMode::Both);
    x.data.command(Value{f(50.0)});
    REQUIRE(x.outputs.back() == Value{f(50.0)});
}

/** The service, description, tags and priority are stored. */
TEST_CASE("descriptive attributes are stored")
{
    Data d(Service::Return);
    d.set_description("hello");
    d.set_tags({"a", "b"});
    d.set_priority(3);
    REQUIRE(d.service() == Service::Return);
    REQUIRE(d.description() == "hello");
    REQUIRE(d.tags().size() == 2);
    REQUIRE(d.priority() == 3);
}

/** A dataspace without an explicit unit uses its neutral unit. */
TEST_CASE("dataspace defaults to its neutral unit")
{
    Data d;
    d.set_type(DataType::Decimal);
    REQUIRE(d.dataspace() == "");
    d.set_dataspace("gain");
    REQUIRE(d.dataspace() == "gain");
    REQUIRE(d.unit() == "linear");
    d.set_unit("dB");
    REQUIRE(d.unit() == "dB");
}

/** A value without a unit in the command is stored as it is, in the object's unit. */
TEST_CASE("no unit in the command keeps the value as it is")
{
    Fixture x(DataType::Decimal);
    x.data.set_dataspace("gain");
    x.data.set_unit("db");
    x.data.command(Value{f(-6.0)});
    REQUIRE(x.outputs.back() == Value{f(-6.0)});
}

/** The unit in a command overrides the object's unit (old test: midigain object, linear 1. gives 100.). */
TEST_CASE("command unit overrides the object unit")
{
    Fixture x(DataType::Decimal);
    x.data.set_dataspace("gain");
    x.data.set_unit("midigain");
    x.data.command(Value{f(1.0), Atom("linear")});
    REQUIRE(std::fabs(x.outputs.back()[0].as_double() - 100.0) < 1e-9);
    Fixture y(DataType::Decimal);
    y.data.set_dataspace("gain");
    y.data.command(Value{f(-6.0206), Atom("dB")});
    REQUIRE(std::fabs(y.outputs.back()[0].as_double() - 0.5) < 1e-3);
}

/** An unknown unit in a command is ignored, not fatal. */
TEST_CASE("unknown unit in the command is ignored")
{
    Fixture x(DataType::Decimal);
    x.data.set_dataspace("gain");
    x.data.set_unit("db");
    x.data.command(Value{f(-6.0), Atom("furlongs")});
    REQUIRE(x.outputs.back() == Value{f(-6.0)});
}

/** Without a dataspace the unit in a command is dropped. */
TEST_CASE("unit without a dataspace is dropped")
{
    Fixture x(DataType::Decimal);
    x.data.command(Value{f(3.0), Atom("db")});
    REQUIRE(x.outputs.back() == Value{f(3.0)});
}

/** An integer object converts, then truncates. */
TEST_CASE("integer with a unit converts then truncates")
{
    Fixture x(DataType::Integer);
    x.data.set_dataspace("time");
    x.data.set_unit("ms");
    x.data.command(Value{f(2.0), Atom("second")});
    REQUIRE(x.outputs.back() == Value{i(2000)});
}

/** An array of positions is converted as a whole vector. */
TEST_CASE("array converts a position vector")
{
    Fixture x(DataType::Array);
    x.data.set_dataspace("position");
    x.data.set_unit("xyz");
    x.data.command(Value{f(90.0), f(0.0), f(1.0), Atom("aed")});
    REQUIRE(x.outputs.back().size() == 3);
    REQUIRE(std::fabs(x.outputs.back()[0].as_double() - 1.0) < 1e-9);
    REQUIRE(std::fabs(x.outputs.back()[1].as_double()) < 1e-9);
    REQUIRE(std::fabs(x.outputs.back()[2].as_double()) < 1e-9);
}

namespace {

/** A decimal data object with a manual clock and the max ramp drive; records every output. */
struct RampFixture {
    /** @param type The data type. */
    explicit RampFixture(DataType type = DataType::Decimal)
    {
        data.set_type(type);
        data.set_ramp_drive("max");
        data.set_clock(&clock);
        data.set_output([this](const Value& v) { outputs.push_back(v); });
    }
    ManualClock clock;           /**< The clock (declared before the data, so it outlives it). */
    Data data;                   /**< The object under test. */
    std::vector<Value> outputs;  /**< Everything output. */

    /** @return The first element of every output. */
    std::vector<double> firsts() const
    {
        std::vector<double> out;
        for (const Value& v : outputs) {
            out.push_back(v.at(0).as_double());
        }
        return out;
    }
};

} // namespace

/** Numeric types default to the max drive; the others to none. */
TEST_CASE("ramp drive defaults by type")
{
    Data d;
    d.set_type(DataType::Decimal);
    REQUIRE(d.ramp_drive() == "max");
    d.set_type(DataType::String);
    REQUIRE(d.ramp_drive() == "none");
    d.set_ramp_drive("system");
    REQUIRE(d.ramp_drive() == "system");
    REQUIRE(d.ramp_function() == "none"); // the old default; a ramp with it moves linearly
}

/** Old test ramp_and_clipmode: range 0..80, `0.` then `100. ramp 100`, per clip mode. */
TEST_CASE("ramp with fold clipmode matches the old sequence")
{
    RampFixture x;
    x.data.set_range(Value{f(0.0), f(80.0)});
    x.data.set_clipmode(ClipMode::Fold);
    x.data.command(Value{f(0.0)});
    x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    x.clock.advance(100.0);
    REQUIRE(x.firsts() == std::vector<double>{0, 0, 20, 40, 60, 80, 60});
    REQUIRE_FALSE(x.data.ramp_running());
}

/** Wrap. */
TEST_CASE("ramp with wrap clipmode matches the old sequence")
{
    RampFixture x;
    x.data.set_range(Value{f(0.0), f(80.0)});
    x.data.set_clipmode(ClipMode::Wrap);
    x.data.command(Value{f(0.0)});
    x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    x.clock.advance(100.0);
    REQUIRE(x.firsts() == std::vector<double>{0, 0, 20, 40, 60, 0, 20});
}

/** High and both stop at the upper bound; low reaches the target. */
TEST_CASE("ramp with high both and low clipmodes matches the old sequences")
{
    for (ClipMode mode : {ClipMode::High, ClipMode::Both}) {
        RampFixture x;
        x.data.set_range(Value{f(0.0), f(80.0)});
        x.data.set_clipmode(mode);
        x.data.command(Value{f(0.0)});
        x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
        x.clock.advance(100.0);
        REQUIRE(x.firsts() == std::vector<double>{0, 0, 20, 40, 60, 80, 80});
    }
    RampFixture low;
    low.data.set_range(Value{f(0.0), f(80.0)});
    low.data.set_clipmode(ClipMode::Low);
    low.data.command(Value{f(0.0)});
    low.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    low.clock.advance(100.0);
    REQUIRE(low.firsts() == std::vector<double>{0, 0, 20, 40, 60, 80, 100});
}

/** Old timing test: 0 then `1000. ramp 200` gives 0 and then 0 100 ... 1000. */
TEST_CASE("ramp timing matches the old test")
{
    RampFixture x;
    x.data.command(Value{f(0.0)});
    x.data.command(Value{f(1000.0), Atom("ramp"), i(200)});
    x.clock.advance(200.0);
    REQUIRE(x.firsts() == std::vector<double>{0, 0, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000});
}

/** Without a clock, or with the drive none, the ramp time is ignored and the target is set at once. */
TEST_CASE("ramp without a clock or drive sets the target at once")
{
    Fixture x(DataType::Decimal);
    x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    REQUIRE(x.outputs.size() == 1);
    REQUIRE(x.outputs[0] == Value{f(100.0)});
    RampFixture y;
    y.data.set_ramp_drive("none");
    y.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    REQUIRE(y.outputs.size() == 1);
    REQUIRE(y.outputs[0] == Value{f(100.0)});
}

/** A ramp starts from the current value, and ramp/status reports it. */
TEST_CASE("ramp starts from the current value and reports status")
{
    RampFixture x;
    x.data.command(Value{f(10.0)});
    x.data.command(Value{f(20.0), Atom("ramp"), i(40)});
    REQUIRE(x.data.ramp_running());
    x.clock.advance(20.0);
    REQUIRE(x.firsts() == std::vector<double>{10, 10, 15});
    x.clock.advance(20.0);
    REQUIRE(x.firsts().back() == 20.0);
    REQUIRE_FALSE(x.data.ramp_running());
}

/** Review Focus 4: a plain value during a ramp stops it. */
TEST_CASE("new value during a ramp stops the ramp")
{
    RampFixture x;
    x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    x.clock.advance(40.0);
    x.data.command(Value{f(5.0)});
    const std::size_t before = x.outputs.size();
    REQUIRE(x.outputs.back() == Value{f(5.0)});
    x.clock.advance(1000.0);
    REQUIRE(x.outputs.size() == before);
    REQUIRE_FALSE(x.data.ramp_running());
}

/** Review Focus 4: ramp 0 stops the ramp and sets the value; so does a bang (old behaviour). */
TEST_CASE("ramp zero and bang stop the ramp")
{
    RampFixture x;
    x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    x.clock.advance(20.0);
    x.data.command(Value{f(7.0), Atom("ramp"), i(0)});
    REQUIRE(x.outputs.back() == Value{f(7.0)});
    REQUIRE_FALSE(x.data.ramp_running());
    x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    x.clock.advance(20.0);
    x.data.command(Value{});
    REQUIRE_FALSE(x.data.ramp_running());
    const std::size_t before = x.outputs.size();
    x.clock.advance(1000.0);
    REQUIRE(x.outputs.size() == before);
}

/** Review Focus 4: a range change during a ramp clips the next tick. */
TEST_CASE("range change during a ramp clips the next tick")
{
    RampFixture x;
    x.data.set_clipmode(ClipMode::Both);
    x.data.set_range(Value{f(0.0), f(100.0)});
    x.data.command(Value{f(100.0), Atom("ramp"), i(100)});
    x.clock.advance(20.0);
    x.data.set_range(Value{f(0.0), f(30.0)});
    x.clock.advance(60.0);
    REQUIRE(x.firsts().back() == 30.0);
}

/** Review Focus 4: a data object destroyed with a tick pending is never called back. */
TEST_CASE("data destroyed while a tick is pending never calls back")
{
    ManualClock clock;
    int outputs = 0;
    {
        Data d;
        d.set_type(DataType::Decimal);
        d.set_ramp_drive("max");
        d.set_clock(&clock);
        d.set_output([&](const Value&) { ++outputs; });
        d.command(Value{f(100.0), Atom("ramp"), i(100)});
        REQUIRE(outputs == 1);
        REQUIRE(clock.has_pending());
    }
    clock.advance(1000.0);
    REQUIRE(outputs == 1);
    REQUIRE_FALSE(clock.has_pending());
}

/** An output callback may free the data object that is calling it; the command must not touch it afterwards (run under AddressSanitizer). */
TEST_CASE("output callback may free the data object during a command")
{
    auto data = std::make_unique<Data>();
    data->set_type(DataType::Decimal);
    int outputs = 0;
    data->set_output([&](const Value&) {
        ++outputs;
        data.reset();
    });
    data->command(Value{f(0.5)});
    REQUIRE(outputs == 1);
    REQUIRE(data == nullptr);
}

/** A ramp tick whose output frees the data object leaves nothing pending and nothing to call back. */
TEST_CASE("ramp tick may free the data object")
{
    ManualClock clock;
    auto data = std::make_unique<Data>();
    data->set_type(DataType::Decimal);
    data->set_ramp_drive("max");
    data->set_clock(&clock);
    int outputs = 0;
    data->set_output([&](const Value&) {
        if (++outputs == 2) {
            data.reset(); // the first tick frees the object
        }
    });
    data->command(Value{f(100.0), Atom("ramp"), i(100)});
    clock.advance(1000.0);
    REQUIRE(outputs == 2);
    REQUIRE_FALSE(clock.has_pending());
}

/** An integer ramp outputs whole numbers. */
TEST_CASE("integer ramp outputs whole numbers")
{
    RampFixture x(DataType::Integer);
    x.data.command(Value{i(0)});
    x.data.command(Value{i(10), Atom("ramp"), i(60)});
    x.clock.advance(60.0);
    REQUIRE(x.outputs.back() == Value{i(10)});
    for (const Value& v : x.outputs) {
        REQUIRE(v.at(0).is_int());
    }
}

/** An array ramps every element. */
TEST_CASE("array ramp moves every element")
{
    RampFixture x(DataType::Array);
    x.data.command(Value{f(0.0), f(0.0)});
    x.data.command(Value{f(100.0), f(200.0), Atom("ramp"), i(40)});
    x.clock.advance(20.0);
    REQUIRE(x.outputs.back() == Value{f(50.0), f(100.0)});
    x.clock.advance(20.0);
    REQUIRE(x.outputs.back() == Value{f(100.0), f(200.0)});
}

/** Old test ramp_and_dataspace: an object in dB ramps in dB steps. */
TEST_CASE("ramp in the object unit steps in that unit")
{
    RampFixture x;
    x.data.set_dataspace("gain");
    x.data.set_unit("db");
    x.data.command(Value{f(-20.0)});
    x.data.command(Value{f(0.0), Atom("ramp"), i(200)});
    x.clock.advance(200.0);
    const std::vector<double> expected{-20, -20, -18, -16, -14, -12, -10, -8, -6, -4, -2, 0};
    REQUIRE(x.firsts().size() == expected.size());
    for (std::size_t k = 0; k < expected.size(); ++k) {
        REQUIRE(std::fabs(x.firsts()[k] - expected[k]) < 1e-9); // the old test also used a tolerance
    }
}

/** A ramp with a unit in the command moves in that unit and is converted at every tick; it ends on the converted target. */
TEST_CASE("ramp with a command unit ends at the converted target")
{
    RampFixture x;
    x.data.set_dataspace("gain");
    x.data.set_unit("db");
    x.data.command(Value{f(0.1), Atom("linear")});
    REQUIRE(std::fabs(x.outputs.back()[0].as_double() - (-20.0)) < 1e-9);
    x.data.command(Value{f(1.0), Atom("linear"), Atom("ramp"), i(100)});
    x.clock.advance(100.0);
    REQUIRE(std::fabs(x.outputs.back()[0].as_double()) < 1e-9);
    // the middle tick (t = 60 ms) is the linear value 0.1 + 0.9 * 0.6 expressed in dB
    const double expected = 20.0 * std::log10(0.1 + 0.9 * 0.6);
    bool found = false;
    for (const Value& v : x.outputs) {
        found = found || std::fabs(v[0].as_double() - expected) < 1e-9;
    }
    REQUIRE(found);
}

/** The ramp function and its parameters are attributes. */
TEST_CASE("ramp function attributes")
{
    Data d;
    d.set_type(DataType::Decimal);
    d.set_ramp_function("linear");
    REQUIRE(d.ramp_function() == "linear");
    REQUIRE_FALSE(d.ramp_running());
}

/** The attribute table lists the 18 names in the order the Max objects use. */
TEST_CASE("attribute table lists the names in order")
{
    const std::vector<std::string> expected{"type", "range", "clipmode", "repetitions/filter", "default", "stepsize", "active",
                                            "priority", "description", "tags", "dataspace", "unit", "ramp/drive", "ramp/function",
                                            "ramp/function/parameters", "ramp/status", "value", "service"};
    REQUIRE(Data::attribute_names() == expected);
    Data d;
    for (const std::string& name : expected) {
        REQUIRE(d.has_attribute(name));
    }
    REQUIRE_FALSE(d.has_attribute("nonsense"));
}

/** Every attribute answers its current value in the form the old objects used. */
TEST_CASE("get attribute returns each current value")
{
    Data d(Service::Parameter);
    d.set_type(DataType::Decimal);
    d.set_range(Value{f(0.0), f(10.0)});
    d.set_clipmode(ClipMode::Both);
    d.set_repetitions_filter(true);
    d.set_default(Value{f(3.0)});
    d.set_stepsize(0.5);
    d.set_priority(2);
    d.set_description("a text");
    d.set_tags({"a", "b"});
    d.set_dataspace("gain");
    d.set_unit("db");
    d.set_ramp_drive("max");
    d.set_ramp_function("linear");
    REQUIRE(*d.get_attribute("type") == Value{Atom("decimal")});
    REQUIRE(*d.get_attribute("range") == Value{f(0.0), f(10.0)});
    REQUIRE(*d.get_attribute("clipmode") == Value{Atom("both")});
    REQUIRE(*d.get_attribute("repetitions/filter") == Value{i(1)});
    REQUIRE(*d.get_attribute("default") == Value{f(3.0)});
    REQUIRE(*d.get_attribute("stepsize") == Value{f(0.5)});
    REQUIRE(*d.get_attribute("active") == Value{i(1)});
    REQUIRE(*d.get_attribute("priority") == Value{i(2)});
    REQUIRE(*d.get_attribute("description") == Value{Atom("a text")});
    REQUIRE(*d.get_attribute("tags") == Value{Atom("a"), Atom("b")});
    REQUIRE(*d.get_attribute("dataspace") == Value{Atom("gain")});
    REQUIRE(*d.get_attribute("unit") == Value{Atom("db")});
    REQUIRE(*d.get_attribute("ramp/drive") == Value{Atom("max")});
    REQUIRE(*d.get_attribute("ramp/function") == Value{Atom("linear")});
    REQUIRE(*d.get_attribute("ramp/status") == Value{i(0)});
    REQUIRE(*d.get_attribute("service") == Value{Atom("parameter")});
    REQUIRE(d.get_attribute("value")->empty()); // nothing until initialised, as the old object
    d.init();
    REQUIRE(*d.get_attribute("value") == Value{f(3.0)});
    Data neutral;
    REQUIRE(*neutral.get_attribute("dataspace") == Value{Atom("none")});
    REQUIRE(*neutral.get_attribute("unit") == Value{Atom("none")});
}

/** Setting through the table is the same as the setters; read-only names are refused. */
TEST_CASE("set attribute applies and rejects read only")
{
    Data d;
    REQUIRE(d.set_attribute("type", Value{Atom("integer")}));
    REQUIRE(d.type() == DataType::Integer);
    REQUIRE(d.set_attribute("range", Value{i(0), i(5)}));
    REQUIRE(d.range() == Value{i(0), i(5)});
    REQUIRE(d.set_attribute("clipmode", Value{Atom("low")}));
    REQUIRE(d.clipmode() == ClipMode::Low);
    REQUIRE(d.set_attribute("dataspace", Value{Atom("none")}));
    REQUIRE(d.dataspace().empty());
    std::vector<Value> outputs;
    d.set_output([&outputs](const Value& v) { outputs.push_back(v); });
    REQUIRE(d.set_attribute("value", Value{i(3)})); // a command
    REQUIRE(outputs.size() == 1);
    REQUIRE(d.value() == Value{i(3)});
    const DataType before = d.type();
    for (const char* name : {"ramp/status", "service", "ramp/function/parameters"}) {
        REQUIRE_FALSE(d.set_attribute(name, Value{i(1)}));
    }
    REQUIRE(d.type() == before);
}

/** An unknown attribute is reported, not ignored. */
TEST_CASE("unknown attribute is reported")
{
    Data d;
    REQUIRE_FALSE(d.get_attribute("nonsense").has_value());
    REQUIRE_FALSE(d.set_attribute("nonsense", Value{i(1)}));
}

/** An observer of `value` hears every output, including every tick of a ramp, ending on the exact target. */
TEST_CASE("data observer hears value and ramp ticks")
{
    ManualClock clock;
    Data d;
    d.set_type(DataType::Decimal);
    d.set_ramp_drive("max");
    d.set_clock(&clock);
    std::vector<Value> outputs;
    d.set_output([&outputs](const Value& v) { outputs.push_back(v); });
    std::vector<Value> heard;
    const auto handle = d.observe("value", [&heard](const Value& v) { heard.push_back(v); });
    REQUIRE(handle != nullptr);
    d.command(Value{f(100.0), Atom("ramp"), i(100)});
    clock.advance(1000.0);
    REQUIRE(heard.size() >= 3);
    REQUIRE(heard == outputs);
    REQUIRE(heard.back() == Value{f(100.0)});
}

/** Other attributes notify when they are set by name. */
TEST_CASE("data observer hears other attributes")
{
    Data d;
    d.set_type(DataType::Decimal);
    std::vector<Value> ranges;
    std::vector<Value> units;
    std::vector<Value> actives;
    const auto r = d.observe("range", [&ranges](const Value& v) { ranges.push_back(v); });
    const auto u = d.observe("unit", [&units](const Value& v) { units.push_back(v); });
    const auto a = d.observe("active", [&actives](const Value& v) { actives.push_back(v); });
    d.set_attribute("range", Value{f(0.0), f(5.0)});
    d.set_attribute("dataspace", Value{Atom("gain")});
    d.set_attribute("unit", Value{Atom("db")});
    d.set_attribute("active", Value{i(0)});
    REQUIRE(ranges == std::vector<Value>{Value{f(0.0), f(5.0)}});
    REQUIRE(units == std::vector<Value>{Value{Atom("db")}});
    REQUIRE(actives == std::vector<Value>{Value{i(0)}});
}

/** Dropping the handle unregisters; a handle may outlive its data object; an unknown attribute gives an empty handle. */
TEST_CASE("observer handle unregisters and survives data")
{
    int calls = 0;
    std::shared_ptr<void> survivor;
    {
        Data d;
        d.set_type(DataType::Decimal);
        {
            const auto handle = d.observe("value", [&calls](const Value&) { ++calls; });
            d.command(Value{f(0.5)});
            REQUIRE(calls == 1);
        }
        d.command(Value{f(0.75)});
        REQUIRE(calls == 1);
        survivor = d.observe("value", [&calls](const Value&) { ++calls; });
        REQUIRE(d.observe("nonsense", [](const Value&) {}) == nullptr);
    }
    survivor.reset();
    REQUIRE(calls == 1);
}

/** An observer may drop its own handle and send a command from inside its callback. */
TEST_CASE("data observer may unregister and command in its callback")
{
    Data d;
    d.set_type(DataType::Decimal);
    int calls = 0;
    std::shared_ptr<void> handle;
    handle = d.observe("value", [&](const Value&) {
        ++calls;
        handle.reset();
        d.set_attribute("priority", Value{i(3)});
    });
    d.command(Value{f(0.5)});
    d.command(Value{f(0.6)});
    REQUIRE(calls == 1);
    REQUIRE(d.priority() == 3);
}

/** A ramp whose command names a unit other than the parameter's, converted back, follows the same path as a parameter in that unit (old ramp_and_dataspace test). */
TEST_CASE("ramp in another unit matches a parameter in that unit")
{
    ManualClock clock_aed, clock_xyz;
    Data aed, xyz;
    for (Data* d : {&aed, &xyz}) {
        d->set_type(DataType::Array);
        d->set_dataspace("position");
        d->set_ramp_drive("max");
        d->set_ramp_function("linear");
    }
    aed.set_unit("aed");
    xyz.set_unit("xyz");
    aed.set_clock(&clock_aed);
    xyz.set_clock(&clock_xyz);
    std::vector<Value> from_aed, from_xyz;
    aed.set_output([&](const Value& v) { from_aed.push_back(*jamoma::Dataspace::find("position")->convert(v, "aed", "xyz")); });
    xyz.set_output([&](const Value& v) { from_xyz.push_back(v); });
    aed.command(Value{f(-1.0), f(-1.0), f(-1.0), Atom("xyz")});
    aed.command(Value{f(0.9), f(0.2), f(7.0), Atom("xyz"), Atom("ramp"), i(200)});
    xyz.command(Value{f(-1.0), f(-1.0), f(-1.0)});
    xyz.command(Value{f(0.9), f(0.2), f(7.0), Atom("ramp"), i(200)});
    clock_aed.advance(1000.0);
    clock_xyz.advance(1000.0);
    REQUIRE(from_aed.size() == from_xyz.size());
    REQUIRE(from_aed.size() >= 4);
    for (std::size_t n = 0; n < from_aed.size(); ++n) {
        REQUIRE(from_aed[n].size() == 3);
        for (std::size_t k = 0; k < 3; ++k) {
            REQUIRE(std::fabs(from_aed[n][k].as_double() - from_xyz[n][k].as_double()) < 1e-6);
        }
    }
}

/** A ramp follows the easing function that is set (the old objects used the function library for it). */
TEST_CASE("a ramp follows its easing function")
{
    ManualClock clock;
    Fixture x(DataType::Decimal);
    x.data.set_clock(&clock);
    x.data.command({f(0.0)});
    REQUIRE(x.data.set_attribute("ramp/function", {Atom("easeInQuadratic")}));
    x.data.command({f(100.0), Atom("ramp"), i(100)});
    clock.advance(40.0);
    REQUIRE(std::fabs(x.data.value().at(0).as_double() - 16.0) < 1e-9); // (40/100)^2
    clock.advance(60.0);
    REQUIRE(x.data.value().at(0).as_double() == 100.0);
}

/** `ramp/function/parameters`: empty while no function is chosen (the old test of the defaults), else the parameters, or `none`. */
TEST_CASE("the parameters of the ramp function are listed")
{
    Data d;
    d.set_type(DataType::Decimal);
    REQUIRE(d.get_attribute("ramp/function/parameters")->empty());
    d.set_attribute("ramp/function", {Atom("linear")});
    REQUIRE(*d.get_attribute("ramp/function/parameters") == Value{Atom("none")});
    d.set_attribute("ramp/function", {Atom("tanh")});
    REQUIRE(*d.get_attribute("ramp/function/parameters") == Value{Atom("offset"), Atom("width")});
    d.set_attribute("ramp/function", {Atom("easeInQuadratic")});
    REQUIRE(*d.get_attribute("ramp/function/parameters") == Value{Atom("none")});
}

/** A parameter of the function is set and read by its name, and changes a ramp that is running. */
TEST_CASE("a parameter of the ramp function can be changed")
{
    ManualClock clock;
    Fixture x(DataType::Decimal);
    x.data.set_clock(&clock);
    x.data.command({f(0.0)});
    REQUIRE_FALSE(x.data.has_function_parameter("width"));
    x.data.set_attribute("ramp/function", {Atom("tanh")});
    REQUIRE(x.data.has_function_parameter("width"));
    REQUIRE(x.data.function_parameter("width") == Value{f(0.5)});
    x.data.command({f(100.0), Atom("ramp"), i(100)});
    clock.advance(20.0);
    const double wide = x.data.value().at(0).as_double();
    x.data.command({f(0.0)});
    REQUIRE(x.data.set_function_parameter("width", {f(0.1)}));
    REQUIRE(x.data.function_parameter("width") == Value{f(0.1)});
    x.data.command({f(100.0), Atom("ramp"), i(100)});
    clock.advance(20.0);
    REQUIRE(x.data.value().at(0).as_double() < wide - 1.0); // a narrower step starts more slowly
    REQUIRE_FALSE(x.data.set_function_parameter("nonsense", {f(1.0)}));
}

/** The settings of the ramp function in use are attributes of the object, under their own names. */
TEST_CASE("the settings of the ramp function are attributes")
{
    Data d;
    d.set_type(DataType::Decimal);
    CHECK_FALSE(d.has_attribute("powerValue"));
    CHECK_FALSE(d.set_attribute("powerValue", Value{f(3.0)}));
    REQUIRE(d.set_attribute("ramp/function", Value{Atom("power")}));
    REQUIRE(d.has_attribute("powerValue"));
    REQUIRE(d.set_attribute("powerValue", Value{f(3.0)}));
    REQUIRE(*d.get_attribute("powerValue") == d.function_parameter("powerValue"));
    REQUIRE((*d.get_attribute("powerValue"))[0].as_double() == 3.0);
    REQUIRE(d.set_attribute("symmetry", Value{Atom("axis")}));
    CHECK(*d.get_attribute("symmetry") == Value{Atom("axis")});
    CHECK_FALSE(d.set_attribute("symmetry", Value{Atom("sideways")})); // refused by the function
    CHECK(*d.get_attribute("symmetry") == Value{Atom("axis")});
    // a setting of another function is not there
    CHECK_FALSE(d.has_attribute("width"));
    CHECK_FALSE(d.get_attribute("width").has_value());
    REQUIRE(d.set_attribute("ramp/function", Value{Atom("tanh")}));
    CHECK_FALSE(d.has_attribute("powerValue"));
    CHECK(d.set_attribute("width", Value{f(5.0)}));
    // the table of attributes that every object has does not grow
    const auto& names = Data::attribute_names();
    CHECK(std::find(names.begin(), names.end(), "width") == names.end());
}

/** One who watches a setting hears it when the function is chosen and when it is set, also if watching began before. */
TEST_CASE("a setting of the ramp function can be watched")
{
    Data d;
    d.set_type(DataType::Decimal);
    std::vector<Value> heard;
    const auto watch = d.observe("powerValue", [&heard](const Value& v) { heard.push_back(v); });
    REQUIRE(watch);
    CHECK_FALSE(d.observe("nonesuch", [](const Value&) {}));
    d.set_attribute("ramp/function", Value{Atom("power")});
    REQUIRE(heard.size() == 1);
    d.set_attribute("powerValue", Value{f(2.0)});
    REQUIRE(heard.size() == 2);
    d.set_function_parameter("powerValue", Value{f(4.0)}); // as the message to the object itself
    REQUIRE(heard.size() == 3);
    CHECK(heard.back()[0].as_double() == 4.0);
    d.set_function_parameter("powerValue", Value{Atom("much")}); // refused: nothing to hear
    CHECK(heard.size() == 3);
}

namespace {

/** A float list. @param values The numbers. @return The value. */
Value floats(std::initializer_list<double> values)
{
    Value v;
    for (double x : values) {
        v.push_back(f(x));
    }
    return v;
}

/** An array parameter in a dataspace and unit (set after the type, as `@type array @dataspace .. @unit ..` does). */
std::unique_ptr<Data> array_in(const char* dataspace, const char* unit)
{
    auto d = std::make_unique<Data>();
    d->set_type(DataType::Array);
    d->set_dataspace(dataspace);
    d->set_unit(unit);
    return d;
}

} // namespace

/** An array in a vector dataspace starts as a vector of the length of its unit: one number is not a position, a colour or an orientation. */
TEST_CASE("array defaults follow the length of the unit")
{
    struct Case {
        const char* dataspace;
        const char* unit;
        Value expected;
    };
    const std::vector<Case> cases{
        {"position", "xyz", floats({0, 0, 0})},      {"position", "xy", floats({0, 0})},          {"position", "aed", floats({0, 0, 0})},
        {"position", "ad", floats({0, 0})},          {"position", "openGL", floats({0, 0, 0})},   {"position", "daz", floats({0, 0, 0})},
        {"color", "rgb", floats({0, 0, 0})},         {"color", "rgb8", floats({0, 0, 0})},        {"color", "cmy", floats({0, 0, 0})},
        {"color", "hsl", floats({0, 0, 0})},         {"color", "hsv", floats({0, 0, 0})},
        {"orientation", "quaternion", floats({0, 0, 0, 1})}, {"orientation", "euler", floats({0, 0, 0})}, {"orientation", "axis", floats({0, 0, 0, 0})},
    };
    for (const Case& c : cases) {
        INFO(c.dataspace << " " << c.unit);
        auto d = array_in(c.dataspace, c.unit);
        REQUIRE(d->default_value() == c.expected);
        REQUIRE(d->value() == c.expected);
    }
}

/** init outputs the whole vector. */
TEST_CASE("init of a position array outputs a position")
{
    Fixture x(DataType::Array);
    x.data.set_dataspace("position");
    x.data.set_unit("xyz");
    x.data.init();
    REQUIRE(x.outputs.size() == 1);
    REQUIRE(x.outputs[0] == floats({0, 0, 0}));
}

/** The order of the attributes of the box does not matter. */
TEST_CASE("the default of an array does not depend on the order of type and dataspace and unit")
{
    Data d;
    d.set_dataspace("position");
    d.set_unit("xy");
    d.set_type(DataType::Array);
    REQUIRE(d.default_value() == floats({0, 0}));

    Data e;
    e.set_unit("aed");
    e.set_dataspace("position");   // setting the dataspace resets the unit in a j.unit, here the unit set before stays
    e.set_type(DataType::Array);
    REQUIRE(e.default_value() == floats({0, 0, 0}));
}

/** A dataspace without a unit uses its neutral unit (cart3D, rgb, quaternion). */
TEST_CASE("an array with a dataspace and no unit starts in the neutral unit")
{
    Data p;
    p.set_type(DataType::Array);
    p.set_dataspace("position");
    REQUIRE(p.default_value() == floats({0, 0, 0}));

    Data o;
    o.set_type(DataType::Array);
    o.set_dataspace("orientation");
    REQUIRE(o.default_value() == floats({0, 0, 0, 1}));
}

/** The unit changes after the default was made: the default follows, with the value that was never set. */
TEST_CASE("a new unit gives a new default")
{
    auto d = array_in("position", "xyz");
    d->set_unit("xy");
    REQUIRE(d->default_value() == floats({0, 0}));
    REQUIRE(d->value() == floats({0, 0}));
    d->set_unit("xyz");
    REQUIRE(d->default_value() == floats({0, 0, 0}));
}

/** What the user set is kept. */
TEST_CASE("a default or a value that was set is not replaced by the unit")
{
    auto d = array_in("position", "xyz");
    d->set_default(floats({1, 2, 3}));
    d->set_unit("xy");
    REQUIRE(d->default_value() == floats({1, 2, 3}));

    auto e = array_in("position", "xyz");
    Value out;
    e->set_output([&out](const Value& v) { out = v; });
    e->command(floats({4, 5, 6}));
    e->set_unit("xy");
    REQUIRE(e->value() == floats({4, 5, 6}));
}

/** Scalar dataspaces, no dataspace and the other types keep the single 0. */
TEST_CASE("only an array in a vector dataspace changes its default")
{
    REQUIRE(array_in("gain", "dB")->default_value() == floats({0}));
    REQUIRE(array_in("time", "ms")->default_value() == floats({0}));
    REQUIRE(array_in("temperature", "Celsius")->default_value() == floats({0}));
    REQUIRE(array_in("angle", "degree")->default_value() == floats({0}));
    REQUIRE(array_in("distance", "meters")->default_value() == floats({0}));
    REQUIRE(array_in("speed", "km/h")->default_value() == floats({0}));
    REQUIRE(array_in("none", "none")->default_value() == floats({0}));

    Data none;
    none.set_type(DataType::Array);
    REQUIRE(none.default_value() == floats({0}));

    Data decimal;
    decimal.set_type(DataType::Decimal);
    decimal.set_dataspace("position");
    decimal.set_unit("xyz");
    REQUIRE(decimal.default_value() == floats({0}));
}

/** A new type starts from the defaults again (as the old setType). */
TEST_CASE("a position array that becomes decimal gets a single 0")
{
    auto d = array_in("position", "xyz");
    d->set_type(DataType::Decimal);
    REQUIRE(d->default_value() == floats({0}));
}
