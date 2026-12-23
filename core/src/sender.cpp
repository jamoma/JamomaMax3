// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file sender.cpp
 * @brief The sender (see sender.hpp).
 */

#include "jamoma/sender.hpp"

#include <optional>
#include <string>
#include <utility>
#include <vector>

#include "jamoma/model.hpp"

namespace jamoma {

Sender::Sender(Namespace& ns) : ns_(ns) {}

void Sender::set_address(const Address& address) { address_ = address; }

Address Sender::address() const { return address_; }

bool Sender::send(const Value& value)
{
    if (address_.empty() || sending_.exchange(true)) {
        return false;
    }
    struct Release {
        std::atomic<bool>& flag; /**< The guard to clear. */
        ~Release() { flag.store(false); }
    } release{sending_};

    std::string attribute = address_.attribute().empty() ? "value" : address_.attribute();
    std::vector<Node*> nodes = ns_.find(address_);
    // As in the old objects, the presets of a model are written as a node of it: `/model/preset:mix` is the message `preset:mix` of `/model`.
    if (nodes.empty() && !address_.attribute().empty() && !address_.path().empty() && address_.path().back().name == "preset") {
        nodes = ns_.find(address_.with_attribute("").parent());
        attribute = "preset:" + address_.attribute();
    }
    // the old objects also wrote a recall with a slash: `/model/preset/recall`
    const std::vector<Segment>& path = address_.path();
    if (nodes.empty() && address_.attribute().empty() && path.size() >= 2 && path.back().name == "recall" && path[path.size() - 2].name == "preset") {
        nodes = ns_.find(address_.parent().parent());
        attribute = "preset:recall";
    }
    bool reached = false;
    for (Node* node : nodes) {
        Object* object = node->object();
        if (auto* data = dynamic_cast<Data*>(object)) {
            if (attribute == "value") {
                data->command(value);
                reached = true;
            } else if (attribute == "inc") { // a message to the object, as the old objects; a bang steps once
                data->inc(value);
                reached = true;
            } else if (attribute == "dec") {
                data->dec(value);
                reached = true;
            } else if (data->set_attribute(attribute, value)) {
                reached = true;
            }
        } else if (auto* model = dynamic_cast<Model*>(object)) {
            if (attribute == "preset:mix") {
                // `preset:mix <preset> <factor> ...`: as the message of the model; a preset is a name or a position (from 1)
                std::vector<std::pair<std::string, double>> weighted;
                bool pairs = !value.empty() && value.size() % 2 == 0;
                for (std::size_t i = 0; pairs && i + 1 < value.size(); i += 2) {
                    const Atom& key = value[i];
                    if (key.is_symbol()) {
                        weighted.emplace_back(key.as_symbol(), 0.0);
                    } else if (key.is_number()) {
                        weighted.emplace_back(std::to_string(key.as_int()), 0.0);
                    } else {
                        pairs = false;
                    }
                    if (!value[i + 1].is_number()) {
                        pairs = false;
                    } else if (pairs) {
                        weighted.back().second = value[i + 1].as_double();
                    }
                }
                if (pairs && model->presets().mix(weighted).found) {
                    reached = true;
                }
            } else if (attribute == "preset:new") {
                // `preset:new [<position>] <name>`: as the message of the model; the position is counted from 1
                const bool placed = value.size() >= 2 && value[0].is_number();
                const std::size_t at = placed ? 1 : 0;
                if (value.size() > at && value[at].is_symbol()) {
                    std::optional<std::size_t> position;
                    if (placed) {
                        const std::int64_t p = value[0].as_int(); // safe for any number
                        position = p >= 1 ? static_cast<std::size_t>(p - 1) : 0;
                    }
                    reached = model->presets().new_preset(value[at].as_symbol(), position) || reached;
                }
            } else if (attribute == "preset:recall") {
                // `preset:recall <name or position>`: as the message of the model
                if (value.size() == 1 && (value[0].is_symbol() || value[0].is_number())) {
                    const std::string key = value[0].is_symbol() ? value[0].as_symbol() : std::to_string(value[0].as_int());
                    reached = model->presets().recall(key).found || reached;
                }
            } else if (attribute == "value" && !value.empty() && value[0].is_symbol()) {
                Node* member = ns_.lookup(model->address().append(Address::parse(value[0].as_symbol())));
                if (member != nullptr) {
                    if (auto* target = dynamic_cast<Data*>(member->object())) {
                        target->command(Value(value.begin() + 1, value.end()));
                        reached = true;
                    }
                }
            }
        }
    }
    return reached;
}

} // namespace jamoma
