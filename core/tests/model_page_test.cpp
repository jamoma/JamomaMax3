// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file model_page_test.cpp
 * @brief Unit tests for the HTML page that documents a model.
 */

#include <catch2/catch_test_macros.hpp>

#include <string>

#include "jamoma/data.hpp"
#include "jamoma/model.hpp"
#include "jamoma/model_page.hpp"

using jamoma::Address;
using jamoma::Atom;
using jamoma::Data;
using jamoma::DataType;
using jamoma::Service;
using jamoma::Value;

namespace {

/** @return The position of a text in the page, which must hold it. @param page The page. @param text The text. */
std::size_t at(const std::string& page, const std::string& text)
{
    const std::size_t position = page.find(text);
    INFO(text);
    REQUIRE(position != std::string::npos);
    return position;
}

} // namespace

/** The page names the model and lists parameters, messages and returns, each in its own part with its attributes. */
TEST_CASE("model page lists parameters and messages and returns with attributes")
{
    jamoma::Namespace ns;
    Data gain{Service::Parameter};
    Data nested{Service::Parameter};
    Data go{Service::Message};
    Data level{Service::Return};
    gain.set_type(DataType::Decimal);
    gain.set_range(Value{Atom(-24.0), Atom(24.0)});
    gain.set_clipmode(jamoma::ClipMode::Both);
    gain.set_dataspace("gain");
    gain.set_unit("dB");
    gain.set_description("Gain <in> \"dB\" & more");
    const auto a = ns.subscribe(Address::parse("/eq/gain"), gain);
    const auto b = ns.subscribe(Address::parse("/eq/filter.1/frequency"), nested);
    const auto c = ns.subscribe(Address::parse("/eq/go"), go);
    const auto d = ns.subscribe(Address::parse("/eq/level"), level);

    const std::string page = jamoma::model_page_html(ns, Address::parse("/eq"), "equalizer~", "A <model>");
    at(page, "<!DOCTYPE html>");
    at(page, "<title>equalizer~.model</title>");
    at(page, "A &lt;model&gt;");
    const std::size_t parameters = at(page, "<h2>Parameters</h2>");
    const std::size_t messages = at(page, "<h2>Messages</h2>");
    const std::size_t returns = at(page, "<h2>Returns</h2>");
    for (const char* heading : {"name", "type", "range", "clipmode", "ramp/drive", "ramp/function", "dataspace", "unit", "repetitions/filter", "default", "description"}) {
        at(page, std::string("<th>") + heading + "</th>");
    }
    CHECK(at(page, "<td>gain</td>") > parameters);
    CHECK(at(page, "<td>filter.1/frequency</td>") < messages);
    CHECK(at(page, "<td>go</td>") > messages);
    CHECK(at(page, "<td>go</td>") < returns);
    CHECK(at(page, "<td>level</td>") > returns);
    at(page, "<td>-24.0 24.0</td>");
    at(page, "<td>both</td>");
    at(page, "<td>dB</td>");
    at(page, "Gain &lt;in&gt; &quot;dB&quot; &amp; more");
}

/** A kind of which the model has none says so. */
TEST_CASE("model page says when there are none")
{
    jamoma::Namespace ns;
    const std::string page = jamoma::model_page_html(ns, Address::parse("/empty"), "empty", "");
    at(page, "<h2>Messages</h2>\n<p>None.</p>");
}
