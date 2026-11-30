// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file model_page.cpp
 * @brief The HTML page of a model (see model_page.hpp).
 */

#include "jamoma/model_page.hpp"

#include <vector>

#include "jamoma/data.hpp"
#include "jamoma/explorer.hpp"

namespace jamoma {

namespace {

/** @param text A text. @return The text with the characters HTML reads as markup replaced. */
std::string escaped(std::string_view text)
{
    std::string out;
    for (const char c : text) {
        switch (c) {
        case '&': out += "&amp;"; break;
        case '<': out += "&lt;"; break;
        case '>': out += "&gt;"; break;
        case '"': out += "&quot;"; break;
        default: out += c;
        }
    }
    return out;
}

/** The attributes shown, in the order of the old page (the default value is new), with the description last. */
constexpr const char* kColumns[] = {"type",      "range",  "clipmode",           "ramp/drive", "ramp/function",
                                    "dataspace", "unit",   "repetitions/filter", "default",    "description"};

/**
 * Writes one part of the page.
 * @param page Where to add it. @param heading Its heading. @param names The addresses relative to the model. @param ns The namespace. @param model The model.
 */
void table(std::string& page, const char* heading, const std::vector<std::string>& names, Namespace& ns, const Address& model)
{
    page += std::string("<h2>") + heading + "</h2>\n";
    if (names.empty()) {
        page += "<p>None.</p>\n";
        return;
    }
    page += "<table>\n<tr><th>name</th>";
    for (const char* column : kColumns) {
        page += std::string("<th>") + column + "</th>";
    }
    page += "</tr>\n";
    for (const std::string& name : names) {
        Node* node = ns.lookup(model.append(Address::parse(name)));
        auto* data = node != nullptr ? dynamic_cast<Data*>(node->object()) : nullptr;
        if (data == nullptr) {
            continue; // it went while the page was written
        }
        page += "<tr><td>" + escaped(name) + "</td>";
        for (const char* column : kColumns) {
            const std::optional<Value> value = data->get_attribute(column);
            page += "<td>" + escaped(value ? to_string(*value) : std::string()) + "</td>";
        }
        page += "</tr>\n";
    }
    page += "</table>\n";
}

/** @param first Names. @param second More names. @return Both, in that order. */
std::vector<std::string> joined(std::vector<std::string> first, const std::vector<std::string>& second)
{
    first.insert(first.end(), second.begin(), second.end());
    return first;
}

} // namespace

std::string model_page_html(Namespace& ns, const Address& model, std::string_view model_class, std::string_view description)
{
    ModelExplorer explorer(ns, [] {});
    explorer.set_model(model);
    const ModelContents contents = explorer.contents();

    const std::string title = escaped(model_class) + ".model";
    std::string page = "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n<meta charset=\"utf-8\">\n<title>" + title +
                       "</title>\n<style>\n"
                       ":root { color-scheme: light dark; }\n"
                       "body { font-family: -apple-system, 'Segoe UI', Arial, sans-serif; margin: 2em; }\n"
                       "table { border-collapse: collapse; width: 100%; font-size: 90%; }\n"
                       "th, td { border: 1px solid #8886; padding: 0.3em 0.5em; text-align: left; vertical-align: top; }\n"
                       "td:first-child { font-weight: bold; }\n"
                       "</style>\n</head>\n<body>\n<h1>" +
                       title + "</h1>\n";
    if (!description.empty()) {
        page += "<p>" + escaped(description) + "</p>\n";
    }
    page += "<p>Address: <code>" + escaped(model.str()) + "</code></p>\n";
    table(page, "Parameters", joined(contents.parameters, contents.generic_parameters), ns, model);
    table(page, "Messages", joined(contents.messages, contents.generic_messages), ns, model);
    table(page, "Returns", joined(contents.returns, contents.generic_returns), ns, model);
    page += "</body>\n</html>\n";
    return page;
}

} // namespace jamoma
