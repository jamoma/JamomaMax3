// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.ui.cpp
 * @brief j.ui: the panel of a model: its address, its menu and its presets.
 *
 * The panel shows the address of the model it is bound to (the model of its patcher, or the one a j.view in it is bound to), or
 * `waiting for a model:address`. The header is laid out as in the old object (ui_header.hpp): at the far left a circle with a downward triangle opens
 * the menu of the model and its presets; a click on the address next to it opens the menu of the model's class (the models of the same class, which a
 * view can be turned to) and of what is below the model (user-defined and generic parameters, messages and returns); a choice there opens the inspector
 * (through the j.model) and is sent out of the outlet as `model:reference/open <address>`. Initialize Model State, the preset file items (Load / Save Presets File, Edit Presets File, sent to the j.model of the model), Create New Preset (asks for the name; a taken name is numbered, an empty one
 * becomes `preset <n>`; `preset:name <name>` does the same from a patch), Update and Delete Current Preset and the preset names (recall) act on the
 * model directly; the reference, help and internal items are sent to the j.model, which opens the window, and out of the outlet as messages
 * (`model:reference/open`, `model:help/open`, `model:internal/open`) for a patch. Edit Current State opens the state editor of the j.model. Both
 * menus begin with a grey line, the class of the model, which only closes the menu. `menu:list presets|model` answers every line of a menu as
 * `menu:item <text> <enabled>` (with `altered` after it for the current preset once its values were changed; the menu shows a dot there in place of
 * the tick) and `menu:choose presets|model <text>` chooses one. The text is drawn, not edited (Min has no text field). The message `dump` answers
 * `model:address <address>` or `model:waiting`, then
 * `preset:count <n>`, `presets/unsaved <0|1>` (a dot on the menu circle shows it too), `presets <name>...` and `preset:current <name>`, on the outlet; this is what the own test reads.
 *
 * If the outlet feeds an inlet of a subpatcher (a second panel of the view), a round button with a plus sign is shown in the header; a click on it,
 * or the message `panel`, sends `bang` out of the outlet, gives the subpatcher the address of the model as its title and opens it. `dump` then
 * adds `panel 1`. A cord made later shows the button at the next redraw (for instance when the patcher is locked).
 *
 * Colours: a colour attribute that has its default is automatic, so that the panel fits every Max theme (jamoma/readable_colours.hpp, `panel_colours`):
 * a faint grey tint of the patcher with a grey border, a header darker than the panel, the patcher's text colour for the title and the theme's
 * `live_value_bar` for the lit active button, both replaced where they would be hard to see. A colour the user sets is used as it is.
 *
 * A model with audio ports has the parameters `audio/gain`, `audio/mix`, `audio/mute` and `audio/bypass`: for each that exists the header shows,
 * left of the other buttons, a dial (dragged up and down; with shift in small steps) or a button, as the old object did. The messages `gain <dB>`,
 * `mix <percent>`, `mute [0|1]` and `bypass [0|1]` do the same from a patch, and `dump` adds their values.
 *
 * If the model has the parameter `data/active` (the `data` amenity), a round button sits left of the menu arrow: filled while the model is active, a ring while it is
 * not; a click on it switches the parameter. The button follows the parameter (also when something else changes it). `active 0|1` does the same from a patch (no
 * argument: toggle), and `dump` adds `active <0|1>` when the model has the parameter.
 */

#include <algorithm>
#include <array>
#include <cctype>
#include <cmath>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "c74_min.h"

#include "jamoma/data.hpp"
#include "jamoma/explorer.hpp"
#include "jamoma/readable_colours.hpp"
#include "jamoma/receiver.hpp"
#include "jamoma/registry.hpp"
#include "jamoma/ui_grid.hpp"
#include "jamoma/ui_header.hpp"
#include "max_address.hpp"
#include "max_attributes.hpp"
#include "max_context.hpp"

using namespace c74::min;

