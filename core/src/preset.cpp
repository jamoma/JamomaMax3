// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file preset.cpp
 * @brief The preset manager (see preset.hpp).
 */

#include "jamoma/preset.hpp"

#include <algorithm>
#include <charconv>
#include <cmath>
#include <cstdlib>

#include "jamoma/data.hpp"
#include "jamoma/model.hpp"
#include "jamoma/preset_files.hpp"
#include "jamoma/priority.hpp"

namespace jamoma {

namespace {

/** One node below another, with what the order needs. */
struct Child {
    int priority;       /**< Its priority (of its parameter or model; 0 if it has none). */
    std::string name;   /**< Its name. */
    int instance;       /**< Its instance number (0 if none). */
    std::string text;   /**< Its address relative to the model of the preset. */
    Node* node;         /**< The node. */
};

/**
 * Collects the parameters below a node, level by level: the nodes of a level in order of priority (0 last), name and instance, each
 * followed by what is below it.
 * @param node The node. @param prefix The relative address of the node. @param out Where to add them.
 */
void collect(Node* node, const std::string& prefix, std::vector<std::pair<std::string, Data*>>& out)
{
    std::vector<Child> children;
    for (Node* kid : node->children()) {
        std::string text = prefix.empty() ? kid->name() : prefix + "/" + kid->name();
        if (!kid->instance().empty()) {
            text += "." + kid->instance();
        }
        int priority = 0;
        if (auto* data = dynamic_cast<Data*>(kid->object())) {
            priority = data->priority();
        } else if (auto* model = dynamic_cast<Model*>(kid->object())) {
            priority = model->priority();
        }
        children.push_back({priority, kid->name(), kid->instance().empty() ? 0 : std::atoi(kid->instance().c_str()), std::move(text), kid});
    }
    std::stable_sort(children.begin(), children.end(), [](const Child& a, const Child& b) {
        if (a.priority != b.priority) {
            return priority_before(a.priority, b.priority);
        }
        if (a.name != b.name) {
            return a.name < b.name;
        }
        return a.instance < b.instance;
    });
    for (const Child& child : children) {
        if (auto* data = dynamic_cast<Data*>(child.node->object())) {
            if (data->service() == Service::Parameter) {
                out.emplace_back(child.text, data);
            }
        }
        collect(child.node, child.text, out);
    }
}

} // namespace

/** The observers of a manager. */
struct PresetManager::Observers {
    unsigned next_id = 1;                                              /**< The id of the next observer. */
    std::vector<std::pair<unsigned, std::function<void()>>> entries;   /**< The observers. */
};

PresetManager::PresetManager(Namespace& ns, Address model) : observers_(std::make_shared<Observers>()), ns_(ns), model_(std::move(model)) {}

std::shared_ptr<void> PresetManager::observe(std::function<void()> callback)
{
    const unsigned id = observers_->next_id++;
    observers_->entries.emplace_back(id, std::move(callback));
    static int token = 0;
    std::weak_ptr<Observers> weak = observers_;
    return std::shared_ptr<void>(&token, [weak, id](void*) {
        if (auto observers = weak.lock()) {
            auto& list = observers->entries;
            list.erase(std::remove_if(list.begin(), list.end(), [id](const auto& e) { return e.first == id; }), list.end());
        }
    });
}

void PresetManager::changed()
{
    const auto copy = observers_->entries; // an observer may unregister itself
    for (const auto& entry : copy) {
        const auto& list = observers_->entries;
        if (std::any_of(list.begin(), list.end(), [&entry](const auto& e) { return e.first == entry.first; })) {
            entry.second();
        }
    }
}

std::vector<std::string> PresetManager::names() const
{
    std::vector<std::string> out;
    for (const Preset& p : presets_) {
        out.push_back(p.name);
    }
    return out;
}

bool PresetManager::altered() const
{
    if (!current_ || *current_ >= presets_.size()) {
        return false;
    }
    for (const PresetEntry& entry : presets_[*current_].entries) {
        Node* node = ns_.lookup(model_.append(entry.address));
        auto* data = node != nullptr ? dynamic_cast<Data*>(node->object()) : nullptr;
        if (data == nullptr) {
            continue;
        }
        Value wanted = entry.value;
        const std::size_t n = wanted.size();
        if (n >= 3 && wanted[n - 2].is_symbol() && wanted[n - 2].as_symbol() == "ramp") {
            wanted.resize(n - 2);
        }
        const Value held = data->value();
        if (wanted.size() == held.size() + 1 && wanted.back().is_symbol()) {
            continue; // a unit: the value is not in the terms of the parameter
        }
        bool same = wanted.size() == held.size();
        for (std::size_t i = 0; same && i < held.size(); ++i) {
            if (wanted[i].is_symbol() || held[i].is_symbol()) {
                same = wanted[i].to_string() == held[i].to_string();
            } else {
                const double a = wanted[i].as_double();
                const double b = held[i].as_double();
                same = a == b || std::fabs(a - b) <= 1e-9 * std::max(std::fabs(a), std::fabs(b));
            }
        }
        if (!same) {
            return true;
        }
    }
    return false;
}

bool PresetManager::unsaved() const { return write_presets_text(presets_) != saved_text_; }

void PresetManager::mark_saved()
{
    saved_text_ = write_presets_text(presets_);
    changed();
}

void PresetManager::restore_saved_text(std::string text)
{
    saved_text_ = std::move(text);
    changed();
}

std::vector<PresetEntry> PresetManager::state() const
{
    std::vector<std::pair<std::string, Data*>> found;
    if (Node* node = ns_.lookup(model_)) {
        collect(node, std::string(), found);
    }
    std::vector<PresetEntry> entries;
    for (const auto& [text, data] : found) {
        Value value = data->value();
        if (!value.empty()) {
            entries.push_back({Address::parse(text), std::move(value)});
        }
    }
    return entries;
}

std::optional<std::size_t> PresetManager::find(std::string_view key) const
{
    for (std::size_t i = 0; i < presets_.size(); ++i) {
        if (presets_[i].name == key) {
            return i;
        }
    }
    if (!key.empty() && std::all_of(key.begin(), key.end(), [](char c) { return c >= '0' && c <= '9'; })) {
        std::size_t position = 0; // stays 0, which names nothing, if the digits do not fit
        std::from_chars(key.data(), key.data() + key.size(), position);
        if (position >= 1 && position <= presets_.size()) {
            return position - 1;
        }
    }
    return std::nullopt;
}

bool PresetManager::new_preset(std::string_view name, std::optional<std::size_t> position)
{
    if (name.empty()) {
        return false;
    }
    std::vector<PresetEntry> entries = state();
    for (std::size_t i = 0; i < presets_.size(); ++i) {
        if (presets_[i].name == name) {
            presets_[i].entries = std::move(entries);
            current_ = i;
            changed();
            return true;
        }
    }
    Preset preset;
    preset.name = std::string(name);
    preset.entries = std::move(entries);
    const std::size_t at = position.has_value() ? std::min(*position, presets_.size()) : presets_.size();
    presets_.insert(presets_.begin() + static_cast<std::ptrdiff_t>(at), std::move(preset));
    current_ = at;
    changed();
    return true;
}

bool PresetManager::update(std::string_view name_or_index)
{
    const auto index = find(name_or_index);
    if (!index) {
        return false;
    }
    presets_[*index].entries = state();
    current_ = *index;
    changed();
    return true;
}

RecallReport PresetManager::output(std::string_view name_or_index) const
{
    RecallReport report;
    if (const auto index = find(name_or_index)) {
        report.found = true;
        report.entries = presets_[*index].entries;
    }
    return report;
}

RecallReport PresetManager::recall(std::string_view name_or_index)
{
    RecallReport report;
    const auto index = find(name_or_index);
    if (!index) {
        return report;
    }
    report.found = true;
    current_ = *index;
    changed();
    send_entries(std::vector<PresetEntry>(presets_[*index].entries), report); // a copy: a command may run observers that change the list
    return report;
}

RecallReport PresetManager::apply(const std::vector<PresetEntry>& entries)
{
    RecallReport report;
    report.found = true;
    send_entries(entries, report);
    return report;
}

void PresetManager::send_entries(const std::vector<PresetEntry>& entries, RecallReport& report)
{
    for (const PresetEntry& entry : entries) {
        Node* node = ns_.lookup(model_.append(entry.address));
        auto* data = node != nullptr ? dynamic_cast<Data*>(node->object()) : nullptr;
        if (data == nullptr) {
            if (recall_below(entry)) { // `<model>/preset <name or position>`: a preset of a model below, as the old presets could name one
                ++report.applied;
            } else {
                report.skipped.push_back(entry.address);
            }
            continue;
        }
        data->command(entry.value);
        ++report.applied;
    }
}

bool PresetManager::recall_below(const PresetEntry& entry)
{
    const Address target = model_.append(entry.address);
    if (target.path().empty() || target.path().back().name != "preset" || entry.value.size() != 1) {
        return false;
    }
    const Address owner_address = target.parent();
    if (owner_address == model_) {
        return false; // a preset naming one of its own model's presets would call itself
    }
    Node* owner = ns_.lookup(owner_address);
    auto* below = owner != nullptr ? dynamic_cast<Model*>(owner->object()) : nullptr;
    if (below == nullptr) {
        return false;
    }
    const Atom& key = entry.value[0];
    const std::string text = key.is_symbol() ? key.as_symbol() : std::to_string(key.as_int());
    return below->presets().recall(text).found;
}

namespace {

/** @param v A value. @return True if it is not empty and every atom is a number. */
bool all_numbers(const Value& v)
{
    return !v.empty() && std::all_of(v.begin(), v.end(), [](const Atom& a) { return a.is_number(); });
}

/** Finds an entry by address. @param entries The entries. @param address The address. @return The entry or null. */
const PresetEntry* find_entry(const std::vector<PresetEntry>& entries, const Address& address)
{
    for (const PresetEntry& e : entries) {
        if (e.address == address) {
            return &e;
        }
    }
    return nullptr;
}

} // namespace

RecallReport PresetManager::interpolate(std::string_view a, std::string_view b, double position)
{
    RecallReport report;
    const auto ia = find(a);
    const auto ib = find(b);
    if (!ia || !ib || std::isnan(position)) {
        return report;
    }
    report.found = true;
    const double p = std::clamp(position, 0.0, 1.0);
    const std::vector<PresetEntry> first = presets_[*ia].entries;
    const std::vector<PresetEntry> second = presets_[*ib].entries;
    std::vector<PresetEntry> out;
    for (const PresetEntry& e : first) {
        const PresetEntry* other = find_entry(second, e.address);
        if (other == nullptr) {
            out.push_back(e);
        } else if (all_numbers(e.value) && all_numbers(other->value) && e.value.size() == other->value.size()) {
            Value v;
            for (std::size_t i = 0; i < e.value.size(); ++i) {
                v.emplace_back(e.value[i].as_double() * (1.0 - p) + other->value[i].as_double() * p);
            }
            out.push_back({e.address, std::move(v)});
        } else {
            out.push_back(p < 0.5 ? e : *other);
        }
    }
    for (const PresetEntry& e : second) {
        if (find_entry(first, e.address) == nullptr) {
            out.push_back(e);
        }
    }
    send_entries(out, report);
    return report;
}

RecallReport PresetManager::mix(const std::vector<std::pair<std::string, double>>& weighted)
{
    RecallReport report;
    std::vector<std::pair<std::size_t, double>> parts;
    double sum = 0.0;
    for (const auto& [key, factor] : weighted) {
        const auto index = find(key);
        if (!index) {
            return report;
        }
        const double used = std::isfinite(factor) ? std::max(0.0, factor) : 0.0;
        parts.emplace_back(*index, used);
        sum += used;
    }
    report.found = true;
    if (parts.empty() || sum <= 0.0) {
        return report;
    }
    std::vector<Address> order;
    for (const auto& part : parts) {
        for (const PresetEntry& e : presets_[part.first].entries) {
            if (std::find(order.begin(), order.end(), e.address) == order.end()) {
                order.push_back(e.address);
            }
        }
    }
    std::vector<PresetEntry> out;
    for (const Address& address : order) {
        double total = 0.0;
        double largest = -1.0;
        const PresetEntry* strongest = nullptr;
        bool numeric = true;
        std::size_t size = 0;
        for (const auto& part : parts) {
            const PresetEntry* e = find_entry(presets_[part.first].entries, address);
            if (e == nullptr || part.second <= 0.0) {
                continue;
            }
            total += part.second;
            if (part.second > largest) {
                largest = part.second;
                strongest = e;
            }
            numeric = numeric && all_numbers(e->value) && (size == 0 || size == e->value.size());
            size = e->value.size();
        }
        if (strongest == nullptr) {
            continue;
        }
        if (!numeric) {
            out.push_back(*strongest);
            continue;
        }
        Value v(size, Atom(0.0));
        for (const auto& part : parts) {
            const PresetEntry* e = find_entry(presets_[part.first].entries, address);
            if (e == nullptr || part.second <= 0.0) {
                continue;
            }
            for (std::size_t i = 0; i < size; ++i) {
                v[i] = Atom(v[i].as_double() + e->value[i].as_double() * part.second / total);
            }
        }
        out.push_back({address, std::move(v)});
    }
    send_entries(out, report);
    return report;
}

bool PresetManager::remove(std::string_view name_or_index)
{
    const auto index = find(name_or_index);
    if (!index) {
        return false;
    }
    presets_.erase(presets_.begin() + static_cast<std::ptrdiff_t>(*index));
    if (current_) {
        if (*current_ == *index) {
            current_.reset();
        } else if (*current_ > *index) {
            --*current_;
        }
    }
    changed();
    return true;
}

bool PresetManager::rename(std::string_view from, std::string_view to)
{
    const auto index = find(from);
    if (!index || to.empty()) {
        return false;
    }
    for (const Preset& p : presets_) {
        if (p.name == to) {
            return false;
        }
    }
    presets_[*index].name = std::string(to);
    changed();
    return true;
}

bool PresetManager::copy(std::string_view from, std::string_view to, std::optional<std::size_t> position)
{
    const auto index = find(from);
    if (!index || to.empty()) {
        return false;
    }
    for (const Preset& p : presets_) {
        if (p.name == to) {
            return false;
        }
    }
    Preset preset = presets_[*index];
    preset.name = std::string(to);
    const std::size_t at = position.has_value() ? std::min(*position, presets_.size()) : presets_.size();
    presets_.insert(presets_.begin() + static_cast<std::ptrdiff_t>(at), std::move(preset));
    if (current_ && *current_ >= at) {
        ++*current_;
    }
    changed();
    return true;
}

bool PresetManager::move(std::string_view name_or_index, std::size_t position)
{
    const auto index = find(name_or_index);
    if (!index || position >= presets_.size()) {
        return false;
    }
    std::optional<std::size_t> follow = current_;
    Preset preset = std::move(presets_[*index]);
    presets_.erase(presets_.begin() + static_cast<std::ptrdiff_t>(*index));
    presets_.insert(presets_.begin() + static_cast<std::ptrdiff_t>(position), std::move(preset));
    if (follow) {
        std::size_t c = *follow;
        if (c == *index) {
            c = position;
        } else {
            if (c > *index) {
                --c;
            }
            if (c >= position) {
                ++c;
            }
        }
        current_ = c;
    }
    changed();
    return true;
}

std::string PresetManager::free_name(std::string_view stem) const
{
    for (unsigned n = 1;; ++n) {
        const std::string name = std::string(stem) + " " + std::to_string(n);
        if (std::none_of(presets_.begin(), presets_.end(), [&name](const Preset& p) { return p.name == name; })) {
            return name;
        }
    }
}

std::string PresetManager::unused_name(std::string_view wanted) const
{
    const std::size_t first = wanted.find_first_not_of(" \t");
    if (first == std::string_view::npos) {
        return free_name("preset");
    }
    const std::string name(wanted.substr(first, wanted.find_last_not_of(" \t") - first + 1));
    const bool taken = std::any_of(presets_.begin(), presets_.end(), [&name](const Preset& p) { return p.name == name; });
    return taken ? free_name(name) : name;
}

void PresetManager::clear()
{
    presets_.clear();
    current_.reset();
    changed();
}

bool PresetManager::set_entries(std::string_view name, std::vector<PresetEntry> entries, bool make_current)
{
    if (name.empty()) {
        return false;
    }
    std::size_t at = presets_.size();
    for (std::size_t i = 0; i < presets_.size(); ++i) {
        if (presets_[i].name == name) {
            at = i;
            break;
        }
    }
    if (at == presets_.size()) {
        Preset preset;
        preset.name = std::string(name);
        presets_.push_back(std::move(preset));
    }
    presets_[at].entries = std::move(entries);
    if (make_current) {
        current_ = at;
    }
    changed();
    return true;
}

bool PresetManager::set_description(std::string_view name, std::string text)
{
    for (Preset& p : presets_) {
        if (p.name == name) {
            p.description = std::move(text);
            changed();
            return true;
        }
    }
    return false;
}

void PresetManager::replace_all_saved(std::vector<Preset> presets)
{
    saved_text_ = write_presets_text(presets);
    replace_all(std::move(presets));
}

void PresetManager::replace_all(std::vector<Preset> presets)
{
    presets_ = std::move(presets);
    current_.reset();
    changed();
}

} // namespace jamoma
