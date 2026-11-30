// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.inspector.cpp
 * @brief j.inspector: draws the attributes of one parameter, message or return, and follows them.
 *
 * The object shows a title (the address) and one row for each attribute: its name, what it holds, and below that in dimmer text the values it
 * may hold, for the attributes with a fixed set of values. A row is as high as its text needs; the object takes the height of its rows. Nothing
 * can be changed. `address <address>` chooses the node. `get <attribute>` answers `<attribute> <value...>` on the outlet, `get
 * <attribute>/choices` the possible values, `get title` the title and `get height` the height in pixels (nothing for what is empty or
 * unknown). `fitwindow 1` makes the window of the patcher as high as the object: the packaged inspector window sends it. The text colour is the
 * one of the patcher.
 */

#include <algorithm>
#include <cmath>
#include <memory>
#include <string>
#include <vector>

#include "c74_min.h"

#include "jamoma/inspector.hpp"
#include "jamoma/registry.hpp"
#include "max_atoms.hpp"
#include "max_context.hpp"

using namespace c74::min;

/** The j.inspector external. */
class j_inspector : public c74::min::object<j_inspector>, public c74::min::ui_operator<420, 40> {
    /** One row as it is drawn. */
    struct Line {
        std::string name;    /**< The attribute. */
        std::string value;   /**< What it holds. */
        std::string choices; /**< What it may hold, or empty. */
        double y = 0.0;      /**< Its top. */
        double value_h = 0.0; /**< The height of the value. */
        double choices_h = 0.0; /**< The height of the possible values. */
    };

    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::unique_ptr<jamoma::Inspector> inspector_; /**< Follows the node. */
    jamoma_max::Alive alive_;                      /**< Lets deferred calls see that the object is gone. */
    std::vector<Line> lines_;                      /**< The rows as laid out. */
    std::string title_ = "no address";             /**< The title. */
    double height_ = 40.0;                         /**< The height the rows need. */
    bool fit_ = false;                             /**< Whether the window follows the height. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms (attributes). */
    explicit j_inspector(const atoms& args = {}) : ui_operator::ui_operator{this, args}
    {
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        inspector_ = std::make_unique<jamoma::Inspector>(jamoma::Registry::instance().names(), [this] {
            jamoma_max::defer_call(maxobj(), alive_.weak(), [this] { refresh(); });
        });
    }

    /** Stops watching before the outlet goes. */
    ~j_inspector() override { inspector_.reset(); }

    inlet<> input{this, "(anything) address <address>, get <attribute>"};     /**< The inlet. */
    jamoma_max::dump_outlet out{this, "(anything) the answers to get"};       /**< The outlet. */

    /** `address <address>`: shows the node at that address. */
    message<> address{this, "address", MIN_FUNCTION {
        if (inspector_) {
            const std::string text = args.empty() ? std::string() : std::string(static_cast<symbol>(args[0]).c_str());
            inspector_->set_address(jamoma::Address::parse(text));
            refresh();
        }
        return {};
    }};

