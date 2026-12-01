// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file data.hpp
 * @brief The data object behind j.parameter, j.message and j.return.
 *
 * A port of the behaviour of the old TTData (TTData.cpp and TTDataTypedMethods.cpp): typed values, range and clip mode,
 * repetition filter, default and init, step size, active, dataspace units, ramps and a re-entrancy guard.
 */

#pragma once

#include <functional>
#include <memory>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

#include "jamoma/atom.hpp"
#include "jamoma/clip.hpp"
#include "jamoma/command.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"
#include "jamoma/ramp.hpp"

namespace jamoma {

/** The type of the value of a data object. */
enum class DataType { None, Generic, String, Boolean, Integer, Decimal, Array };

/** The role of a data object in a model. */
enum class Service { Parameter, Message, Return };

/**
 * @brief The data type with a given name.
 * @param name One of none, generic, string, boolean, integer, decimal, array.
 * @return The type; Generic for an unknown name (as the old object did).
 */
JAMOMA_API DataType data_type_from_name(std::string_view name);

/**
 * @brief The name of a data type.
 * @param type The type.
 * @return Its name.
 */
JAMOMA_API std::string_view data_type_name(DataType type);

/**
 * @brief A typed, optionally ranged value that receives commands and outputs its value.
 *
 * Defaults per type (set by set_type, as the old setType): decimal and array: 0. with step 0.1 and range 0. 1.; integer: 0,
 * step 1, range 0 1; boolean: 0, step 1, range 0 1; string: the symbol none, no range; none: an empty value; generic: 0.
 * A step size or range set explicitly is kept across a type change; the value and the default are reset.
 *
 * Threading: the state is guarded by a mutex; the output callback runs without it. A command that arrives while another is
 * in progress (also from inside the output callback) is dropped, as the old object did.
 */
class JAMOMA_API Data : public Object {
public:
    /** @param service The role of the object. */
    explicit Data(Service service = Service::Parameter);
    ~Data() override;

    /** @return The role of the object. */
    Service service() const noexcept;

    /** @brief Sets the type and resets value and default; step size and range follow the type unless set explicitly. @param type The type. */
    void set_type(DataType type);
    /** @return The type. */
    DataType type() const;
    /** @brief Sets the range: two numbers (low, high) for numeric types, or the allowed symbols for a string. @param range The range. */
    void set_range(const Value& range);
    /** @return The range. */
    Value range() const;
    /** @brief Sets the clip mode applied to numeric values against a numeric range. @param mode The mode. */
    void set_clipmode(ClipMode mode);
    /** @return The clip mode. */
    ClipMode clipmode() const;
    /** @brief Sets the repetition filter: a value equal to the current one is not output again (once initialised). @param on True to filter. */
    void set_repetitions_filter(bool on);
    /** @return True if the repetition filter is on. */
    bool repetitions_filter() const;
    /** @brief Sets the default value that init sends. @param value The default. */
    void set_default(const Value& value);
    /** @return The default value. */
    Value default_value() const;
    /** @brief Sets the step size used by inc and dec. @param step The step. */
    void set_stepsize(double step);
    /** @return The step size. */
    double stepsize() const;
    /** @brief Activates or deactivates the object; an inactive object ignores commands. @param on True for active. */
    void set_active(bool on);
    /** @return True if active. */
    bool active() const;
    /** @brief Sets the initialisation priority. @param priority The priority. */
    void set_priority(int priority);
    /** @return The priority. */
    int priority() const;
    /** @brief Sets the description text. @param text The description. */
    void set_description(std::string text);
    /** @return The description. */
    std::string description() const;
    /** @brief Sets the tags. @param tags The tags. */
    void set_tags(std::vector<std::string> tags);
    /** @return The tags. */
    std::vector<std::string> tags() const;

    /** @brief Sets the dataspace (gain, time or position) of a numeric object; an unknown name disables conversion. @param name The dataspace name, or empty for none. */
    void set_dataspace(std::string name);
    /** @return The dataspace name, or an empty string. */
    std::string dataspace() const;
    /** @brief Sets the unit the object's value is kept in; a command may give its own unit. @param unit The unit name. */
    void set_unit(std::string unit);
    /** @return The unit of the value: the one set, else the neutral unit of the dataspace, else an empty string. */
    std::string unit() const;

