// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file
 * @brief j.in~: the way audio enters a model.
 *
 * `j.in~ [instance]`: one signal inlet and one outlet that goes to the algorithm. The object is the node `audio/in[.instance]` of its model (a
 * jamoma::audio::AudioInput) with the attributes `mute` and `bypass`, which are reached by address too (`j.send`, the model's `audio/mute` and
 * `audio/bypass`). A message in the inlet goes to the parameter or message of the model it names, or, if it is one of j.model's own (`preset:new` and the like), to j.model (`anything`). While either is on, silence goes to the algorithm; while bypassed, the j.out~ of the same instance passes on what entered here.
 */

#include "c74_min.h"

#include <memory>
#include <string>

#include "jamoma/audio/ports.hpp"
#include "jamoma/registry.hpp"
#include "max_audio_port.hpp"
#include "max_context.hpp"
#include "max_model_forward.hpp"

using namespace c74::min;

/** The j.in~ external. */
class j_in_tilde : public c74::min::object<j_in_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma::audio::AudioInput port_;        /**< The node: what processes the sound. */
    jamoma::Subscription subscription_;     /**< Its registration. */
    std::string instance_;                  /**< The instance (the argument), as the namespace gave it. */
    std::string prefix_;                    /**< The model address the node is below. */
    jamoma_max::Alive alive_;               /**< Lets deferred calls see that the object is gone. */
    jamoma_max::ContextWatch watch_;        /**< Follows the model coming and going. */
    c74::max::t_qelem* warning_ = nullptr;  /**< Tells the user, from the main thread, of a sender that cannot be added. */

    /** Posts the warning. @param self The object. */
    static void warn(j_in_tilde* self)
    {
        c74::max::object_warn(self->maxobj(), "a j.send~ has another vector size or sample rate (poly~ or pfft~?): it is silent here");
    }

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: an optional instance, then attributes. */
    explicit j_in_tilde(const atoms& args = {})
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
    ~j_in_tilde() override
    {
        watch_.stop();
        subscription_ = jamoma::Subscription();
        if (warning_ != nullptr) {
            c74::max::qelem_free(warning_);
        }
    }

    inlet<> input{this, "(signal) input of the model"};                      /**< The inlet. */
    outlet<> output{this, "(signal) connect to the algorithm", "signal"};    /**< The outlet. */

    /** When on, silence goes to the algorithm. */
    attribute<int, threadsafe::yes> mute{this, "mute", 0, style::onoff, setter{MIN_FUNCTION {
        port_.set_mute(static_cast<int>(args[0]) != 0);
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{static_cast<int>(port_.get_attribute("mute")->at(0).as_int())};
    }}};
    /** When on, silence goes to the algorithm and the output of the model passes on what entered here. */
    attribute<int, threadsafe::yes> bypass{this, "bypass", 0, style::onoff, setter{MIN_FUNCTION {
        port_.set_bypass(static_cast<int>(args[0]) != 0);
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{static_cast<int>(port_.get_attribute("bypass")->at(0).as_int())};
    }}};

    /**
     * `<name> <value...>`: as in the old Jamoma, a message in the inlet that is the name of a parameter or message of the model (relative to the
     * model, `<name>:<attribute>` for an attribute) goes to it, so an audio model takes messages in its leftmost inlet next to the signal. The messages
     * of j.model itself (presets, state and so on) go to the j.model object, also as in the old Jamoma. Other messages are ignored.
     */
    message<> anything{this, "anything", MIN_FUNCTION {
        if (const jamoma::Model* model = jamoma_max::find_model(maxobj())) {
            if (!jamoma_max::forward_to_model(*model, args)) {
                jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, message = args] { jamoma_max::send_to_model_object(maxobj(), message); });
            }
        }
        return {};
    }};

    /** After construction: the object goes early into the signal chain. */
    message<> setup{this, "setup", MIN_FUNCTION {
        jamoma_max::put_first(maxobj());
        warning_ = static_cast<c74::max::t_qelem*>(c74::max::qelem_new(this, reinterpret_cast<c74::max::method>(&j_in_tilde::warn)));
        return {};
    }};

    /** The signal chain is made: the rate and the block size are the first two arguments. */
    message<> dspsetup{this, "dspsetup", MIN_FUNCTION {
        port_.prepare(static_cast<std::size_t>(static_cast<int>(args[1])), static_cast<double>(args[0]));
        return {};
    }};

    /** Processes a block. @param in The signal that enters. @param out What goes to the algorithm. */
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

    /** Registers the node below the model of the patcher. */
    void join_model()
    {
        prefix_ = model_prefix();
        subscription_ = jamoma::Subscription();
        subscription_ = jamoma::Registry::instance().names().subscribe(
            jamoma::Address::parse(jamoma_max::port_address(prefix_, "in", instance_)), port_);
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

MIN_EXTERNAL(j_in_tilde);
