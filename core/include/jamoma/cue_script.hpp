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

#include <string>
#include <string_view>
#include <vector>

#include "jamoma/address.hpp"
#include "jamoma/atom.hpp"
#include "jamoma/export.hpp"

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
    /** @param name A cue name. @return The cue, or null. */
    const ScriptCue* find(std::string_view name) const;
    /** @return The names of the cues, in file order. */
    std::vector<std::string> names() const;
};

/** @brief Reads a script. Lines before the first cue are ignored. @param text The text (UTF-8, any line endings). @return The cues and the problems. */
JAMOMA_API CueScript read_cue_script(std::string_view text);

} // namespace jamoma