    /** `get <what>`: answers on the outlet (see the file description). */
    message<> get{this, "get", MIN_FUNCTION {
        if (!inspector_ || args.empty()) {
            return {};
        }
        const std::string what = static_cast<symbol>(args[0]).c_str();
        if (what == "title") {
            const std::string at = inspector_->address().str();
            std::vector<c74::max::t_atom> list(inspector_->present() || at.empty() ? 1 : 2);
            c74::max::atom_setsym(&list[0], c74::max::gensym(at.empty() ? "none" : at.c_str()));
            if (list.size() > 1) {
                c74::max::atom_setsym(&list[1], c74::max::gensym("(gone)"));
            }
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("title"), static_cast<short>(list.size()), list.data());
            return {};
        }
        if (what == "height") {
            c74::max::t_atom a;
            c74::max::atom_setfloat(&a, height_);
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("height"), 1, &a);
            return {};
        }
        const std::string suffix = "/choices";
        const bool choices = what.size() > suffix.size() && what.compare(what.size() - suffix.size(), suffix.size(), suffix) == 0;
        const std::string name = choices ? what.substr(0, what.size() - suffix.size()) : what;
        for (const jamoma::InspectorRow& row : inspector_->rows()) {
            if (row.name != name) {
                continue;
            }
            if (choices) {
                std::vector<c74::max::t_atom> list(row.choices.size());
                for (std::size_t i = 0; i < row.choices.size(); ++i) {
                    c74::max::atom_setsym(&list[i], c74::max::gensym(row.choices[i].c_str()));
                }
                if (!list.empty()) {
                    c74::max::outlet_anything(out.max_outlet(), c74::max::gensym(what.c_str()), static_cast<short>(list.size()), list.data());
                }
            } else if (!row.value.empty()) {
                const atoms value = jamoma_max::to_atoms(row.value);
                c74::max::outlet_anything(out.max_outlet(), c74::max::gensym(what.c_str()), static_cast<short>(value.size()),
                                          const_cast<c74::max::t_atom*>(static_cast<const c74::max::t_atom*>(&value[0])));
            }
            break;
        }
        return {};
    }};

    /** `fitwindow <0|1>`: whether the window of the patcher is made as high as the object. */
    message<> fitwindow{this, "fitwindow", MIN_FUNCTION {
        fit_ = !args.empty() && static_cast<int>(args[0]) != 0;
        fit();
        return {};
    }};

    /** Draws the rows. */
    message<> paint{this, "paint", MIN_FUNCTION {
        ui::target t{args};
        draw(t);
        return {};
    }};

