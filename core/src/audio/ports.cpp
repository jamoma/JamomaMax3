// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file ports.cpp
 * @brief Implementation of the audio ports.
 */

#include "jamoma/audio/ports.hpp"

#include "jamoma/dataspace.hpp"

#include <algorithm>
#include <array>
#include <cmath>
#include <mutex>

namespace jamoma::audio {

namespace {

constexpr std::size_t kSteps = 512; /**< The mix moves in the steps of the old equal-power table. */

/** @return The dry gain for each step: cos(i / 511 * pi / 2). The wet gain of step i is that of step 511 - i. */
const std::array<double, kSteps>& equal_power()
{
    static const std::array<double, kSteps> table = [] {
        std::array<double, kSteps> t{};
        for (std::size_t i = 0; i < kSteps; ++i) {
            t[i] = std::cos(static_cast<double>(i) / static_cast<double>(kSteps - 1) * std::acos(0.0));
        }
        t[kSteps - 1] = 0.0;
        return t;
    }();
    return table;
}

/** @param storage Blocks of all channels. @param pointers Set to the start of each. @param channels The count. @param frames The block size. */
void shape(std::vector<double>& storage, std::vector<double*>& pointers, std::size_t channels, std::size_t frames)
{
    storage.assign(channels * frames, 0.0);
    pointers.resize(channels);
    for (std::size_t c = 0; c < channels; ++c) {
        pointers[c] = storage.data() + c * frames;
    }
}

} // namespace

/** One signal that is sent to an input. */
struct SentSource {
    std::shared_ptr<SharedSignal> signal;   /**< The sender's ring. */
    Follow follow;                          /**< Audio thread: the reader's memory of it. */
    std::uint64_t prepared = 0;             /**< Audio thread: the chain the memory belongs to. */
};

/** What the audio thread adds. */
struct SentList {
    std::vector<std::shared_ptr<SentSource>> sources;   /**< The sources. */
};

/** The signals sent to an input. */
struct AudioInput::Extra {
    std::mutex mutex;                                   /**< Guards `sources` (main thread). */
    std::vector<std::shared_ptr<SentSource>> sources;   /**< All that were added. */
    Handoff<SentList> handoff;                          /**< To the audio thread. */
    SignalReader reader;                                /**< Reads the rings, one block late. */
    std::atomic<std::uint64_t> chain{1};                /**< Counts prepare(), so that the memories start anew. */

