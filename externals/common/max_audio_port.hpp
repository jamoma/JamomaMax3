// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file max_audio_port.hpp
 * @brief What j.in~ and j.out~ share: the argument and the name of the node, and the flags of the signal object.
 */

#pragma once

#include "c74_min.h"

#include <string>

namespace jamoma_max {

/** @param args The creation atoms without attributes. @return The instance the argument names (a symbol or a number), or nothing. */
inline std::string instance_argument(const c74::min::atoms& args)
{
    if (args.empty()) {
        return std::string();
    }
    if (args[0].type() == c74::min::message_type::symbol_argument) {
        const std::string text = static_cast<c74::min::symbol>(args[0]).c_str();
        return !text.empty() && text[0] == '@' ? std::string() : text;
    }
    return std::to_string(static_cast<long long>(static_cast<double>(args[0])));
}

/** @param prefix The model address (may be empty). @param name `in` or `out`. @param instance The instance (may be empty). @return The address of the port. */
inline std::string port_address(const std::string& prefix, const char* name, const std::string& instance)
{
    return prefix + "/audio/" + name + (instance.empty() ? std::string() : "." + instance);
}

/** Puts the signal object early in the chain, as the old ports were. Call once, after construction. @param box The object. */
inline void put_first(c74::max::t_object* box)
{
    reinterpret_cast<c74::max::t_pxobject*>(box)->z_misc |= Z_PUT_FIRST;
}

} // namespace jamoma_max
