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

/** The page names the model, links to jamoma.org and lists parameters, messages and returns, each in its own part. */
TEST_CASE("model page lists parameters and messages and returns with attributes")
{
    jamoma::Namespace ns;
    Data gain{Service::Parameter};
    Data go{Service::Message};
    Data level{Service::Return};
    Data generic{Service::Parameter};
    gain.set_type(DataType::Decimal);
    gain.set_range(Value{Atom(-24.0), Atom(24.0)});
    gain.set_clipmode(jamoma::ClipMode::Both);
    gain.set_dataspace("gain");
    gain.set_unit("dB");
    gain.set_description("Gain <in> \"dB\" & more");
    generic.set_tags({"generic"});
    const auto a = ns.subscribe(Address::parse("/eq/gain"), gain);
    const auto b = ns.subscribe(Address::parse("/eq/audio/mute"), generic);
    const auto c = ns.subscribe(Address::parse("/eq/go"), go);
    const auto d = ns.subscribe(Address::parse("/eq/level"), level);

    const std::string page = jamoma::model_page_html(ns, Address::parse("/eq"), "equalizer~", "A <model>");
    at(page, "<!DOCTYPE html>");
    at(page, "<title>equalizer~.model</title>");
    at(page, "A &lt;model&gt;");
    at(page, "href=\"https://jamoma.org\"");
    at(page, "#3a3e44"); // the colours of jamoma.org
    at(page, "#ddddd9");
    const std::size_t parameters = at(page, "<h2 id=\"parameters\">Parameters</h2>");
    const std::size_t messages = at(page, "<h2 id=\"messages\">Messages</h2>");
    const std::size_t returns = at(page, "<h2 id=\"returns\">Returns</h2>");
    const std::size_t generics = at(page, "<h2 id=\"generic\">Generic</h2>");
    for (const char* link : {"#parameters", "#messages", "#returns", "#generic"}) {
        at(page, std::string("<a href=\"") + link + "\">"); // the index at the side
    }
    CHECK(parameters < messages);
    CHECK(messages < returns);
    CHECK(returns < generics);
    for (const char* heading : {"name", "description", "type", "range", "unit"}) {
        at(page, std::string("<span>") + heading + "</span>");
    }
    const std::size_t row = at(page, "<span class=\"name\">gain</span><span>Gain &lt;in&gt; &quot;dB&quot; &amp; more</span><span>decimal</span><span>-24.0 24.0</span><span>dB</span>");
    CHECK(row > parameters);
    CHECK(row < messages);
    for (const char* detail : {"<dt>clipmode</dt><dd>both</dd>", "<dt>dataspace</dt><dd>gain</dd>", "<dt>default</dt>", "<dt>ramp/drive</dt>",
                               "<dt>ramp/function</dt>", "<dt>repetitions/filter</dt>"}) {
        CHECK(at(page.substr(row), detail) < messages - row);
    }
    CHECK(at(page, ">go</span>") > messages);
    CHECK(at(page, ">level</span>") > returns);
    CHECK(at(page, ">audio/mute</span>") > generics);
    at(page, "Expand all");
    at(page, "max-width: 1100px"); // narrow and centred in a large window
    at(page, "65ch");
    at(page, "<main style=\"--name: "); // names are not broken
    at(page, "summary.row:hover");
}

/** The instances of an array share one row; what differs between them is told in the details. */
TEST_CASE("model page shows an array in one row")
{
    jamoma::Namespace ns;
    Data one{Service::Parameter};
    Data two{Service::Parameter};
    Data three{Service::Parameter};
    Data gap_one{Service::Parameter};
    Data gap_three{Service::Parameter};
    for (Data* d : {&one, &two, &three}) {
        d->set_type(DataType::Decimal);
        d->set_description("Gain");
    }
    two.set_range(Value{Atom(0.0), Atom(5.0)});
    const auto a = ns.subscribe(Address::parse("/eq/filter.1/gain"), one);
    const auto b = ns.subscribe(Address::parse("/eq/filter.2/gain"), two);
    const auto c = ns.subscribe(Address::parse("/eq/filter.3/gain"), three);
    const auto d = ns.subscribe(Address::parse("/eq/tap.1"), gap_one);
    const auto e = ns.subscribe(Address::parse("/eq/tap.3"), gap_three);

    const std::string page = jamoma::model_page_html(ns, Address::parse("/eq"), "eq", "");
    at(page, ">filter.[1\xe2\x80\x93" "3]/gain</span>");
    CHECK(page.find("filter.2/gain</span>") == std::string::npos);
    at(page, ">tap.[1, 3]</span>");
    at(page, "<dt>range</dt><dd>0.0 1.0; filter.2/gain: 0.0 5.0</dd>"); // the first, then the one that differs from it
}

/** A kind of which the model has none says so. */
TEST_CASE("model page says when there are none")
{
    jamoma::Namespace ns;
    const std::string page = jamoma::model_page_html(ns, Address::parse("/empty"), "empty", "");
    at(page, "<h2 id=\"messages\">Messages</h2>\n<p>None.</p>");
}
