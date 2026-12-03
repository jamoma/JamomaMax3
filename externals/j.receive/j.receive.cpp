// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.receive.cpp
 * @brief j.receive: outputs the value of the node (or nodes) at an address, and the address they came from.
 *
 * Outlets from the left: the value, the address of the node, the dump outlet. The address is written relative to the model of the patcher
 * or absolute; it is bound once the patcher has loaded. The work is done by jamoma::Receiver (core/include/jamoma/receiver.hpp).
 *
 * The address `model:address` is no node: it gives the address of the model the patcher belongs to (in a view: the model the view is bound to), out
 * of the left outlet, once there is one and again whenever it becomes another; a bang repeats it. Views use it to tell a view inside them.
 */

#include <memory>
#include <string>

#include "c74_min.h"

#include "jamoma/receiver.hpp"
#include "jamoma/registry.hpp"
#include "max_address.hpp"
#include "max_queries.hpp"

using namespace c74::min;

/** The j.receive external. */
class j_receive : public c74::min::object<j_receive> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::unique_ptr<jamoma::Receiver> receiver_; /**< The receiver (reset first in the destructor, before the outlets go). */
    std::string text_;                           /**< The address as written. */
    std::string model_;                          /**< For the address `model:address`: the model address last output (empty: none). */
    bool ready_ = false;                         /**< True once the patcher has loaded and the address may be resolved. */
    jamoma_max::Alive alive_;                    /**< Lets deferred calls see that the object is gone. */
    jamoma_max::ContextWatch watch_;             /**< Binds again when the model of the patcher appears, is replaced or goes. */
    jamoma_max::Settle settle_;                  /**< Lets a burst of such changes (a model removed and made again) be dealt with once, when it is over. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: an optional address, then attributes. */
    explicit j_receive(const atoms& args = {})
    {
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        if (!args.empty() && args[0].type() == message_type::symbol_argument) {
            const std::string first = static_cast<symbol>(args[0]).c_str();
            if (!first.empty() && first[0] != '@') {
                text_ = first;
            }
        }
        receiver_ = std::make_unique<jamoma::Receiver>(
            jamoma::Registry::instance().names(), [this](const jamoma::Address& a) { report_address(a); },
            [this](const jamoma::Value& v) { report_value(v); });
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] {
            ready_ = true;
            rebind();
            watch_.start([this] { settle_.request(maxobj(), alive_.weak(), [this] { follow(); }); });
        });
    }

    /** Unbinds before the outlets are destroyed. */
    ~j_receive() override
    {
        watch_.stop();
        receiver_.reset();
    }

    inlet<> input{this, "(anything) set the address"};                              /**< The inlet. */
    jamoma_max::dump_outlet value_out{this, "(anything) the value"};                /**< Outlet 0. */
    jamoma_max::dump_outlet address_out{this, "(symbol) the address of the node"};  /**< Outlet 1. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump"};                      /**< Outlet 2: the dump outlet. */

    /** The address to listen to, relative to the model of the patcher or absolute. */
    attribute<symbol, threadsafe::yes> address{this, "address", "", setter{MIN_FUNCTION {
        const std::string written = static_cast<symbol>(args[0]).c_str();
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, written] { // in turn with the values (see run_on_main)
            text_ = written;
            rebind();
        });
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{symbol(text_)}; // also when it came as the argument
    }}};

    /** Whether new values are output (when off, only a bang outputs). */
    attribute<int, threadsafe::yes> active{this, "active", 1, style::onoff, setter{MIN_FUNCTION {
        const bool on = static_cast<int>(args[0]) != 0;
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, on] {
            if (receiver_) {
                receiver_->set_active(on);
            }
        });
        return args;
    }}};

    /** After construction: registers the last outlet as the dumpout. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        return {};
    }};

    /** Outputs the current value; an error goes to the dump outlet if there is none. */
    message<threadsafe::yes> bang{this, "bang", MIN_FUNCTION {
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this] { handle_bang(); });
        return {};
    }};

    /** Answers the attributes on the dump outlet. */
    message<threadsafe::yes> dump{this, "dump", MIN_FUNCTION {
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this] {
            c74::max::t_atom a;
            c74::max::atom_setsym(&a, c74::max::gensym(text_.c_str()));
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("address"), 1, &a);
            c74::max::atom_setlong(&a, receiver_ && receiver_->active() ? 1 : 0);
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("active"), 1, &a);
        });
        return {};
    }};

    /** Messages to set the address (`address <symbol>`, or just a symbol) and the attributes by name. */
    message<threadsafe::yes> m_anything{this, "anything", MIN_FUNCTION {
        const atoms copy = args;
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, copy] { handle_message(copy); });
        return {};
    }};

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_receive>(args[0], {"address", "active"});
        jamoma_max::answer_get_messages(args[0], {"address", "active"});
        return {};
    }};

