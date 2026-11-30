// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file max_inspector.hpp
 * @brief The inspector windows of an external: the packaged patcher j.reference_interface.maxpat, opened once for each address.
 *
 * The method is described in docs/inventory/menus.md. A window that is closed frees its patcher; a small listener object hears of it, so that
 * the next request opens it again. The windows an owner opened go with it. Everything runs on the main thread.
 */

#pragma once

#include <algorithm>
#include <map>
#include <string>

#include "c74_min.h"

namespace jamoma_max {

/** The inspector windows opened by one object. */
class InspectorWindows {
public:
    /** What open() did. */
    enum class Result { Opened, Front, Missing };

    InspectorWindows() = default;
    InspectorWindows(const InspectorWindows&) = delete;            /**< The windows have one owner. */
    InspectorWindows& operator=(const InspectorWindows&) = delete; /**< The windows have one owner. */

    /** Closes the windows. */
    ~InspectorWindows()
    {
        while (!windows_.empty()) {
            c74::max::t_object* patcher = windows_.begin()->second;
            windows_.erase(windows_.begin());
            c74::max::object_detach_byptr(listener_, patcher);
            c74::max::object_free(patcher);
        }
        if (listener_ != nullptr) {
            c74::max::object_free(listener_);
        }
    }

    /**
     * Opens the inspector of an address, or brings its window to the front if there is one.
     * @param address The absolute address of a parameter, message or return. @return What was done; Missing if the patcher cannot be loaded.
     */
    Result open(const std::string& address)
    {
        using namespace c74::max;
        const auto it = windows_.find(address);
        if (it != windows_.end()) {
            object_method(it->second, gensym("front"));
            return Result::Front;
        }
        char filename[MAX_FILENAME_CHARS] = "j.reference_interface.maxpat";
        short path = 0;
        t_fourcc type = 0;
        t_fourcc wanted = FOUR_CHAR_CODE('JSON');
        t_dictionary* dictionary = nullptr;
        if (locatefile_extended(filename, &path, &type, &wanted, 1) != 0 || dictionary_read(filename, path, &dictionary) != 0 || dictionary == nullptr) {
            return Result::Missing;
        }
        t_atom a;
        atom_setobj(&a, dictionary);
        t_object* patcher = static_cast<t_object*>(object_new_typed(CLASS_NOBOX, gensym("jpatcher"), 1, &a));
        object_free(dictionary);
        if (patcher == nullptr) {
            return Result::Missing;
        }
        object_attach_byptr_register(listener(), patcher, CLASS_NOBOX);
        windows_[address] = patcher;
        object_attr_setlong(patcher, gensym("locked"), 1);
        object_attr_setchar(patcher, gensym("openinpresentation"), 1);
        object_attr_setchar(patcher, gensym("toolbarvisible"), 0);
        object_attr_setsym(patcher, gensym("title"), gensym(address.c_str()));
        object_method(patcher, gensym("vis"));
        object_method(patcher, gensym("loadbang"));
        // a patcher made this way takes neither of the two from its attributes: they are set on the view
        if (t_object* view = jpatcher_get_firstview(patcher)) {
            object_attr_setchar(view, gensym("presentation"), 1);
            patcherview_set_locked(view, 1);
        }
        for (t_object* box = jpatcher_get_firstobject(patcher); box != nullptr; box = jbox_get_nextobject(box)) {
            if (jbox_get_varname(box) == gensym("inspector")) {
                t_atom one;
                atom_setlong(&one, 1);
                object_method_typed(jbox_get_object(box), gensym("fitwindow"), 1, &one, nullptr); // the window takes the height of the rows
                t_atom value;
                atom_setsym(&value, gensym(address.c_str()));
                object_method_typed(jbox_get_object(box), gensym("address"), 1, &value, nullptr);
                break;
            }
        }
        fit_window(patcher);
        jpatcher_set_dirty(patcher, 0); // closing and quitting ask nothing
        return Result::Opened;
    }

private:
    /** Makes the window as large as what the presentation shows (Max does not take the size saved in the file). @param patcher The patcher. */
    static void fit_window(c74::max::t_object* patcher)
    {
        using namespace c74::max;
        double right = 0.0;
        double bottom = 0.0;
        for (t_object* box = jpatcher_get_firstobject(patcher); box != nullptr; box = jbox_get_nextobject(box)) {
            if (object_attr_getlong(box, gensym("presentation")) == 0) {
                continue;
            }
            t_rect r{};
            jbox_get_presentation_rect(box, &r);
            right = std::max(right, r.x + r.width);
            bottom = std::max(bottom, r.y + r.height);
        }
        t_rect window{};
        if (right > 0.0 && bottom > 0.0 && jpatcher_get_rect(patcher, &window) == 0) {
            window.width = right + kMargin;
            window.height = bottom + kMargin;
            jpatcher_set_rect(patcher, &window);
        }
    }

    static constexpr double kMargin = 10.0; /**< The space right of and below what the window shows. */

    /** The Max object that hears of patchers being freed. */
    struct Listener {
        c74::max::t_object object;  /**< The Max header. */
        InspectorWindows* owner;    /**< Whose windows it watches. */
    };

    /** Forgets a window whose patcher is going. @param x The listener. @param msg The notification. @param sender The patcher. @return No error. */
    static c74::max::t_max_err notify(Listener* x, c74::max::t_symbol*, c74::max::t_symbol* msg, void* sender, void*)
    {
        if (msg == c74::max::gensym("free")) {
            auto& windows = x->owner->windows_;
            for (auto it = windows.begin(); it != windows.end(); ++it) {
                if (it->second == sender) {
                    windows.erase(it);
                    break;
                }
            }
        }
        return c74::max::MAX_ERR_NONE;
    }

    /** @return The listener, made with its class on first use. */
    c74::max::t_object* listener()
    {
        using namespace c74::max;
        if (listener_ == nullptr) {
            static t_class* c = nullptr;
            if (c == nullptr) {
                c = class_new("jamoma_inspector_listener", nullptr, nullptr, sizeof(Listener), nullptr, 0);
                class_addmethod(c, reinterpret_cast<method>(&InspectorWindows::notify), "notify", A_CANT, 0);
                class_register(CLASS_NOBOX, c);
            }
            auto* made = static_cast<Listener*>(object_alloc(c));
            made->owner = this;
            listener_ = &made->object;
        }
        return listener_;
    }

    std::map<std::string, c74::max::t_object*> windows_; /**< The open windows by address. */
    c74::max::t_object* listener_ = nullptr;             /**< The listener, or null while no window was ever opened. */
};

} // namespace jamoma_max
