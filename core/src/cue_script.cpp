// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file cue_script.cpp
 * @brief The cue script reader (see cue_script.hpp).
 */

#include "jamoma/cue_script.hpp"

#include <algorithm>
#include <cctype>
#include <cstdint>
#include <set>
#include <utility>

#include "jamoma/model.hpp"
#include "jamoma/priority.hpp"
#include "words.hpp"

namespace jamoma {

const ScriptCue* CueScript::find(std::string_view name) const
{
    for (const ScriptCue& cue : cues) {
        if (cue.name == name)
            return &cue;
    }
    // Max sends `cue 01` as the integer 1: names that read as numbers are the same if the numbers are
    const Atom wanted = text::atom_of({std::string(name), false});
    if (wanted.is_number()) {
        for (const ScriptCue& cue : cues) {
            const Atom had = text::atom_of({cue.name, false});
            if (had.is_number() && had.as_double() == wanted.as_double())
                return &cue;
        }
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
        std::size_t end = text.find_first_of("\r\n", start);
        if (end == std::string_view::npos)
            end = text.size();
        const std::string line(text.substr(start, end - start));
        start = end + (text.substr(end, 2) == "\r\n" ? 2 : 1);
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
            const std::string preferred = Address::preferred_spelling(first);
            if (!preferred.empty()) // said here, with the line, which the one who reads the script can find
                script.problems.push_back(where + "deprecated: " + first + " - write " + preferred);
            step.address = Address::parse(first, Address::Spelling::NotReported);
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

std::string write_models_state(const Namespace& ns)
{
    std::vector<std::pair<std::string, Model*>> models;
    for (Node* node : ns.root()->children()) {
        auto* model = dynamic_cast<Model*>(node->object());
        if (model != nullptr && model->address().path().size() == 1) {
            const std::string address = model->address().str();
            if (std::none_of(models.begin(), models.end(), [model](const auto& m) { return m.second == model; })) // an alias shows it again
                models.emplace_back(address.substr(1), model);
        }
    }
    std::sort(models.begin(), models.end(), [](const auto& a, const auto& b) {
        const int p = a.second->priority(), q = b.second->priority();
        return p != q ? priority_before(p, q) : a.first < b.first;
    });
    std::string out;
    for (const auto& [name, model] : models) {
        out += "# Module " + name + "\n";
        for (const PresetEntry& entry : model->presets().state()) {
            out += "/" + name + "/" + entry.address.str();
            for (const Atom& atom : entry.value)
                out += " " + text::written_word(atom);
            out += "\n";
        }
        out += "\n"; // an empty line between one model and the next
    }
    return out;
}

std::vector<std::string> editor_command(EditorSystem system, std::string_view application, std::string_view file)
{
    std::string app(application);
    std::string lower = app;
    std::transform(lower.begin(), lower.end(), lower.begin(), [](unsigned char c) { return static_cast<char>(std::tolower(c)); });
    if (system == EditorSystem::Windows) {
        if (app.empty() || lower == "none" || lower == "notepad" || lower == "textedit")
            app = "notepad.exe";
        return {app, std::string(file)};
    }
    if (app.empty() || lower == "none" || lower == "textedit" || lower == "notepad")
        app = "TextEdit";
    return {"/usr/bin/open", "-a", app, std::string(file)};
}

/** What the player holds; a run keeps it alive while it sends, so that a line may destroy the player. */
struct CueScriptPlayer::State {
    /** @param c The clock. @param h The surroundings. */
    State(Clock& c, Host h) : clock(c), host(std::make_shared<const Host>(std::move(h))) {}

    Clock& clock;                            /**< Times the waits. */
    std::shared_ptr<const Host> host;        /**< The surroundings (shared with the clock's callback). */
    std::shared_ptr<const CueScript> script = std::make_shared<const CueScript>(); /**< The script in use. */
    std::uint64_t run = 0;                   /**< Counts the runs; what belongs to an earlier one does nothing. */
    bool running = false;                    /**< Whether a cue runs or waits. */
    std::set<std::string> unanswered;        /**< The addresses reported in this run. */

    /** Ends the running cue. */
    void end()
    {
        ++run;
        running = false;
        clock.cancel();
    }
};

namespace {

/** @param address The address of a line. @return True for `view/freeze` and `view/highlight`, which old scripts send and nothing takes. */
bool is_ignored(const Address& address)
{
    const auto& path = address.path();
    if (path.size() < 2 || path[path.size() - 2].name != "view")
        return false;
    const std::string& last = path.back().name;
    return last == "freeze" || last == "highlight";
}

} // namespace

CueScriptPlayer::CueScriptPlayer(Clock& clock, Host host) : state_(std::make_shared<State>(clock, std::move(host))) {}

CueScriptPlayer::~CueScriptPlayer() { state_->end(); }

void CueScriptPlayer::set_script(CueScript script)
{
    state_->end();
    state_->script = std::make_shared<const CueScript>(std::move(script));
}

const CueScript& CueScriptPlayer::script() const { return *state_->script; }

void CueScriptPlayer::stop() { state_->end(); }

bool CueScriptPlayer::running() const { return state_->running; }

/** Sends the lines of a run from one step up to the next wait or the end. */
struct CueScriptPlayer::Runner {
    /**
     * @param state The player's state, kept alive meanwhile. @param run The run the call belongs to. @param script The script the run started
     * with. @param cue The cue. @param next The first step to take.
     */
    static void step(const std::shared_ptr<State>& state, std::uint64_t run, const std::shared_ptr<const CueScript>& script, const ScriptCue* cue,
                     std::size_t next)
    {
        const std::shared_ptr<const Host> host = state->host;
        if (state->run != run)
            return;
        if (next == 0) {
            host->started(cue->name);
            if (state->run != run)
                return;
        }
        for (; next < cue->steps.size(); ++next) {
            const ScriptStep& line = cue->steps[next];
            if (line.kind == ScriptStep::Kind::Wait) {
                std::weak_ptr<State> weak = state;
                state->clock.schedule(line.wait_ms, [host, weak, run, script, cue, next] {
                    host->later([weak, run, script, cue, next] {
                        if (const auto alive = weak.lock())
                            step(alive, run, script, cue, next + 1);
                    });
                });
                return;
            }
            if (is_ignored(line.address))
                continue;
            const bool answered = host->send(line.address, line.value);
            if (state->run != run)
                return;
            if (!answered && state->unanswered.insert(line.address.str()).second)
                host->report("line " + std::to_string(line.line) + ": nothing answers to " + line.address.str());
        }
        if (state->run != run)
            return;
        state->running = false;
        host->finished(cue->name);
    }
};

bool CueScriptPlayer::cue(std::string_view name)
{
    const std::shared_ptr<State> state = state_; // the report may destroy the player
    const std::shared_ptr<const CueScript> script = state->script;
    const ScriptCue* found = script->find(name);
    if (found == nullptr) {
        state->host->report("no cue called " + std::string(name));
        return false;
    }
    state->end();
    state->running = true;
    state->unanswered.clear();
    const std::uint64_t run = state->run;
    std::weak_ptr<State> weak = state;
    state->host->later([weak, run, script, found] {
        if (const auto alive = weak.lock())
            Runner::step(alive, run, script, found, 0);
    });
    return true;
}

} // namespace jamoma
