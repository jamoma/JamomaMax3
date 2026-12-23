// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.in.cpp
 * @brief j.in (data): the way a model receives data from outside. Values pass through, and the last one is visible in the namespace.
 *
 * A message that names a parameter or message of the model, or is one of j.model itself (`preset:new` and the like), goes there instead of
 * out of the outlet, as in the old Jamoma; so a model takes such messages in its inlet.
 *
 * The object registers a node `data/in.<instance>` in its model (`video/in.<instance>` with `@tags video`) (a `Data` of type generic that holds the last value). Attributes `mute`
 * (nothing passes) and `bypass` (stored only: the link to the `j.out` of the same instance is not built yet). See
 * docs/inventory/j.in-j.out.md.
 */

#include <atomic>
#include <memory>
#include <string>

#include "c74_min.h"

#include "jamoma/data.hpp"
#include "jamoma/registry.hpp"
#include "max_address.hpp"
#include "max_context.hpp"
#include "max_model_forward.hpp"
#include "max_queries.hpp"

using namespace c74::min;

/** The j.in external. */
class j_in : public c74::min::object<j_in> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    jamoma::Data node_{jamoma::Service::Return};   /**< The node in the namespace: holds the last value. */
    jamoma::Subscription subscription_;            /**< Its registration. */
    std::string instance_ = "1";                   /**< The instance (the creation argument). */
    jamoma_max::ContextWatch watch_;               /**< Finds the model again when it takes its name, is replaced or goes. */
    bool joined_ = false;                          /**< True once the model has been looked for. */
    std::string prefix_;                           /**< The address of the model the node is registered below. */
    jamoma_max::Alive alive_;                      /**< Lets deferred calls see that the object is gone. */
    std::atomic<int> mute_{0};                     /**< Copy of the mute attribute that pass() reads (values arrive on any thread). */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: an optional instance number, then attributes. */
    explicit j_in(const atoms& args = {})
    {
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        if (!args.empty() && args[0].type() != message_type::symbol_argument) {
            instance_ = std::to_string(static_cast<int>(args[0]));
        }
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] { join_model(); });
    }

    /** Unsubscribes before the members go. */
    ~j_in() override
    {
        watch_.stop();
        subscription_ = jamoma::Subscription();
    }

    inlet<> input{this, "(anything) data coming into the model"};      /**< The inlet. */
    jamoma_max::dump_outlet data_out{this, "(anything) the data"};     /**< Outlet 0. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump"};         /**< Outlet 1: the dump outlet. */

    attribute<symbol> tags{this, "tags", ""};        /**< Read when the object joins its model: `video` marks a video port, which gives the model video/mute, freeze and bypass. */
    /** When on, nothing passes. */
    attribute<int> mute{this, "mute", 0, style::onoff, setter{MIN_FUNCTION {
        mute_.store(static_cast<int>(args[0]));
        return args;
    }}};
    attribute<int> bypass{this, "bypass", 0, style::onoff};   /**< Stored only: the link to the j.out of the same instance is not built yet. */

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        return {};
    }};

    /** A bang passes. */
    message<threadsafe::yes> bang{this, "bang", MIN_FUNCTION {
        pass(jamoma::Value{});
        return {};
    }};
    /** An integer passes. */
    message<threadsafe::yes> m_int{this, "int", MIN_FUNCTION {
        pass(jamoma_max::to_value(args));
        return {};
    }};
    /** A float passes. */
    message<threadsafe::yes> m_float{this, "float", MIN_FUNCTION {
        pass(jamoma_max::to_value(args));
        return {};
    }};
    /** A list passes. */
    message<threadsafe::yes> m_list{this, "list", MIN_FUNCTION {
        pass(jamoma_max::to_value(args));
        return {};
    }};
    /** Any other message sets an attribute by name (`mute 1`), goes to the model if it is meant for it (see send_to_model()), or passes. */
    message<threadsafe::yes> m_anything{this, "anything", MIN_FUNCTION {
        atoms message = args;
        if (message.size() >= 2 && static_cast<symbol>(message[0]) == symbol("symbol")) {
            message.erase(message.begin());
        }
        const std::string selector = static_cast<symbol>(message[0]).c_str();
        if (message.size() >= 2 && (selector == "mute" || selector == "bypass")) {
            // Setting a Min attribute is for the main thread (its setter and Max's notifications run there).
            const int number = static_cast<int>(message[1]);
            jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, selector, number] {
                if (selector == "mute") {
                    mute = number;
                } else {
                    bypass = number;
                }
            });
        } else if (!send_to_model(message)) {
            pass(jamoma_max::to_value(message));
        }
        return {};
    }};

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_in>(args[0], {"tags", "mute", "bypass"});
        jamoma_max::answer_get_messages(args[0], {"tags", "mute", "bypass"});
        return {};
    }};

private:
    /** Registers the node below the model of the patcher (or at the root without one). */
    void join_model()
    {
        const jamoma::Model* model = jamoma_max::find_model(maxobj());
        const std::string prefix = model != nullptr ? model->address().str() : std::string();
        if (!joined_) {
            joined_ = true;
            watch_.start([this] { join_model(); }); // a model takes its own name after the objects in it exist
        } else if (prefix == prefix_) {
            return;
        }
        prefix_ = prefix;
        subscription_ = jamoma::Subscription();
        const std::string tag = static_cast<symbol>(tags.get()).c_str();
        node_.set_tags(tag.empty() ? std::vector<std::string>{} : std::vector<std::string>{tag}); // `video` gives the model its video/* controls
        const std::string folder = tag == "video" ? "video" : "data"; // a video port is `video/in.N`, as an audio port is `audio/in`
        subscription_ = jamoma::Registry::instance().names().subscribe(jamoma::Address::parse(prefix + "/" + folder + "/in." + instance_), node_);
    }

    /**
     * Hands a message to the model if it names a parameter or message of it, or is one of j.model itself. Muting does not stop these.
     * @param message The message, its selector first. @return True if it was meant for the model: it does not pass then.
     */
    bool send_to_model(const atoms& message)
    {
        const jamoma::Model* model = jamoma_max::find_model(maxobj());
        if (model == nullptr) {
            return false;
        }
        const std::string selector = static_cast<symbol>(message[0]).c_str();
        if (jamoma_max::is_model_object_message(selector)) {
            jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, message] { jamoma_max::send_to_model_object(maxobj(), message); });
            return true;
        }
        if (jamoma_max::find_in_model(*model, selector) == nullptr) {
            return false;
        }
        if (selector.find(':') == std::string::npos) {
            jamoma_max::forward_to_model(*model, message); // a value: on the thread that sends it, as the others
        } else {
            // Setting an attribute of a parameter goes through the core's Sender, which is for the main thread.
            jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, message] {
                if (const jamoma::Model* now = jamoma_max::find_model(maxobj())) {
                    jamoma_max::forward_to_model(*now, message);
                }
            });
        }
        return true;
    }

    /** Sends a value into the model unless muted. @param in The incoming value. */
    void pass(const jamoma::Value& in)
    {
        if (mute_.load() != 0) {
            return;
        }
        jamoma_max::output_value(data_out.max_outlet(), in);
        if (!in.empty()) {
            node_.command(in);
        }
    }
};

MIN_EXTERNAL(j_in);
