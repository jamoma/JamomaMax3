// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file
 * @brief j.out~: the way audio leaves a model.
 *
 * `j.out~ [instance]`: one signal inlet from the algorithm and one outlet. The object is the node `audio/out[.instance]` of its model (a
 * jamoma::audio::AudioOutput) with the attributes `mute`, `mix` (0 the input, 100 the processed signal) and `gain` (a linear factor), reached by
 * address too (`j.send`, the model's audio parameters). It belongs to the j.in~ of the same instance in the same model, whose signal it mixes
 * in, or passes on while that input is bypassed. `tags` and `freeze` are accepted, as old patchers set them, and do nothing to audio.
 */

#include "c74_min.h"

#include <memory>
#include <string>

#include "jamoma/audio/ports.hpp"
#include "jamoma/registry.hpp"
#include "max_audio_port.hpp"
#include "max_context.hpp"

using namespace c74::min;

/** The j.out~ external. */
class j_out_tilde : public c74::min::object<j_out_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma::audio::AudioOutput port_;                   /**< The node: what processes the sound. */
    std::unique_ptr<jamoma::audio::OutputLink> link_;   /**< Follows the input of the same instance. */
    jamoma::Subscription subscription_;                 /**< The registration. */
    std::string instance_;                              /**< The instance (the argument). */
    std::string prefix_;                                /**< The model address the node is below. */
    c74::max::t_qelem* warning_ = nullptr;              /**< Tells the user, from the main thread, of a signal that cannot be mixed. */
    jamoma_max::Alive alive_;                           /**< Lets deferred calls see that the object is gone. */
    jamoma_max::ContextWatch watch_;        /**< Follows the model coming and going. */

    /** Posts the warning. @param self The object. */
    static void warn(j_out_tilde* self)
    {
        c74::max::object_warn(self->maxobj(), "the j.in~ of this output has another vector size or sample rate (poly~ or pfft~?): its signal is not mixed in");
    }

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: an optional instance, then attributes. */
    explicit j_out_tilde(const atoms& args = {})
    {
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        instance_ = jamoma_max::instance_argument(args);
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] {
            join_model();
            // At once, not later: a model must find its ports below it before it recalls its default preset, which sets their controls.
            watch_.start([this] { follow(); });
        });
    }

    /** Leaves the namespace before the members go. */
    ~j_out_tilde() override
    {
        watch_.stop();
        link_.reset();
        subscription_ = jamoma::Subscription();
        if (warning_ != nullptr) {
            c74::max::qelem_free(warning_);
        }
    }

    inlet<> input{this, "(signal) connect to the algorithm"};                /**< The inlet. */
    outlet<> output{this, "(signal) output of the model", "signal"};         /**< The outlet. */

    attribute<symbol> tags{this, "tags", ""};          /**< Accepted so that old patchers load (it marked a Jitter port); no effect. */
    attribute<int> freeze{this, "freeze", 0, style::onoff};   /**< Accepted as by the data outputs; no effect on audio. */
    /** When on, silence. */
    attribute<int, threadsafe::yes> mute{this, "mute", 0, style::onoff, setter{MIN_FUNCTION {
        port_.set_mute(static_cast<int>(args[0]) != 0);
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{static_cast<int>(port_.get_attribute("mute")->at(0).as_int())};
    }}};
    /** 0: the signal of the input; 100: the processed signal. */
    attribute<number, threadsafe::yes> mix{this, "mix", 100.0, setter{MIN_FUNCTION {
        port_.set_mix(static_cast<double>(args[0]));
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{port_.get_attribute("mix")->at(0).as_double()};
    }}};
    /** The level, a linear factor (1 is 0 dB). */
    attribute<number, threadsafe::yes> gain{this, "gain", 1.0, setter{MIN_FUNCTION {
        port_.set_gain(static_cast<double>(args[0]));
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{port_.get_attribute("gain")->at(0).as_double()};
    }}};

    /** After construction: the object goes early into the signal chain. */
    message<> setup{this, "setup", MIN_FUNCTION {
        jamoma_max::put_first(maxobj());
        warning_ = static_cast<c74::max::t_qelem*>(c74::max::qelem_new(this, reinterpret_cast<c74::max::method>(&j_out_tilde::warn)));
        return {};
    }};

    /** The signal chain is made: the rate and the block size are the first two arguments. */
    message<> dspsetup{this, "dspsetup", MIN_FUNCTION {
        port_.prepare(static_cast<std::size_t>(static_cast<int>(args[1])), static_cast<double>(args[0]));
        return {};
    }};

    /** Processes a block. @param in What the algorithm made. @param out What leaves the model. */
    void operator()(audio_bundle in, audio_bundle out) override
    {
        const double* from = in.samples(0);
        double* to = out.samples(0);
        port_.process(&from, &to, static_cast<std::size_t>(in.frame_count()));
        if (port_.take_mismatch() && warning_ != nullptr) {
            c74::max::qelem_set(warning_);
        }
    }

private:
    /** @return The address of the model of the patcher, empty without one. */
    std::string model_prefix()
    {
        const jamoma::Model* model = jamoma_max::find_model(maxobj());
        return model != nullptr ? model->address().str() : std::string();
    }

    /** Registers the node below the model of the patcher and links it to the input of the same instance. */
    void join_model()
    {
        auto& names = jamoma::Registry::instance().names();
        prefix_ = model_prefix();
        link_.reset();
        subscription_ = jamoma::Subscription();
        subscription_ = names.subscribe(jamoma::Address::parse(jamoma_max::port_address(prefix_, "out", instance_)), port_);
        if (subscription_.node() == nullptr) {
            return;
        }
        const std::string given = subscription_.address().path().back().instance; // another one if the name was taken
        link_ = std::make_unique<jamoma::audio::OutputLink>(names, port_, jamoma::Address::parse(jamoma_max::port_address(prefix_, "in", given)));
    }

    /**
     * Joins again if the model of the patcher is another one now, or if the node got an instance number because the name was taken, which the
     * ports of a sub-model do for a while when they land at this level before their own model exists: the name may be free now.
     */
    void follow()
    {
        if (model_prefix() != prefix_ || subscription_.created_instance()) {
            join_model();
        }
    }
};

MIN_EXTERNAL(j_out_tilde);
