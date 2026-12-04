// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file send.cpp
 * @brief Implementation of audio sent to an address.
 */

#include "jamoma/audio/send.hpp"

#include "jamoma/audio/ports.hpp"
#include "jamoma/audio/shared_signal.hpp"
#include "jamoma/data.hpp"

#include <algorithm>
#include <atomic>
#include <functional>
#include <cmath>
#include <map>
#include <mutex>
#include <set>
#include <string>

namespace jamoma::audio {

/** The state. */
struct AudioSend::Impl {
    /** @param n The namespace. @param c The channels. */
    Impl(jamoma::Namespace& n, std::size_t c) : ns(n), signal(std::make_shared<SharedSignal>(c < 1 ? 1 : c)) {}

    jamoma::Namespace& ns;                              /**< The namespace. */
    const std::shared_ptr<SharedSignal> signal;         /**< What is sent. */
    mutable std::recursive_mutex mutex;                 /**< Guards `address`, `inputs` and `watch`. */
    jamoma::Address address;                            /**< As set. */
    /** An input that has the signal. */
    struct Fed {
        const void* identity;                                   /**< Which input (compared, never used as a pointer). */
        std::function<void(const SharedSignal*)> remover;       /**< Takes the signal from it; harmless once the input is gone. */
    };
    std::map<std::string, Fed> inputs;                  /**< The inputs that have the signal, by node address. */
    std::set<std::string> values;                       /**< The data nodes that get the mean, by node address: with none, deliver() does not search. */
    std::shared_ptr<void> watch;                        /**< Observes the address. */
    std::size_t capacity = 0;                           /**< The block size prepared for. */
    std::atomic<double> mean{0.0};                      /**< The mean of the newest block. */
    std::atomic<bool> fresh{false};                     /**< The mean has not been delivered. */
    std::atomic<bool> mismatch{false};                  /**< Not yet taken. */
    std::atomic<bool> refused{false};                   /**< Not yet taken. */

    /** @return True if the address names the signal of an input (no attribute, or `signal`). */
    bool to_signal() const
    {
        const std::string attribute = address.attribute();
        return attribute.empty() || attribute == "signal";
    }

    /** Takes in the object of a node. @param node Its address. @param object The object. */
    void add(const jamoma::Address& node, Object* object)
    {
        std::lock_guard<std::recursive_mutex> lock(mutex);
        if (auto* input = dynamic_cast<AudioInput*>(object)) {
            if (to_signal()) {
                if (input->add_source(signal)) {
                    inputs[node.str()] = Fed{input, input->source_remover()};
                } else {
                    refused.store(true);
                }
            }
        } else if (is_value(object)) {
            values.insert(node.str());
        }
    }

    /** @param object An object. @return True if it is a data node that gets the mean (not an input or an output). */
    static bool is_value(Object* object)
    {
        return dynamic_cast<Data*>(object) != nullptr && dynamic_cast<AudioInput*>(object) == nullptr && dynamic_cast<AudioOutput*>(object) == nullptr;
    }

    /** Lets a node go. @param node Its address. */
    void remove(const jamoma::Address& node)
    {
        std::lock_guard<std::recursive_mutex> lock(mutex);
        values.erase(node.str());
        const auto it = inputs.find(node.str());
        if (it == inputs.end()) {
            return;
        }
        const Fed gone = it->second;
        inputs.erase(it);
        // The input may live on (a j.in~ that joins another model, an alias that goes): it lets go of the signal unless another node still names it.
        const bool named_again = std::any_of(inputs.begin(), inputs.end(), [&](const auto& entry) { return entry.second.identity == gone.identity; });
        if (!named_again) {
            gone.remover(signal.get());
        }
    }

    /** Takes the signal from every input that has it; the mutex is locked. */
    void release_inputs()
    {
        for (auto& [key, fed] : inputs) {
            fed.remover(signal.get());
        }
        inputs.clear();
    }
};

AudioSend::AudioSend(jamoma::Namespace& ns, std::size_t channels) : impl_(std::make_shared<Impl>(ns, channels)) {}

AudioSend::~AudioSend() { set_address(jamoma::Address()); }

void AudioSend::set_address(const jamoma::Address& address)
{
    {
        std::lock_guard<std::recursive_mutex> lock(impl_->mutex);
        impl_->watch.reset();
        impl_->release_inputs();
        impl_->values.clear();
        impl_->refused.store(false);
        impl_->address = address;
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

jamoma::Address AudioSend::address() const
{
    std::lock_guard<std::recursive_mutex> lock(impl_->mutex);
    return impl_->address;
}

void AudioSend::prepare(std::size_t frames, double sample_rate)
{
    impl_->capacity = frames;
    impl_->signal->restart(frames, sample_rate);
    impl_->mismatch.store(false);
}

void AudioSend::process(const double* const* in, std::size_t frames) noexcept
{
    Impl& s = *impl_;
    if (frames > s.capacity || frames == 0) {
        if (frames != 0) {
            s.mismatch.store(true);
        }
        return;
    }
    s.signal->write(in, frames);
    double sum = 0.0;
    for (std::size_t i = 0; i < frames; ++i) {
        if (std::isfinite(in[0][i])) {
            sum += in[0][i];
        }
    }
    s.mean.store(sum / static_cast<double>(frames));
    s.fresh.store(true);
}

bool AudioSend::deliver()
{
    if (!impl_->fresh.exchange(false)) {
        return false;
    }
    const double mean = impl_->mean.load();
    jamoma::Address address;
    {
        std::lock_guard<std::recursive_mutex> lock(impl_->mutex);
        if (!impl_->to_signal() && !impl_->address.attribute().empty() && impl_->address.attribute() != "value") {
            return false;
        }
        if (impl_->values.empty()) {
            return false;
        }
        address = impl_->address;
    }
    if (address.empty()) {
        return false;
    }
    bool sent = false;
    for (const Node* node : impl_->ns.find(address)) {
        if (Impl::is_value(node->object())) {
            static_cast<Data*>(node->object())->command(Value{Atom(mean)});
            sent = true;
        }
    }
    return sent;
}

bool AudioSend::take_refused() noexcept { return impl_->refused.exchange(false); }

bool AudioSend::take_mismatch() noexcept { return impl_->mismatch.exchange(false); }

} // namespace jamoma::audio
