// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file amenities.cpp
 * @brief Implementation of the audio controls of a model.
 */

#include "jamoma/audio/amenities.hpp"

#include "jamoma/audio/ports.hpp"
#include "jamoma/data.hpp"
#include "jamoma/dataspace.hpp"

#include <array>
#include <mutex>
#include <string>

namespace jamoma::audio {

namespace {

/** The controls, in the order of Impl::parameters. */
enum Control { Mute, Bypass, Mix, Gain, Count };

/** Their names below `audio/`. */
constexpr const char* kNames[Count] = {"mute", "bypass", "mix", "gain"};

/** @param db A level in dB. @return The linear factor. */
double linear(const Value& db)
{
    const Dataspace* gain = Dataspace::find("gain");
    const std::optional<Value> out = gain != nullptr ? gain->convert(db, "dB", "linear") : std::nullopt;
    return out && !out->empty() ? (*out)[0].as_double() : 1.0;
}

} // namespace

/** The state: the parameters that exist. */
struct AudioAmenities::Impl : std::enable_shared_from_this<AudioAmenities::Impl> {
    /** @param n The namespace. @param m The model. @param c The clock. */
    Impl(jamoma::Namespace& n, jamoma::Address m, jamoma::Clock* c) : ns(n), model(std::move(m)), clock(c) {}

    /** One control. */
    struct Parameter {
        std::unique_ptr<Data> data;     /**< The parameter, or null while the model has no use for it. */
        Subscription subscription;      /**< Its registration (released before the data goes). */
    };

    jamoma::Namespace& ns;                      /**< The namespace. */
    const jamoma::Address model;                /**< The model. */
    jamoma::Clock* const clock;                 /**< The ramp clock. */
    std::array<Parameter, Count> parameters;    /**< The controls (changed on the main thread only). */
    std::mutex mutex;                           /**< Guards the data pointers, which apply() reads from the thread of a ramp too. */

    /** @param name `in` or `out`. @return The pattern of the model's ports of that kind. */
    jamoma::Address pattern(const char* name) const { return jamoma::Address::parse(model.str() + "/audio/" + name + ".*"); }

    /** @return True if the model has a port of the type T below `audio/<name>`. @param name `in` or `out`. */
    template <class T>
    bool has(const char* name) const
    {
        for (const Node* node : ns.find(pattern(name))) {
            if (dynamic_cast<T*>(node->object()) != nullptr) {
                return true;
            }
        }
        return false;
    }

    /** Makes the controls the ports call for and removes the others. */
    void update()
    {
        const bool in = has<AudioInput>("in");
        const bool out = has<AudioOutput>("out");
        const bool wanted[Count] = {in || out, in && out, in && out, out};
        for (int c = 0; c < Count; ++c) {
            if (wanted[c] && !parameters[c].data) {
                make(static_cast<Control>(c));
            } else if (!wanted[c] && parameters[c].data) {
                remove(static_cast<Control>(c));
            }
        }
    }

    /** Removes a control. @param c Which. */
    void remove(Control c)
    {
        parameters[c].subscription = Subscription();
        std::unique_ptr<Data> gone; // destroyed after the lock is released
        std::lock_guard<std::mutex> lock(mutex);
        gone = std::move(parameters[c].data);
    }

    /** Creates a control with its default. @param c Which. */
    void make(Control c)
    {
        auto data = std::make_unique<Data>(Service::Parameter);
        const char* description = "";
        Value value{0};
        switch (c) {
        case Mute:
            data->set_type(DataType::Boolean);
            description = "When active, this parameter turns off model's audio processing";
            break;
        case Bypass:
            data->set_type(DataType::Boolean);
            description = "When active, this parameter bypasses the model's audio processing algorithm, letting incoming signal pass through unaffected";
            break;
        case Mix:
            data->set_type(DataType::Decimal);
            data->set_range({0.0, 100.0});
            data->set_clipmode(ClipMode::Both);
            description = "Controls the wet/dry mix in percent";
            value = {100.0};
            break;
        default:
            data->set_type(DataType::Decimal);
            data->set_range({-96.0, 12.0});
            data->set_clipmode(ClipMode::Low);
            data->set_dataspace("gain");
            data->set_unit("dB");
            description = "Set gain of model's outputs in dB.";
            value = {0.0};
            break;
        }
        data->set_default(value);
        data->set_description(description);
        data->set_tags({"generic"});
        if (clock != nullptr) {
            data->set_clock(clock);
        }
        data->set_ramp_drive("max");
        data->set_ramp_function("linear");
        data->command(value); // before the output is set: apply() below hands it on
        std::weak_ptr<Impl> weak = weak_from_this();
        data->set_output([weak, c](const Value&) {
            if (const auto self = weak.lock()) {
                self->apply(c);
            }
        });
        Parameter& p = parameters[c];
        {
            std::lock_guard<std::mutex> lock(mutex);
            p.data = std::move(data);
        }
        p.subscription = ns.subscribe(model.append(jamoma::Address::parse(std::string("audio/") + kNames[c])), *p.data);
    }

    /** Hands the value of a control to every port it concerns. @param c Which. */
    void apply(Control c)
    {
        Value value;
        double ms = kSwitchMs;
        {
            std::lock_guard<std::mutex> lock(mutex); // not held while the ports are told: their observers may do anything
            const Data* data = parameters[c].data.get();
            if (data == nullptr) {
                return;
            }
            value = data->value();
            ms = data->ramp_running() ? jamoma::Ramp::kTickMs : kSwitchMs;
        }
        if (value.empty()) {
            return;
        }
        if (c == Mute || c == Bypass) {
            for (const Node* node : ns.find(pattern("in"))) {
                if (auto* in = dynamic_cast<AudioInput*>(node->object())) {
                    const bool on = value[0].as_double() != 0.0;
                    c == Mute ? in->set_mute(on) : in->set_bypass(on);
                }
            }
        }
        if (c != Bypass) {
            for (const Node* node : ns.find(pattern("out"))) {
                if (auto* out = dynamic_cast<AudioOutput*>(node->object())) {
                    if (c == Mute) {
                        out->set_mute(value[0].as_double() != 0.0);
                    } else if (c == Mix) {
                        out->set_mix(value[0].as_double(), ms);
                    } else {
                        out->set_gain(linear(value), ms);
                    }
                }
            }
        }
    }

    std::shared_ptr<void> inputs;    /**< Observes the inputs (reset before the parameters go). */
    std::shared_ptr<void> outputs;   /**< Observes the outputs. */
};

AudioAmenities::AudioAmenities(jamoma::Namespace& ns, const jamoma::Address& model, jamoma::Clock* clock)
    : impl_(std::make_shared<Impl>(ns, model, clock))
{
    std::weak_ptr<Impl> weak = impl_;
    const auto changed = [weak](const jamoma::Address&, jamoma::Object*, bool created) {
        if (const auto self = weak.lock()) {
            self->update();
            if (created) { // a port that came takes the current values
                for (int c = 0; c < Count; ++c) {
                    self->apply(static_cast<Control>(c));
                }
            }
        }
    };
    impl_->inputs = ns.observe(impl_->pattern("in"), changed);
    impl_->outputs = ns.observe(impl_->pattern("out"), changed);
    impl_->update();
    for (int c = 0; c < Count; ++c) {
        impl_->apply(static_cast<Control>(c));
    }
}

AudioAmenities::~AudioAmenities()
{
    impl_->inputs.reset();
    impl_->outputs.reset();
    for (int c = 0; c < Count; ++c) {
        impl_->remove(static_cast<Control>(c));
    }
}

} // namespace jamoma::audio
