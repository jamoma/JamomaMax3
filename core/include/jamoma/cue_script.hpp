// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file cue_script.hpp
 * @brief Cue scripts: hand-written timed cues, as the old cue_script model ran them (docs/inventory/cue_script.md).
 *
 * A script is text: `CUE <name>` begins a cue, `WAIT <ms>` pauses it, every other line is an address and the value to send to it; `#` starts
 * a comment.
 */

#pragma once

#include <functional>
#include <memory>
#include <string>
#include <string_view>
#include <vector>

#include "jamoma/address.hpp"
#include "jamoma/atom.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"
#include "jamoma/ramp.hpp"

namespace jamoma {

/** One line of a cue. */
struct ScriptStep {
    /** What a line does. */
    enum class Kind {
        Send, /**< Sends a value to an address. */
        Wait  /**< Pauses the cue. */
    };
    Kind kind = Kind::Send; /**< What the line does. */
    int line = 0;           /**< Its line number in the script, from 1. */
    Address address;        /**< Send: where to. */
    Value value;            /**< Send: what (may be empty). */
    double wait_ms = 0.0;   /**< Wait: how long. */
};

/** One cue of a script. */
struct ScriptCue {
    std::string name;              /**< The name after `CUE`. */
    std::vector<ScriptStep> steps; /**< The lines, in order. */
};

/** A script that has been read. */
struct JAMOMA_API CueScript {
    std::vector<ScriptCue> cues;       /**< The cues, in file order. */
    std::vector<std::string> problems; /**< `line <n>: ...` for everything that was skipped, in file order. */
    /** @param name A cue name (a name that reads as a number also matches the same number written otherwise). @return The cue, or null. */
    const ScriptCue* find(std::string_view name) const;
    /** @return The names of the cues, in file order. */
    std::vector<std::string> names() const;
};

/** @brief Reads a script. Lines before the first cue are ignored. @param text The text (UTF-8, any line endings). @return The cues and the problems. */
JAMOMA_API CueScript read_cue_script(std::string_view text);

/**
 * @brief Writes the present values of the parameters of every model at the top level, in a form that can be pasted into a cue: for each model,
 * in order of priority and then name, `# Module <name>` and one line `<address> <value...>` per parameter.
 * @param ns The namespace. @return The text.
 */
JAMOMA_API std::string write_models_state(const Namespace& ns);

/** The systems an external editor can be started on. */
enum class EditorSystem {
    Mac,    /**< macOS. */
    Windows /**< Windows. */
};

/**
 * @brief The program and arguments that open a file in an external editor (no shell is involved).
 * @param system The system. @param application The editor's name or path; empty, `none`, `textedit` or `notepad` for the system's own. @param file The file.
 * @return The program first, then its arguments.
 */
JAMOMA_API std::vector<std::string> editor_command(EditorSystem system, std::string_view application, std::string_view file);

/**
 * @brief Runs the cues of a script.
 *
 * A cue sends its lines in order and pauses at each `WAIT`. One cue runs at a time: starting one ends the one before. Lines are never sent from
 * within cue(); the run is put off until after the current event (Host::later), so a cue may start itself without recursion. Lines to
 * `view/freeze` and `view/highlight` are skipped. All methods are for one thread (the main thread in Max).
 */
class JAMOMA_API CueScriptPlayer {
public:
    /** What the player needs from its surroundings. Every function must be set. The functions may call the player, and may destroy it. */
    struct Host {
        std::function<bool(const Address&, const Value&)> send;  /**< Sends a line; false if nothing answers to the address. */
        std::function<void(std::function<void()>)> later;        /**< Runs a function after the current event, on the player's thread; may be called from any thread. */
        std::function<void(const std::string&)> report;          /**< Reports a problem. */
        std::function<void(const std::string&)> started;         /**< A cue starts (its name). */
        std::function<void(const std::string&)> finished;        /**< The last line of a cue has been sent (its name). */
    };

    /** @brief Creates a player with an empty script. @param clock Times the waits (it must outlive the player). @param host The surroundings. */
    CueScriptPlayer(Clock& clock, Host host);
    /** Ends the running cue; nothing that was put off runs afterwards. */
    ~CueScriptPlayer();
    CueScriptPlayer(const CueScriptPlayer&) = delete;            /**< A player is never copied. */
    CueScriptPlayer& operator=(const CueScriptPlayer&) = delete; /**< A player is never assigned. */

    /** @brief Takes a new script into use, ending the running cue. @param script The script. */
    void set_script(CueScript script);
    /** @return The script in use (until the next set_script()). */
    const CueScript& script() const;
    /** @brief Starts a cue, ending the running one. @param name Its name. @return False if the script has no such cue: reported, and the running cue goes on. */
    bool cue(std::string_view name);
    /** Ends the running cue. */
    void stop();
    /** @return True from cue() until the last line has been sent or the cue is ended. */
    bool running() const;

private:
    struct State;
    struct Runner;
    std::shared_ptr<State> state_; /**< Shared with what has been put off, which holds it weakly. */
};

} // namespace jamoma
