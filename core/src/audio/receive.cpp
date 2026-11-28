// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file receive.cpp
 * @brief Implementation of audio received by address.
 */

#include "jamoma/audio/receive.hpp"

#include "jamoma/audio/handoff.hpp"
#include "jamoma/audio/ports.hpp"
#include "jamoma/audio/shared_signal.hpp"
#include "jamoma/data.hpp"

#include <algorithm>
#include <atomic>
#include <map>
#include <mutex>
#include <string>
#include <vector>

namespace jamoma::audio {

namespace {

/** One thing that is added up. */
struct Source {
    std::shared_ptr<const SharedSignal> signal;  /**< The ring of a port, or null for a value. */
    std::atomic<double> value{0.0};              /**< The value as a constant signal. */
    std::shared_ptr<void> observer;              /**< Follows the value. */
    Follow follow;                               /**< Audio thread: the reader's memory of the ring. */
    std::uint64_t prepared = 0;                  /**< Audio thread: the chain that memory belongs to. */
};

/** What the audio thread adds up. */
struct List {
    std::vector<std::shared_ptr<Source>> sources; /**< The sources. */
};

/** @param v A value. @return Its first element as a number, 0 if there is none or it is not a number. */
double number(const Value& v)
{
    return !v.empty() && !v[0].is_symbol() ? v[0].as_double() : 0.0;
}

} // namespace

/** The state. */
struct AudioReceive::Impl : std::enable_shared_from_this<AudioReceive::Impl> {
    /** @param n The namespace. */
    explicit Impl(jamoma::Namespace& n) : ns(n) {}

    jamoma::Namespace& ns;                                    /**< The namespace. */
    mutable std::recursive_mutex mutex;                       /**< Guards `address` and `sources` (any thread that changes the namespace). */
    jamoma::Address address;                                  /**< As set. */
    std::map<std::string, std::shared_ptr<Source>> sources;   /**< By node address. */
    std::shared_ptr<void> watch;                              /**< Observes the address. */
    Handoff<List> handoff;                                    /**< To the audio thread. */
    std::atomic<bool> active{true};                           /**< On. */
    SignalReader reader;                                      /**< Reads the rings. */
    std::atomic<std::uint64_t> chain{1};                      /**< Counts prepare(), so that sources start anew. */
    std::vector<double> input;                                /**< The object's own input over a block. */

    /** Hands the sources to the audio thread; the mutex is locked. */
    void publish()
    {
        auto list = std::make_shared<List>();
        for (const auto& [key, source] : sources) {
            if (list->sources.size() < kMaxSources) {
                list->sources.push_back(source);
            }
        }
        handoff.publish(std::move(list));
    }

    /** Takes in the object of a node. @param node Its address. @param object The object. */
    void add(const jamoma::Address& node, Object* object)
    {
        auto* data = dynamic_cast<Data*>(object);
        if (data == nullptr) {
            return;
        }
        std::lock_guard<std::recursive_mutex> lock(mutex);
        const std::string attribute = address.attribute();
        const bool sound = attribute.empty() || attribute == "signal";
        auto source = std::make_shared<Source>();
        auto* output = dynamic_cast<AudioOutput*>(data);
        auto* in = dynamic_cast<AudioInput*>(data);
        if (sound && output != nullptr) {
            source->signal = output->signal();
        } else if (sound && in != nullptr) {
            source->signal = in->feed()->dry;
        } else {
            const std::string followed = sound ? std::string("value") : attribute;
            if (!data->has_attribute(followed)) {
                return;
            }
            std::weak_ptr<Source> weak = source;
            source->observer = data->observe(followed, [weak](const Value& v) {
                if (const auto s = weak.lock()) {
                    s->value.store(number(v));
                }
            });
            source->value.store(number(data->get_attribute(followed).value_or(Value{})));
        }
        sources[node.str()] = std::move(source);
        publish();
    }

    /** Lets a node go. @param node Its address. */
    void remove(const jamoma::Address& node)
    {
        std::lock_guard<std::recursive_mutex> lock(mutex);
        if (sources.erase(node.str()) != 0) {
            publish();
        }
    }
};

AudioReceive::AudioReceive(jamoma::Namespace& ns) : impl_(std::make_shared<Impl>(ns)) {}

AudioReceive::~AudioReceive() { set_address(jamoma::Address()); }

void AudioReceive::set_address(const jamoma::Address& address)
{
    {
        std::lock_guard<std::recursive_mutex> lock(impl_->mutex);
        impl_->watch.reset();
        impl_->address = address;
        impl_->sources.clear();
        impl_->publish();
    }
    if (address.empty()) {
        return;
    }
    std::weak_ptr<Impl> weak = impl_;
    auto watch = impl_->ns.observe(address, [weak](const jamoma::Address& node, Object* object, bool created) {
        if (const auto self = weak.lock()) {
            created ? self->add(node, object) : self->remove(node);
        }
    });
    {
        std::lock_guard<std::recursive_mutex> lock(impl_->mutex);
        impl_->watch = std::move(watch);
    }
    for (const Node* node : impl_->ns.find(address)) {
        if (Object* object = node->object()) {
            impl_->add(node->address(), object);
        }
    }
}

jamoma::Address AudioReceive::address() const
{
    std::lock_guard<std::recursive_mutex> lock(impl_->mutex);
    return impl_->address;
}

void AudioReceive::set_active(bool on) noexcept { impl_->active.store(on); }

bool AudioReceive::active() const noexcept { return impl_->active.load(); }

void AudioReceive::prepare(std::size_t frames, double sample_rate)
{
    impl_->input.assign(frames, 0.0);
    impl_->reader.restart(sample_rate);
    impl_->chain.fetch_add(1);
}

void AudioReceive::process(const double* in, double* out, std::size_t frames) noexcept
{
    Impl& s = *impl_;
    if (frames > s.input.size() || !s.active.load()) {
        std::fill_n(out, frames, 0.0);
        s.reader.advance(frames); // the reader keeps pace while it is off
        return;
    }
    std::copy_n(in, frames, s.input.data());
    std::copy_n(s.input.data(), frames, out);
    if (const List* list = s.handoff.acquire()) {
        const std::uint64_t chain = s.chain.load();
        for (const std::shared_ptr<Source>& source : list->sources) {
            if (source->signal) {
                if (source->prepared != chain) {
                    source->prepared = chain;
                    source->follow = Follow{};
                }
                s.reader.add(*source->signal, source->follow, &out, 1, frames);
            } else {
                const double value = source->value.load();
                for (std::size_t i = 0; i < frames; ++i) {
                    out[i] += value;
                }
            }
        }
    }
    s.handoff.release();
    s.reader.advance(frames);
}

bool AudioReceive::take_mismatch() noexcept { return impl_->reader.take_mismatch(); }

} // namespace jamoma::audio
