// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file
 * @brief j.send~: sends audio to an address, without a patch cord.
 *
 * `j.send~ <address>`: one signal inlet, no signal outlet, and the dump outlet, which says which address is sent to (`address <address>`). The address
 * is relative to the model of the patcher (in a view: the model it shows) or absolute, may use wildcards, and may name a `j.in~` (its sound is added to
 * what the input receives, **one block late** whatever the order the objects run in) or a parameter or other value (it gets the mean of each block as a
 * value). Message `address <symbol>` (or a bare symbol); attribute `address`.
 */

#include "c74_min.h"

#include <memory>
#include <string>

#include "jamoma/audio/ports.hpp"
#include "jamoma/audio/send.hpp"
#include "jamoma/registry.hpp"
#include "max_address.hpp"
#include "max_context.hpp"
#include "max_queries.hpp"

using namespace c74::min;

/** The j.send~ external. */
class j_send_tilde : public c74::min::object<j_send_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::unique_ptr<jamoma::audio::AudioSend> send_;  /**< What sends. */
    std::string text_;                                /**< The address as written. */
    bool ready_ = false;                              /**< True once the object may bind. */
    c74::max::t_qelem* warning_ = nullptr;            /**< Tells the user, from the main thread, of a block that cannot be sent. */
    jamoma_max::Alive alive_;                         /**< Lets deferred calls see that the object is gone. */
    jamoma_max::ContextWatch watch_;                  /**< Follows the model coming and going. */

    /** Posts the warning. @param self The object. */
    static void warn(j_send_tilde* self)
    {
        c74::max::object_warn(self->maxobj(), "a signal vector is longer than the one the signal chain was made for: it is not sent");
    }

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the address, then attributes. */
    explicit j_send_tilde(const atoms& args = {})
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
        send_ = std::make_unique<jamoma::audio::AudioSend>(jamoma::Registry::instance().names());
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] {
            ready_ = true;
            bind(true);
            watch_.start([this] { bind(false); });
        });
    }

    /** Unbinds before the members go. */
    ~j_send_tilde() override
    {
        deliver_.stop();
        watch_.stop();
        send_.reset();
        if (warning_ != nullptr) {
            c74::max::qelem_free(warning_);
        }
    }

    inlet<> input{this, "(signal) sent to the address; also takes messages"};         /**< The inlet. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump: the address sent to"};  /**< Outlet 0: the dump outlet. */

    /** The address to send to. */
    attribute<symbol> address{this, "address", "", setter{MIN_FUNCTION {
        text_ = std::string(static_cast<symbol>(args[0]).c_str());
        bind(true);
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{symbol(text_)}; // also when it came as the argument
    }}};

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        warning_ = static_cast<c74::max::t_qelem*>(c74::max::qelem_new(this, reinterpret_cast<c74::max::method>(&j_send_tilde::warn)));
        return {};
    }};

    /** A bare symbol is an address. */
    message<> m_anything{this, "anything", MIN_FUNCTION {
        atoms message = args;
        if (message.size() >= 2 && static_cast<symbol>(message[0]) == symbol("symbol")) {
            message.erase(message.begin());
        }
        if (message.size() == 1) {
            text_ = std::string(static_cast<symbol>(message[0]).c_str());
            bind(true);
        }
        return {};
    }};

    /** Answers the address on the dump outlet. */
    message<> dump{this, "dump", MIN_FUNCTION {
        report(text_.empty() ? jamoma::Address() : jamoma_max::resolve_in_patcher(maxobj(), text_));
        return {};
    }};

    /** The signal chain is made: the rate and the block size are the first two arguments. */
    message<> dspsetup{this, "dspsetup", MIN_FUNCTION {
        if (send_) {
            send_->prepare(static_cast<std::size_t>(static_cast<int>(args[1])), static_cast<double>(args[0]));
        }
        return {};
    }};

    /** Processes a block. @param in The signal that is sent. */
    void operator()(audio_bundle in, audio_bundle /*out*/) override
    {
        const double* from = in.samples(0);
        send_->process(&from, static_cast<std::size_t>(in.frame_count()));
        if (send_->take_mismatch() && warning_ != nullptr) {
            c74::max::qelem_set(warning_);
        }
    }

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_send_tilde>(args[0], {"address"});
        jamoma_max::answer_get_messages(args[0], {"address"});
        return {};
    }};

private:
    /** Gives a value target the mean of the newest block, every 2 ms while there is an address; on the main thread, where the namespace is used. */
    timer<timer_options::defer_delivery> deliver_{this, MIN_FUNCTION {
        if (send_) {
            send_->deliver();
            tell_refusal();
            if (!text_.empty()) {
                deliver_.delay(2.0);
            }
        }
        return {};
    }};

    /** Posts a warning if an input had no place for the signal. */
    void tell_refusal()
    {
        if (send_->take_refused()) {
            c74::max::object_warn(maxobj(), "%s already takes in %d signals sent to it: this one is not added", send_->address().str().c_str(),
                                  static_cast<int>(jamoma::audio::kMaxInputSources));
        }
    }

    /** Tells the dump outlet where it sends. @param absolute The address. */
    void report(const jamoma::Address& absolute)
    {
        c74::max::t_atom a;
        c74::max::atom_setsym(&a, c74::max::gensym(absolute.str().c_str()));
        c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("address"), absolute.empty() ? 0 : 1, &a);
    }

    /** Binds to the address as written, resolved against the model of the patcher. @param force Also when it resolves as before. */
    void bind(bool force)
    {
        if (!ready_ || !send_) {
            return;
        }
        const jamoma::Address now = text_.empty() ? jamoma::Address() : jamoma_max::resolve_in_patcher(maxobj(), text_);
        if (!force && now == send_->address()) {
            return;
        }
        send_->set_address(now);
        tell_refusal();
        if (!now.empty()) {
            report(now);
            deliver_.delay(2.0);
        }
    }
};

MIN_EXTERNAL(j_send_tilde);
