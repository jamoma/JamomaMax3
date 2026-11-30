// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file preset_state_test.cpp
 * @brief Unit tests for the state of a model as text: listing the parameters, writing and reading the lines, sending them back.
 */

#include <catch2/catch_test_macros.hpp>

#include <cmath>
#include <cstdint>
#include <limits>
#include <string>
#include <vector>

#include "jamoma/data.hpp"
#include "jamoma/model.hpp"
#include "jamoma/preset.hpp"
#include "jamoma/preset_files.hpp"

using jamoma::Address;
using jamoma::Atom;
using jamoma::Data;
using jamoma::DataType;
using jamoma::PresetEntry;
using jamoma::PresetManager;
using jamoma::Service;
using jamoma::Value;

namespace {

/** A model `/m` with two decimal parameters, `late` after `early` by priority, and a message. */
struct StateRig {
    jamoma::Namespace ns;                            /**< The namespace. */
    Data late{Service::Parameter};                   /**< `/m/a_late`, priority 2. */
    Data early{Service::Parameter};                  /**< `/m/z_early`, priority 1. */
    Data message{Service::Message};                  /**< `/m/go`. */
    std::vector<jamoma::Subscription> subscriptions; /**< The registrations. */
    PresetManager presets{ns, Address::parse("/m")}; /**< The manager under test. */

    StateRig()
    {
        late.set_type(DataType::Decimal);
        early.set_type(DataType::Decimal);
        late.set_priority(2);
        early.set_priority(1);
        subscriptions.push_back(ns.subscribe(Address::parse("/m/a_late"), late));
        subscriptions.push_back(ns.subscribe(Address::parse("/m/z_early"), early));
        subscriptions.push_back(ns.subscribe(Address::parse("/m/go"), message));
        late.command({2.0});
        early.command({1.0});
    }
};

/** @return An entry. @param address The relative address. @param value The value. */
PresetEntry entry(const std::string& address, Value value) { return {Address::parse(address), std::move(value)}; }

} // namespace

/** The state is what a preset would store: the parameters in recall order. */
TEST_CASE("state lists parameters in recall order")
{
    StateRig r;
    const auto state = r.presets.state();
    REQUIRE(state.size() == 2);
    CHECK(state[0].address.str() == "z_early");
    CHECK(state[1].address.str() == "a_late");
    CHECK(jamoma::write_state_text(state) == "z_early 1.0\na_late 2.0\n");
}

/** Symbols with spaces and quotes, symbols that look like numbers, empty strings and lists come back as they were. */
TEST_CASE("state text round trips values")
{
    const std::vector<PresetEntry> entries{entry("s", {Atom(std::string("two words"))}), entry("q", {Atom(std::string("say \"hi\" \\ now"))}),
                                           entry("n", {Atom(std::string("12"))}), entry("e", {Atom(std::string(""))}),
                                           entry("l.2/x", {Atom(std::int64_t{1}), Atom(2.5), Atom(std::string("three"))})};
    const auto read = jamoma::read_state_text(jamoma::write_state_text(entries));
    CHECK(read.problems.empty());
    REQUIRE(read.entries.size() == entries.size());
    for (std::size_t i = 0; i < entries.size(); ++i) {
        CHECK(read.entries[i].address.str() == entries[i].address.str());
        CHECK(read.entries[i].value == entries[i].value);
    }
}

/** A line that cannot be understood is reported with its number, and the others are read; empty lines and comments say nothing. */
TEST_CASE("a bad state line is a problem and the rest is read")
{
    const auto read = jamoma::read_state_text("# a comment\n\na 1\n- preset \"x\"\nalone\r\nWAIT 10\nb 2\n");
    REQUIRE(read.entries.size() == 2);
    CHECK(read.entries[1].address.str() == "b");
    REQUIRE(read.problems.size() == 3);
    CHECK(read.problems[0].find("line 4") == 0);
    CHECK(read.problems[1].find("line 5") == 0);
}

