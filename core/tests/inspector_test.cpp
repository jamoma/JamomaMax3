// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file inspector_test.cpp
 * @brief Unit tests for the inspector: the attributes of one node as rows, with the possible values, followed as the node changes.
 */

#include <catch2/catch_test_macros.hpp>

#include <algorithm>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "jamoma/data.hpp"
#include "jamoma/inspector.hpp"

using jamoma::Address;
using jamoma::Atom;
using jamoma::Data;
using jamoma::DataType;
using jamoma::Inspector;
using jamoma::InspectorRow;
using jamoma::Service;
using jamoma::Value;

namespace {

/** @return The row of a name, which must be there. @param rows The rows. @param name The name. */
InspectorRow row(const std::vector<InspectorRow>& rows, const std::string& name)
{
    const auto it = std::find_if(rows.begin(), rows.end(), [&name](const InspectorRow& r) { return r.name == name; });
    INFO(name);
    REQUIRE(it != rows.end());
    return *it;
}

/** @return Whether a list holds a word. @param list The list. @param word The word. */
bool has(const std::vector<std::string>& list, const std::string& word) { return std::find(list.begin(), list.end(), word) != list.end(); }

} // namespace

/** The rows are the attributes of the node, the value first, with what they hold now. */
TEST_CASE("inspector lists the attributes of a node")
{
    jamoma::Namespace ns;
    Data gain{Service::Parameter};
    gain.set_type(DataType::Decimal);
    gain.set_description("Gain");
    const auto s = ns.subscribe(Address::parse("/m/gain"), gain);
    gain.command({-3.0});
    Inspector inspector(ns, [] {});
    CHECK(inspector.title() == "no address");
    CHECK(inspector.rows().empty());
    inspector.set_address(Address::parse("/m/gain"));
    REQUIRE(inspector.present());
    CHECK(inspector.title() == "/m/gain");
    const auto rows = inspector.rows();
    const std::vector<std::string> order{"value", "type", "description", "default", "range", "clipmode", "stepsize", "dataspace", "unit", "ramp/drive",
                                         "ramp/function", "ramp/function/parameters", "ramp/status", "repetitions/filter", "active", "priority", "tags",
                                         "service"};
    REQUIRE(rows.size() == order.size());
    for (std::size_t i = 0; i < order.size(); ++i) {
        CHECK(rows[i].name == order[i]);
    }
    CHECK(row(rows, "value").value == Value{-3.0});
    CHECK(row(rows, "description").choices.empty());
}

/** Attributes with a fixed set of values list them; the units are those of the dataspace of the node. */
TEST_CASE("inspector lists the possible values")
{
    jamoma::Namespace ns;
    Data freq{Service::Parameter};
    freq.set_type(DataType::Decimal);
    const auto s = ns.subscribe(Address::parse("/m/freq"), freq);
    Inspector inspector(ns, [] {});
    inspector.set_address(Address::parse("/m/freq"));
    auto rows = inspector.rows();
    CHECK(row(rows, "type").choices == std::vector<std::string>{"none", "generic", "boolean", "integer", "decimal", "array", "string"});
    CHECK(row(rows, "clipmode").choices == std::vector<std::string>{"none", "low", "high", "both", "wrap", "fold"});
    CHECK(row(rows, "ramp/drive").choices == std::vector<std::string>{"none", "max", "system", "external"});
    CHECK(has(row(rows, "ramp/function").choices, "linear"));
    CHECK(has(row(rows, "ramp/function").choices, "easeInSine"));
    CHECK(has(row(rows, "dataspace").choices, "time"));
    const std::vector<std::string> spaces = row(rows, "dataspace").choices;
    CHECK(std::count(spaces.begin(), spaces.end(), "none") == 1);
    CHECK(row(rows, "unit").choices == std::vector<std::string>{"none"});
    freq.set_dataspace("time");
    CHECK(has(row(inspector.rows(), "unit").choices, "ms"));
}

/** Changes of the node, and its coming and going, are told. */
TEST_CASE("inspector follows the node")
{
    jamoma::Namespace ns;
    int told = 0;
    Inspector inspector(ns, [&told] { ++told; });
    inspector.set_address(Address::parse("/m/late"));
    CHECK_FALSE(inspector.present());
    CHECK(inspector.title() == "/m/late (gone)");
    auto late = std::make_unique<Data>(Service::Parameter);
    late->set_type(DataType::Integer);
    jamoma::Subscription s = ns.subscribe(Address::parse("/m/late"), *late);
    CHECK(told >= 1);
    CHECK(inspector.present());
    int before = told;
    late->command({std::int64_t{7}});
    CHECK(told > before);
    before = told;
    late->set_attribute("range", Value{0.0, 9.0});
    CHECK(told > before);
    before = told;
    s = jamoma::Subscription();
    CHECK(told > before);
    CHECK_FALSE(inspector.present());
    CHECK(inspector.rows().empty());
    before = told;
    late->command({std::int64_t{1}}); // no longer watched
    CHECK(told == before);
}

/** An inspector may go while its node stays. */
TEST_CASE("inspector may go before the node")
{
    jamoma::Namespace ns;
    Data d{Service::Parameter};
    const auto s = ns.subscribe(Address::parse("/m/d"), d);
    int told = 0;
    {
        Inspector inspector(ns, [&told] { ++told; });
        inspector.set_address(Address::parse("/m/d"));
    }
    const int before = told;
    d.command({1.0});
    CHECK(told == before);
}
