// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file words.cpp
 * @brief The words of a line (see words.hpp).
 */

#include "words.hpp"

#include <cctype>
#include <charconv>
#include <cmath>
#include <cstdint>
#include <cstdlib>

namespace jamoma::text {

namespace {

/** @param c A character. @return True for white space. */
bool is_space(char c) { return std::isspace(static_cast<unsigned char>(c)) != 0; }

} // namespace

std::vector<Word> words_of(const std::string& line, Comment comment)
{
    std::vector<Word> out;
    std::size_t i = 0;
    while (i < line.size()) {
        if (is_space(line[i])) {
            ++i;
            continue;
        }
        if (line[i] == '#')
            break;
        Word w;
        if (line[i] == '"') {
            w.quoted = true;
            ++i;
            while (i < line.size() && line[i] != '"') {
                if (line[i] == '\\' && i + 1 < line.size())
                    ++i;
                w.text += line[i++];
            }
            ++i;
        } else {
            while (i < line.size() && !is_space(line[i]) && !(comment == Comment::Anywhere && line[i] == '#'))
                w.text += line[i++];
        }
        out.push_back(std::move(w));
    }
    return out;
}

Atom atom_of(const Word& word)
{
    const std::string& text = word.text;
    if (!word.quoted && !text.empty()) {
        const char* first = text.c_str();
        char* end = nullptr;
        const double d = std::strtod(first, &end);
        if (end != first && *end == '\0' && std::isfinite(d)) {
            if (text.find_first_of(".eE") == std::string::npos) {
                std::int64_t i = 0;
                const auto r = std::from_chars(first, first + text.size(), i);
                if (r.ec == std::errc() && r.ptr == first + text.size())
                    return Atom(i);
            }
            return Atom(d);
        }
    }
    return Atom(text);
}

std::string written_word(const Atom& atom)
{
    const std::string text = atom.to_string();
    if (!atom.is_symbol())
        return text;
    if (text.empty() || text.find_first_of(" \t\r\n\"#") != std::string::npos || atom_of({text, false}).is_number()) {
        std::string quoted = "\"";
        for (char c : text) {
            if (c == '"' || c == '\\')
                quoted += '\\';
            quoted += c;
        }
        return quoted + "\"";
    }
    return text;
}

} // namespace jamoma::text
