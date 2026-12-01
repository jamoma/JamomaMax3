// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file address.hpp
 * @brief Address: an OSC-style address in the Jamoma namespace.
 */

#pragma once

#include <functional>
#include <string>
#include <string_view>
#include <vector>

#include "jamoma/export.hpp"

namespace jamoma {

/** One step of an address path: a name with an optional instance. */
struct Segment {
    std::string name;     /**< The name before the first '.'. */
    std::string instance; /**< The text after the first '.'; empty means no instance. */

    /** @brief Segments are equal if name and instance are equal. @param other The segment to compare with. @return True if equal. */
    bool operator==(const Segment& other) const { return name == other.name && instance == other.instance; }
};

/**
 * @brief An address of the form `directory:/parent/name.instance:attribute`.
 *
 * Rules (from the old Jamoma addresses): the directory is the text before a `:/` (and may not contain a slash);
 * the attribute is the text after a colon that is left: `parameter:ramp/function`. A slash after that colon (`parameter:/ramp/function`)
 * is a deprecated spelling: it is read as the same, and reported (set_deprecation_report). Without a path before it, such a text is
 * told from a directory by the name after the slash: `time:/unit` is the attribute `unit`, `app:/output` a directory; the instance of a segment is the text after
 * its first dot, and the instance `0` is the same as no instance; repeated slashes collapse; a segment that begins with
 * a dot is a name without instance. Parsing never throws: malformed text gives a defined address, and `///` is the root `/`.
 */
class JAMOMA_API Address {
public:
    /** Creates the empty address. */
    Address() = default;

    /** Whether parse reports a deprecated spelling. */
    enum class Spelling {
        Reported,   /**< It is told to the function of set_deprecation_report, once for each spelling. */
        NotReported /**< For a caller that says it itself. */
    };

    /**
     * @brief Parses address text; a deprecated spelling is reported.
     * @param text The text.
     * @return The address (empty if the text is empty).
     */
    static Address parse(std::string_view text);
    /**
     * @brief Parses address text.
     * @param text The text.
     * @param spelling Whether a deprecated spelling is reported.
     * @return The address (empty if the text is empty).
     */
    static Address parse(std::string_view text, Spelling spelling);
    /**
     * @param text Address text.
     * @return The text without the slash after the attribute's colon, if it has one; otherwise an empty string.
     */
    static std::string preferred_spelling(std::string_view text);

    /** @return The directory part, or an empty string. */
    const std::string& directory() const noexcept { return directory_; }
    /** @return True if the path starts at the root (leading slash or a directory). */
    bool absolute() const noexcept { return absolute_; }
    /** @return The path segments. */
    const std::vector<Segment>& path() const noexcept { return path_; }
    /** @return The attribute part, or an empty string. */
    const std::string& attribute() const noexcept { return attribute_; }
    /** @return True if there is no directory, no path, no root slash and no attribute. */
    bool empty() const noexcept { return directory_.empty() && !absolute_ && path_.empty() && attribute_.empty(); }

    /**
     * @brief The address of the parent node.
     * @return The address without its last segment and without attribute; the root's parent is the root; the parent of a
     *         one-segment relative address is the empty address.
     */
    Address parent() const;
    /**
     * @brief Appends a relative address.
     * @param relative The address to append (its directory and absoluteness are ignored).
     * @return This address's directory and absoluteness, the two paths joined, and the attribute of `relative`.
     */
    Address append(const Address& relative) const;
    /**
     * @brief Replaces the attribute.
     * @param attribute The new attribute; empty removes it.
     * @return The changed copy.
     */
    Address with_attribute(std::string_view attribute) const;
    /** @return The text form (parsing it gives an equal address). */
    std::string str() const;

    /** @brief Equality of directory, absoluteness, path and attribute. @param other The address to compare with. @return True if equal. */
    bool operator==(const Address& other) const;
    /** @brief Negation of operator==. @param other The address to compare with. @return True if different. */
    bool operator!=(const Address& other) const { return !(*this == other); }

private:
    std::string directory_;        /**< The directory part. */
    bool absolute_ = false;        /**< Whether the path starts at the root. */
    std::vector<Segment> path_;    /**< The path segments. */
    std::string attribute_;        /**< The attribute part. */
};

/**
 * @brief Sets who is told about a deprecated spelling of an address.
 *
 * Each spelling is told once; setting a function starts over. The function may be called from any thread that parses an address.
 * @param report Takes the note, `deprecated: <text> - write <preferred text>`; empty to tell nobody.
 */
JAMOMA_API void set_deprecation_report(std::function<void(const std::string&)> report);

/**
 * @brief Replaces `#0` by the unique id of the patcher instance and `#1`, `#2`.. by the arguments of the abstraction or bpatcher.
 *
 * This is what the old objects did before they used an address or an argument (`jamoma_parse_dieze`). A `#` that is not followed by a number,
 * and a `#n` for which there is no argument, are left as written.
 * @param text The text.
 * @param arguments The arguments of the patcher instance, `#1` first.
 * @param unique_id The unique id of the patcher instance (`#0`).
 * @return The text with the substitutions made.
 */
JAMOMA_API std::string substitute_arguments(std::string_view text, const std::vector<std::string>& arguments, std::string_view unique_id);

/**
 * @brief Resolves an address written in a patcher against the model the patcher belongs to.
 *
 * An absolute address stays as it is; a relative one is appended to the model's address (to the root if there is no model); the empty
 * address stays empty. This is the rule of the old `j.send` and `j.receive`. `.` and `..` segments are not interpreted.
 * @param address The address as written.
 * @param model The address of the model, or the empty address if there is none.
 * @return The address to bind to.
 */
JAMOMA_API Address resolve_relative(const Address& address, const Address& model);

} // namespace jamoma
