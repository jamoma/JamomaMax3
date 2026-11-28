// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file j.stats.cpp
 * @brief j.stats: running statistics of the numbers it receives.
 *
 * `j.stats [largest window (500)] [window]`. An int or float is counted and answered; `set <number>` counts without an answer; `bang` answers;
 * `window_size <n>` and the attribute `windowed` (default 1: over the last numbers, 0: over all of them) forget what was counted, as does `clear`.
 * Outlets, left to right: count, minimum, maximum, mean, standard deviation, dump.
 */

#include "c74_min.h"

#include <algorithm>
#include <memory>
#include <mutex>

#include "jamoma/running_stats.hpp"
#include "max_address.hpp"
#include "max_queries.hpp"

using namespace c74::min;

/** The j.stats external. */
class j_stats : public c74::min::object<j_stats> {
    // State comes before the attributes: Min runs every attribute setter with its default while constructing them.
    std::unique_ptr<jamoma::RunningStats> stats_;  /**< The statistics. */
    std::mutex mutex_;                             /**< Numbers may come from any thread. */

public:
    /** The reference pages are written by hand (docs/refpages); Min must not generate stubs next to them. */
    const c74::min::flags class_flags { c74::min::documentation_flags::do_not_generate };

    /** Creates the object. @param args The creation atoms: the largest window and the window, then attributes. */
    explicit j_stats(const atoms& args = {})
    {
        const auto size = [&args](std::size_t i) {
            return args.size() > i && args[i].type() != message_type::symbol_argument
                       ? static_cast<std::size_t>(std::max(0.0, static_cast<double>(args[i])))
                       : std::size_t{0};
        };
        stats_ = std::make_unique<jamoma::RunningStats>(std::min<std::size_t>(size(0), 1u << 24), size(1));
    }

    inlet<> input{this, "(int/float) a number to count"};                  /**< The inlet. */
    outlet<> count_out{this, "(int) count"};                                /**< Outlet 0. */
    outlet<> minimum_out{this, "(float) minimum"};                          /**< Outlet 1. */
    outlet<> maximum_out{this, "(float) maximum"};                          /**< Outlet 2. */
    outlet<> mean_out{this, "(float) mean"};                                /**< Outlet 3. */
    outlet<> deviation_out{this, "(float) standard deviation"};             /**< Outlet 4. */
    jamoma_max::dump_outlet dump_out{this, "(anything) dump"};              /**< Outlet 5: the dump outlet. */

    /** Over the last numbers (on) or over all of them; a change forgets. */
    attribute<int, threadsafe::yes> windowed{this, "windowed", 1, style::onoff, setter{MIN_FUNCTION {
        if (stats_) {
            std::lock_guard<std::mutex> lock(mutex_);
            const bool on = static_cast<int>(args[0]) != 0;
            if (on != stats_->windowed()) {
                stats_->set_windowed(on);
            }
        }
        return args;
    }}};

    /** After construction: registers the dump outlet. */
    message<> setup{this, "setup", MIN_FUNCTION {
        c74::max::object_obex_store(maxobj(), c74::max::gensym("dumpout"), reinterpret_cast<c74::max::t_object*>(dump_out.max_outlet()));
        return {};
    }};

    /** Counts an integer and answers. */
    message<threadsafe::yes> m_int{this, "int", MIN_FUNCTION {
        count(args);
        answer();
        return {};
    }};
    /** Counts a float and answers. */
    message<threadsafe::yes> m_float{this, "float", MIN_FUNCTION {
        count(args);
        answer();
        return {};
    }};
    /** Counts without an answer. */
    message<threadsafe::yes> m_set{this, "set", MIN_FUNCTION {
        count(args);
        return {};
    }};
    /** Answers. */
    message<threadsafe::yes> bang{this, "bang", MIN_FUNCTION {
        answer();
        return {};
    }};
    /** `window_size <n>`: sets the window and forgets. */
    message<threadsafe::yes> window_size{this, "window_size", MIN_FUNCTION {
        std::lock_guard<std::mutex> lock(mutex_);
        stats_->set_window(args.empty() ? 0 : static_cast<long>(static_cast<double>(args[0])));
        return {};
    }};
    /** Forgets. */
    message<threadsafe::yes> clear{this, "clear", MIN_FUNCTION {
        std::lock_guard<std::mutex> lock(mutex_);
        stats_->clear();
        return {};
    }};

    /** Class setup: the attribute answers when its name is sent without a value, and to `get<name>`. */
    message<> maxclass_setup{this, "maxclass_setup", MIN_FUNCTION {
        jamoma_max::answer_queries<j_stats>(args[0], {"windowed"});
        jamoma_max::answer_get_messages(args[0], {"windowed"});
        return {};
    }};

private:
    /** @param args The message: its first atom is counted if it is a number. */
    void count(const atoms& args)
    {
        if (args.empty() || args[0].type() == message_type::symbol_argument) {
            return;
        }
        std::lock_guard<std::mutex> lock(mutex_);
        stats_->add(static_cast<double>(args[0]));
    }

    /** Sends the five results out, from the right. */
    void answer()
    {
        long n;
        double lo, hi, mean, deviation;
        {
            std::lock_guard<std::mutex> lock(mutex_);
            n = static_cast<long>(stats_->count());
            lo = stats_->minimum();
            hi = stats_->maximum();
            mean = stats_->mean();
            deviation = stats_->deviation();
        }
        deviation_out.send(deviation);
        mean_out.send(mean);
        maximum_out.send(hi);
        minimum_out.send(lo);
        count_out.send(static_cast<int>(n));
    }
};

MIN_EXTERNAL(j_stats);