private:
    /** Answers a bang (on the main thread): the value of the node, or the address of the model. */
    void handle_bang()
    {
        if (wants_model()) {
            report_model(true);
        } else if (!receiver_ || !receiver_->bang()) {
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("error"), 0, nullptr);
        }
    }

    /** Handles a message other than bang (on the main thread). @param args The message with its selector first. */
    void handle_message(const atoms& args)
    {
        atoms message = args;
        if (message.size() >= 2 && static_cast<symbol>(message[0]) == symbol("symbol")) {
            message.erase(message.begin());
        }
        const std::string selector = static_cast<symbol>(message[0]).c_str();
        if (selector == "address" && message.size() >= 2) {
            text_ = std::string(static_cast<symbol>(message[1]).c_str());
            rebind();
        } else if (message.size() == 1 && selector == "active") {
            c74::max::t_atom a;
            c74::max::atom_setlong(&a, receiver_ && receiver_->active() ? 1 : 0);
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("active"), 1, &a);
        } else if (selector == "active" && message.size() >= 2 && receiver_) {
            receiver_->set_active(static_cast<int>(message[1]) != 0);
        } else if (message.size() == 1 && selector != "address") {
            text_ = selector; // a bare symbol sets the address
            rebind();
        }
    }

    /** Binds (again) to the address as written, resolved against the model of the patcher. */
    void rebind()
    {
        if (!ready_ || !receiver_) {
            return;
        }
        if (wants_model()) {
            receiver_->set_address(jamoma::Address()); // listens to no node
            report_model(true);
            return;
        }
        receiver_->set_address(jamoma_max::resolve_in_patcher(maxobj(), text_));
    }

    /** @return Whether the address asked for is the one of the model itself (`model:address`). */
    bool wants_model() const { return text_ == "model:address"; }

    /**
     * Outputs the address of the model the object belongs to, if there is one. @param always Also if it is the one last output (a bang, or the
     * address was just set); otherwise only when it is another.
     */
    void report_model(bool always)
    {
        const std::string now = jamoma_max::bound_model_address(maxobj()).value_or(std::string());
        const bool changed = now != model_;
        model_ = now;
        if (!now.empty() && (always || (changed && receiver_->active()))) {
            c74::max::outlet_anything(value_out.max_outlet(), c74::max::gensym(now.c_str()), 0, nullptr);
        }
    }

    /**
     * Follows the model of the patcher coming, going or being replaced: binds again only if the address that the written one resolves to is another
     * than the one bound (a model of another patcher that comes or goes changes nothing, so nothing is reported again).
     */
    void follow()
    {
        if (!ready_ || !receiver_) {
            return;
        }
        if (wants_model()) {
            report_model(false);
            return;
        }
        const jamoma::Address now = jamoma_max::resolve_in_patcher(maxobj(), text_);
        if (now != receiver_->address()) {
            receiver_->set_address(now);
        }
    }

    /** Outputs the address of the node a value belongs to. @param a The address. */
    void report_address(const jamoma::Address& a)
    {
        const std::string text = a.str();
        if (c74::max::systhread_ismainthread()) {
            c74::max::outlet_anything(address_out.max_outlet(), c74::max::gensym(text.c_str()), 0, nullptr);
        } else {
            jamoma_max::defer_call(maxobj(), alive_.weak(), [this, text] {
                c74::max::outlet_anything(address_out.max_outlet(), c74::max::gensym(text.c_str()), 0, nullptr);
            });
        }
    }

    /** Outputs a value. @param v The value. */
    void report_value(const jamoma::Value& v)
    {
        if (c74::max::systhread_ismainthread()) {
            jamoma_max::output_value(value_out.max_outlet(), v);
        } else {
            jamoma_max::defer_call(maxobj(), alive_.weak(), [this, v] { jamoma_max::output_value(value_out.max_outlet(), v); });
        }
    }
};

MIN_EXTERNAL(j_receive);
