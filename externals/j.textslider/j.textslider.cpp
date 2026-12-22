// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.textslider.cpp
 * @brief j.textslider: a slider that shows a text and its value.
 *
 * One inlet, one outlet (the value, after the symbol of `prepend` if there is one; `noprepend` removes it). The arithmetic is jamoma/slider.hpp, the behaviour that of the old object (docs/inventory/j.textslider.md):
 * `int` and `float` give a value that is output as it is and drawn limited to the range, `set` the same without output, `bang` outputs it.
 * A click selects the slider without changing the value, a drag moves it from where it is (Command: whole numbers; Shift: fine), typing a
 * number and Return sets it, Control and a double click give `defaultvalue`. Values are accepted on any thread and output on it; drawing happens on the main thread.
 *
 * The text is on the left and the value on the right, both centred from top to bottom; when there is not room for both, the text is shown and the
 * value takes its place while the mouse is over the slider (jamoma::slider_layout). The font is Arial in the size of `fontsize` (12). Max's own font
 * attributes are not switched on: asking Max for them (JBOX_FONTATTR) also replaces textcolor with an attribute of Max's that has no value here.
 *
 * Colours follow the Max theme: a colour attribute that has its default takes the theme's colour for that part (track and border
 * `live_control_bg`, bar `live_selection`, text `live_control_fg`, knob `live_value_bar`), and those colours are adjusted where needed so that
 * the slider stands out on the patcher and the text can be read (jamoma/readable_colours.hpp). A colour the user sets is used as it is.
 */

#include <algorithm>
#include <atomic>
#include <cmath>
#include <optional>
#include <string>

#include "c74_min.h"

#include "jamoma/readable_colours.hpp"
#include "jamoma/slider.hpp"
#include "max_attributes.hpp"
#include "max_context.hpp"

using namespace c74::min;
using namespace c74::min::ui;

