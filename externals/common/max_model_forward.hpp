// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file max_model_forward.hpp
 * @brief Sends a message of the form `<name> <value...>` to the parameter or message of that name below a model.
 *
 * Used by j.model (its fallback for any message) and by j.in and j.in~ (a message in the inlet goes to the model, as in the old Jamoma).
 */

#pragma once

#include "c74_min.h"

#include "jamoma/data.hpp"
#include "jamoma/model.hpp"
#include "jamoma/registry.hpp"
#include "jamoma/sender.hpp"
#include "max_atoms.hpp"
#include "max_context.hpp"

namespace jamoma_max {

/**
 * @param model The model. @param name A name relative to the model, with or without `:<attribute>`.
 * @return The parameter or message of that name below the model, or null (also for a return).
 */
inline jamoma::Data* find_in_model(const jamoma::Model& model, const std::string& name)
{
    const jamoma::Address address = model.address().append(jamoma::Address::parse(name));
    jamoma::Node* node = jamoma::Registry::instance().names().lookup(address);
    auto* data = node != nullptr ? dynamic_cast<jamoma::Data*>(node->object()) : nullptr;
    return data != nullptr && data->service() != jamoma::Service::Return ? data : nullptr;
}

/**
 * @brief Sends the value to the parameter or message `<name>` below the model (the name is relative to the model); `<name>:<attribute>` sets that attribute of it.
 *
 * A name that is no parameter or message, and a return, is ignored. A leading `symbol` is dropped.
 * @param model The model. @param message The name, then the value.
 * @return True if the name was a parameter or message and the value was sent.
 */
inline bool forward_to_model(const jamoma::Model& model, c74::min::atoms message)
{
    if (message.size() >= 2 && static_cast<c74::min::symbol>(message[0]) == c74::min::symbol("symbol")) {
        message.erase(message.begin());
    }
    if (message.empty() || message[0].type() != c74::min::message_type::symbol_argument) {
        return false;
    }
    const std::string name = static_cast<c74::min::symbol>(message[0]).c_str();
    const c74::min::atoms rest(message.begin() + 1, message.end());
    jamoma::Data* data = find_in_model(model, name);
    if (data == nullptr) {
        return false;
    }
    const jamoma::Address address = model.address().append(jamoma::Address::parse(name));
    if (address.attribute().empty()) {
        data->command(to_value(rest));
    } else { // `<name>:<attribute> <value...>`, as j.send takes it
        jamoma::Sender sender(jamoma::Registry::instance().names());
        sender.set_address(address);
        sender.send(to_value(rest));
    }
    return true;
}

/** @param selector A message. @return True if it is one that the j.model object itself takes (presets, state, the model's reference and help). */
inline bool is_model_object_message(const std::string& selector)
{
    for (const char* group : {"preset:", "presets/", "state:", "model:"}) {
        if (selector.rfind(group, 0) == 0) {
            return true;
        }
    }
    return selector == "preset" || selector == "init" || selector == "dump" || selector == "alias/remove";
}

/** @param box A box object. @return The j.model object of the model the box belongs to (in its patcher or one around it), or null. */
inline c74::max::t_object* find_model_object(c74::max::t_object* box)
{
    for (const void* p = patcher_of(box); p != nullptr; p = parent_patcher(p)) {
        if (jamoma::Registry::instance().contexts().find(p) == nullptr) {
            continue;
        }
        auto* patcher = static_cast<c74::max::t_object*>(const_cast<void*>(p));
        for (c74::max::t_object* b = c74::max::jpatcher_get_firstobject(patcher); b != nullptr; b = c74::max::jbox_get_nextobject(b)) {
            c74::max::t_object* object = c74::max::jbox_get_object(b);
            if (object != nullptr && c74::max::object_classname(object) == c74::max::gensym("j.model")) {
                return object;
            }
        }
        return nullptr;
    }
    return nullptr;
}

/**
 * @brief Hands a message of j.model itself (see is_model_object_message()) to the j.model object of the box's model. Call on the main thread.
 * @param box The box object of the caller. @param message The message, its selector first; a leading `symbol` is dropped.
 */
inline void send_to_model_object(c74::max::t_object* box, c74::min::atoms message)
{
    if (message.size() >= 2 && static_cast<c74::min::symbol>(message[0]) == c74::min::symbol("symbol")) {
        message.erase(message.begin());
    }
    if (message.empty() || message[0].type() != c74::min::message_type::symbol_argument) {
        return;
    }
    const std::string selector = static_cast<c74::min::symbol>(message[0]).c_str();
    c74::max::t_object* model = is_model_object_message(selector) ? find_model_object(box) : nullptr;
    if (model == nullptr) {
        return;
    }
    c74::min::atoms rest(message.begin() + 1, message.end());
    c74::max::t_atom* raw = rest.empty() ? nullptr : static_cast<c74::max::t_atom*>(&rest[0]);
    c74::max::object_method_typed(model, c74::max::gensym(selector.c_str()), static_cast<long>(rest.size()), raw, nullptr);
}

} // namespace jamoma_max
