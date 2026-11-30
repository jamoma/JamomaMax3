// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.cue_script.cpp
 * @brief j.cue_script: reads hand-written cue scripts and runs their cues (the engine of the cue_script model).
 *
 * The outlet is the dump outlet: `cues <names...>` when a script has been taken into use, `cue <name>` when a cue starts, `done <name>` when its
 * last line has been sent, `error` when a file cannot be used. The script and the cues are handled by jamoma::CueScript and
 * jamoma::CueScriptPlayer (core/include/jamoma/cue_script.hpp); this file translates Max messages. Everything runs on the main thread; messages
 * from other threads are put off to it, and so are the lines that follow a `WAIT`.
 */

#include <fstream>
#include <functional>
#include <memory>
#include <sstream>
#include <string>
#include <vector>

#include "c74_min.h"

#include "jamoma/cue_script.hpp"
#include "jamoma/registry.hpp"
#include "jamoma/sender.hpp"
#include "max_atoms.hpp"
#include "max_clock.hpp"
#include "max_context.hpp"
#include "max_files.hpp"

using namespace c74::min;

/** The j.cue_script external. */
class j_cue_script : public c74::min::object<j_cue_script> {
    // The clock is declared before the player, which uses it up to its end.
    std::unique_ptr<jamoma_max::MaxClock> clock_;           /**< Times the waits. */
    std::unique_ptr<jamoma::CueScriptPlayer> player_;       /**< The script and the running cue. */
    jamoma_max::Alive alive_;                               /**< Lets deferred calls see that the object is gone. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. */
    explicit j_cue_script(const atoms& = {})
    {
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        clock_ = std::make_unique<jamoma_max::MaxClock>();
        jamoma::CueScriptPlayer::Host host;
        host.send = [](const jamoma::Address& address, const jamoma::Value& value) {
            jamoma::Sender sender(jamoma::Registry::instance().names()); // one for each line: a line may come back to this object
            sender.set_address(address);
            return sender.send(value);
        };
        const std::weak_ptr<int> alive = alive_.weak();
        host.later = [this, alive](std::function<void()> function) { jamoma_max::defer_call(maxobj(), alive, std::move(function)); };
        host.report = [this](const std::string& text) { c74::max::object_warn(maxobj(), "%s", text.c_str()); };
        host.started = [this](const std::string& name) { send("cue", {symbol(name)}); };
        host.finished = [this](const std::string& name) { send("done", {symbol(name)}); };
        player_ = std::make_unique<jamoma::CueScriptPlayer>(*clock_, std::move(host));
    }

    inlet<> input{this, "(anything) messages to the cue script"};   /**< The inlet. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump"};      /**< The dump outlet. */

    /** After construction: registers the outlet as the dumpout. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        return {};
    }};

    /** `read [<file>]`: reads a script and takes it into use, ending a running cue; without a file a dialog asks for one. */
    message<> m_read{this, "read", MIN_FUNCTION {
        const std::string name = args.empty() ? std::string() : word_of(args[0]);
        on_main([this, name] { read(name); });
        return {};
    }};

    /** `cue <name>`: runs a cue, ending the one that runs. */
    message<> m_cue{this, "cue", MIN_FUNCTION {
        if (args.empty()) {
            c74::max::object_error(maxobj(), "cue needs a name");
            return {};
        }
        const std::string name = word_of(args[0]);
        on_main([this, name] { player_->cue(name); });
        return {};
    }};

    /** `script/apply <text>`: takes a text into use as the script, for a patch or a test: words joined by spaces, the two characters `\n` a line break. */
    message<> m_apply{this, "script/apply", MIN_FUNCTION {
        std::string text;
        for (const atom& a : args) {
            text += (text.empty() ? "" : " ") + word_of(a);
        }
        for (std::size_t at = text.find("\\n"); at != std::string::npos; at = text.find("\\n", at + 1)) {
            text.replace(at, 2, "\n");
        }
        on_main([this, text] { take(text); });
        return {};
    }};

private:
    /** Runs a function now on the main thread, else later on it. @param function The function. */
    void on_main(std::function<void()> function) { jamoma_max::run_on_main(maxobj(), alive_.weak(), std::move(function)); }

    /** @param a An atom. @return Its text (numbers as written). */
    static std::string word_of(const atom& a)
    {
        const jamoma::Value v = jamoma_max::to_value(atoms{a});
        return v.empty() ? std::string() : v[0].to_string();
    }

    /** Sends a message out of the dump outlet. @param selector The selector. @param values The arguments. */
    void send(const char* selector, const atoms& values)
    {
        c74::max::outlet_anything(dump_out.max_outlet(), c74::max::gensym(selector), static_cast<short>(values.size()),
                                  values.empty() ? nullptr : const_cast<c74::max::t_atom*>(static_cast<const c74::max::t_atom*>(&values[0])));
    }

    /** Reads a script file and takes it into use. @param name The file as named (empty: ask for one). */
    void read(const std::string& name)
    {
        const std::weak_ptr<int> alive = alive_.weak(); // a file dialog runs its own event loop: this object may be deleted meanwhile
        const std::string path = name.empty() ? jamoma_max::ask_for_file(false, "") : jamoma_max::find_file(name);
        if (alive.expired() || (name.empty() && path.empty())) {
            return; // gone, or the dialog was cancelled
        }
        std::ifstream in(path, std::ios::binary);
        if (path.empty() || !in) {
            c74::max::object_error(maxobj(), "read: cannot open %s", name.c_str());
            send("error", {});
            return;
        }
        std::stringstream text;
        text << in.rdbuf();
        take(text.str());
    }

    /** Takes a text into use as the script, if it has a cue; reports its problems and tells the names. @param text The text. @return True if it was taken. */
    bool take(const std::string& text)
    {
        jamoma::CueScript script = jamoma::read_cue_script(text);
        for (const std::string& problem : script.problems) {
            c74::max::object_warn(maxobj(), "%s", problem.c_str());
        }
        if (script.cues.empty()) {
            c74::max::object_error(maxobj(), "the script has no cue: nothing changed");
            send("error", {});
            return false;
        }
        atoms names;
        for (const std::string& n : script.names()) {
            names.push_back(symbol(n));
        }
        player_->set_script(std::move(script));
        send("cues", names);
        return true;
    }
};

MIN_EXTERNAL(j_cue_script);
