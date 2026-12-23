// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file slider.cpp
 * @brief The arithmetic of j.textslider.
 */

#include "jamoma/slider.hpp"

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <locale>
#include <sstream>
#include <utility>

namespace jamoma {

namespace {

/** @brief Makes a range usable: finite ends (0 and 1 otherwise), low first. @param low The low end. @param high The high end. */
void tidy(double& low, double& high)
{
    if (!std::isfinite(low))
        low = 0.0;
    if (!std::isfinite(high))
        high = 1.0;
    if (high < low)
        std::swap(low, high);
}

/** @param v A number. @param low The low end. @param high The high end. @return The number limited to the range (the low end if it is not a number). */
double limit(double v, double low, double high) { return std::isnan(v) ? low : std::clamp(v, low, high); }

} // namespace

double slider_normalised(double value, double low, double high)
{
    tidy(low, high);
    if (low == high)
        return 0.5;
    return (limit(value, low, high) - low) / (high - low);
}

SliderBar slider_bar(double value, double low, double high, bool from_zero)
{
    SliderBar out;
    const double place = slider_normalised(value, low, high);
    const double origin = from_zero ? slider_normalised(0.0, low, high) : 0.0;
    out.shown = from_zero || place > 0.0;
    out.begin = std::min(origin, place);
    out.end = std::max(origin, place);
    out.line = place;
    return out;
}

double slider_drag(double anchor, double pixels, double width, double low, double high, double fineness)
{
    tidy(low, high);
    const double start = limit(anchor, low, high);
    const double span = (width - 2.0) * fineness;
    if (!std::isfinite(span) || span <= 0.0 || !std::isfinite(pixels) || low == high)
        return start;
    return limit(start + pixels * (high - low) / span, low, high);
}

std::string slider_value_text(double value, std::string_view unit)
{
    char text[64];
    std::snprintf(text, sizeof text, "%.3f", value);
    std::string out = text;
    if (!unit.empty())
        out += " " + std::string(unit);
    return out;
}

SliderLayout slider_layout(double width, double text_width, double value_width, bool show_value, bool pointing)
{
    SliderLayout out;
    const double inner = std::max(0.0, width - 2.0 * kSliderPadding);
    const double gap = text_width > 0.0 ? kSliderGap : 0.0;
    out.text_left = out.value_left = kSliderPadding;
    if (show_value && text_width + gap + value_width <= inner) {
        out.text = out.value = true;
        out.text_width = inner - gap - value_width;
        out.value_left = width - kSliderPadding - value_width;
        out.value_width = value_width;
    } else if (show_value && pointing) {
        out.value = true;
        out.value_width = inner;
    } else {
        out.text = true;
        out.text_width = inner;
    }
    return out;
}

bool SliderEntry::type(long character)
{
    if (!focused_)
        return false;
    const bool digit = character >= '0' && character <= '9';
    if (!active_ && !digit && character != '-' && character != '.')
        return false;
    if (character < ' ' || character == 127)
        return false;
    active_ = true;
    const bool fits = digit || (character == '-' && text_.empty()) || (character == '.' && text_.find('.') == std::string::npos);
    if (fits)
        text_ += static_cast<char>(character);
    return true;
}

void SliderEntry::release()
{
    cancel();
    focused_ = false;
}

bool SliderEntry::escape()
{
    if (!focused_)
        return false;
    if (active_)
        cancel();
    else
        focused_ = false;
    return true;
}

bool SliderEntry::erase()
{
    if (!active_)
        return false;
    if (!text_.empty())
        text_.pop_back();
    return true;
}

void SliderEntry::cancel()
{
    active_ = false;
    text_.clear();
}

std::optional<double> SliderEntry::commit(double low, double high)
{
    const bool typed = active_ && text_.find_first_of("0123456789") != std::string::npos;
    std::istringstream stream(text_);
    cancel();
    if (!typed)
        return std::nullopt;
    stream.imbue(std::locale::classic()); // the point, whatever the system's language
    double value = 0.0;
    stream >> value;
    tidy(low, high);
    if (stream.fail()) // too large for a number
        value = value < 0.0 ? low : high;
    return limit(value, low, high);
}

} // namespace jamoma
