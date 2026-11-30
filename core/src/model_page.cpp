// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file model_page.cpp
 * @brief The HTML page of a model (see model_page.hpp).
 */

#include "jamoma/model_page.hpp"

#include <algorithm>
#include <cctype>
#include <cstdlib>
#include <optional>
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

/** The attributes of a row, after the name. */
constexpr const char* kSummary[] = {"description", "type", "range", "unit"};
/** The attributes shown when a row is opened. */
constexpr const char* kDetails[] = {"default", "clipmode", "dataspace", "ramp/drive", "ramp/function", "repetitions/filter"};

/** One row of the page: a node, or the instances of an array. */
struct Row {
    std::string pattern;                               /**< The address with `.#` for every instance number. */
    std::vector<std::string> names;                    /**< The addresses, relative to the model. */
    std::vector<Data*> nodes;                          /**< Their data objects. */
    std::vector<std::vector<long>> numbers;            /**< For every place of an instance number, the numbers found there. */
};

/** @param name An address. @param[out] numbers Its instance numbers, in order. @return The address with `.#` for every instance number. */
std::string pattern_of(const std::string& name, std::vector<long>& numbers)
{
    std::string out;
    for (std::size_t i = 0; i < name.size(); ++i) {
        out += name[i];
        if (name[i] != '.') {
            continue;
        }
        std::size_t end = i + 1;
        while (end < name.size() && std::isdigit(static_cast<unsigned char>(name[end])) != 0) {
            ++end;
        }
        if (end > i + 1 && (end == name.size() || name[end] == '/')) {
            numbers.push_back(std::strtol(name.c_str() + i + 1, nullptr, 10));
            out += '#';
            i = end - 1;
        }
    }
    return out;
}

/** @return The rows of these nodes, in the order their first instance comes. @param names Addresses relative to the model. */
std::vector<Row> rows_of(const std::vector<std::string>& names, Namespace& ns, const Address& model)
{
    std::vector<Row> rows;
    for (const std::string& name : names) {
        Node* node = ns.lookup(model.append(Address::parse(name)));
        auto* data = node != nullptr ? dynamic_cast<Data*>(node->object()) : nullptr;
        if (data == nullptr) {
            continue; // it went while the page was written
        }
        std::vector<long> numbers;
        const std::string pattern = pattern_of(name, numbers);
        auto row = std::find_if(rows.begin(), rows.end(), [&pattern](const Row& r) { return r.pattern == pattern; });
        if (row == rows.end()) {
            rows.push_back({pattern, {}, {}, std::vector<std::vector<long>>(numbers.size())});
            row = rows.end() - 1;
        }
        row->names.push_back(name);
        row->nodes.push_back(data);
        for (std::size_t i = 0; i < numbers.size(); ++i) {
            row->numbers[i].push_back(numbers[i]);
        }
    }
    return rows;
}

/** @return What a row is called: its address, with `[1–5]` (or a list) where its instances have their numbers. @param row The row. */
std::string label_of(const Row& row)
{
    if (row.names.size() == 1) {
        return row.names.front();
    }
    std::string out;
    std::size_t place = 0;
    for (const char c : row.pattern) {
        if (c != '#' || place >= row.numbers.size()) {
            out += c;
            continue;
        }
        std::vector<long> numbers = row.numbers[place++];
        std::sort(numbers.begin(), numbers.end());
        numbers.erase(std::unique(numbers.begin(), numbers.end()), numbers.end());
        out += '[';
        if (numbers.size() > 1 && numbers.back() - numbers.front() == static_cast<long>(numbers.size()) - 1) {
            out += std::to_string(numbers.front()) + "\xe2\x80\x93" + std::to_string(numbers.back()); // a dash between the first and the last
        } else {
            for (std::size_t i = 0; i < numbers.size(); ++i) {
                out += (i == 0 ? "" : ", ") + std::to_string(numbers[i]);
            }
        }
        out += ']';
    }
    return out;
}

/** @return An attribute of a node as text. @param data The node. @param attribute Its name. */
std::string text_of(const Data& data, const char* attribute)
{
    const std::optional<Value> value = data.get_attribute(attribute);
    return value ? to_string(*value) : std::string();
}

/**
 * @return What the instances of a row say about an attribute: the first one's value, then every instance that says something else, by name.
 * @param row The row. @param attribute The attribute. @param[out] differs Set to true if they do not all say the same.
 */
std::string told(const Row& row, const char* attribute, bool& differs)
{
    const std::string first = text_of(*row.nodes.front(), attribute);
    std::string out = escaped(first);
    differs = false;
    for (std::size_t i = 1; i < row.nodes.size(); ++i) {
        const std::string other = text_of(*row.nodes[i], attribute);
        if (other != first) {
            differs = true;
            out += (out.empty() ? "" : "; ") + escaped(row.names[i]) + ": " + escaped(other);
        }
    }
    return out;
}

