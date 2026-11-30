// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file preset_files.hpp
 * @brief Reading and writing presets as the old text files and the old XML files.
 *
 * The text form is the model's file (`<class>.model.presets.txt`): per preset a `- preset "name"` flag, an optional `- description "..."` flag, comment lines
 * (`# ...`) and commands (`<relative address> <value...>`). The XML form is what the old cue and application files held: `<jamoma version="0.6">` with one
 * `<preset name>` per preset and in it `<flag>`, `<command address unit ramp>`, `<script address>` and comments. Readers never throw: whatever cannot be
 * understood is reported as a one-line problem and the rest is still read. Comments and flags other than the name and description are kept in
 * Preset::flags (comments with their leading `#`), so a file read and written again keeps them (written before the commands).
 */

#pragma once

#include <string>
#include <string_view>
#include <vector>

#include "jamoma/export.hpp"
#include "jamoma/preset.hpp"

namespace jamoma {

/** What a reader found. */
struct ReadResult {
    std::vector<Preset> presets;       /**< The presets that could be read, in file order. */
    std::vector<std::string> problems; /**< One line of text for everything that was skipped or doubtful. */
};

/** @brief Reads the text form. @param text The file content. @return The presets and the problems. */
JAMOMA_API ReadResult read_presets_text(std::string_view text);
/** @brief Writes the text form. @param presets The presets. @return The file content. */
JAMOMA_API std::string write_presets_text(const std::vector<Preset>& presets);
/** What read_state_text found. */
struct StateRead {
    std::vector<PresetEntry> entries;  /**< The lines that could be read, in order. */
    std::vector<std::string> problems; /**< One line of text for every line that was skipped. */
};

/** @brief Writes a state as text: one `<relative address> <value...>` line for each entry, as in the presets file. @param entries The entries. @return The text. */
JAMOMA_API std::string write_state_text(const std::vector<PresetEntry>& entries);
/** @brief Reads such a text; empty lines and comments (`#`) are skipped without a word. @param text The text. @return The entries and the problems. */
JAMOMA_API StateRead read_state_text(std::string_view text);
/**
 * @brief Tells whether an editor left a state text as it was: line ends and blank space at the end of lines and of the text do not count.
 * @param a One text. @param b The other. @return True if they say the same.
 */
JAMOMA_API bool same_state_text(std::string_view a, std::string_view b);
/**
 * @brief Picks the lines of an edited state that are not among those the editor was opened with.
 * @param opened The text the editor was opened with. @param edited The entries of the edited text. @return Those that are new or say something else.
 */
JAMOMA_API std::vector<PresetEntry> changed_state_entries(std::string_view opened, const std::vector<PresetEntry>& edited);
/** @brief Reads the XML form. @param text The file content. @return The presets and the problems. */
JAMOMA_API ReadResult read_presets_xml(std::string_view text);
/** @brief Writes the XML form. @param presets The presets. @return The file content. */
JAMOMA_API std::string write_presets_xml(const std::vector<Preset>& presets);

} // namespace jamoma
