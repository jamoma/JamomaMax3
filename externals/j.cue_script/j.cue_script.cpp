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

#include <cstdio>
#include <fstream>
#include <functional>
#include <memory>
#include <sstream>
#include <string>
#include <vector>

#if !defined(_WIN32)
#include <spawn.h>
#include <sys/wait.h>
/** The environment of this process, handed on to the external editor. */
extern char** environ;
#endif

#include "c74_min.h"
#if defined(_WIN32)
#include <shellapi.h> // after Min, which brings in windows.h the way the Max SDK wants it
#endif

#include "jamoma/cue_script.hpp"
#include "jamoma/registry.hpp"
#include "jamoma/sender.hpp"
#include "max_atoms.hpp"
#include "max_clock.hpp"
#include "max_context.hpp"
#include "max_editor.hpp"
#include "max_files.hpp"

using namespace c74::min;

namespace {

/**
 * A Max object that owns the window of `get_state`. Max tells the owner of a text window that it was closed, without saying which window:
 * with an owner of its own the state window does not disturb the script window.
 */
struct StateOwner {
    c74::max::t_object header;          /**< The Max object. */
    jamoma_max::TextEditor* editor;     /**< The window this object owns. */
};

c74::max::t_class* state_owner_class = nullptr; /**< The class of the owners, made in ext_main. */

/** The Max method `edclose` of an owner. @param self The owner. @param text The text. @param size Its size. */
void state_owner_edclose(StateOwner* self, char** text, long size) { self->editor->closed(text, size); }

} // namespace

/** The j.cue_script external. */
class j_cue_script : public c74::min::object<j_cue_script> {
    // The clock is declared before the player, which uses it up to its end.
    std::unique_ptr<jamoma_max::MaxClock> clock_;           /**< Times the waits. */
    std::unique_ptr<jamoma::CueScriptPlayer> player_;       /**< The script and the running cue. */
    std::unique_ptr<jamoma_max::MaxClock> retry_;           /**< Waits for a watched file that is not there at the moment. */
    std::string text_;                                      /**< The script in use. */
    std::string file_;                                      /**< The file read or written last. */
    std::string disk_;                                      /**< What that file held when it was last read or written. */
    std::unique_ptr<jamoma_max::MaxClock> second_look_;     /**< Looks at the file once more after it has been watched afresh. */
    c74::max::t_object* watcher_ = nullptr;                 /**< Watches that file, or null. */
    jamoma_max::TextEditor editor_;                         /**< The window of `view`. */
    jamoma_max::TextEditor state_editor_;                   /**< The window of `get_state`. */
    StateOwner* state_owner_ = nullptr;                     /**< Its owner, made when first needed. */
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
        retry_ = std::make_unique<jamoma_max::MaxClock>();
        second_look_ = std::make_unique<jamoma_max::MaxClock>();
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

    /** Stops watching the file and closes the state window. */
    ~j_cue_script() override
    {
        unwatch();
        state_editor_.close();
        if (state_owner_ != nullptr) {
            c74::max::object_free(state_owner_);
        }
    }

    /** @return The text window (the Max method edclose reaches it). */
    jamoma_max::TextEditor& editor() { return editor_; }