/** The j.textslider external. */
class j_textslider : public c74::min::object<j_textslider>, public c74::min::ui_operator<160, 22> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::atomic<double> value_{0.0};   /**< The value last given (not limited to the range). */
    std::atomic<bool> over_{false};    /**< Whether the mouse is over the box. */
    bool dragging_ = false;            /**< Whether the mouse button is held after a click on the box. */
    jamoma::SliderEntry entry_;        /**< The keyboard and the number being typed. */
    double anchor_ = 0.0;              /**< The value the drag moves. */
    double last_x_ = 0.0;              /**< Where the pointer was across at the last drag step. */
    double last_y_ = 0.0;              /**< Where the pointer was down at the last drag step. */
    jamoma_max::Alive alive_;          /**< Lets deferred calls see that the object is gone. */
    jamoma_max::Settle settle_;        /**< Redraws once for a burst of values. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms (attributes). */
    explicit j_textslider(const atoms& args = {}) : ui_operator::ui_operator{this, args} {}

    inlet<> input{this, "(int, float) the value; set, bang"};       /**< The inlet. */
    outlet<> out{this, "(float) the value"};                        /**< Outlet 0. */

    // The default of every colour means "follow the Max theme" (see theme_colour); any other value is the user's and is used as it is.
    /** The background colour. */
    attribute<numbers> bgcolor{this, "bgcolor", {0.172, 0.172, 0.172, 1.0}, title{"Background Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.172, 0.172, 0.172, 1.0});
        }}};
    /** The colour of the bar. */
    attribute<numbers> fgcolor{this, "fgcolor", {0.199, 0.347, 0.529, 1.0}, title{"Foreground Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.199, 0.347, 0.529, 1.0});
        }}};
    /** The border colour. */
    attribute<numbers> bordercolor{this, "bordercolor", {0.35, 0.35, 0.35, 1.0}, title{"Border Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.35, 0.35, 0.35, 1.0});
        }}};
    /** The colour of the text. */
    attribute<numbers> textcolor{this, "textcolor", {0.85, 0.85, 0.85, 1.0}, title{"Text Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.85, 0.85, 0.85, 1.0});
        }}};
    /** The colour of the line at the end of the bar. */
    attribute<numbers> knobcolor{this, "knobcolor", {0.594, 0.721, 0.928, 1.0}, title{"Knob Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.594, 0.721, 0.928, 1.0});
        }}};

    /** The range, `low high`; the ends are swapped if the second is smaller. */
    attribute<numbers> range_attribute{this, "range", {0.0, 1.0}, title{"Range"}, setter{MIN_FUNCTION {
        double low = args.empty() ? 0.0 : static_cast<double>(args[0]);
        double high = args.size() < 2 ? 1.0 : static_cast<double>(args[1]);
        if (high < low) {
            std::swap(low, high);
        }
        refresh();
        return {low, high};
    }}};

    /** The text shown. */
    attribute<symbol> text_attribute{this, "text", "textslider", title{"Displayed Text"},
        setter{MIN_FUNCTION { refresh(); return args; }}}; // not named text: Min's ui_operator calls the object's text()

    /** The size of the text and the value. */
    attribute<double> fontsize{this, "fontsize", 12.0, title{"Font Size"},
        setter{MIN_FUNCTION {
            const double size = args.empty() ? 12.0 : static_cast<double>(args[0]);
            refresh();
            return {size >= 1.0 ? size : 12.0};
        }}};

    /** The unit shown after the value. */
    attribute<symbol> unit{this, "unit", "", title{"Displayed Unit"}, setter{MIN_FUNCTION { refresh(); return args; }}};

    /** A symbol put in front of every value that is output (`position 1.4`); empty (the default) for the value alone. */
    attribute<symbol, threadsafe::yes> prepend_symbol{this, "prepend", "", title{"Prepend to Output"}};

    /** `noprepend`: the value is output alone again. */
    message<threadsafe::yes> m_noprepend{this, "noprepend", MIN_FUNCTION {
        prepend_symbol = symbol("");
        return {};
    }};

    /**
     * Gives `prepend` a setter that also takes no value, as an emptied field of the Inspector sends: Min ignores a symbol attribute without a value,
     * so the old one would stay.
     */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        c74::max::t_class* c = args[0];
        auto* attribute_of_class = static_cast<c74::max::t_object*>(c74::max::class_attr_get(c, c74::max::gensym("prepend")));
        if (attribute_of_class != nullptr) {
            c74::max::object_method(attribute_of_class, c74::max::gensym("setmethod"), c74::max::gensym("set"),
                reinterpret_cast<c74::max::method>(set_prepend));
        }
        c74::max::class_addmethod(c, reinterpret_cast<c74::max::method>(key_method), "key", c74::max::A_CANT, 0);
        return {};
    }};

    /** Which movement of the mouse moves the value: horizontal, vertical or both (the larger one). */
    attribute<symbol> tracking{this, "tracking", "horizontal", title{"Mouse Tracking"}, range{"horizontal", "vertical", "both"}};

    /** Whether the value is shown: beside the text, or in its place while the mouse is over a box without room for both. */
    attribute<int> showvalue{this, "showvalue", 1, title{"Show Value"}, style::onoff,
        setter{MIN_FUNCTION { refresh(); return args; }}};

    /** Whether the bar begins at zero instead of at the left, for ranges around zero. */
    attribute<int> fromzero{this, "fromzero", 0, title{"Fill from Zero"}, style::onoff,
        setter{MIN_FUNCTION { refresh(); return args; }}};

    /** The value of Control and a double click. */
    attribute<double> defaultvalue{this, "defaultvalue", 0.0, title{"Default value"}};

    /** A number: kept, output and drawn. */
    message<threadsafe::yes> m_int{this, "int", MIN_FUNCTION {
        give(static_cast<double>(args[0]));
        return {};
    }};
    /** A number: kept, output and drawn. */
    message<threadsafe::yes> m_float{this, "float", MIN_FUNCTION {
        give(static_cast<double>(args[0]));
        return {};
    }};

    /** `set <number>`: the same without output. */
    message<threadsafe::yes> m_set{this, "set", MIN_FUNCTION {
        if (!args.empty()) {
            value_ = static_cast<double>(args[0]);
            refresh();
        }
        return {};
    }};

    /** Outputs the value. */
    message<threadsafe::yes> m_bang{this, "bang", MIN_FUNCTION {
        send_value(value_.load());
        return {};
    }};

    /** Draws the slider. */
    message<> paint{this, "paint", MIN_FUNCTION {
        ui::target t{args};
        draw(t);
        return {};
    }};

    /** A click: takes a number that was being typed, and starts a drag from the value. The value does not move. */
    message<> mousedown{this, "mousedown", MIN_FUNCTION {
        event e{args};
        last_x_ = e.x();
        last_y_ = e.y();
        dragging_ = true;
        commit_entry();
        entry_.focus(); // again, after Return: Max does not say that the box, which kept Max's focus, has it
        redraw();
        anchor_ = std::min(std::max(value_.load(), low()), high());
        return {};
    }};

    /** A drag moves the value. */
    message<> mousedrag{this, "mousedrag", MIN_FUNCTION {
        event e{args};
        const double dx = e.x() - last_x_, dy = e.y() - last_y_;
        last_x_ = e.x();
        last_y_ = e.y();
        const std::string mode = static_cast<symbol>(tracking.get()).c_str();
        const double move = mode == "vertical" ? -dy : (mode == "both" && std::fabs(dy) > std::fabs(dx)) ? -dy : dx;
        const double fineness = e.is_command_key_down() ? 0.8 : e.is_shift_key_down() ? 50.0 : 1.0;
        anchor_ = jamoma::slider_drag(anchor_, move, e.target().width(), low(), high(), fineness);
        give(e.is_command_key_down() ? std::trunc(anchor_) : anchor_);
        return {};
    }};

    /** The button is released: a drag is over. */
    message<> mouseup{this, "mouseup", MIN_FUNCTION {
        dragging_ = false;
        redraw();
        return {};
    }};

    /** Control and a double click give the default value. */
    message<> mousedoubleclick{this, "mousedoubleclick", MIN_FUNCTION {
        event e{args};
        if ((e.modifiers() & c74::max::eControlKey) != 0) {
            anchor_ = static_cast<double>(defaultvalue.get());
            give(anchor_);
        }
        return {};
    }};

    /** The box gets the keyboard (a click in a locked patcher): the frame and the highlight show it. */
    message<> focusgained{this, "focusgained", MIN_FUNCTION {
        entry_.focus();
        redraw();
        return {};
    }};

    /** The keyboard goes elsewhere: a number that was being typed is taken. */
    message<> focuslost{this, "focuslost", MIN_FUNCTION {
        commit_entry();
        entry_.release();
        redraw();
        return {};
    }};

    /** The pointer arrives: a box without room for text and value shows the value. */
    message<> mouseenter{this, "mouseenter", MIN_FUNCTION {
        over_ = true;
        redraw();
        return {};
    }};

    /** The pointer leaves: such a box shows the text again. */
    message<> mouseleave{this, "mouseleave", MIN_FUNCTION {
        over_ = false;
        redraw();
        return {};
    }};

