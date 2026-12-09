// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file dataspace.hpp
 * @brief Dataspaces: measurement units and conversion between them (gain, time, position, temperature, color, angle, distance, speed, orientation, none).
 */

#pragma once

#include <optional>
#include <mutex>
#include <string>
#include <vector>
#include <string_view>

#include "jamoma/atom.hpp"
#include "jamoma/export.hpp"

namespace jamoma {

/**
 * @brief A set of units that can be converted into each other through a neutral unit.
 *
 * Ported from the old DataspaceLib. Gain: neutral unit linear; units linear, midigain, dB and db-raw. Time: neutral unit second;
 * units second, ms, sample (at the sample rate set with `set_sample_rate`, 44100 Hz until audio is started), bpm, Hz, midinote, cents, mel and bark. Position: neutral unit cart3D; units cart3D (xyz),
 * cart2D (xy), spherical (aed), polar (ad), openGL and cylindrical (daz). Color: neutral unit rgb (0 to 1);
 * units cmy and rgb8 (0 to 255), hsl and hsv (hue in degrees, the others 0 to 100). Temperature: neutral unit Kelvin; units Kelvin, Celsius and Fahrenheit. Angle: neutral unit radian; units radian and degree. Distance: neutral unit meters; units centimeters, inches and feet. Speed: neutral unit m/s; units
 * mi/h, km/h, kn and ft/s. Orientation: neutral unit quaternion (x y z w); units euler (yaw pitch roll) and axis (x y z angle), in degrees. None: nothing is converted. Units have aliases (dB and db, ms and millisecond, and so on).
 * Scalar units convert every element of a list; position units convert the whole vector (missing elements count as 0).
 */
class JAMOMA_API Dataspace {
public:
    struct Impl;                         /**< The unit tables (an incomplete type outside the library). */

    /**
     * @brief Finds a dataspace.
     * @param name gain, none, gain, time, position, temperature, color, angle, distance, speed or orientation.
     * @return The dataspace, or null for an unknown name.
     */
    static const Dataspace* find(std::string_view name);

    /**
     * @brief Sets the sample rate that the sample unit of the time dataspace converts with. Audio ports call it when DSP starts. Safe from any thread.
     * @param rate Samples per second; a value that is not finite or not above 0 is ignored.
     */
    static void set_sample_rate(double rate);
    /** @return The sample rate of the sample unit (44100 until `set_sample_rate` is called). */
    static double sample_rate();

    /** @return The names of the dataspaces that exist, in a fixed order (none, gain, time, position, temperature, color, angle, distance, speed, orientation). */
    static std::vector<std::string> names();
    /** @return The canonical name of every unit of this dataspace (the first of each unit's names), in the order they were defined. */
    std::vector<std::string> unit_names() const;
    /** @return The name of the dataspace. */
    const std::string& name() const;
    /** @return The name of the neutral unit, which is the default unit. */
    std::string default_unit() const;
    /**
     * @brief Tells whether a unit (or an alias of it) belongs to the dataspace.
     * @param unit The unit name.
     * @return True if known.
     */
    bool has_unit(std::string_view unit) const;
    /**
     * @brief What an array in a unit starts with: one number for a scalar unit, and for a vector unit as many as it has (position: xyz, aed, openGL and daz 3,
     * xy and ad 2, all 0; color: 3 zeros in every unit; orientation: quaternion 0 0 0 1, euler 0 0 0, axis 0 0 0 0).
     * @param unit The unit name.
     * @return The start value, or nothing if the unit is unknown.
     */
    std::optional<Value> default_value(std::string_view unit) const;
    /**
     * @brief Converts a value between two units of this dataspace.
     * @param input The value.
     * @param from The unit of the input.
     * @param to The unit of the result.
     * @return The converted value, or nothing if either unit is unknown.
     */
    std::optional<Value> convert(const Value& input, std::string_view from, std::string_view to) const;

private:
    /** Creates a dataspace over its tables. @param impl The tables. */
    explicit Dataspace(const Impl* impl) : impl_(impl) {}
    const Impl* impl_;                   /**< The tables of this dataspace. */
    friend struct DataspaceTables;       /**< Builds the dataspaces. */
};

/**
 * @brief The state of a unit converter such as j.unit: a dataspace and the units numbers come in and go out in. Safe to use from several threads.
 *
 * Starts in the temperature dataspace (the old j.unit default) with both units at its neutral unit. Setting the dataspace resets both units to
 * the neutral unit of the new one. A name that does not exist is refused and changes nothing.
 */
class JAMOMA_API UnitConverter {
public:
    /** @brief Sets the dataspace and resets both units to its neutral unit. @param name The dataspace. @return False if there is no such dataspace. */
    bool set_dataspace(std::string_view name);
    /** @brief Sets the unit of the incoming numbers. @param unit The unit. @return False if the current dataspace has no such unit. */
    bool set_input(std::string_view unit);
    /** @brief Sets the unit of the outgoing numbers. @param unit The unit. @return False if the current dataspace has no such unit. */
    bool set_output(std::string_view unit);
    /** @return The dataspace name. */
    std::string dataspace() const;
    /** @return The unit of the incoming numbers. */
    std::string input() const;
    /** @return The unit of the outgoing numbers. */
    std::string output() const;
    /** @brief Converts a number or list. @param value The input in the input unit. @return The result in the output unit, or nothing for an empty input. */
    std::optional<Value> convert(const Value& value) const;

private:
    mutable std::mutex mutex_;                   /**< Guards the three names. */
    std::string dataspace_ = "temperature";      /**< The dataspace name. */
    std::string input_ = "Kelvin";               /**< The input unit. */
    std::string output_ = "Kelvin";              /**< The output unit. */
};

} // namespace jamoma