    /**
     * @brief Sets the clock that drives ramps; it must outlive this object (declare it first in the owner).
     * @param clock The clock, or null for none (ramp times are then ignored and the target is set at once).
     */
    void set_clock(Clock* clock);
    /** @brief Sets the ramp drive: none, max or system (system is the same as max). Numeric types default to max, the others to none. @param drive The drive name. */
    void set_ramp_drive(std::string drive);
    /** @return The ramp drive name. */
    std::string ramp_drive() const;
    /**
     * @brief Sets the easing function of the ramps: a name of the function library, made with its default parameters.
     * `none` (the default), `linear` and an unknown name ramp linearly. @param function The function name.
     */
    void set_ramp_function(std::string function);
    /** @return The ramp function name. */
    std::string ramp_function() const;
    /** @return The names of the parameters of the ramp function (empty if it has none). */
    std::vector<std::string> function_parameter_names() const;
    /** @param name A name. @return True if the ramp function has a parameter of that name. */
    bool has_function_parameter(std::string_view name) const;
    /** @param name A parameter of the ramp function. @return Its value, or an empty value if there is none. */
    Value function_parameter(std::string_view name) const;
    /** @brief Sets a parameter of the ramp function, also for a ramp that is running. @param name The parameter. @param value The value. @return False if refused. */
    bool set_function_parameter(std::string_view name, const Value& value);
    /** @return True while a ramp is running. */
    bool ramp_running() const;

    /** @return A copy of the current value. */
    Value value() const;
    /** @return True once a value has been output (or after a command) and until the next init. */
    bool initialized() const;

    /** @brief Sets the function that receives every output value. It is called without the object's lock. @param output The function. */
    void set_output(std::function<void(const Value&)> output);

    /**
     * @brief Sends a message to the object: parse (numeric types), stop a running ramp, convert to the type, repetition filter, clip, store, output.
     *
     * Any command, an empty one included, stops a running ramp (as the old object did). A numeric command with `ramp <ms>` and a
     * clock starts a ramp from the current value instead of setting it; each tick passes through unit conversion, the repetition
     * filter and clipping like a plain command.
     *
     * An empty message (a bang) outputs the current value. A symbol sent to a decimal, integer or array becomes 0; the boolean
     * type rejects a symbol silently. A string keeps only the first atom and turns a number into its text.
     * @param input The message.
     */
    void command(const Value& input);
    /** @brief Increases each element by step size times the first argument (1 without argument); `n ramp t` adds a ramp. Ignored for strings. @param args The arguments. */
    void inc(const Value& args);
    /** @brief The opposite of inc. @param args The arguments. */
    void dec(const Value& args);
    /**
     * @brief Watches an attribute.
     *
     * The callback gets the new value of the attribute each time it changes: for `value` every time a value is output (so every tick of a
     * ramp too), for the other attributes when they are set by name (`set_attribute`; the typed setters are construction-time conveniences
     * and do not notify). It runs on the thread that made the change, after the object's lock and its sending guard's work is done, so it
     * may set attributes and drop its own handle; a command it sends to this same object while the object is still outputting is dropped.
     * A callback may run once more after the handle is dropped if a change is in flight on another thread.
     * @param attribute An attribute name (see attribute_names()).
     * @param callback The function to call.
     * @return A handle that unregisters the observer when dropped (it may outlive the object), or an empty pointer for an unknown attribute.
     */
    std::shared_ptr<void> observe(std::string_view attribute, std::function<void(const Value&)> callback);

    /** @return The names of the attributes, in the order the Max objects list them (the table behind get_attribute and set_attribute). */
    static const std::vector<std::string>& attribute_names();
    /**
     * @brief Tells whether a name is an attribute.
     *
     * Beside the attributes of every data object (attribute_names()) and those a subclass added, the settings of the ramp function in use
     * are attributes under their own names (`powerValue`, `width`): they can be read, set and watched like the others, and may be watched
     * before their function is chosen.
     * @param name The attribute name.
     * @return True if the object has it now.
     */
    bool has_attribute(std::string_view name) const;
    /**
     * @brief Reads an attribute by name, in the form the old objects answered a query.
     *
     * Booleans are 0 or 1, an empty dataspace or unit is `none`, `value` is empty until the object is initialised.
     * @param name The attribute name. @return The value, or nothing for an unknown name.
     */
    std::optional<Value> get_attribute(std::string_view name) const;
    /**
     * @brief Sets an attribute by name, through the same setters as the typed API (`value` is a command).
     * @param name The attribute name. @param value The new value (must not be empty).
     * @return False for an unknown, read-only (`ramp/status`, `service`, `ramp/function/parameters`) or empty-valued request.
     */
    bool set_attribute(std::string_view name, const Value& value);

    /** @brief Clears initialised and sends the default through command (nothing is sent for the none type or an unusable default). */
    void init();

protected:
    /**
     * Adds an attribute that a subclass has beside those of every data object: has_attribute(), get_attribute(), set_attribute() and observe()
     * know it. Call in the constructor.
     * @param name The attribute name. @param get Answers its value (any thread). @param set Takes a new value; false refuses it (any thread).
     */
    void add_attribute(std::string name, std::function<Value()> get, std::function<bool(const Value&)> set);

    /** Tells the observers of an added attribute that the subclass changed it itself. @param name The attribute. */
    void changed(std::string_view name);

private:
    struct Impl;                    /**< The state, hidden from the header. */
    std::shared_ptr<Impl> impl_;    /**< The state (shared weakly with pending ramp ticks). */
};

} // namespace jamoma