/** The j.ui external. */
class j_ui : public c74::min::object<j_ui>, public c74::min::ui_operator<300, 70> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::unique_ptr<jamoma::ModelExplorer> explorer_;  /**< What is below the model. */
    jamoma_max::Alive alive_;                          /**< Lets deferred calls see that the object is gone. */
    jamoma_max::ContextWatch watch_;                   /**< Follows the model coming and going. */
    jamoma_max::Settle settle_;                        /**< Redraws once for a burst of attribute changes. */
    std::string model_;                                /**< The address of the model the panel is bound to (empty: waiting). */
    std::unique_ptr<jamoma::Receiver> active_watch_;   /**< Follows `data/active` of the model so that the button shows its value. */
    std::array<std::unique_ptr<jamoma::Receiver>, 7> audio_watches_; /**< Follow the controls of kWatched, in that order. */
    jamoma::HeaderPart dragged_ = jamoma::HeaderPart::Nothing; /**< The dial being dragged. */
    double drag_value_ = 0.0;                          /**< Its value at the last step. */
    double drag_y_ = 0.0;                              /**< The mouse there. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms (attributes). */
    explicit j_ui(const atoms& args = {}) : ui_operator::ui_operator{this, args}
    {
        if (c74::min::dummy()) {
            return; // the instance Min builds during class setup has no Max object
        }
        explorer_ = std::make_unique<jamoma::ModelExplorer>(jamoma::Registry::instance().names(), [this] {
            jamoma_max::defer_call(maxobj(), alive_.weak(), [this] { redraw(); });
        });
        active_watch_ = std::make_unique<jamoma::Receiver>(
            jamoma::Registry::instance().names(), [](const jamoma::Address&) {},
            [this](const jamoma::Value&) { jamoma_max::defer_call(maxobj(), alive_.weak(), [this] { redraw(); }); });
        for (auto& watch : audio_watches_) {
            watch = std::make_unique<jamoma::Receiver>(
                jamoma::Registry::instance().names(), [](const jamoma::Address&) {},
                [this](const jamoma::Value&) { jamoma_max::defer_call(maxobj(), alive_.weak(), [this] { redraw(); }); });
        }
        jamoma_max::defer_call(maxobj(), alive_.weak(), [this] {
            bind();
            watch_.start([this] { bind(); });
            fit_host();
        });
    }

    /** Stops watching before the explorer goes. */
    ~j_ui() override
    {
        watch_.stop();
        active_watch_.reset();
        for (auto& watch : audio_watches_) {
            watch.reset();
        }
        explorer_.reset();
    }

    jamoma_max::dump_outlet out{this, "(anything) menu choices and dump"}; /**< The outlet. */

    // The default of every colour means "automatic" (see drawing_colours); any other value is the user's and is used as it is.
    /** The background colour. */
    attribute<numbers> bgcolor{this, "bgcolor", {0.5, 0.5, 0.5, 0.14}, title{"Background Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.5, 0.5, 0.5, 0.14});
        }}};
    /** The border colour. */
    attribute<numbers> bordercolor{this, "bordercolor", {0.5, 0.5, 0.5, 0.6}, title{"Border Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.5, 0.5, 0.5, 0.6});
        }}};
    /** The colour of the header. */
    attribute<numbers> headercolor{this, "headercolor", {0.3, 0.3, 0.3, 1.0}, title{"Header Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.3, 0.3, 0.3, 1.0});
        }}};
    /** The colour of the text. */
    attribute<numbers> textcolor{this, "textcolor", {0.85, 0.85, 0.85, 1.0}, title{"Text Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.85, 0.85, 0.85, 1.0});
        }}};
    /** The tags of the object (accepted so that old patchers load; no effect). */
    attribute<symbol> tags_attribute{this, "tags", ""}; // not named `tags`: Min's ui_operator calls the object's tags() function
    /** The colour of the highlights. */
    attribute<numbers> highlightcolor{this, "highlightcolor", {0.594, 0.721, 0.928, 1.0}, title{"Highlight Color"}, style::color,
        setter{MIN_FUNCTION {
            refresh();
            return jamoma_max::values_or_default(args, {0.594, 0.721, 0.928, 1.0});
        }}};

    /** Whether the size snaps to the grid of the interface: whole units of 150 pixels across and 35 pixels down (on by default, as in the old object). */
    attribute<int> snap{this, "snap", 1, title{"Snap Size to Grid"}, description{"The size of the object is a whole number of units, 150 pixels wide and 35 pixels high"}, range{0, 1}, style::onoff};

    /** Called by Max when the box is resized: with `snap` on, the size becomes a whole number of units (at least one in each direction). */
    message<> oksize{this, "oksize", MIN_FUNCTION {
        if (static_cast<int>(snap.get()) != 0 && !args.empty()) {
            if (auto* rect = static_cast<c74::max::t_rect*>(static_cast<void*>(args[0])); rect != nullptr) {
                rect->width = jamoma::snap_to_unit(rect->width, jamoma::kUiUnitWidth);
                rect->height = jamoma::snap_to_unit(rect->height, jamoma::kUiUnitHeight);
            }
        }
        atom ok;
        ok = reinterpret_cast<void*>(static_cast<std::intptr_t>(1)); // what Max expects: non-null, the size is accepted
        return {ok};
    }};

    /** Draws the panel. */
    message<> paint{this, "paint", MIN_FUNCTION {
        ui::target t{args};
        draw(t);
        return {};
    }};

    /** A click on the header: the circle or the address opens a menu, the round buttons do what they show. */
    message<> mouseup{this, "mouseup", MIN_FUNCTION {
        event e{args};
        const double width = e.target().width();
        if (width <= kButtonsFrom) {
            return {};
        }
        if (dragged_ != jamoma::HeaderPart::Nothing) {
            dragged_ = jamoma::HeaderPart::Nothing; // the end of a drag is no click
            return {};
        }
        switch (jamoma::header_part(e.x(), e.y(), width, shown_controls())) {
        case jamoma::HeaderPart::PresetMenu: open_menu(Menu::Presets, e); break;
        case jamoma::HeaderPart::ModelMenu: open_menu(Menu::Model, e); break;
        case jamoma::HeaderPart::Active: switch_active(-1); break;
        case jamoma::HeaderPart::Panel: toggle_panel(); break;
        case jamoma::HeaderPart::Mute: set_control("mute", -1.0); break;
        case jamoma::HeaderPart::Bypass: set_control("bypass", -1.0); break;
        case jamoma::HeaderPart::Freeze: set_control("freeze", -1.0); break;
        case jamoma::HeaderPart::Mix: break;  // a dial is dragged, see mousedown
        case jamoma::HeaderPart::Gain: break;
        case jamoma::HeaderPart::Nothing: break;
        }
        return {};
    }};

    /** The press on a dial starts a drag: up raises, one unit a pixel, with shift a fiftieth of it. */
    message<> mousedown{this, "mousedown", MIN_FUNCTION {
        event e{args};
        const double width = e.target().width();
        dragged_ = jamoma::HeaderPart::Nothing;
        if (width <= kButtonsFrom) {
            return {};
        }
        const jamoma::HeaderPart part = jamoma::header_part(e.x(), e.y(), width, shown_controls());
        if (part == jamoma::HeaderPart::Gain || part == jamoma::HeaderPart::Mix) {
            dragged_ = part;
            drag_value_ = control_value(part == jamoma::HeaderPart::Gain ? "gain" : "mix");
            drag_y_ = e.y();
        }
        return {};
    }};

    /** Moves the dial that was pressed. */
    message<> mousedrag{this, "mousedrag", MIN_FUNCTION {
        if (dragged_ == jamoma::HeaderPart::Nothing) {
            return {};
        }
        event e{args};
        const double factor = e.is_shift_key_down() ? 0.02 : 1.0;
        const bool gain = dragged_ == jamoma::HeaderPart::Gain;
        drag_value_ = std::clamp(drag_value_ - (e.y() - drag_y_) * factor, gain ? -96.0 : 0.0, gain ? 12.0 : 100.0);
        drag_y_ = e.y();
        set_control(gain ? "gain" : "mix", drag_value_);
        return {};
    }};

    /** A double click on a dial gives its control the default of the parameter (audio/gain 0 dB, audio/mix 100 percent). */
    message<> mousedoubleclick{this, "mousedoubleclick", MIN_FUNCTION {
        event e{args};
        const double width = e.target().width();
        if (width <= kButtonsFrom) {
            return {};
        }
        const jamoma::HeaderPart part = jamoma::header_part(e.x(), e.y(), width, shown_controls());
        if (part != jamoma::HeaderPart::Gain && part != jamoma::HeaderPart::Mix) {
            return {};
        }
        const char* name = part == jamoma::HeaderPart::Gain ? "gain" : "mix";
        const jamoma::Data* data = audio_data(name);
        const jamoma::Value value = data != nullptr ? data->default_value() : jamoma::Value{};
        if (!value.empty()) {
            drag_value_ = value[0].as_double(); // a drag that goes on starts from there
            set_control(name, drag_value_);
        }
        return {};
    }};

    /** `gain <dB>`: sets the model's audio/gain, as dragging its dial does. */
    message<> m_gain{this, "gain", MIN_FUNCTION {
        if (!args.empty()) {
            set_control("gain", static_cast<double>(args[0]));
        }
        return {};
    }};
    /** `mix <percent>`: sets audio/mix. */
    message<> m_mix{this, "mix", MIN_FUNCTION {
        if (!args.empty()) {
            set_control("mix", static_cast<double>(args[0]));
        }
        return {};
    }};
    /** `mute [0|1]`: sets audio/mute (no argument: the other way round). */
    message<> m_mute{this, "mute", MIN_FUNCTION {
        set_control("mute", args.empty() ? -1.0 : (static_cast<double>(args[0]) != 0.0 ? 1.0 : 0.0));
        return {};
    }};
    /** `freeze [0|1]`: sets video/freeze (no argument: the other way round). */
    message<> m_freeze{this, "freeze", MIN_FUNCTION {
        set_control("freeze", args.empty() ? -1.0 : (static_cast<double>(args[0]) != 0.0 ? 1.0 : 0.0));
        return {};
    }};
    /** `bypass [0|1]`: sets audio/bypass (no argument: the other way round). */
    message<> m_bypass{this, "bypass", MIN_FUNCTION {
        set_control("bypass", args.empty() ? -1.0 : (static_cast<double>(args[0]) != 0.0 ? 1.0 : 0.0));
        return {};
    }};

    /** `menu:list presets|model`: answers `menu:item <text> <enabled>` for every line of the menu (a separator is `-`). */
    message<> menu_list{this, "menu:list", MIN_FUNCTION {
        if (args.empty()) {
            return {};
        }
        for (const Line& line : menu_lines(menu_named(args[0]))) {
            c74::max::t_atom a[3];
            c74::max::atom_setsym(&a[0], c74::max::gensym(line.text.empty() ? "-" : line.text.c_str()));
            c74::max::atom_setlong(&a[1], line.action ? 1 : 0);
            c74::max::atom_setsym(&a[2], c74::max::gensym("altered"));
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("menu:item"), line.altered ? 3 : 2, a);
        }
        return {};
    }};

    /** `menu:choose presets|model <text>`: does what choosing the line with that text does (nothing for a grey or unknown one). */
    message<> menu_choose{this, "menu:choose", MIN_FUNCTION {
        if (args.size() < 2) {
            return {};
        }
        const std::string text = static_cast<symbol>(args[1]).c_str();
        for (const Line& line : menu_lines(menu_named(args[0]))) {
            if (line.text == text && line.action) {
                line.action();
                redraw();
                break;
            }
        }
        return {};
    }};

    /** `active [0|1]`: switches the model on or off through its parameter `data/active` (no argument: the other way round). Does nothing without the parameter. */
    message<> active{this, "active", MIN_FUNCTION {
        switch_active(args.empty() ? -1 : (static_cast<double>(args[0]) != 0.0 ? 1 : 0));
        return {};
    }};

    /** `panel`: what a click on the panel button does (open, or close if open); nothing if the outlet feeds no subpatcher. */
    message<> panel{this, "panel", MIN_FUNCTION {
        toggle_panel();
        return {};
    }};

    /** `preset:name <name>`: creates a preset of that name (see the file description); nothing without a name. */
    message<> preset_name{this, "preset:name", MIN_FUNCTION {
        if (args.empty()) {
            return {};
        }
        std::string wanted;
        for (const atom& a : args) {
            const std::string word = a.type() == message_type::int_argument     ? std::to_string(static_cast<long long>(a))
                                     : a.type() == message_type::float_argument ? std::to_string(static_cast<double>(a))
                                                                                : std::string(static_cast<symbol>(a).c_str());
            wanted += (wanted.empty() ? "" : " ") + word;
        }
        create_preset(wanted);
        return {};
    }};

    /** Answers the state on the outlet (see the file description). */
    message<> dump{this, "dump", MIN_FUNCTION {
        report();
        return {};
    }};

    /** Class setup: nothing to add. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION { return {}; }};

private:
    /** Looks now and then whether the window of the second panel was opened or closed, however that happened, and draws the button anew. */
    timer<timer_options::defer_delivery> window_watch_{this, MIN_FUNCTION {
        const bool open = panel_open();
        if (open != shown_open_) {
            redraw();
        }
        window_watch_.delay(kWindowWatchMs);
        return {};
    }};
    bool watching_ = false;   /**< Whether window_watch_ runs (it starts when the panel is first drawn with a second panel). */
    std::shared_ptr<void> presets_watch_; /**< Redraws the mark when the presets of the model change. */
    bool shown_open_ = false; /**< Whether the button was last drawn as open. */

    static constexpr double kWindowWatchMs = 250.0; /**< How often the window of the second panel is looked at. */
    static constexpr double kHeader = jamoma::kHeaderHeight; /**< The height of the header. */
    static constexpr double kButtonsFrom = 40.0; /**< A panel narrower than this shows nothing in its header. */
    static constexpr double kActiveRadius = 6.5; /**< The radius of the active button. */
    static constexpr const char* kAudio[5] = {"gain", "mix", "mute", "freeze", "bypass"}; /**< The controls of audio and video. */
    /** The parameters the header follows. */
    static constexpr const char* kWatched[7] = {"audio/gain", "audio/mix", "audio/mute", "audio/bypass", "video/mute", "video/freeze", "video/bypass"};

    /** Asks for a redraw once the new value of an attribute is stored (Max itself redraws only for some colour attributes). */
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
     * @param value A colour attribute. @param fallback Its default.
     * @param[out] chosen Set to true if the value is not the default, i.e. the user's. @return The colour of the attribute.
     */
    static jamoma::Rgba attribute_colour(const numbers& value, const jamoma::Rgba& fallback, bool& chosen)
    {
        const jamoma::Rgba given{value.size() > 0 ? value[0] : fallback.r, value.size() > 1 ? value[1] : fallback.g,
                                 value.size() > 2 ? value[2] : fallback.b, value.size() > 3 ? value[3] : fallback.a};
        chosen = std::fabs(given.r - fallback.r) >= 1e-4 || std::fabs(given.g - fallback.g) >= 1e-4
                 || std::fabs(given.b - fallback.b) >= 1e-4 || std::fabs(given.a - fallback.a) >= 1e-4;
        return given;
    }

    /** @return A colour of the current Max theme. @param name Its name. @param fallback Used if the theme has none. */
    static jamoma::Rgba theme_colour(const char* name, const jamoma::Rgba& fallback)
    {
        c74::max::t_jrgba on{}, off{};
        if (c74::max::jcolor_getcolor(c74::max::gensym(name), &on, &off) != 0) {
            return fallback;
        }
        return {on.red, on.green, on.blue, on.alpha};
    }

    /** @return The patcher the panel is in, or null. */
    c74::max::t_object* own_patcher() const
    {
        c74::max::t_object* patcher = nullptr;
        c74::max::object_obex_lookup(const_cast<c74::max::t_object*>(static_cast<const c74::max::t_object*>(maxobj())), c74::max::gensym("#P"), &patcher);
        return patcher;
    }

    /**
     * @param view The patcher view that is drawn.
     * @return The colours to draw with now: the user's, and for the others those derived from the patcher and the Max theme.
     */
    jamoma::PanelColours drawing_colours(c74::max::t_object* view)
    {
        jamoma::PanelColours given;
        jamoma::PanelChosen chosen;
        given.panel = attribute_colour(bgcolor.get(), {0.5, 0.5, 0.5, 0.14}, chosen.panel);
        given.border = attribute_colour(bordercolor.get(), {0.5, 0.5, 0.5, 0.6}, chosen.border);
        given.header = attribute_colour(headercolor.get(), {0.3, 0.3, 0.3, 1.0}, chosen.header);
        given.text = attribute_colour(textcolor.get(), {0.85, 0.85, 0.85, 1.0}, chosen.text);
        given.highlight = attribute_colour(highlightcolor.get(), {0.594, 0.721, 0.928, 1.0}, chosen.highlight);
        c74::max::t_object* patcher = own_patcher();
        const bool locked = view != nullptr && c74::max::object_attr_getlong(view, c74::max::gensym("locked")) != 0;
        const jamoma::PanelSurroundings around{
            jamoma_max::patcher_colour(patcher, locked ? "locked_bgcolor" : "editing_bgcolor", {0.235, 0.235, 0.235, 1.0}),
            jamoma_max::patcher_colour(patcher, "textcolor", {0.85, 0.85, 0.85, 1.0}),
            theme_colour("live_value_bar", {0.594, 0.721, 0.928, 1.0})};
        return jamoma::panel_colours(given, chosen, around);
    }

    /** Looks for the model again and points the explorer at it. */
    void bind()
    {
        const std::optional<std::string> now = jamoma_max::bound_model_address(maxobj());
        const std::string address = now ? *now : std::string();
        if (address != model_) {
            model_ = address;
            if (explorer_) {
                explorer_->set_model(address.empty() ? jamoma::Address() : jamoma::Address::parse(address));
            }
            if (active_watch_) {
                active_watch_->set_address(address.empty() ? jamoma::Address() : jamoma::Address::parse(address + "/data/active"));
            }
            for (std::size_t i = 0; i < audio_watches_.size(); ++i) {
                if (audio_watches_[i]) {
                    audio_watches_[i]->set_address(address.empty() ? jamoma::Address() : jamoma::Address::parse(address + "/" + kWatched[i]));
                }
            }
        }
        // the model may be another object at the same address: watch its presets afresh
        presets_watch_.reset();
        if (jamoma::Model* m = model()) {
            presets_watch_ = m->presets().observe([this] { jamoma_max::defer_call(maxobj(), alive_.weak(), [this] { redraw(); }); });
        }
        redraw();
    }

    /** @return The parameter `data/active` of the model, or null if there is none. */
    jamoma::Data* active_data() const
    {
        if (model_.empty()) {
            return nullptr;
        }
        jamoma::Node* node = jamoma::Registry::instance().names().lookup(jamoma::Address::parse(model_ + "/data/active"));
        auto* data = node != nullptr ? dynamic_cast<jamoma::Data*>(node->object()) : nullptr;
        return data != nullptr && data->service() == jamoma::Service::Parameter ? data : nullptr;
    }

    /** @param name A control: gain, mix, mute, freeze or bypass. @return The parameter `audio/<name>` of the model, else `video/<name>`, or null. */
    jamoma::Data* audio_data(const char* name) const
    {
        if (model_.empty()) {
            return nullptr;
        }
        for (const char* medium : {"/audio/", "/video/"}) {
            jamoma::Node* node = jamoma::Registry::instance().names().lookup(jamoma::Address::parse(model_ + medium + name));
            auto* data = node != nullptr ? dynamic_cast<jamoma::Data*>(node->object()) : nullptr;
            // A model may have a message or return of the same name (output~ has audio/active): only the parameters are controls.
            if (data != nullptr && data->service() == jamoma::Service::Parameter) {
                return data;
            }
        }
        return nullptr;
    }

    /** @param name A control. @return Its value as a number, 0 without it. */
    double control_value(const char* name) const
    {
        const jamoma::Data* data = audio_data(name);
        const jamoma::Value v = data != nullptr ? data->value() : jamoma::Value{};
        return v.empty() ? 0.0 : v[0].as_double();
    }

    /** Sets a control. @param name The control. @param value The value; for mute and bypass -1 means the other way round. */
    void set_control(const std::string& name, double value)
    {
        jamoma::Data* data = audio_data(name.c_str());
        if (data == nullptr) {
            return;
        }
        jamoma::Value v;
        if (name == "mute" || name == "freeze" || name == "bypass") {
            v.emplace_back(static_cast<std::int64_t>(value < 0.0 ? (control_value(name.c_str()) != 0.0 ? 0 : 1) : (value != 0.0 ? 1 : 0)));
        } else {
            v.emplace_back(value);
        }
        data->command(v);
        redraw();
    }

    /** @return The controls to show at the right end of the header. */
    jamoma::HeaderControls shown_controls() const
    {
        return {audio_data("gain") != nullptr, audio_data("mix") != nullptr, audio_data("mute") != nullptr, audio_data("bypass") != nullptr,
                active_data() != nullptr, panel_patcher() != nullptr, audio_data("freeze") != nullptr};
    }

    /** Draws the dials and buttons of the audio controls. @param g The graphics context. @param w The width. @param colours The colours of the panel. */
    void draw_audio(c74::max::t_jgraphics* g, double w, const jamoma::PanelColours& colours)
    {
        const jamoma::HeaderControls shown = shown_controls();
        const double y = kHeader / 2.0;
        const double pi = std::acos(-1.0);
        const auto dial = [&](jamoma::HeaderPart part, double turn, const jamoma::Rgba& fill, const jamoma::Rgba& ring) {
            const double x = jamoma::control_x(w, shown, part);
            c74::max::jgraphics_set_line_width(g, 1.5);
            colour(g, colours.panel);
            c74::max::jgraphics_arc(g, x, y, kActiveRadius, 0.0, JGRAPHICS_2PI);
            c74::max::jgraphics_fill(g);
            colour(g, colours.text);
            c74::max::jgraphics_arc(g, x, y, kActiveRadius, 0.0, JGRAPHICS_2PI);
            c74::max::jgraphics_stroke(g);
            colour(g, fill);
            c74::max::jgraphics_arc(g, x, y, kActiveRadius, pi / 2.0, pi / 2.0 + 2.0 * pi * turn);
            c74::max::jgraphics_line_to(g, x, y);
            c74::max::jgraphics_close_path(g);
            c74::max::jgraphics_fill(g);
            colour(g, ring);
            c74::max::jgraphics_arc(g, x, y, kActiveRadius, pi / 2.0, pi / 2.0 + 2.0 * pi * turn);
            c74::max::jgraphics_line_to(g, x, y);
            c74::max::jgraphics_stroke(g);
            c74::max::jgraphics_arc(g, x, y, 1.5, 0.0, JGRAPHICS_2PI);
            c74::max::jgraphics_fill(g);
        };
        const auto button = [&](jamoma::HeaderPart part, bool on, const jamoma::Rgba& lit, const jamoma::Rgba& on_lit, const char* letter, double offset) {
            const double x = jamoma::control_x(w, shown, part);
            c74::max::jgraphics_set_line_width(g, 1.5);
            colour(g, on ? lit : colours.panel);
            c74::max::jgraphics_arc(g, x, y, kActiveRadius, 0.0, JGRAPHICS_2PI);
            c74::max::jgraphics_fill(g);
            colour(g, colours.text);
            c74::max::jgraphics_arc(g, x, y, kActiveRadius, 0.0, JGRAPHICS_2PI);
            c74::max::jgraphics_stroke(g);
            colour(g, on ? on_lit : colours.text);
            c74::max::jgraphics_select_font_face(g, "Arial", c74::max::JGRAPHICS_FONT_SLANT_NORMAL, c74::max::JGRAPHICS_FONT_WEIGHT_BOLD);
            c74::max::jgraphics_set_font_size(g, 9.0);
            c74::max::jgraphics_move_to(g, x - offset, y + 3.0);
            c74::max::jgraphics_show_text(g, letter);
        };
        if (shown.gain) { // the old dial: -96 to 12 dB over a whole turn
            const double gain = std::clamp(control_value("gain"), -96.0, 12.0);
            dial(jamoma::HeaderPart::Gain, 1.0 + (gain - 12.0) / 108.0, {0.05, 0.4, 0.05, 1.0}, {0.25, 0.75, 0.25, 1.0});
        }
        if (shown.mix) {
            dial(jamoma::HeaderPart::Mix, std::clamp(control_value("mix"), 0.0, 100.0) / 100.0, {0.1, 0.1, 0.5, 1.0}, {0.45, 0.45, 1.0, 1.0});
        }
        if (shown.mute) {
            // a strong red with a white letter: the old dark red was faint on a dark header, and its letter dark in a light theme
            button(jamoma::HeaderPart::Mute, control_value("mute") != 0.0, {0.85, 0.2, 0.18, 1.0}, {1.0, 1.0, 1.0, 1.0}, "m", 3.8);
        }
        if (shown.freeze) {
            button(jamoma::HeaderPart::Freeze, control_value("freeze") != 0.0, {0.2, 0.5, 0.9, 1.0}, {1.0, 1.0, 1.0, 1.0}, "f", 1.6);
        }
        if (shown.bypass) {
            // amber with a black letter: the old dark blue could hardly be told from a dark header
            button(jamoma::HeaderPart::Bypass, control_value("bypass") != 0.0, {0.95, 0.65, 0.1, 1.0}, {0.0, 0.0, 0.0, 1.0}, "b", 2.6);
        }
    }

    /** @return True if the model is active (it has `data/active` and its value is not zero). */
    bool is_active() const
    {
        const jamoma::Data* data = active_data();
        if (data == nullptr) {
            return false;
        }
        const jamoma::Value v = data->value();
        return !v.empty() && ((v[0].is_int() && v[0].as_int() != 0) || (v[0].is_float() && v[0].as_double() != 0.0));
    }

    /** Switches the model on or off. @param to 1 on, 0 off, -1 the other way round. */
    void switch_active(int to)
    {
        jamoma::Data* data = active_data();
        if (data == nullptr) {
            return;
        }
        jamoma::Value v;
        v.emplace_back(static_cast<std::int64_t>(to < 0 ? (is_active() ? 0 : 1) : to));
        data->command(v);
        redraw();
    }

    /** @return The subpatcher an inlet of which the outlet feeds (the second panel), or null. */
    c74::max::t_object* panel_patcher() const
    {
        c74::max::t_object* patcher = own_patcher();
        if (patcher == nullptr) {
            return nullptr;
        }
        const void* self = maxobj();
        for (c74::max::t_object* line = c74::max::jpatcher_get_firstline(patcher); line != nullptr; line = c74::max::jpatchline_get_nextline(line)) {
            c74::max::t_object* from = c74::max::jpatchline_get_box1(line);
            c74::max::t_object* to = c74::max::jpatchline_get_box2(line);
            if (from == nullptr || to == nullptr || c74::max::jbox_get_object(from) != self) {
                continue;
            }
            c74::max::t_object* target = c74::max::jbox_get_object(to);
            if (target != nullptr
                && (c74::max::object_classname(target) == c74::max::gensym("jpatcher") || c74::max::object_classname(target) == c74::max::gensym("patcher"))) {
                return target;
            }
        }
        return nullptr;
    }

    /**
     * Fits the window of a view to the panel in it (its first j.ui, as placed in the presentation if the view opens in it): nothing to the right of
     * the panel or below it. The window stays where it is, and the patcher does not count as changed, so the saved size is not touched.
     * @param view The patcher of the view.
     */
    static void fit_window(c74::max::t_object* view)
    {
        const bool presentation = c74::max::object_attr_getlong(view, c74::max::gensym("openinpresentation")) != 0;
        for (c74::max::t_object* box = c74::max::jpatcher_get_firstobject(view); box != nullptr; box = c74::max::jbox_get_nextobject(box)) {
            if (c74::max::jbox_get_maxclass(box) != c74::max::gensym("j.ui")) {
                continue;
            }
            c74::max::t_rect panel{}, window{};
            if (presentation) {
                c74::max::jbox_get_presentation_rect(box, &panel);
            } else {
                c74::max::jbox_get_patching_rect(box, &panel);
            }
            if (panel.width <= 0 || panel.height <= 0 || c74::max::jpatcher_get_rect(view, &window) != 0) {
                return;
            }
            window.width = panel.x + panel.width;
            window.height = panel.y + panel.height;
            const char changed = c74::max::jpatcher_get_dirty(view);
            c74::max::jpatcher_set_rect(view, &window);
            c74::max::jpatcher_set_dirty(view, changed);
            return;
        }
    }

    /**
     * @param patcher A patcher. @param kind `.view` or `.module`.
     * @return The name of the patcher's file up to that ending, which may be followed by one more word (`.view.large`), or nothing if it is a file
     *         of another kind.
     */
    static std::optional<std::string> name_as(const c74::max::t_object* patcher, const std::string& kind)
    {
        c74::max::t_symbol* s = c74::max::jpatcher_get_name(const_cast<c74::max::t_object*>(patcher));
        std::string name = s != nullptr && s->s_name != nullptr ? s->s_name : "";
        const std::string suffix = ".maxpat";
        if (name.size() > suffix.size() && name.compare(name.size() - suffix.size(), suffix.size(), suffix) == 0) {
            name.erase(name.size() - suffix.size());
        }
        const std::size_t at = name.rfind(kind);
        if (at == std::string::npos || at == 0) {
            return std::nullopt;
        }
        const std::string rest = name.substr(at + kind.size());
        if (!rest.empty() && (rest.size() < 2 || rest.front() != '.' || rest.find('.', 1) != std::string::npos)) {
            return std::nullopt;
        }
        return name.substr(0, at);
    }

    /** @param patcher A patcher. @return The box of its first j.ui, or null. */
    static c74::max::t_object* first_panel(c74::max::t_object* patcher)
    {
        for (c74::max::t_object* box = c74::max::jpatcher_get_firstobject(patcher); box != nullptr; box = c74::max::jbox_get_nextobject(box)) {
            if (c74::max::jbox_get_maxclass(box) == c74::max::gensym("j.ui")) {
                return box;
            }
        }
        return nullptr;
    }

    /**
     * Gives what hosts a view or module the size of its panel: the bpatcher it is shown in, or the window of the object box that loaded it. A patcher
     * opened by itself is left alone, and nothing counts as changed afterwards.
     * @param patcher The patcher of the view or module. @param title The title of the window of an object box.
     * @param width The width to give. @param height The height to give.
     */
    static void size_host(c74::max::t_object* patcher, const std::string& title, double width, double height)
    {
        auto* box = static_cast<c74::max::t_object*>(c74::max::object_attr_getobj(patcher, c74::max::gensym("box")));
        auto* outer = const_cast<c74::max::t_object*>(static_cast<const c74::max::t_object*>(jamoma_max::parent_patcher(patcher)));
        if (box == nullptr || outer == nullptr) {
            return;
        }
        const char outer_changed = c74::max::jpatcher_get_dirty(outer);
        const char changed = c74::max::jpatcher_get_dirty(patcher);
        if (c74::max::object_classname(box) == c74::max::gensym("bpatcher")) {
            c74::max::t_rect rect{};
            c74::max::jbox_get_patching_rect(box, &rect);
            rect.width = width;
            rect.height = height;
            c74::max::jbox_set_patching_rect(box, &rect);
            if (c74::max::object_attr_getlong(box, c74::max::gensym("presentation")) != 0) {
                c74::max::jbox_get_presentation_rect(box, &rect);
                rect.width = width;
                rect.height = height;
                c74::max::jbox_set_presentation_rect(box, &rect);
            }
        } else {
            c74::max::t_rect window{};
            if (c74::max::jpatcher_get_rect(patcher, &window) == 0) {
                window.width = width;
                window.height = height;
                c74::max::object_attr_setlong(patcher, c74::max::gensym("toolbarvisible"), 0);
                c74::max::object_attr_setlong(patcher, c74::max::gensym("enablehscroll"), 0);
                c74::max::object_attr_setlong(patcher, c74::max::gensym("enablevscroll"), 0);
                c74::max::jpatcher_set_rect(patcher, &window);
                c74::max::object_attr_setsym(patcher, c74::max::gensym("title"), c74::max::gensym(title.c_str()));
                for (const char* flag : {"nogrow", "nozoom"}) {
                    c74::max::t_atom a[2];
                    c74::max::atom_setsym(a, c74::max::gensym("flags"));
                    c74::max::atom_setsym(a + 1, c74::max::gensym(flag));
                    c74::max::object_method_typed(patcher, c74::max::gensym("window"), 2, a, nullptr);
                }
                c74::max::t_atom exec;
                c74::max::atom_setsym(&exec, c74::max::gensym("exec"));
                c74::max::object_method_typed(patcher, c74::max::gensym("window"), 1, &exec, nullptr);
            }
        }
        c74::max::jpatcher_set_dirty(patcher, changed);
        c74::max::jpatcher_set_dirty(outer, outer_changed);
    }

    /**
     * Once loaded: if this is the first panel of a view or module, gives what hosts that view or module the size of the panel, as the old j.ui did. A view
     * in a bpatcher of a module that has no panel of its own sizes what hosts the module too.
     */
    void fit_host()
    {
        c74::max::t_object* patcher = own_patcher();
        if (patcher == nullptr) {
            return;
        }
        std::optional<std::string> name = name_as(patcher, ".view");
        if (!name) {
            name = name_as(patcher, ".module");
        }
        c74::max::t_object* box = first_panel(patcher);
        if (!name || box == nullptr || c74::max::jbox_get_object(box) != reinterpret_cast<c74::max::t_object*>(maxobj())) {
            return;
        }
        c74::max::t_rect panel{};
        if (c74::max::object_attr_getlong(patcher, c74::max::gensym("openinpresentation")) != 0) {
            c74::max::jbox_get_presentation_rect(box, &panel);
        } else {
            c74::max::jbox_get_patching_rect(box, &panel);
            panel.x = panel.y = 0;
        }
        if (panel.width <= 0 || panel.height <= 0) {
            return;
        }
        const double width = panel.x + panel.width;
        const double height = panel.y + panel.height;
        size_host(patcher, *name, width, height);
        auto* outer = const_cast<c74::max::t_object*>(static_cast<const c74::max::t_object*>(jamoma_max::parent_patcher(patcher)));
        auto* host = static_cast<c74::max::t_object*>(c74::max::object_attr_getobj(patcher, c74::max::gensym("box")));
        if (outer == nullptr || host == nullptr || c74::max::object_classname(host) != c74::max::gensym("bpatcher") || first_panel(outer) != nullptr) {
            return;
        }
        if (const std::optional<std::string> module = name_as(outer, ".module")) {
            size_host(outer, *module, width, height);
        }
    }

    /** @return Whether a window shows the second panel (opened by the button or in any other way). */
    bool panel_open() const
    {
        c74::max::t_object* second = panel_patcher();
        if (second == nullptr) {
            return false;
        }
        for (c74::max::t_object* view = c74::max::jpatcher_get_firstview(second); view != nullptr; view = c74::max::patcherview_get_nextview(view)) {
            if (c74::max::patcherview_get_visible(view) != 0) { // a closed window may keep its view, hidden
                return true;
            }
        }
        return false;
    }

    /** What the button of the second panel does: closes its window if it is open, else opens it. */
    void toggle_panel()
    {
        if (panel_open()) {
            c74::max::object_method(panel_patcher(), c74::max::gensym("wclose"));
            redraw();
            return;
        }
        open_panel();
    }

    /**
     * Sends `bang` (so that the patch can prepare) and opens the second panel, titled with the address of the model. A second panel that is a view
     * is titled with the model that view is bound to, and its window fitted to its panel.
     */
    void open_panel()
    {
        if (panel_patcher() == nullptr) {
            return;
        }
        const std::weak_ptr<int> alive = alive_.weak();
        c74::max::outlet_bang(out.max_outlet());
        if (alive.expired()) {
            return; // the bang led to this object being deleted
        }
        c74::max::t_object* second = panel_patcher(); // the bang may have changed the patcher
        if (second == nullptr) {
            return;
        }
        const bool is_view = jamoma::Registry::instance().views().find(second).has_value();
        std::string title = model_;
        if (is_view) {
            title = jamoma_max::view_model_address(second).value_or(model_);
        }
        if (!title.empty()) {
            c74::max::object_attr_setsym(second, c74::max::gensym("title"), c74::max::gensym(title.c_str()));
        }
        if (is_view) {
            fit_window(second);
        }
        c74::max::object_method(second, c74::max::gensym("vis"));
        redraw();
    }

    /** Creates a preset of the model with the wanted name, or one that is free. @param wanted The name asked for. */
    void create_preset(const std::string& wanted)
    {
        if (jamoma::Model* m = model()) {
            m->presets().new_preset(m->presets().unused_name(wanted));
            redraw();
        }
    }

    /** @return The model the panel is bound to, or null. */
    jamoma::Model* model() const
    {
        if (model_.empty()) {
            return nullptr;
        }
        jamoma::Node* node = jamoma::Registry::instance().names().lookup(jamoma::Address::parse(model_));
        return node != nullptr ? dynamic_cast<jamoma::Model*>(node->object()) : nullptr;
    }

    /** Draws the panel into a target. @param t The target. */
    void draw(ui::target& t)
    {
        c74::max::t_jgraphics* g = t;
        const double w = t.width();
        const double h = t.height();
        const jamoma::PanelColours colours = drawing_colours(t.view());
        colour(g, colours.panel);
        c74::max::jgraphics_rectangle(g, 0, 0, w, h);
        c74::max::jgraphics_fill(g);
        if (w >= 40 && h >= 2 * kHeader / 2) {
            colour(g, colours.header);
            c74::max::jgraphics_rectangle(g, 0, 0, w, h < kHeader ? h : kHeader);
            c74::max::jgraphics_fill(g);
            colour(g, colours.text);
            c74::max::jgraphics_select_font_face(g, "Arial", c74::max::JGRAPHICS_FONT_SLANT_NORMAL, c74::max::JGRAPHICS_FONT_WEIGHT_NORMAL);
            c74::max::jgraphics_set_font_size(g, 12.0);
            const std::string title = model_.empty() ? "waiting for a model:address" : model_;
            c74::max::jgraphics_move_to(g, jamoma::kHeaderAddressX + 2.0, 14.0);
            c74::max::jgraphics_show_text(g, title.c_str());
            { // the menu of the model and its presets: a circle with a downward triangle, as in the old object
                c74::max::jgraphics_arc(g, 9.5, kHeader / 2.0, kActiveRadius, 0.0, JGRAPHICS_2PI);
                c74::max::jgraphics_fill(g);
                colour(g, colours.header);
                c74::max::jgraphics_move_to(g, 5.5, kHeader / 2.0 - 2.0);
                c74::max::jgraphics_line_to(g, 13.5, kHeader / 2.0 - 2.0);
                c74::max::jgraphics_line_to(g, 9.5, kHeader / 2.0 + 4.0);
                c74::max::jgraphics_close_path(g);
                c74::max::jgraphics_fill(g);
                if (jamoma::Model* now = model(); now != nullptr && now->presets().unsaved()) { // a dot: the presets are not in the file
                    colour(g, {1.0, 0.6, 0.15, 1.0});
                    c74::max::jgraphics_arc(g, jamoma::kUnsavedMarkX, jamoma::kUnsavedMarkY, jamoma::kUnsavedMarkRadius, 0.0, JGRAPHICS_2PI);
                    c74::max::jgraphics_fill(g);
                }
            }
            {
                // a round button with a letter or sign, as those of the audio controls: a ring, filled with the highlight while on
                const auto round_button = [&](double x, bool on, const auto& sign) {
                    const double y = kHeader / 2.0;
                    c74::max::jgraphics_set_line_width(g, 1.5);
                    colour(g, on ? colours.highlight : colours.header);
                    c74::max::jgraphics_arc(g, x, y, kActiveRadius, 0.0, JGRAPHICS_2PI);
                    c74::max::jgraphics_fill(g);
                    colour(g, colours.text); // the ring of every button of the header, on or off
                    c74::max::jgraphics_arc(g, x, y, kActiveRadius, 0.0, JGRAPHICS_2PI);
                    c74::max::jgraphics_stroke(g);
                    colour(g, on ? colours.header : colours.text); // the header colour can be seen on the highlight
                    sign(x, y);
                };
                if (panel_patcher() != nullptr) { // the button of the second panel: a plus sign, lit while its window is open
                    shown_open_ = panel_open();
                    if (!watching_) {
                        watching_ = true;
                        window_watch_.delay(kWindowWatchMs);
                    }
                    round_button(jamoma::control_x(w, shown_controls(), jamoma::HeaderPart::Panel), shown_open_, [&](double x, double y) {
                        c74::max::jgraphics_move_to(g, x - 3.5, y);
                        c74::max::jgraphics_line_to(g, x + 3.5, y);
                        c74::max::jgraphics_move_to(g, x, y - 3.5);
                        c74::max::jgraphics_line_to(g, x, y + 3.5);
                        c74::max::jgraphics_stroke(g);
                    });
                }
                if (active_data() != nullptr) { // the active button, lit while the model is on
                    round_button(jamoma::control_x(w, shown_controls(), jamoma::HeaderPart::Active), is_active(), [&](double x, double y) {
                        c74::max::jgraphics_select_font_face(g, "Arial", c74::max::JGRAPHICS_FONT_SLANT_NORMAL, c74::max::JGRAPHICS_FONT_WEIGHT_BOLD);
                        c74::max::jgraphics_set_font_size(g, 9.0);
                        c74::max::jgraphics_move_to(g, x - 2.6, y + 3.0);
                        c74::max::jgraphics_show_text(g, "a");
                    });
                }
            }
        }
        if (w >= kButtonsFrom && !model_.empty()) {
            draw_audio(g, w, colours);
        }
        colour(g, colours.border);
        c74::max::jgraphics_set_line_width(g, 1.0);
        c74::max::jgraphics_rectangle(g, 0.5, 0.5, w - 1.0, h - 1.0);
        c74::max::jgraphics_stroke(g);
    }

    /**
     * Shows a menu with its top left corner at the top of the panel, as the old object did.
     * @param menu The menu. @param view The patcher view that was clicked. @param from_left How far right of the panel's left edge. @return The chosen item, or 0.
     */
    int popup_at_top(c74::max::t_jpopupmenu* menu, c74::max::t_object* view, double from_left)
    {
        c74::max::t_rect rect{};
        c74::max::jbox_get_rect_for_view(maxobj(), view, &rect);
        long x = 0, y = 0;
        const c74::max::t_symbol* to_screen = c74::max::gensym("canvastoscreen");
        const auto convert = reinterpret_cast<void (*)(c74::max::t_object*, double, double, long*, long*)>(
            c74::max::object_method_direct_getmethod(view, const_cast<c74::max::t_symbol*>(to_screen)));
        if (convert == nullptr) {
            return c74::max::jpopupmenu_popup_nearbox(menu, maxobj(), view, 0);
        }
        convert(static_cast<c74::max::t_object*>(c74::max::object_method_direct_getobject(view, const_cast<c74::max::t_symbol*>(to_screen))),
                rect.x + from_left, rect.y, &x, &y);
        c74::max::t_pt point{};
        point.x = static_cast<double>(x);
        point.y = static_cast<double>(y);
        return c74::max::jpopupmenu_popup(menu, point, 0);
    }

    /** The two menus of the header. */
    enum class Menu { Presets, Model };

    /** One line of a menu. */
    struct Line {
        std::string text;             /**< What it says; empty for a separator. */
        std::function<void()> action; /**< What choosing it does; empty for a heading, a separator or an item that is grey. */
        bool ticked = false;          /**< Whether it has a tick. */
        bool altered = false;         /**< The current preset, whose values have been changed since: a dot in place of the tick. */
        bool heading = false;         /**< The line with the model's class at the top: grey, and choosing it only closes the menu. */
    };

    /** @return The line at the top of both menus: the class of a model. @param m The model. */
    static Line class_line(const jamoma::Model* m)
    {
        std::optional<std::string> name;
        for (const auto& entry : jamoma::Registry::instance().contexts().all()) {
            if (entry.second == m) {
                name = jamoma_max::patcher_class(entry.first);
            }
        }
        Line line{"Model class: " + (name ? *name : std::string("?")), {}};
        line.heading = true;
        return line;
    }

    /** @return The menu of a name (`model`, else the one of the presets). @param name The name. */
    static Menu menu_named(const atom& name) { return std::string(static_cast<symbol>(name).c_str()) == "model" ? Menu::Model : Menu::Presets; }

    /** @return The lines of a menu as they are now (empty while there is no model). @param which The menu. */
    std::vector<Line> menu_lines(Menu which) { return which == Menu::Model ? model_lines() : preset_lines(); }

    /** @return The menu of the model and its presets, in the order of the old object. */
    std::vector<Line> preset_lines()
    {
        jamoma::Model* m = model();
        if (m == nullptr) {
            return {};
        }
        const auto to_model = [this](const char* selector) { // to the j.model, which opens the window, and out of the outlet for a patch
            return [this, selector] {
                const std::weak_ptr<int> alive = alive_.weak();
                send_symbol(selector, model_);
                if (!alive.expired()) {
                    call_model(selector);
                }
            };
        };
        const auto in_model = [this](const char* selector) { return [this, selector] { call_model(selector); }; }; // as the old object: no cord needed
        const auto current = m->presets().current();
        std::vector<Line> lines = {
            class_line(m),
            {"Open Model Reference Page", to_model("model:reference/open")},
            {"Open Model Help Patch", to_model("model:help/open")},
            {"Open Model Internal", to_model("model:internal/open")},
            {"Edit Current State", in_model("state:edit")},
            {"Initialize Model State", [this] { if (jamoma::Model* now = model()) { now->init(); } }},
            {"", {}},
            {"Load Presets File", in_model("preset:read")},
            {"Save Presets File", in_model("preset:write/again")},
            {"Save Presets File As", in_model("preset:write")},
            {"Edit Presets File", in_model("preset:edit")},
            {"Create New Preset", [this] { ask_for_preset(); }},
            {"Update Current Preset", {}},
            {"Delete Current Preset", {}},
        };
        if (current) {
            const std::string number = std::to_string(*current + 1);
            lines[12].action = [this, number] { if (jamoma::Model* now = model()) { now->presets().update(number); } };
            lines[13].action = [this, number] { if (jamoma::Model* now = model()) { now->presets().remove(number); } };
        }
        const std::vector<std::string> names = m->presets().names();
        if (!names.empty()) {
            lines.push_back({"", {}});
        }
        for (std::size_t i = 0; i < names.size(); ++i) {
            const std::string number = std::to_string(i + 1);
            const bool is_current = current && *current == i;
            const bool left = is_current && m->presets().altered();
            lines.push_back({names[i], [this, number] { if (jamoma::Model* now = model()) { now->presets().recall(number); } }, is_current && !left, left});
        }
        return lines;
    }

    /**
     * Sends a message to the j.model object of the model (which asks for a file, or opens a window).
     * Nothing may be done after the call that needs this object: a file dialog runs its own event loop.
     * @param selector The message. @param argument Its argument (empty: none).
     */
    void call_model(const char* selector, const std::string& argument = {})
    {
        jamoma::Model* m = model();
        if (m == nullptr) {
            return;
        }
        for (const auto& entry : jamoma::Registry::instance().contexts().all()) {
            if (entry.second != m) {
                continue;
            }
            auto* patcher = static_cast<c74::max::t_object*>(const_cast<void*>(static_cast<const void*>(entry.first)));
            for (c74::max::t_object* box = c74::max::jpatcher_get_firstobject(patcher); box != nullptr; box = c74::max::jbox_get_nextobject(box)) {
                c74::max::t_object* object = c74::max::jbox_get_object(box);
                if (object != nullptr && c74::max::object_classname(object) == c74::max::gensym("j.model")) {
                    c74::max::t_atom a;
                    c74::max::atom_setsym(&a, c74::max::gensym(argument.c_str()));
                    c74::max::object_method_typed(object, c74::max::gensym(selector), argument.empty() ? 0 : 1, argument.empty() ? nullptr : &a, nullptr);
                    return;
                }
            }
        }
    }

    /** @return The patcher of the view the panel is in, or null. */
    const void* own_view() const
    {
        for (const void* p = jamoma_max::patcher_of(const_cast<c74::max::t_object*>(static_cast<const c74::max::t_object*>(maxobj()))); p != nullptr;
             p = jamoma_max::parent_patcher(p)) {
            if (jamoma::Registry::instance().views().find(p)) {
                return p;
            }
        }
        return nullptr;
    }

    /** @return The menu of the model's class and of what is below the model; the names in each section are in alphabetical order. */
    std::vector<Line> model_lines()
    {
        jamoma::Model* m = model();
        if (m == nullptr || !explorer_) {
            return {};
        }
        const auto all = jamoma::Registry::instance().contexts().all();
        std::optional<std::string> own_class;
        for (const auto& entry : all) {
            if (entry.second == m) {
                own_class = jamoma_max::patcher_class(entry.first);
            }
        }
        std::vector<Line> lines{class_line(m)};
        const void* view = own_view();
        for (const auto& entry : all) {
            if (own_class && jamoma_max::patcher_class(entry.first) == own_class) {
                const std::string address = entry.second->address().str();
                Line line{address, {}, address == model_};
                if (view != nullptr) { // a view can be turned to another model of the class
                    line.action = [view, address] { jamoma::Registry::instance().views().set_argument(view, address); };
                }
                lines.push_back(std::move(line));
            }
        }
        const jamoma::ModelContents c = explorer_->contents();
        const std::pair<const char*, const std::vector<std::string>*> sections[] = {
            {"User-Defined Parameters", &c.parameters},         {"User-Defined Messages", &c.messages},   {"User-Defined Returns", &c.returns},
            {"Generic Parameters", &c.generic_parameters},      {"Generic Messages", &c.generic_messages}, {"Generic Returns", &c.generic_returns}};
        for (const auto& [heading, names] : sections) {
            lines.push_back({"", {}});
            lines.push_back({heading, {}});
            std::vector<std::string> sorted = *names; // alphabetical, whatever order the model was built in
            std::sort(sorted.begin(), sorted.end(), [](const std::string& a, const std::string& b) {
                return std::lexicographical_compare(a.begin(), a.end(), b.begin(), b.end(), [](unsigned char x, unsigned char y) { return std::tolower(x) < std::tolower(y); });
            });
            for (const std::string& name : sorted) {
                lines.push_back({name, [this, name] { // the inspector of the j.model, and the message out of the outlet for a patch
                    const std::string address = model_ + "/" + name;
                    const std::weak_ptr<int> alive = alive_.weak();
                    send_symbol("model:reference/open", address);
                    if (!alive.expired()) {
                        call_model("model:reference/open", address);
                    }
                }});
            }
        }
        return lines;
    }

    /** Asks for the name of a new preset and creates it. */
    void ask_for_preset()
    {
        const std::weak_ptr<int> alive = alive_.weak(); // the dialog runs its own event loop: this object may be deleted meanwhile
        const char* name = nullptr;
        const long answer = c74::max::jdialog_showtext("Provide a name for this Preset", "Ch\xc3\xa2teau de Preset", 0, &name);
        // Do not free `name`: sysmem_freeptr on it ended Max on Windows. The SDK does not say who owns the text; the old j.ui and other
        // externals do not free it either. Should it turn out to be the caller's, what is lost is one short string per new preset.
        const std::string wanted = name != nullptr ? name : "";
        if (!alive.expired() && answer == 1) {
            create_preset(wanted); // looks the model up again: the dialog runs its own event loop
        }
    }

    /** Opens a menu at the top of the panel and does what is chosen. @param which The menu. @param e The mouse event. */
    void open_menu(Menu which, const event& e)
    {
        const std::vector<Line> shown = menu_lines(which);
        if (shown.empty()) {
            return;
        }
        c74::max::t_jpopupmenu* menu = c74::max::jpopupmenu_create();
        c74::max::t_jrgba grey{0.5, 0.5, 0.5, 1.0}; // for the heading: grey text on a line that can be chosen, so that a click closes the menu
        for (std::size_t i = 0; i < shown.size(); ++i) {
            if (shown[i].text.empty()) {
                c74::max::jpopupmenu_addseparator(menu);
            } else {
                c74::max::jpopupmenu_additem(menu, static_cast<int>(i + 1), (shown[i].altered ? "\xe2\x97\x8f " + shown[i].text : shown[i].text).c_str(),
                                             shown[i].heading ? &grey : nullptr, shown[i].ticked ? 1 : 0, shown[i].action || shown[i].heading ? 0 : 1, nullptr);
            }
        }
        const std::weak_ptr<int> alive = alive_.weak(); // the menu runs its own event loop: this object may be deleted meanwhile
        const int choice = popup_at_top(menu, e.target().view(), which == Menu::Model ? jamoma::kHeaderAddressX : 0.0);
        c74::max::jpopupmenu_destroy(menu);
        if (alive.expired() || choice < 1 || choice > static_cast<int>(shown.size())) {
            return;
        }
        if (shown[static_cast<std::size_t>(choice - 1)].action) {
            shown[static_cast<std::size_t>(choice - 1)].action(); // the actions look the model up again
            if (!alive.expired()) {
                redraw();
            }
        }
    }

    /** Sends `<selector> <symbol>` out of the outlet. @param selector The message. @param argument The argument. */
    void send_symbol(const char* selector, const std::string& argument)
    {
        c74::max::t_atom a;
        c74::max::atom_setsym(&a, c74::max::gensym(argument.c_str()));
        c74::max::outlet_anything(out.max_outlet(), c74::max::gensym(selector), 1, &a);
    }

    /** Answers the state of the panel (the message `dump`). */
    void report()
    {
        if (model_.empty()) {
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("model:waiting"), 0, nullptr);
            return;
        }
        send_symbol("model:address", model_);
        if (panel_patcher() != nullptr) {
            c74::max::t_atom one;
            c74::max::atom_setlong(&one, 1);
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("panel"), 1, &one);
            c74::max::t_atom open;
            c74::max::atom_setlong(&open, panel_open() ? 1 : 0);
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("panel/open"), 1, &open);
        }
        if (active_data() != nullptr) {
            c74::max::t_atom on;
            c74::max::atom_setlong(&on, is_active() ? 1 : 0);
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("active"), 1, &on);
        }
        for (const char* name : kAudio) {
            if (audio_data(name) != nullptr) {
                c74::max::t_atom value;
                if (std::string(name) == "mute" || std::string(name) == "freeze" || std::string(name) == "bypass") {
                    c74::max::atom_setlong(&value, control_value(name) != 0.0 ? 1 : 0);
                } else {
                    c74::max::atom_setfloat(&value, control_value(name));
                }
                c74::max::outlet_anything(out.max_outlet(), c74::max::gensym(name), 1, &value);
            }
        }
        jamoma::Model* m = model();
        c74::max::t_atom count;
        c74::max::atom_setlong(&count, m == nullptr ? 0 : static_cast<c74::max::t_atom_long>(m->presets().names().size()));
        c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("preset:count"), 1, &count);
        if (m != nullptr) {
            c74::max::t_atom unsaved;
            c74::max::atom_setlong(&unsaved, m->presets().unsaved() ? 1 : 0);
            c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("presets/unsaved"), 1, &unsaved);
        }
        if (m == nullptr || m->presets().names().empty()) {
            return;
        }
        std::vector<c74::max::t_atom> list;
        for (const std::string& name : m->presets().names()) {
            list.emplace_back();
            c74::max::atom_setsym(&list.back(), c74::max::gensym(name.c_str()));
        }
        c74::max::outlet_anything(out.max_outlet(), c74::max::gensym("presets"), static_cast<short>(list.size()), list.data());
        if (m->presets().current()) {
            send_symbol("preset:current", m->presets().names()[*m->presets().current()]);
        }
    }
};

MIN_EXTERNAL(j_ui);
