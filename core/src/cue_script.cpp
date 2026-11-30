// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file cue_script.cpp
 * @brief The cue script reader (see cue_script.hpp).
 */

#include "jamoma/cue_script.hpp"

#include <algorithm>

#include "words.hpp"

namespace jamoma {

const ScriptCue* CueScript::find(std::string_view name) const
{
    for (const ScriptCue& cue : cues) {
        if (cue.name == name)
            return &cue;
    }
    return nullptr;
}

std::vector<std::string> CueScript::names() const
{
    std::vector<std::string> out;
    out.reserve(cues.size());
    for (const ScriptCue& cue : cues)
        out.push_back(cue.name);
    return out;
}

CueScript read_cue_script(std::string_view text)
{
    if (text.substr(0, 3) == "\xEF\xBB\xBF")
        text.remove_prefix(3);
    CueScript script;
    bool in_cue = false; // false before the first cue and below a `CUE` line that was refused
    int number = 0;
    for (std::size_t start = 0; start < text.size();) {
        std::size_t end = text.find('\n', start);
        if (end == std::string_view::npos)
            end = text.size();
        const std::string line(text.substr(start, end - start));
        start = end + 1;
        ++number;
        const std::vector<jamoma::text::Word> words = jamoma::text::words_of(line, jamoma::text::Comment::Anywhere);
        if (words.empty())
            continue;
        const std::string where = "line " + std::to_string(number) + ": ";
        const std::string& first = words[0].text;
        if (!words[0].quoted && first == "CUE") {
            in_cue = false;
            if (words.size() < 2 || words[1].text.empty()) {
                script.problems.push_back(where + "a cue without a name is skipped");
            } else if (script.find(words[1].text) != nullptr) {
                script.problems.push_back(where + "cue " + words[1].text + " is there twice: the later one is skipped");
            } else {
                script.cues.push_back({words[1].text, {}});
                in_cue = true;
            }
            continue;
        }
        if (!in_cue)
            continue;
        ScriptStep step;
        step.line = number;
        if (!words[0].quoted && first == "WAIT") {
            const Atom time = words.size() < 2 ? Atom(std::string()) : jamoma::text::atom_of(words[1]);
            if (!time.is_number() || time.as_double() < 0.0) {
                script.problems.push_back(where + "WAIT needs a time in milliseconds");
                continue;
            }
            step.kind = ScriptStep::Kind::Wait;
            step.wait_ms = time.as_double();
        } else if (!words[0].quoted && !first.empty() && first[0] == '/') {
            step.address = Address::parse(first);
            for (std::size_t i = 1; i < words.size(); ++i)
                step.value.push_back(jamoma::text::atom_of(words[i]));
        } else {
            script.problems.push_back(where + "not understood: " + first);
            continue;
        }
        script.cues.back().steps.push_back(std::move(step));
    }
    return script;
}

} // namespace jamoma
