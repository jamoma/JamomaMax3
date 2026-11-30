// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file words.hpp
 * @brief The words of a line in the text files of cues (shared by the cue list and the cue script reader; not part of the interface).
 */

#pragma once

#include <string>
#include <vector>

#include "jamoma/atom.hpp"

namespace jamoma::text {

/** One word of a line and whether it was quoted. */
struct Word {
    std::string text;      /**< The word without quotes. */
    bool quoted = false;   /**< Whether it was written in quotes. */
};

/** Where a `#` outside quotes starts a comment. */
enum class Comment {
    AtWordStart, /**< Only as the first character of a word (cue files). */
    Anywhere     /**< Wherever it stands (cue scripts). */
};

/** @brief Splits a line into words, honouring quotes (`\` escapes inside them). @param line The line. @param comment Where a comment starts. @return The words. */
std::vector<Word> words_of(const std::string& line, Comment comment = Comment::AtWordStart);

/** @param word A word. @return The atom it stands for: a number if it is one and was not quoted, else a symbol. */
Atom atom_of(const Word& word);

/** @param atom An atom. @return Its text as written in a file: a symbol is quoted if it is empty, holds white space, `"` or `#`, or reads as a number. */
std::string written_word(const Atom& atom);

} // namespace jamoma::text
