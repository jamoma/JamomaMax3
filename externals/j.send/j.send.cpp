// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.send.cpp
 * @brief j.send: forwards what it receives to the node (or nodes) at an address.
 *
 * The one outlet is the dump outlet: after binding it reports `address <absolute address>`. The address is written relative to the model of
 * the patcher or absolute, and is resolved once the patcher has loaded. Without an address every message whose selector is an absolute address
 * is sent, without it, to that address, as the old object did; the object stays without an address. The work is done by jamoma::Sender (core/include/jamoma/sender.hpp).
 */

#include <memory>
#include <string>

#include "c74_min.h"

#include "jamoma/registry.hpp"
#include "jamoma/sender.hpp"
#include "max_address.hpp"
#include "max_queries.hpp"

using namespace c74::min;

/** The j.send external. */
class j_send : public c74::min::object<j_send> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::unique_ptr<jamoma::Sender> sender_; /**< The sender. */
    std::string text_;                       /**< The address as written. */
    bool ready_ = false;                     /**< True once the patcher has loaded and the address may be resolved. */
    jamoma_max::Alive alive_;                /**< Lets deferred calls see that the object is gone. */
    jamoma_max::ContextWatch watch_;         /**< Binds again when the model of the patcher appears, is replaced or goes. */
    jamoma_max::Settle settle_;              /**< Lets a burst of such changes be dealt with once, when it is over. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: an optional address, then attributes. */
    explicit j_send(const atoms& args = {})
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
        sender_ = std::make_unique<jamoma::Sender>(jamoma::Registry::instance().names());
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] {
            ready_ = true;
            rebind();
            watch_.start([this] { settle_.request(maxobj(), alive_.weak(), [this] { follow(); }); });
        });
    }

    /** Nothing to release before the members go. */
    ~j_send() override
    {
        watch_.stop();
        sender_.reset();
    }

    inlet<> input{this, "(anything) value or message to forward"};                  /**< The inlet. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump and the target address"}; /**< Outlet 0: the dump outlet. */

    /** The address to send to, relative to the model of the patcher or absolute. */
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

    /** After construction: registers the outlet as the dumpout. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        return {};
    }};

    /** A bang is forwarded. */
    message<threadsafe::yes> bang{this, "bang", MIN_FUNCTION {
        forward_later(jamoma::Value{});
        return {};
    }};

    /** An integer is forwarded. */
    message<threadsafe::yes> m_int{this, "int", MIN_FUNCTION {
        forward_later(jamoma_max::to_value(args));
        return {};
    }};

    /** A float is forwarded. */
    message<threadsafe::yes> m_float{this, "float", MIN_FUNCTION {
        forward_later(jamoma_max::to_value(args));
        return {};
    }};

    /** A list is forwarded. */
    message<threadsafe::yes> m_list{this, "list", MIN_FUNCTION {
        forward_later(jamoma_max::to_value(args));
        return {};
    }};

    /** Answers the address on the dump outlet. */
    message<threadsafe::yes> dump{this, "dump", MIN_FUNCTION {
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this] {
            c74::max::t_atom a;
            c74::max::atom_setsym(&a, c74::max::gensym(text_.c_str()));
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("address"), 1, &a);
        });
        return {};
    }};

    /**
     * Any other message: `address <symbol>` sets the target; a symbol (`symbol <name>`) is forwarded as a symbol; with no address
     * of its own, a message whose selector is an absolute address is sent, without it, to that address; any other message is forwarded whole.
     */
    message<threadsafe::yes> m_anything{this, "anything", MIN_FUNCTION {
        const atoms copy = args;
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, copy] { handle_message(copy); });
        return {};
    }};

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_send>(args[0], {"address"});
        jamoma_max::answer_get_messages(args[0], {"address"});
        return {};
    }};

private:
    /** Handles a message other than bang, int, float and list (on the main thread). @param args The message with its selector first. */
    void handle_message(const atoms& args)
    {
        atoms message = args;
        bool is_symbol = false;
        if (message.size() >= 2 && static_cast<symbol>(message[0]) == symbol("symbol")) {
            message.erase(message.begin());
            is_symbol = true;
        }
        const std::string selector = static_cast<symbol>(message[0]).c_str();
        if (!is_symbol && selector == "address" && message.size() >= 2) {
            text_ = std::string(static_cast<symbol>(message[1]).c_str());
            rebind();
        } else if (text_.empty() && !is_symbol && !selector.empty() && selector[0] == '/') {
            if (ready_ && sender_) { // without an address of its own: this message names its target, the next one its own
                sender_->set_address(jamoma_max::resolve_in_patcher(maxobj(), selector));
                const std::weak_ptr<int> alive = alive_.weak(); // what the value sets off may delete this object
                forward(jamoma_max::to_value(atoms(message.begin() + 1, message.end())));
                if (!alive.expired()) {
                    sender_->set_address({}); // a number or a list that follows has no target
                }
            }
        } else if (!text_.empty() || is_symbol) {
            forward(jamoma_max::to_value(message));
        }
    }

    /** Forwards a value on the main thread (the Sender and the namespace nodes belong to it). @param v The value. */
    void forward_later(const jamoma::Value& v)
    {
        jamoma_max::run_on_main(maxobj(), alive_.weak(), [this, v] { forward(v); });
    }

    /** Follows the model of the patcher coming, going or being replaced: binds again only if the address that the written one resolves to has changed. */
    void follow()
    {
        if (!ready_ || !sender_ || text_.empty()) {
            return;
        }
        if (jamoma_max::resolve_in_patcher(maxobj(), text_) != sender_->address()) {
            rebind();
        }
    }

    /** Binds (again) to the address as written, resolved against the model of the patcher, and reports it. */
    void rebind()
    {
        if (!ready_ || !sender_ || text_.empty()) {
            return;
        }
        const jamoma::Address absolute = jamoma_max::resolve_in_patcher(maxobj(), text_);
        sender_->set_address(absolute);
        c74::max::t_atom a;
        c74::max::atom_setsym(&a, c74::max::gensym(absolute.str().c_str()));
        c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("address"), 1, &a);
    }

    /** Sends a value to the target; an error goes to the dump outlet if nothing was reached. @param v The value. */
    void forward(const jamoma::Value& v)
    {
        if (sender_ && !sender_->send(v)) {
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("error"), 0, nullptr);
        }
    }
};

MIN_EXTERNAL(j_send);
