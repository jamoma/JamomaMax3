// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file sender_test.cpp
 * @brief Unit tests for the sender (rules in docs/inventory/send-receive.md).
 */

#include <catch2/catch_test_macros.hpp>

#include <limits>
#include <memory>
#include <string>
#include <vector>

#include "jamoma/data.hpp"
#include "jamoma/model.hpp"
#include "jamoma/receiver.hpp"
#include "jamoma/sender.hpp"
#include "manual_clock.hpp"

using jamoma::Address;
using jamoma::Atom;
using jamoma::Data;
using jamoma::DataType;
using jamoma::Model;
using jamoma::Namespace;
using jamoma::Receiver;
using jamoma::Sender;
using jamoma::Subscription;
using jamoma::Value;

namespace {

/** A float atom. @param v The value. @return The atom. */
Atom f(double v) { return Atom(v); }

/** A decimal parameter registered in a namespace. */
struct Param {
    /** @param ns The namespace. @param address Where to register it. */
    Param(Namespace& ns, const std::string& address) : subscription(ns.subscribe(Address::parse(address), data))
    {
        data.set_type(DataType::Decimal);
    }
    Data data;                  /**< The data object. */
    Subscription subscription;  /**< Its registration. */
};

} // namespace

/** A value sent to a parameter is a command: a ramp command starts a ramp. */
TEST_CASE("value reaches parameter as a command")
{
    Namespace ns;
    ManualClock clock;
    Param p(ns, "/m/p");
    p.data.set_ramp_drive("max");
    p.data.set_clock(&clock);
    Sender s(ns);
    s.set_address(Address::parse("/m/p"));
    REQUIRE(s.send(Value{f(100.0), Atom("ramp"), Atom(std::int64_t(200))}));
    REQUIRE(p.data.ramp_running());
    clock.advance(1000.0);
    REQUIRE(p.data.value() == Value{f(100.0)});
}

/** An attribute address sets that attribute. */
TEST_CASE("attribute address sets the attribute")
{
    Namespace ns;
    Param p(ns, "/m/p");
    Sender s(ns);
    s.set_address(Address::parse("/m/p:range"));
    REQUIRE(s.send(Value{f(0.0), f(10.0)}));
    REQUIRE(p.data.range() == Value{f(0.0), f(10.0)});
}

/** A wildcard reaches every match. */
TEST_CASE("wildcard reaches every match")
{
    Namespace ns;
    Param a(ns, "/m/a");
    Param b(ns, "/m/b");
    Param other(ns, "/n/a");
    Sender s(ns);
    s.set_address(Address::parse("/m/*"));
    REQUIRE(s.send(Value{f(0.5)}));
    REQUIRE(a.data.value() == Value{f(0.5)});
    REQUIRE(b.data.value() == Value{f(0.5)});
    REQUIRE(other.data.value() == Value{f(0.0)});
}

/** Nothing reached gives false: no node, no address, an unknown attribute. */
TEST_CASE("unknown target returns false")
{
    Namespace ns;
    Param p(ns, "/m/p");
    Sender s(ns);
    REQUIRE_FALSE(s.send(Value{f(0.5)})); // no address yet
    s.set_address(Address::parse("/m/nothing"));
    REQUIRE_FALSE(s.send(Value{f(0.5)}));
    s.set_address(Address::parse("/m/p:nonsense"));
    REQUIRE_FALSE(s.send(Value{f(0.5)}));
}

/** Review focus 1: a deleted target is not touched; a new one at the same address is reached. */
TEST_CASE("deleted target is not touched")
{
    Namespace ns;
    Sender s(ns);
    s.set_address(Address::parse("/m/p"));
    {
        Param p(ns, "/m/p");
        REQUIRE(s.send(Value{f(0.5)}));
    }
    REQUIRE_FALSE(s.send(Value{f(0.6)}));
    Param again(ns, "/m/p");
    REQUIRE(s.send(Value{f(0.7)}));
    REQUIRE(again.data.value() == Value{f(0.7)});
}

/** A model forwards a message whose first element is a symbol to the member of that name. */
TEST_CASE("model forwards to member")
{
    Namespace ns;
    Model m(ns, Address::parse("/m"));
    Param p(ns, "/m/p");
    Sender s(ns);
    s.set_address(Address::parse("/m"));
    REQUIRE(s.send(Value{Atom("p"), f(0.7)}));
    REQUIRE(p.data.value() == Value{f(0.7)});
    REQUIRE_FALSE(s.send(Value{f(0.7)}));               // no symbol first
    REQUIRE_FALSE(s.send(Value{Atom("nothing"), f(1)})); // no such member
}

