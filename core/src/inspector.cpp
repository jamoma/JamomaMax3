// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file inspector.cpp
 * @brief The inspector (see inspector.hpp).
 */

#include "jamoma/inspector.hpp"

#include <algorithm>
#include <mutex>
#include <optional>

#include "jamoma/dataspace.hpp"
#include "jamoma/function_library.hpp"

namespace jamoma {

namespace {

/** The attributes shown, in order. */
constexpr const char* kRows[] = {"value", "type", "description", "default", "range", "clipmode", "stepsize", "dataspace", "unit", "ramp/drive",
                                 "ramp/function", "ramp/function/parameters", "ramp/status", "repetitions/filter", "active", "priority", "tags",
                                 "service"};

} // namespace

std::vector<std::string> attribute_choices(const Data& data, std::string_view attribute)
{
    if (attribute == "type") {
        return {"none", "generic", "boolean", "integer", "decimal", "array", "string"};
    }
    if (attribute == "clipmode") {
        return {"none", "low", "high", "both", "wrap", "fold"};
    }
    if (attribute == "ramp/drive") {
        return {"none", "max", "system", "external"};
    }
    if (attribute == "ramp/function") {
        std::vector<std::string> out{"none", "linear"};
        for (const std::string& name : function_names()) {
            if (name != "linear") {
                out.push_back(name);
            }
        }
        return out;
    }
    if (attribute == "dataspace") {
        return Dataspace::names();
    }
    if (attribute == "unit") {
        const std::optional<Value> name = data.get_attribute("dataspace");
        const Dataspace* space = name && !name->empty() ? Dataspace::find(to_string(*name)) : nullptr;
        std::vector<std::string> out = space != nullptr ? space->unit_names() : std::vector<std::string>{};
        if (out.empty()) {
            out.push_back("none");
        }
        return out;
    }
    return {};
}

/** The state of an inspector. */
struct Inspector::State : std::enable_shared_from_this<Inspector::State> {
    /** @param n The namespace. @param c The callback. */
    State(Namespace& n, std::function<void()> c) : ns(n), on_change(std::move(c)) {}

    Namespace& ns;                           /**< The namespace. */
    const std::function<void()> on_change;   /**< Tells of changes. */
    mutable std::mutex mutex;                /**< Guards what follows (never held while calling out). */
    Address address;                         /**< The address. */
    unsigned generation = 0;                 /**< Of the address: callbacks of an older one do nothing. */
    std::shared_ptr<void> node_watch;        /**< Hears of the node coming and going. */
    std::vector<std::shared_ptr<void>> watches; /**< The observers of the attributes. */

    /** @return The data object at the address, or null. */
    Data* data() const
    {
        Address at;
        {
            std::lock_guard<std::mutex> lock(mutex);
            at = address;
        }
        if (at.empty()) {
            return nullptr;
        }
        Node* node = ns.lookup(at);
        return node != nullptr ? dynamic_cast<Data*>(node->object()) : nullptr;
    }

    /** Watches the attributes of an object, or none. @param object The object, or null. @param of The generation. */
    void watch(Data* object, unsigned of)
    {
        std::vector<std::shared_ptr<void>> made;
        if (object != nullptr) {
            for (const std::string& attribute : Data::attribute_names()) {
                made.push_back(object->observe(attribute, [weak = weak_from_this(), of](const Value&) {
                    if (const auto state = weak.lock()) {
                        state->changed(of);
                    }
                }));
            }
        }
        std::lock_guard<std::mutex> lock(mutex);
        if (of == generation) {
            watches.swap(made); // the old ones go after the lock, with `made`
        }
    }

    /** Calls the callback if the generation is still the present one. @param of The generation. */
    void changed(unsigned of)
    {
        {
            std::lock_guard<std::mutex> lock(mutex);
            if (of != generation) {
                return;
            }
        }
        on_change();
    }
};

Inspector::Inspector(Namespace& ns, std::function<void()> on_change) : state_(std::make_shared<State>(ns, std::move(on_change))) {}

Inspector::~Inspector() { set_address(Address()); }

void Inspector::set_address(const Address& address)
{
    const std::shared_ptr<State> state = state_;
    std::shared_ptr<void> old_node;
    std::vector<std::shared_ptr<void>> old;
    unsigned generation;
    {
        std::lock_guard<std::mutex> lock(state->mutex);
        generation = ++state->generation;
        state->address = address;
        old_node = std::move(state->node_watch);
        old.swap(state->watches);
    }
    old_node.reset();
    old.clear();
    if (address.empty()) {
        return;
    }
    std::shared_ptr<void> node = state->ns.observe(address, [weak = std::weak_ptr<State>(state), generation](const Address&, Object* object, bool created) {
        if (const auto keep = weak.lock()) {
            keep->watch(created ? dynamic_cast<Data*>(object) : nullptr, generation);
            keep->changed(generation);
        }
    });
    {
        std::lock_guard<std::mutex> lock(state->mutex);
        if (generation == state->generation) {
            state->node_watch = node;
        }
    }
    state->watch(state->data(), generation);
}

Address Inspector::address() const
{
    std::lock_guard<std::mutex> lock(state_->mutex);
    return state_->address;
}

bool Inspector::present() const { return state_->data() != nullptr; }

std::vector<InspectorRow> Inspector::rows() const
{
    std::vector<InspectorRow> rows;
    const Data* data = state_->data();
    if (data == nullptr) {
        return rows;
    }
    for (const char* name : kRows) {
        const std::optional<Value> value = data->get_attribute(name);
        rows.push_back({name, value ? *value : Value{}, attribute_choices(*data, name)});
    }
    return rows;
}

std::string Inspector::title() const
{
    const Address at = address();
    if (at.empty()) {
        return "no address";
    }
    return at.str() + (present() ? "" : " (gone)");
}

} // namespace jamoma