private:
    /**
     * A key while the box has the keyboard. Return and Tab take the number and release the slider; Escape cancels the typing, then releases.
     * @param keycode Max's code of the key. @param character The character it types.
     * @return Whether the slider used the key; Max passes on one that it did not.
     */
    bool key_pressed(long keycode, long character)
    {
        if (!entry_.focused()) {
            return false;
        }
        if (keycode == c74::max::JKEY_RETURN || keycode == c74::max::JKEY_TAB) { // done: the slider lets go of the keys
            commit_entry();
            entry_.release();
            redraw();
            return true;
        }
        if (keycode == c74::max::JKEY_ESC) {
            entry_.escape();
            redraw();
            return true;
        }
        const bool erases = keycode == c74::max::JKEY_BACKSPACE || keycode == c74::max::JKEY_DELETE;
        const bool used = erases ? entry_.erase() : entry_.type(character);
        if (used) {
            redraw();
        }
        return used;
    }

    /** Sets and outputs the number that was being typed, if there is one. */
    void commit_entry()
    {
        if (!entry_.active()) {
            return;
        }
        if (const std::optional<double> v = entry_.commit(low(), high())) {
            anchor_ = *v;
            give(*v);
        } else {
            redraw();
        }
    }

    /**
     * `key` as Max calls it. Min has no message of that name, so maxclass_setup adds it.
     * @param self The object; the patcher view comes second and is not used. @param keycode Max's code. @param modifiers The modifiers. @param character The text.
     * @return 1 if the key was used.
     */
    static long key_method(c74::max::t_object* self, c74::max::t_object* /*view*/, long keycode, long modifiers, long character)
    {
        if ((modifiers & (c74::max::eCommandKey | c74::max::eControlKey)) != 0) {
            return 0; // a shortcut
        }
        return reinterpret_cast<c74::min::minwrap<j_textslider>*>(self)->m_min_object.key_pressed(keycode, character) ? 1 : 0;
    }

    /** @return The low end of the range. */
    double low() { return range_attribute.get().empty() ? 0.0 : range_attribute.get()[0]; }
    /** @return The high end of the range. */
    double high() { return range_attribute.get().size() < 2 ? 1.0 : range_attribute.get()[1]; }

    /** Keeps a value, outputs it and redraws. @param v The value. */
    void give(double v)
    {
        value_ = v;
        send_value(v);
        refresh();
    }

    /**
     * The setter of `prepend` as Max calls it: no value counts as the empty symbol; the rest is Min's own setter.
     * @param self The object. @param attribute_of_class The attribute. @param count The number of values. @param values The values.
     * @return Max's error code.
     */
    static c74::max::t_max_err set_prepend(
        c74::max::t_object* self, c74::max::t_object* attribute_of_class, long count, c74::max::t_atom* values)
    {
        c74::max::t_atom none;
        c74::max::atom_setsym(&none, c74::max::gensym(""));
        return c74::min::min_attr_setter<j_textslider>(reinterpret_cast<c74::min::minwrap<j_textslider>*>(self), attribute_of_class,
            count > 0 ? count : 1, count > 0 ? values : &none);
    }

    /** Outputs a value, after the symbol of `prepend` if there is one. @param v The value. */
    void send_value(double v)
    {
        const symbol first = prepend_symbol.get();
        if (std::string(first.c_str()).empty()) {
            out.send(v);
        } else {
            out.send(first, v);
        }
    }

    /** Asks for a redraw on the main thread (once for a burst of values). */
    void refresh()
    {
        if (c74::min::dummy() || maxobj() == nullptr) {
            return;
        }
        settle_.request(maxobj(), alive_.weak(), [this] { redraw(); });
    }

    /** @param g The graphics context. @param c A colour. */
    static void colour(c74::max::t_jgraphics* g, const jamoma::Rgba& c) { c74::max::jgraphics_set_source_rgba(g, c.r, c.g, c.b, c.a); }

    /**
     * The colour of one part: the attribute if the user set it, else the colour of that part in the current Max theme (the default of the
     * attribute if the theme has none).
     * @param value The attribute. @param fallback Its default. @param theme The name of the theme colour.
     * @param[out] follows Set to true if the colour is automatic (the attribute has its default). @return The colour.
     */
    static jamoma::Rgba theme_colour(const numbers& value, const jamoma::Rgba& fallback, const char* theme, bool& follows)
    {
        const jamoma::Rgba given{value.size() > 0 ? value[0] : fallback.r, value.size() > 1 ? value[1] : fallback.g,
                                 value.size() > 2 ? value[2] : fallback.b, value.size() > 3 ? value[3] : fallback.a};
        const bool is_default = std::fabs(given.r - fallback.r) < 1e-4 && std::fabs(given.g - fallback.g) < 1e-4
                                && std::fabs(given.b - fallback.b) < 1e-4 && std::fabs(given.a - fallback.a) < 1e-4;
        follows = is_default;
        if (!is_default) {
            return given;
        }
        c74::max::t_jrgba on{}, off{};
        if (c74::max::jcolor_getcolor(c74::max::gensym(theme), &on, &off) != 0) {
            return given;
        }
        return {on.red, on.green, on.blue, on.alpha};
    }

    /**
     * @param view The patcher view that is drawn.
     * @return The colours to draw with now: the user's, and for the others the theme's, adjusted to the patcher and so that the text can be read.
     */
    jamoma::SliderColours drawing_colours(c74::max::t_object* view)
    {
        jamoma::SliderColours c;
        jamoma::Adjustable follows;
        c.track = theme_colour(bgcolor.get(), {0.172, 0.172, 0.172, 1.0}, "live_control_bg", follows.track);
        c.bar = theme_colour(fgcolor.get(), {0.199, 0.347, 0.529, 1.0}, "live_selection", follows.bar);
        c.text = theme_colour(textcolor.get(), {0.85, 0.85, 0.85, 1.0}, "live_control_fg", follows.text);
        c.knob = theme_colour(knobcolor.get(), {0.594, 0.721, 0.928, 1.0}, "live_value_bar", follows.knob);
        c.border = theme_colour(bordercolor.get(), {0.35, 0.35, 0.35, 1.0}, "live_control_bg", follows.border);
        c74::max::t_object* patcher = nullptr;
        c74::max::object_obex_lookup(maxobj(), c74::max::gensym("#P"), &patcher);
        const bool locked = view != nullptr && c74::max::object_attr_getlong(view, c74::max::gensym("locked")) != 0;
        const jamoma::Rgba behind
            = jamoma_max::patcher_colour(patcher, locked ? "locked_bgcolor" : "editing_bgcolor", {0.235, 0.235, 0.235, 1.0});
        return jamoma::slider_colours_on(c, follows, behind);
    }

    /** Draws the slider into a target. @param t The target. */
    void draw(ui::target& t)
    {
        c74::max::t_jgraphics* g = t;
        const double w = t.width(), h = t.height();
        const jamoma::SliderColours colours = drawing_colours(t.view());
        colour(g, colours.track);
        c74::max::jgraphics_rectangle(g, 0, 0, w, h);
        c74::max::jgraphics_fill(g);
        colour(g, colours.border);
        c74::max::jgraphics_set_line_width(g, 2.0);
        c74::max::jgraphics_rectangle(g, 0, 0, w, h);
        c74::max::jgraphics_stroke(g);
        const jamoma::SliderBar bar = jamoma::slider_bar(value_.load(), low(), high(), static_cast<int>(fromzero.get()) != 0);
        if (bar.shown && w > 3.0 && h > 2.0) {
            const auto pixel = [w](double place) { return (w - 3.0) * place + 1.0; };
            colour(g, colours.bar);
            c74::max::jgraphics_rectangle(g, pixel(bar.begin), 1.0, pixel(bar.end) - (bar.begin > 0.0 ? pixel(bar.begin) : 0.0), h - 2.0);
            c74::max::jgraphics_fill(g);
            colour(g, colours.knob);
            c74::max::jgraphics_set_line_width(g, 2.0);
            c74::max::jgraphics_move_to(g, pixel(bar.line), 1.0);
            c74::max::jgraphics_line_to(g, pixel(bar.line), h - 1.0);
            c74::max::jgraphics_stroke(g);
        }
        draw_texts(g, w, h, colours);
        if (entry_.focused()) { // the frame that says where the keys go
            colour(g, colours.knob);
            c74::max::jgraphics_set_line_width(g, 2.0);
            c74::max::jgraphics_rectangle(g, 1.0, 1.0, w - 2.0, h - 2.0);
            c74::max::jgraphics_stroke(g);
        }
    }

    /** Draws the text and the value where jamoma::slider_layout puts them; while the box has the keyboard and nothing is typed yet, the value
     * stands on a highlight, as selected text does: typing replaces it. @param g The graphics context. @param w The width of the box.
     * @param h Its height. @param colours The colours. */
    void draw_texts(c74::max::t_jgraphics* g, double w, double h, const jamoma::SliderColours& colours)
    {
        const jamoma::Rgba c = colours.text;
        c74::max::t_jfont* font = c74::max::jfont_create("Arial", c74::max::JGRAPHICS_FONT_SLANT_NORMAL, c74::max::JGRAPHICS_FONT_WEIGHT_NORMAL,
            static_cast<double>(fontsize.get()));
        const std::string name = static_cast<symbol>(text_attribute.get()).c_str();
        const std::string number = entry_.active()
            ? entry_.text() + "|"
            : jamoma::slider_value_text(value_.load(), static_cast<symbol>(unit.get()).c_str());
        const auto width_of = [font](const std::string& s) {
            double width = 0.0, height = 0.0;
            if (!s.empty()) {
                c74::max::jfont_text_measure(font, s.c_str(), &width, &height);
                width = std::ceil(width) + 2.0; // a layout exactly as wide as the text would shorten it
            }
            return width;
        };
        const jamoma::SliderLayout places = jamoma::slider_layout(
            w, width_of(name), width_of(number), static_cast<int>(showvalue.get()) != 0 || entry_.focused(), over_ || dragging_ || entry_.focused());
        const auto write = [&](const std::string& s, double left, double room, int side, const jamoma::Rgba& in) {
            if (s.empty() || room <= 0.0) {
                return;
            }
            const c74::max::t_jrgba ink{in.r, in.g, in.b, in.a};
            c74::max::t_jtextlayout* layout = c74::max::jtextlayout_create();
            c74::max::jtextlayout_settextcolor(layout, const_cast<c74::max::t_jrgba*>(&ink));
            c74::max::jtextlayout_set(layout, s.c_str(), font, left, 0.0, room, h,
                static_cast<c74::max::t_jgraphics_text_justification>(side | c74::max::JGRAPHICS_TEXT_JUSTIFICATION_VCENTERED),
                c74::max::JGRAPHICS_TEXTLAYOUT_USEELLIPSIS);
            c74::max::jtextlayout_draw(layout, g);
            c74::max::jtextlayout_destroy(layout);
        };
        if (places.text) {
            write(name, places.text_left, places.text_width, c74::max::JGRAPHICS_TEXT_JUSTIFICATION_LEFT, c);
        }
        if (places.value) { // alone, the value stands where the text would
            jamoma::Rgba in = c;
            if (entry_.focused() && !entry_.active()) { // nothing typed yet: the highlight says that typing replaces the value
                const double shown = std::min(width_of(number), places.value_width);
                const double left = places.text ? places.value_left + places.value_width - shown : places.value_left;
                const double high = std::min(static_cast<double>(fontsize.get()) + 4.0, h - 4.0);
                colour(g, colours.knob);
                c74::max::jgraphics_rectangle(g, left - 2.0, (h - high) / 2.0, shown + 4.0, high);
                c74::max::jgraphics_fill(g);
                in = jamoma::ink_on(colours.knob);
            }
            write(number, places.value_left, places.value_width,
                places.text ? c74::max::JGRAPHICS_TEXT_JUSTIFICATION_RIGHT : c74::max::JGRAPHICS_TEXT_JUSTIFICATION_LEFT, in);
        }
        c74::max::jfont_destroy(font);
    }
};

MIN_EXTERNAL(j_textslider);