private:
    static constexpr double kMargin = 8.0;      /**< The space around the rows. */
    static constexpr double kValueX = 160.0;    /**< Where the values start. */
    static constexpr double kTitleHeight = 28.0; /**< The height of the title. */
    static constexpr double kGap = 6.0;         /**< The space below a row. */
    static constexpr double kSize = 12.0;       /**< The size of the text. */
    static constexpr double kSmall = 11.0;      /**< The size of the possible values. */

    /** @return The width of the object. */
    double width() const
    {
        c74::max::t_rect r{};
        c74::max::jbox_get_patching_rect(const_cast<c74::max::t_object*>(static_cast<const c74::max::t_object*>(maxobj())), &r);
        return r.width > kValueX + 40.0 ? r.width : 420.0;
    }

    /** @return The height a text needs. @param text The text. @param size The size of the font. @param wrap The width it wraps at. */
    static double text_height(const std::string& text, double size, double wrap)
    {
        if (text.empty()) {
            return 0.0;
        }
        c74::max::t_jfont* font = c74::max::jfont_create("Arial", c74::max::JGRAPHICS_FONT_SLANT_NORMAL, c74::max::JGRAPHICS_FONT_WEIGHT_NORMAL, size);
        double w = 0.0;
        double h = 0.0;
        long lines = 0;
        c74::max::jfont_text_measuretext_wrapped(font, text.c_str(), wrap, 1, &w, &h, &lines);
        c74::max::jfont_destroy(font);
        return std::ceil(h > 0.0 ? h + 2.0 : size * 1.25);
    }

    /** Reads the node, lays the rows out, takes their height and asks for a redraw. */
    void refresh()
    {
        if (!inspector_) {
            return;
        }
        title_ = inspector_->title();
        lines_.clear();
        const double wrap = width() - kValueX - kMargin;
        double y = kTitleHeight;
        for (const jamoma::InspectorRow& row : inspector_->rows()) {
            Line line;
            line.name = row.name;
            line.value = jamoma::to_string(row.value);
            for (const std::string& choice : row.choices) {
                line.choices += (line.choices.empty() ? "" : " \xc2\xb7 ") + choice; // a dot between them
            }
            line.y = y;
            line.value_h = std::max(text_height(line.value, kSize, wrap), kSize * 1.25);
            line.choices_h = text_height(line.choices, kSmall, wrap);
            y += line.value_h + line.choices_h + kGap;
            lines_.push_back(std::move(line));
        }
        height_ = std::ceil(y + kMargin);
        resize();
        redraw();
    }

    /** Gives the box (as patched and as presented) the height of the rows; the patcher does not count as changed by it. */
    void resize()
    {
        c74::max::t_object* box = maxobj();
        c74::max::t_object* patcher = jamoma_max::patcher_of(box) != nullptr
            ? static_cast<c74::max::t_object*>(const_cast<void*>(jamoma_max::patcher_of(box))) : nullptr;
        const char dirty = patcher != nullptr ? c74::max::jpatcher_get_dirty(patcher) : 0;
        c74::max::t_rect r{};
        c74::max::jbox_get_patching_rect(box, &r);
        if (std::fabs(r.height - height_) >= 1.0) {
            r.height = height_;
            c74::max::jbox_set_patching_rect(box, &r);
        }
        c74::max::jbox_get_presentation_rect(box, &r);
        if (r.width > 0.0 && std::fabs(r.height - height_) >= 1.0) {
            r.height = height_;
            c74::max::jbox_set_presentation_rect(box, &r);
        }
        if (patcher != nullptr) {
            c74::max::jpatcher_set_dirty(patcher, dirty);
        }
        fit();
    }

    /** Makes the window of the patcher as high as the object, if asked to. */
    void fit()
    {
        if (!fit_) {
            return;
        }
        const void* of = jamoma_max::patcher_of(maxobj());
        if (of == nullptr) {
            return;
        }
        auto* patcher = static_cast<c74::max::t_object*>(const_cast<void*>(of));
        c74::max::t_rect window{};
        if (c74::max::jpatcher_get_rect(patcher, &window) == 0) {
            const char dirty = c74::max::jpatcher_get_dirty(patcher);
            window.height = height_;
            c74::max::jpatcher_set_rect(patcher, &window);
            c74::max::jpatcher_set_dirty(patcher, dirty);
        }
    }

    /**
     * Draws a text in a rectangle, wrapped.
     * @param g Where to draw. @param what The text. @param x The left edge. @param y The top. @param w The width. @param h The height.
     * @param size The size of the font. @param bold Whether it is bold. @param colour Its colour.
     */
    static void text(c74::max::t_jgraphics* g, const std::string& what, double x, double y, double w, double h, double size, bool bold,
                     c74::max::t_jrgba colour)
    {
        if (what.empty()) {
            return;
        }
        c74::max::t_jfont* font = c74::max::jfont_create("Arial", c74::max::JGRAPHICS_FONT_SLANT_NORMAL,
                                                         bold ? c74::max::JGRAPHICS_FONT_WEIGHT_BOLD : c74::max::JGRAPHICS_FONT_WEIGHT_NORMAL, size);
        c74::max::t_jtextlayout* layout = c74::max::jtextlayout_create();
        c74::max::jtextlayout_settextcolor(layout, &colour);
        c74::max::jtextlayout_set(layout, what.c_str(), font, x, y, w, h, c74::max::JGRAPHICS_TEXT_JUSTIFICATION_LEFT,
                                  static_cast<c74::max::t_jgraphics_textlayout_flags>(0));
        c74::max::jtextlayout_draw(layout, g);
        c74::max::jtextlayout_destroy(layout);
        c74::max::jfont_destroy(font);
    }

    /** Draws the title and the rows. @param t The target. */
    void draw(ui::target& t)
    {
        c74::max::t_jgraphics* g = t;
        c74::max::t_object* patcher = nullptr;
        c74::max::object_obex_lookup(maxobj(), c74::max::gensym("#P"), &patcher);
        const jamoma::Rgba base = jamoma_max::patcher_colour(patcher, "textcolor", {0.85, 0.85, 0.85, 1.0});
        const c74::max::t_jrgba full{base.r, base.g, base.b, base.a};
        const c74::max::t_jrgba dim{base.r, base.g, base.b, base.a * 0.6};
        const double w = t.width() > 0.0 ? t.width() : width();
        const double wrap = w - kValueX - kMargin;
        text(g, title_, kMargin, kMargin, w - 2 * kMargin, kTitleHeight - kMargin, kSize, true, full);
        for (const Line& line : lines_) {
            text(g, line.name, kMargin, line.y, kValueX - 2 * kMargin, line.value_h, kSize, false, full);
            text(g, line.value, kValueX, line.y, wrap, line.value_h, kSize, false, full);
            text(g, line.choices, kValueX, line.y + line.value_h, wrap, line.choices_h, kSmall, false, dim);
        }
    }
};

MIN_EXTERNAL(j_inspector);
