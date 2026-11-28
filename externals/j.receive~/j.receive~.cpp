// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.receive~.cpp
 * @brief j.receive~: receives audio by address, without a patch cord.
 *
 * `j.receive~ <address>`: the left outlet is the sum of the signal inlet and of every source the address matches (an output of a model after its
 * gain, an input after mute and bypass, one vector late; a parameter or other value as a constant signal). The address is relative to the model of
 * the patcher (in a view: the model it shows) or absolute, may use wildcards, and an address of a port means its sound. The right outlet is the
 * dump outlet and says which address is received (`address <address>`). Message `address <symbol>` (or a bare symbol); attribute `active`.
 */

#include "c74_min.h"

#include <memory>
#include <string>

#include "jamoma/audio/receive.hpp"
#include "jamoma/registry.hpp"
#include "max_address.hpp"
#include "max_context.hpp"
#include "max_queries.hpp"

using namespace c74::min;

/** The j.receive~ external. */
class j_receive_tilde : public c74::min::object<j_receive_tilde>, public c74::min::vector_operator<> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::unique_ptr<jamoma::audio::AudioReceive> receive_;  /**< What receives. */
    std::string text_;                                      /**< The address as written. */
    bool ready_ = false;                                    /**< True once the object may bind. */
    c74::max::t_qelem* warning_ = nullptr;                  /**< Tells the user, from the main thread, of a source that cannot be read. */
    jamoma_max::Alive alive_;                               /**< Lets deferred calls see that the object is gone. */
    jamoma_max::ContextWatch watch_;                        /**< Follows the model coming and going. */

    /** Posts the warning. @param self The object. */
    static void warn(j_receive_tilde* self)
    {
        c74::max::object_warn(self->maxobj(), "a source has another vector size or sample rate (poly~ or pfft~?): it is silent here");
    }

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the address, then attributes. */
    explicit j_receive_tilde(const atoms& args = {})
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
        receive_ = std::make_unique<jamoma::audio::AudioReceive>(jamoma::Registry::instance().names());
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] {
            ready_ = true;
            bind(true);
            watch_.start([this] { bind(false); });
        });
    }

    /** Unbinds before the members go. */
    ~j_receive_tilde() override
    {
        watch_.stop();
        receive_.reset();
        if (warning_ != nullptr) {
            c74::max::qelem_free(warning_);
        }
    }

    inlet<> input{this, "(signal) added to what is received; also takes messages"};  /**< The inlet. */
    outlet<> output{this, "(signal) the received sound", "signal"};                  /**< Outlet 0. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump: the received address"}; /**< Outlet 1: the dump outlet. */

    /** The address to receive. */
    attribute<symbol> address{this, "address", "", setter{MIN_FUNCTION {
        text_ = std::string(static_cast<symbol>(args[0]).c_str());
        bind(true);
        return args;
    }}, getter{MIN_GETTER_FUNCTION {
        return atoms{symbol(text_)}; // also when it came as the argument
    }}};

    /** When off, silence. */
    attribute<int, threadsafe::yes> active{this, "active", 1, style::onoff, setter{MIN_FUNCTION {
        if (receive_) {
            receive_->set_active(static_cast<int>(args[0]) != 0);
        }
        return args;
    }}};

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        warning_ = static_cast<c74::max::t_qelem*>(c74::max::qelem_new(this, reinterpret_cast<c74::max::method>(&j_receive_tilde::warn)));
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

    /** The signal chain is made: the rate and the block size are the first two arguments. */
    message<> dspsetup{this, "dspsetup", MIN_FUNCTION {
        if (receive_) {
            receive_->prepare(static_cast<std::size_t>(static_cast<int>(args[1])), static_cast<double>(args[0]));
        }
        return {};
    }};

    /** Processes a block. @param in The signal inlet. @param out The sum. */
    void operator()(audio_bundle in, audio_bundle out) override
    {
        receive_->process(in.samples(0), out.samples(0), static_cast<std::size_t>(in.frame_count()));
        if (receive_->take_mismatch() && warning_ != nullptr) {
            c74::max::qelem_set(warning_);
        }
    }

    /** Class setup: every attribute answers when its name is sent without a value, and to `get<name>`, as the old objects did. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_receive_tilde>(args[0], {"address", "active"});
        jamoma_max::answer_get_messages(args[0], {"address", "active"});
        return {};
    }};

private:
    /** Binds to the address as written, resolved against the model of the patcher. @param force Also when it resolves as before. */
    void bind(bool force)
    {
        if (!ready_ || !receive_) {
            return;
        }
        const jamoma::Address now = text_.empty() ? jamoma::Address() : jamoma_max::resolve_in_patcher(maxobj(), text_);
        if (!force && now == receive_->address()) {
            return;
        }
        receive_->set_address(now);
        if (!now.empty()) {
            c74::max::t_atom a;
            c74::max::atom_setsym(&a, c74::max::gensym(now.str().c_str()));
            c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym("address"), 1, &a);
        }
    }
};

MIN_EXTERNAL(j_receive_tilde);