    /** What the Max method `filechanged` calls: the watched file was written, replaced or removed. */
    void file_changed()
    {
        // later: this frees the watcher that is calling
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] { reload(5); });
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
        on_main([this, text] { take_if_changed(text); });
        return {};
    }};

    /**
     * `write [<file>]`: writes the script to a file (without one: to the file in use, else a dialog asks) and watches that file.
     * Not named `save`: Max calls a method of that name, with a pointer, when it saves the patcher.
     */
    message<> m_write{this, "write", MIN_FUNCTION {
        const std::string name = args.empty() ? std::string() : word_of(args[0]);
        on_main([this, name] { write(name); });
        return {};
    }};

    /** `view`: opens the script in a text window; closing it takes an edited text into use. */
    message<> m_view{this, "view", MIN_FUNCTION {
        on_main([this] { view(); });
        return {};
    }};

    /** `edit_with [<application>]`: opens the script's file in an external editor. */
    message<> m_edit_with{this, "edit_with", MIN_FUNCTION {
        std::string application;
        for (const atom& a : args) {
            application += (application.empty() ? "" : " ") + word_of(a);
        }
        on_main([this, application] { edit_with(application); });
        return {};
    }};

    /** `get_state`: opens a text window with the present values of every model's parameters, in the form of cue lines. */
    message<> m_state{this, "get_state", MIN_FUNCTION {
        on_main([this] { show_state(); });
        return {};
    }};

    /** `get_state/dump`: the lines of get_state as `state ...` messages on the dump outlet, for a patch or a test. */
    message<> m_state_dump{this, "get_state/dump", MIN_FUNCTION {
        on_main([this] {
            const jamoma::CueScript state = jamoma::read_cue_script("CUE state\n" + jamoma::write_models_state(jamoma::Registry::instance().names()));
            const std::weak_ptr<int> alive = alive_.weak();
            for (const jamoma::ScriptCue& cue : state.cues) {
                for (const jamoma::ScriptStep& line : cue.steps) {
                    if (alive.expired()) {
                        return; // what is connected to the outlet deleted this object
                    }
                    atoms out{symbol(line.address.str())};
                    for (const auto& a : jamoma_max::to_atoms(line.value)) {
                        out.push_back(a);
                    }
                    send("state", out);
                }
            }
        });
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
        if (take(text.str()) && !alive.expired()) {
            file_ = path;
            disk_ = text.str();
            watch();
        }
    }

    /** @param text A script. @return The same without carriage returns and without line breaks at the end, to compare two scripts by. */
    static std::string comparable(const std::string& text)
    {
        std::string out;
        for (char c : text) {
            if (c != '\r') {
                out += c;
            }
        }
        while (!out.empty() && out.back() == '\n') {
            out.pop_back();
        }
        return out;
    }

    /** Takes a text into use only if it differs from the script in use, so that a running cue goes on otherwise. @param text The text. */
    void take_if_changed(const std::string& text)
    {
        if (comparable(text) != comparable(text_)) {
            take(text);
        }
    }

    /** Frees the file watcher. */
    void unwatch()
    {
        if (watcher_ != nullptr) {
            c74::max::filewatcher_stop(watcher_);
            c74::max::object_free(watcher_);
            watcher_ = nullptr;
        }
    }

    /** Watches the file in use afresh: an editor that replaces the file leaves a watcher behind. */
    void watch()
    {
        unwatch();
        char name[c74::max::MAX_PATH_CHARS]{};
        short volume = 0;
        if (!file_.empty() && c74::max::path_frompathname(file_.c_str(), &volume, name) == 0) {
            watcher_ = static_cast<c74::max::t_object*>(c74::max::filewatcher_new(maxobj(), volume, name));
            if (watcher_ != nullptr) {
                c74::max::filewatcher_start(watcher_);
            }
        }
        // the watcher compares times to the second: a save right after this one would pass unnoticed
        second_look_->schedule(1100.0, [this, alive = alive_.weak()] {
            jamoma_max::defer_call(maxobj(), alive, [this] {
                std::ifstream in(file_, std::ios::binary);
                std::stringstream text;
                if (in && text << in.rdbuf() && text.str() != disk_) {
                    reload(5);
                }
            });
        });
    }

    /** Reads the watched file after a change. @param tries How often to look again if the file is not there. */
    void reload(int tries)
    {
        std::ifstream in(file_, std::ios::binary);
        if (!in) {
            if (tries > 0) {
                retry_->schedule(200.0, [this, tries, alive = alive_.weak()] {
                    jamoma_max::defer_call(maxobj(), alive, [this, tries] { reload(tries - 1); });
                });
            }
            return;
        }
        std::stringstream text;
        text << in.rdbuf();
        const bool changed = text.str() != disk_;
        disk_ = text.str();
        watch();
        if (changed) { // a file that was only touched leaves an edit made in the view window in use
            take_if_changed(disk_);
        }
    }

    /** Writes the script to a file. @param name The file as named (empty: the one in use, else ask). */
    void write(const std::string& name)
    {
        if (text_.empty()) {
            c74::max::object_error(maxobj(), "write: there is no script");
            send("error", {});
            return;
        }
        const std::weak_ptr<int> alive = alive_.weak(); // as in read
        // a bare name goes beside the patch the user made, not beside the model that holds this object
        const void* top = jamoma_max::patcher_of(maxobj());
        while (top != nullptr && jamoma_max::parent_patcher(top) != nullptr) {
            top = jamoma_max::parent_patcher(top);
        }
        std::string path = name.empty() ? file_ : jamoma_max::target_file(top, name);
        if (name.empty() && path.empty()) {
            path = jamoma_max::ask_for_file(true, "cues.txt");
            if (alive.expired() || path.empty()) {
                return;
            }
        }
        std::ofstream out;
        if (!path.empty()) {
            out.open(path, std::ios::binary | std::ios::trunc);
        }
        if (!out || !(out << text_) || !out.flush()) {
            c74::max::object_error(maxobj(), "write: cannot write the file (save the patcher first, or give a full path)");
            send("error", {});
            return;
        }
        out.close();
        file_ = path;
        disk_ = text_;
        watch();
    }

    /** Opens a window with the present values, replacing the one of an earlier call. */
    void show_state()
    {
        if (state_owner_ == nullptr) {
            state_owner_ = static_cast<StateOwner*>(c74::max::object_alloc(state_owner_class));
            if (state_owner_ == nullptr) {
                return;
            }
            state_owner_->editor = &state_editor_;
        }
        state_editor_.close();
        state_editor_.open(&state_owner_->header, "state", jamoma::write_models_state(jamoma::Registry::instance().names()), {});
    }

    /** Opens the window on the script, or brings it to the front. */
    void view()
    {
        const std::string opened = text_;
        editor_.open(maxobj(), "cue script", opened, [this, opened](const std::string& text) {
            if (comparable(text) != comparable(opened)) { // not edited: what the file brought meanwhile stays
                take_if_changed(text);
            }
        });
    }

    /** Opens the file in an external editor. @param application The editor (empty: the system's own). */
    void edit_with(const std::string& application)
    {
        if (file_.empty()) {
            c74::max::object_error(maxobj(), "edit_with: read or save a script first");
            send("error", {});
            return;
        }
#if defined(_WIN32)
        const std::vector<std::string> command = jamoma::editor_command(jamoma::EditorSystem::Windows, application, file_);
        const std::string argument = "\"" + command.at(1) + "\"";
        const bool started = reinterpret_cast<INT_PTR>(ShellExecuteA(nullptr, "open", command[0].c_str(), argument.c_str(), nullptr, SW_SHOWNORMAL)) > 32;
#else
        std::vector<std::string> command = jamoma::editor_command(jamoma::EditorSystem::Mac, application, file_);
        std::vector<char*> argv;
        for (std::string& word : command) {
            argv.push_back(word.data());
        }
        argv.push_back(nullptr);
        pid_t child = 0;
        int status = 0;
        const bool started = posix_spawn(&child, argv[0], nullptr, nullptr, argv.data(), environ) == 0
            && waitpid(child, &status, 0) == child && WIFEXITED(status) && WEXITSTATUS(status) == 0; // `open` returns at once
#endif
        if (!started) {
            c74::max::object_error(maxobj(), "edit_with: cannot open the file with %s", application.empty() ? "the editor" : application.c_str());
            send("error", {});
        }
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
        text_ = text;
        player_->set_script(std::move(script));
        send("cues", names);
        return true;
    }
};