/** Applying sends the values to the parameters there are and reports the others. */
TEST_CASE("apply sends to existing parameters and reports missing ones")
{
    StateRig r;
    const auto report = r.presets.apply({entry("a_late", {7.0}), entry("nowhere", {1.0}), entry("z_early", {8.0})});
    CHECK(report.found);
    CHECK(report.applied == 2);
    REQUIRE(report.skipped.size() == 1);
    CHECK(report.skipped[0].str() == "nowhere");
    CHECK(r.late.value().at(0).as_double() == 7.0);
}

/** Applying a state is not a preset operation. */
TEST_CASE("apply changes no preset and not the current one")
{
    StateRig r;
    r.presets.new_preset("one");
    r.presets.new_preset("two");
    r.presets.recall("one");
    r.presets.apply({entry("a_late", {7.0})});
    CHECK(r.presets.names() == std::vector<std::string>{"one", "two"});
    CHECK(r.presets.current() == std::size_t{0});
    CHECK(r.presets.presets()[0].entries[1].value.at(0).as_double() == 2.0);
}

/** An editor may change the line ends and add or drop blank space at the end; anything else is a change. */
TEST_CASE("same state text ignores line ends and trailing blank space")
{
    CHECK(jamoma::same_state_text("a 1\nb 2\n", "a 1\r\nb 2"));
    CHECK(jamoma::same_state_text("a 1 \nb 2\n\n", "a 1\nb 2\n"));
    CHECK_FALSE(jamoma::same_state_text("a 1\nb 2\n", "a 1\nb 3\n"));
    CHECK_FALSE(jamoma::same_state_text("a 1\n", "a  1\n"));
}

/** Numbers that are not finite come back as numbers, and symbols that look like them stay symbols. */
TEST_CASE("state text round trips numbers that are not finite")
{
    const double inf = std::numeric_limits<double>::infinity();
    const std::vector<PresetEntry> entries{entry("i", {Atom(inf), Atom(-inf)}), entry("n", {Atom(std::numeric_limits<double>::quiet_NaN())}),
                                           entry("s", {Atom(std::string("inf")), Atom(std::string("nan"))}), entry("w", {Atom(std::string("infinite"))})};
    const std::string text = jamoma::write_state_text(entries);
    const auto read = jamoma::read_state_text(text);
    REQUIRE(read.entries.size() == 4);
    CHECK(read.entries[0].value == entries[0].value);
    REQUIRE_FALSE(read.entries[1].value[0].is_symbol());
    CHECK(std::isnan(read.entries[1].value[0].as_double()));
    CHECK(read.entries[2].value == entries[2].value);
    CHECK(read.entries[3].value == entries[3].value);
}

/** Only the lines that differ from those the editor was opened with are to be sent. */
TEST_CASE("changed state entries are those that differ from the opened text")
{
    const std::string opened = "a 1\nb 2.5\nc two\n";
    const auto edited = jamoma::read_state_text("a 1\nb 3.5\nc two\nd 4\n").entries;
    const auto changed = jamoma::changed_state_entries(opened, edited);
    REQUIRE(changed.size() == 2);
    CHECK(changed[0].address.str() == "b");
    CHECK(changed[1].address.str() == "d");
    CHECK(jamoma::changed_state_entries(opened, jamoma::read_state_text(opened).entries).empty());
}

/** The current preset is altered once a parameter no longer holds what it says. */
TEST_CASE("altered tells whether the values left the current preset")
{
    StateRig r;
    CHECK_FALSE(r.presets.altered()); // no current preset
    r.presets.new_preset("one");
    r.presets.recall("one");
    CHECK_FALSE(r.presets.altered());
    r.late.command({7.0});
    CHECK(r.presets.altered());
    r.late.command({2.0});
    CHECK_FALSE(r.presets.altered());
}

/** A preset line with a ramp is compared with where the ramp ends; one with a unit, or for a missing parameter, says nothing. */
TEST_CASE("altered ignores ramp times and units and missing parameters")
{
    StateRig r;
    r.presets.set_entries("one", {entry("a_late", {Atom(std::int64_t{2}), Atom(std::string("ramp")), Atom(std::int64_t{100})}),
                                  entry("z_early", {5.0, Atom(std::string("dB"))}), entry("nowhere", {1.0})});
    CHECK_FALSE(r.presets.altered());
}