/** Review focus 2: a receiver whose callback sends to the same parameter through the same sender is dropped once. */
TEST_CASE("recursion through receiver is dropped once")
{
    Namespace ns;
    Param p(ns, "/m/p");
    Sender s(ns);
    s.set_address(Address::parse("/m/p"));
    int callbacks = 0;
    bool inner_reached = true;
    Receiver r(ns, [](const Address&) {}, [&](const Value&) {
        ++callbacks;
        inner_reached = s.send(Value{f(0.9)}); // the guard of s drops this one: nothing is reached
    });
    r.set_address(Address::parse("/m/p"));
    callbacks = 0; // the report on binding
    REQUIRE(s.send(Value{f(0.5)}));
    REQUIRE(callbacks == 1);
    REQUIRE_FALSE(inner_reached); // only the sender's own guard can make this false: the Data would have accepted a command
    REQUIRE(p.data.value() == Value{f(0.5)});
}

/** Review focus 2: two parameters that drive each other through senders and receivers settle. */
TEST_CASE("two parameters bound through sender and receiver settle")
{
    Namespace ns;
    Param a(ns, "/m/a");
    Param b(ns, "/m/b");
    a.data.set_repetitions_filter(true);
    b.data.set_repetitions_filter(true);
    Sender to_a(ns), to_b(ns), entry(ns);
    to_a.set_address(Address::parse("/m/a"));
    to_b.set_address(Address::parse("/m/b"));
    entry.set_address(Address::parse("/m/a"));
    Value last_a, last_b;
    Receiver ra(ns, [](const Address&) {}, [&](const Value& v) { last_a = v; to_b.send(v); });
    Receiver rb(ns, [](const Address&) {}, [&](const Value& v) { last_b = v; to_a.send(v); });
    (void)last_a;
    (void)last_b;
    ra.set_address(Address::parse("/m/a"));
    rb.set_address(Address::parse("/m/b"));
    REQUIRE(entry.send(Value{f(0.5)}));
    REQUIRE(a.data.value() == Value{f(0.5)});
    REQUIRE(b.data.value() == Value{f(0.5)});
}

/** The addresses `:inc` and `:dec` step a parameter, with or without a number of steps (the buttons of a view send a bang). */
TEST_CASE("inc and dec addresses step a parameter")
{
    Namespace ns;
    Param p(ns, "/m/bands");
    p.data.set_type(DataType::Integer);
    p.data.command(Value{Atom(std::int64_t{5})});
    Sender s(ns);
    s.set_address(Address::parse("/m/bands:inc"));
    REQUIRE(s.send(Value{}));
    CHECK(p.data.value().at(0).as_int() == 6);
    REQUIRE(s.send(Value{Atom(std::int64_t{3})}));
    CHECK(p.data.value().at(0).as_int() == 9);
    s.set_address(Address::parse("/m/bands:dec"));
    REQUIRE(s.send(Value{}));
    CHECK(p.data.value().at(0).as_int() == 8);
}

/** A send to `parameter:powerValue` sets that setting of the ramp function, as a cue script does. */
TEST_CASE("a setting of the ramp function is reached by address")
{
    Namespace ns;
    Param p(ns, "/m/p");
    Sender s(ns);
    s.set_address(Address::parse("/m/p:powerValue"));
    CHECK_FALSE(s.send(Value{f(3.0)})); // no function chosen: nothing answers
    Sender function(ns);
    function.set_address(Address::parse("/m/p:ramp/function"));
    REQUIRE(function.send(Value{Atom("power")}));
    REQUIRE(s.send(Value{f(3.0)}));
    CHECK(p.data.function_parameter("powerValue")[0].as_double() == 3.0);
}

/** A model address with the attribute `preset:mix` sends the weighted mix of its presets, as the message of the model does (`amogwai~` sends its weights this way). */
TEST_CASE("a model's preset:mix is reached through its address")
{
    Namespace ns;
    Model m(ns, Address::parse("/m"));
    Param a(ns, "/m/a");
    m.presets().new_preset("lo");
    a.data.command(Value{f(10.0)});
    m.presets().new_preset("hi");
    Sender s(ns);
    s.set_address(Address::parse("/m:preset:mix"));
    REQUIRE(s.send(Value{Atom("lo"), f(3.0), Atom("hi"), f(1.0)}));
    REQUIRE(a.data.value() == Value{f(2.5)});
    // presets by their position (from 1), as `amogwai~` names them, and a list that is not pairs or names no preset reaches nothing
    REQUIRE(s.send(Value{Atom(std::int64_t(1)), f(1.0), Atom(std::int64_t(2)), f(1.0)}));
    REQUIRE(a.data.value() == Value{f(5.0)});
    REQUIRE_FALSE(s.send(Value{Atom("lo"), f(1.0), Atom("hi")}));
    REQUIRE_FALSE(s.send(Value{Atom("missing"), f(1.0)}));
    REQUIRE_FALSE(s.send(Value{}));
    // the form of the old objects, `<model>/preset:mix`, is the same message
    a.data.command(Value{f(0.0)});
    Sender old(ns);
    old.set_address(Address::parse("/m/preset:mix"));
    REQUIRE(old.send(Value{Atom("lo"), f(3.0), Atom("hi"), f(1.0)}));
    REQUIRE(a.data.value() == Value{f(2.5)});
    Sender nothing(ns);
    nothing.set_address(Address::parse("/n/preset:mix")); // there is no model /n
    REQUIRE_FALSE(nothing.send(Value{Atom("lo"), f(1.0)}));
}