    /** Hands the sources to the audio thread; the mutex is locked. */
    void publish()
    {
        auto list = std::make_shared<SentList>();
        list->sources = sources;
        handoff.publish(std::move(list));
    }
};

AudioInput::AudioInput(std::size_t channels)
    : Data(Service::Return), channels_(std::max<std::size_t>(channels, 1)), feed_(std::make_shared<InputFeed>(channels_)), extra_(std::make_shared<Extra>())
{
    const auto apply = [this](bool mute, bool bypass) {
        mute_.store(mute);
        feed_->bypass.store(bypass);
        gate_.set(mute || bypass ? 0.0 : 1.0);
    };
    add_attribute(
        "mute", [this] { return Value{Atom(mute_.load() ? 1 : 0)}; },
        [this, apply](const Value& v) {
            apply(v[0].as_double() != 0.0, feed_->bypass.load());
            return true;
        });
    add_attribute(
        "bypass", [this] { return Value{Atom(feed_->bypass.load() ? 1 : 0)}; },
        [this, apply](const Value& v) {
            apply(mute_.load(), v[0].as_double() != 0.0);
            return true;
        });
}

AudioInput::~AudioInput() = default;

bool AudioInput::add_source(std::shared_ptr<SharedSignal> source)
{
    if (!source) {
        return true;
    }
    std::lock_guard<std::mutex> lock(extra_->mutex);
    for (const auto& s : extra_->sources) {
        if (s->signal == source) {
            return true;
        }
    }
    if (extra_->sources.size() >= kMaxInputSources) {
        return false;
    }
    auto entry = std::make_shared<SentSource>();
    entry->signal = std::move(source);
    extra_->sources.push_back(std::move(entry));
    extra_->publish();
    return true;
}

void AudioInput::remove_from(Extra& extra, const SharedSignal* source)
{
    std::lock_guard<std::mutex> lock(extra.mutex);
    const auto it = std::find_if(extra.sources.begin(), extra.sources.end(), [&](const auto& s) { return s->signal.get() == source; });
    if (it != extra.sources.end()) {
        extra.sources.erase(it);
        extra.publish();
    }
}

void AudioInput::remove_source(const SharedSignal* source) { remove_from(*extra_, source); }

std::function<void(const SharedSignal*)> AudioInput::source_remover()
{
    return [weak = std::weak_ptr<Extra>(extra_)](const SharedSignal* source) {
        if (const auto extra = weak.lock()) {
            remove_from(*extra, source);
        }
    };
}

bool AudioInput::take_mismatch() noexcept { return extra_->reader.take_mismatch(); }

void AudioInput::set_mute(bool on) { set_attribute("mute", Value{Atom(on ? 1 : 0)}); }

void AudioInput::set_bypass(bool on) { set_attribute("bypass", Value{Atom(on ? 1 : 0)}); }

void AudioInput::prepare(std::size_t frames, double sample_rate)
{
    Dataspace::set_sample_rate(sample_rate);
    capacity_ = frames;
    shape(block_, pointers_, channels_, frames);
    gains_.assign(frames, 0.0);
    gate_.prepare(sample_rate);
    feed_->raw->restart(frames, sample_rate);
    feed_->dry->restart(frames, sample_rate);
    extra_->reader.restart(sample_rate);
    extra_->chain.fetch_add(1);
}

void AudioInput::process(const double* const* in, double* const* out, std::size_t frames) noexcept
{
    if (frames > capacity_) {
        for (std::size_t c = 0; c < channels_; ++c) {
            std::fill_n(out[c], frames, 0.0);
        }
        return;
    }
    // The signal that enters is formed in a buffer of its own before it is shared: the cord signal, then the signals sent to the input (j.send~).
    for (std::size_t c = 0; c < channels_; ++c) {
        std::copy_n(in[c], frames, pointers_[c]);
    }
    if (const SentList* list = extra_->handoff.acquire()) {
        const std::uint64_t chain = extra_->chain.load();
        for (const std::shared_ptr<SentSource>& source : list->sources) {
            if (source->prepared != chain) {
                source->prepared = chain;
                source->follow = Follow{};
            }
            extra_->reader.add(*source->signal, source->follow, pointers_.data(), channels_, frames);
        }
    }
    extra_->handoff.release();
    extra_->reader.advance(frames);
    feed_->raw->write(pointers_.data(), frames);
    gate_.fill(gains_.data(), frames);
    for (std::size_t c = 0; c < channels_; ++c) {
        for (std::size_t i = 0; i < frames; ++i) {
            out[c][i] = gains_[i] == 0.0 ? 0.0 : pointers_[c][i] * gains_[i];
        }
    }
    feed_->dry->write(out, frames);
}

AudioOutput::AudioOutput(std::size_t channels)
    : Data(Service::Return), channels_(std::max<std::size_t>(channels, 1)), signal_(std::make_shared<SharedSignal>(channels_))
{
    add_attribute(
        "mute", [this] { return Value{Atom(mute_.load() ? 1 : 0)}; },
        [this](const Value& v) {
            mute_.store(v[0].as_double() != 0.0);
            gate_.set(mute_.load() ? 0.0 : 1.0);
            return true;
        });
    add_attribute(
        "mix", [this] { return Value{Atom(mix_percent_.load())}; }, [this](const Value& v) { return apply_mix(v[0].as_double(), kSwitchMs); });
    add_attribute(
        "gain", [this] { return Value{Atom(gain_value_.load())}; }, [this](const Value& v) { return apply_gain(v[0].as_double(), kSwitchMs); });
}

AudioOutput::~AudioOutput() = default;

void AudioOutput::set_mute(bool on) { set_attribute("mute", Value{Atom(on ? 1 : 0)}); }

void AudioOutput::set_mix(double percent, double ms)
{
    if (apply_mix(percent, ms)) {
        changed("mix");
    }
}

void AudioOutput::set_gain(double linear, double ms)
{
    if (apply_gain(linear, ms)) {
        changed("gain");
    }
}

bool AudioOutput::apply_mix(double percent, double ms)
{
    if (!std::isfinite(percent)) {
        return false;
    }
    percent = std::clamp(percent, 0.0, 100.0);
    mix_percent_.store(percent);
    mix_.set(percent / 100.0, ms);
    return true;
}

bool AudioOutput::apply_gain(double linear, double ms)
{
    if (!std::isfinite(linear)) {
        return false;
    }
    linear = std::max(linear, 0.0);
    gain_value_.store(linear);
    gain_.set(linear, ms);
    return true;
}

void AudioOutput::link(std::shared_ptr<const InputFeed> input) { input_.publish(std::move(input)); }

void AudioOutput::prepare(std::size_t frames, double sample_rate)
{
    Dataspace::set_sample_rate(sample_rate);
    seen_dry_ = seen_raw_ = ~0ull;
    equal_power();
    capacity_ = frames;
    sample_rate_ = sample_rate;
    shape(wet_, wet_p_, channels_, frames);
    shape(dry_, dry_p_, channels_, frames);
    shape(raw_, raw_p_, channels_, frames);
    mixes_.assign(frames, 0.0);
    gains_.assign(frames, 0.0);
    gates_.assign(frames, 0.0);
    bypasses_.assign(frames, 0.0);
    mix_.prepare(sample_rate);
    gain_.prepare(sample_rate);
    gate_.prepare(sample_rate);
    bypass_.prepare(sample_rate);
    signal_->restart(frames, sample_rate);
    first_ = true;
    reported_ = false;
    mismatch_.store(false);
}

void AudioOutput::process(const double* const* in, double* const* out, std::size_t frames) noexcept
{
    if (frames > capacity_) {
        for (std::size_t c = 0; c < channels_; ++c) {
            std::fill_n(out[c], frames, 0.0);
        }
        return;
    }
    for (std::size_t c = 0; c < channels_; ++c) {
        std::copy_n(in[c], frames, wet_p_[c]);
    }
    const InputFeed* input = input_.acquire();
    if (input != nullptr) {
        const bool dry_fits = input->dry->latest(dry_p_.data(), channels_, frames, sample_rate_, &seen_dry_);
        input->raw->latest(raw_p_.data(), channels_, frames, sample_rate_, &seen_raw_);
        if (!dry_fits && !reported_) {
            reported_ = true;
            mismatch_.store(true);
        }
        bypass_.follow(input->bypass.load() ? 1.0 : 0.0);
        if (first_) {
            bypass_.arrive();
        }
    }
    const bool linked = input != nullptr;
    input_.release();
    first_ = false;

    mix_.fill(mixes_.data(), frames);
    gain_.fill(gains_.data(), frames);
    gate_.fill(gates_.data(), frames);
    bypass_.fill(bypasses_.data(), frames);
    const std::array<double, kSteps>& table = equal_power();
    for (std::size_t i = 0; i < frames; ++i) {
        const auto step = static_cast<std::size_t>(std::clamp(mixes_[i], 0.0, 1.0) * static_cast<double>(kSteps - 1));
        const double dry_gain = table[step];
        const double wet_gain = table[kSteps - 1 - step];
        const double level = gains_[i] * gates_[i];
        const double b = bypasses_[i];
        for (std::size_t c = 0; c < channels_; ++c) {
            double v = wet_p_[c][i];
            if (linked) {
                v = (1.0 - b) * (dry_gain * dry_p_[c][i] + wet_gain * v) + b * raw_p_[c][i];
            }
            out[c][i] = level == 0.0 ? 0.0 : v * level;
        }
    }
    signal_->write(out, frames);
}

OutputLink::OutputLink(jamoma::Namespace& ns, AudioOutput& output, const jamoma::Address& input_address) : output_(output)
{
    observer_ = ns.observe(input_address, [this, wanted = input_address.str()](const jamoma::Address& node, jamoma::Object* object, bool created) {
        if (node.str() != wanted) {
            return;
        }
        if (!created) {
            output_.link(nullptr);
        } else if (auto* input = dynamic_cast<AudioInput*>(object)) {
            output_.link(input->feed());
        }
    });
    ns.read_object(input_address, [this](jamoma::Object& object) {
        if (auto* input = dynamic_cast<AudioInput*>(&object)) {
            output_.link(input->feed());
        }
    });
}

OutputLink::~OutputLink()
{
    observer_.reset();
    output_.link(nullptr);
}

} // namespace jamoma::audio