/** Writes one part of the page. @param page Where to add it. @param id Its anchor. @param heading Its heading. @param rows Its rows. */
void section(std::string& page, const char* id, const char* heading, const std::vector<Row>& rows)
{
    page += std::string("<h2 id=\"") + id + "\">" + heading + "</h2>\n";
    if (rows.empty()) {
        page += "<p>None.</p>\n";
        return;
    }
    page += "<div class=\"row head\"><span>name</span>";
    for (const char* column : kSummary) {
        page += std::string("<span>") + column + "</span>";
    }
    page += "</div>\n";
    for (const Row& row : rows) {
        page += "<details><summary class=\"row\"><span class=\"name\">" + escaped(label_of(row)) + "</span>";
        for (const char* column : kSummary) {
            page += "<span>" + escaped(text_of(*row.nodes.front(), column)) + "</span>";
        }
        page += "</summary>\n<dl>";
        bool differs = false;
        for (const char* column : kSummary) { // a column is repeated here only where the instances differ
            const std::string text = told(row, column, differs);
            if (differs) {
                page += std::string("<dt>") + column + "</dt><dd>" + text + "</dd>";
            }
        }
        for (const char* detail : kDetails) {
            page += std::string("<dt>") + detail + "</dt><dd>" + told(row, detail, differs) + "</dd>";
        }
        page += "</dl></details>\n";
    }
}

/** The look of the page, in the colours of jamoma.org. */
constexpr const char* kStyle =
    "body { margin: 0; background: #ddddd9; color: #3f4040; font: 14px 'Helvetica Neue', Helvetica, Arial, sans-serif; }\n"
    "header { background: #3a3e44; color: #cccdcc; }\n"
    ".wide { display: flex; justify-content: space-between; align-items: baseline; padding: 12px 24px; max-width: 1100px; margin: 0 auto; box-sizing: border-box; }\n"
    "header h1 { margin: 0; font-size: 24px; font-weight: 500; color: #fff; }\n"
    "header a { color: #cccdcc; font-size: 18px; text-decoration: none; }\n"
    ".page { display: flex; align-items: flex-start; max-width: 1100px; margin: 0 auto; }\n"
    "nav { position: sticky; top: 0; width: 160px; flex: none; padding: 24px; }\n"
    "nav a { display: block; color: #3f4040; text-decoration: none; padding: 4px 0; border-bottom: 1px solid #c7c6b9; }\n"
    "main { flex: 1; padding: 8px 24px 48px 0; min-width: 0; overflow-x: auto; }\n"
    "h2 { font-weight: 500; border-bottom: 1px solid #c7c6b9; padding-bottom: 4px; margin-top: 28px; }\n"
    // names and types stay whole; the description gives way, and wraps at a comfortable line
    ".row { display: grid; grid-template-columns: var(--name) minmax(14em, 65ch) 5em minmax(6em, 9em) minmax(4em, 6em); gap: 16px; padding: 6px 8px;"
    " border-bottom: 1px solid #c7c6b9; }\n"
    ".row span { overflow-wrap: anywhere; }\n"
    ".row span.name, .row span:nth-child(3) { white-space: nowrap; overflow-wrap: normal; }\n"
    "summary.row:hover { background: #e9e9e6; }\n"
    ".head { color: #86898e; }\n"
    ".row.head, summary.row { padding-left: 24px; }\n" // room for the triangle
    "summary { cursor: pointer; position: relative; list-style: none; }\n"
    "summary::-webkit-details-marker { display: none; }\n"
    "summary::before { content: '\\25B8'; position: absolute; left: 8px; color: #86898e; }\n"
    "details[open] > summary::before { content: '\\25BE'; }\n"
    ".name { font-weight: bold; }\n"
    "details[open] { background: #e9e9e6; }\n"
    "dl { display: grid; grid-template-columns: max-content 1fr; gap: 4px 16px; margin: 0; padding: 8px 24px 12px; }\n"
    "dt { color: #86898e; }\n"
    "dd { margin: 0; overflow-wrap: anywhere; }\n"
    "button { background: #3a3e44; color: #cccdcc; border: 0; border-radius: 4px; padding: 6px 12px; cursor: pointer; }\n";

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
    std::string page = "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n<meta charset=\"utf-8\">\n<title>" + title + "</title>\n<style>\n" + kStyle +
                       "</style>\n</head>\n<body>\n<header><div class=\"wide\"><h1>" + title + "</h1><a href=\"https://jamoma.org\">jamoma.org</a></div></header>\n"
                       "<div class=\"page\">\n<nav><a href=\"#parameters\">Parameters</a><a href=\"#messages\">Messages</a>"
                       "<a href=\"#returns\">Returns</a><a href=\"#generic\">Generic</a></nav>\n";
    const std::vector<Row> parts[] = {
        rows_of(contents.parameters, ns, model), rows_of(contents.messages, ns, model), rows_of(contents.returns, ns, model),
        rows_of(joined(joined(contents.generic_parameters, contents.generic_messages), contents.generic_returns), ns, model)};
    std::size_t longest = 8; // the names set the width of their column, so that none is broken
    for (const std::vector<Row>& part : parts) {
        for (const Row& row : part) {
            longest = std::max(longest, label_of(row).size());
        }
    }
    page += "<main style=\"--name: " + std::to_string(longest + longest / 4 + 1) + "ch\">\n";
    if (!description.empty()) {
        page += "<p>" + escaped(description) + "</p>\n";
    }
    page += "<p>Address: <code>" + escaped(model.str()) + "</code></p>\n"
            "<button type=\"button\" onclick=\"document.querySelectorAll('details').forEach(function (d) { d.open = true; })\">Expand all</button>\n";
    section(page, "parameters", "Parameters", parts[0]);
    section(page, "messages", "Messages", parts[1]);
    section(page, "returns", "Returns", parts[2]);
    section(page, "generic", "Generic", parts[3]);
    page += "</main>\n</div>\n</body>\n</html>\n";
    return page;
}

} // namespace jamoma