/** A model address with the attribute `preset:new` stores the present state as a preset, as the message of the model does (`preset_converter` makes its presets this way). */
TEST_CASE("a model's preset:new is reached through its address")
{
    Namespace ns;
    Model m(ns, Address::parse("/m"));
    Param a(ns, "/m/a");
    m.presets().new_preset("first");
    a.data.command(Value{f(10.0)});
    Sender s(ns);
    s.set_address(Address::parse("/m:preset:new"));
    REQUIRE(s.send(Value{Atom("ten")}));
    a.data.command(Value{f(20.0)});
    // with a position (from 1) in front of the name, and in the form of the old objects, `<model>/preset:new`
    Sender old(ns);
    old.set_address(Address::parse("/m/preset:new"));
    REQUIRE(old.send(Value{Atom(std::int64_t(1)), Atom("twenty")}));
    a.data.command(Value{f(0.0)});
    REQUIRE(m.presets().recall("ten").found);
    CHECK(a.data.value() == Value{f(10.0)});
    REQUIRE(m.presets().recall("1").found);
    CHECK(a.data.value() == Value{f(20.0)});
    CHECK_FALSE(s.send(Value{})); // no name
}

/** A model address with `preset:recall` recalls a preset, by name or position (the old objects also wrote it `<model>/preset/recall`). */
TEST_CASE("a model's preset:recall is reached through its address")
{
    Namespace ns;
    Model m(ns, Address::parse("/m"));
    Param a(ns, "/m/a");
    a.data.command(Value{f(10.0)});
    m.presets().new_preset("foo");
    a.data.command(Value{f(20.0)});
    m.presets().new_preset("bar");
    for (const char* text : {"/m:preset:recall", "/m/preset:recall", "/m/preset/recall"}) {
        CAPTURE(text);
        Sender s(ns);
        s.set_address(Address::parse(text));
        REQUIRE(s.send(Value{Atom("foo")}));
        CHECK(a.data.value() == Value{f(10.0)});
        REQUIRE(s.send(Value{Atom(std::int64_t(2))})); // a position, counted from 1
        CHECK(a.data.value() == Value{f(20.0)});
        CHECK_FALSE(s.send(Value{Atom("missing")}));
        CHECK_FALSE(s.send(Value{}));
        CHECK_FALSE(s.send(Value{Atom("foo"), Atom("bar")}));
        CHECK(a.data.value() == Value{f(20.0)});
    }
}

/** Keys and factors that are not finite numbers must neither be undefined behaviour nor turn values into NaN; a position of digits too long for any integer names nothing. */
TEST_CASE("preset keys and factors that are not finite are refused or ignored")
{
    Namespace ns;
    Model m(ns, Address::parse("/m"));
    Param a(ns, "/m/a");
    a.data.command(Value{f(10.0)});
    m.presets().new_preset("ten");
    a.data.command(Value{f(20.0)});
    m.presets().new_preset("twenty");
    const double inf = std::numeric_limits<double>::infinity();
    const double nan = std::numeric_limits<double>::quiet_NaN();
    Sender mix(ns);
    mix.set_address(Address::parse("/m:preset:mix"));
    CHECK_FALSE(mix.send(Value{f(nan), f(1.0)}));
    CHECK_FALSE(mix.send(Value{f(inf), f(1.0)}));
    // a factor that is not finite counts as 0
    REQUIRE(mix.send(Value{Atom("ten"), f(inf), Atom("twenty"), f(1.0)}));
    CHECK(a.data.value() == Value{f(20.0)});
    CHECK_FALSE(m.presets().recall("99999999999999999999999999").found);
    Sender make(ns);
    make.set_address(Address::parse("/m:preset:new"));
    REQUIRE(make.send(Value{f(nan), Atom("first")}));
    CHECK(m.presets().names().front() == "first");
    REQUIRE(make.send(Value{f(inf), Atom("last")}));
    CHECK(m.presets().names().back() == "last");
}