/** The Max method `filechanged` of a file watcher. @param self The Max object. */
static void filechanged_thunk(c74::max::t_object* self, char*, short)
{
    reinterpret_cast<c74::min::minwrap<j_cue_script>*>(self)->m_min_object.file_changed();
}

/** Class setup, called by Max: the Min wrapper, then the methods Min does not offer. @param r Max's class registry. */
void ext_main(void* r)
{
    c74::min::wrap_as_max_external<j_cue_script>("j_cue_script", __FILE__, r);
    state_owner_class = c74::max::class_new("j.cue_script.window", nullptr, nullptr, sizeof(StateOwner), nullptr, 0);
    c74::max::class_addmethod(state_owner_class, reinterpret_cast<c74::max::method>(&state_owner_edclose), "edclose", c74::max::A_CANT, 0);
    c74::max::class_register(c74::max::gensym("nobox"), state_owner_class);
    jamoma_max::add_edclose_method<j_cue_script>("j.cue_script");
    if (c74::max::t_class* c = c74::max::class_findbyname(c74::max::gensym("box"), c74::max::gensym("j.cue_script"))) {
        c74::max::class_addmethod(c, reinterpret_cast<c74::max::method>(&filechanged_thunk), "filechanged", c74::max::A_CANT, 0);
    }
}
