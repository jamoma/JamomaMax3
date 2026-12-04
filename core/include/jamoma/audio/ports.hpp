// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file ports.hpp
 * @brief The audio input and output of a model (j.in~, j.out~): nodes of the namespace that mute, bypass, mix and set the level of what passes.
 *
 * An output belongs to the input of the same instance. For mix and bypass it reads, by address, what the input took and what it sent on; a cord
 * path from the input to the output makes Max run the input first, and the two are then of the same block.
 */

#pragma once

#include "jamoma/address.hpp"
#include "jamoma/audio/handoff.hpp"
#include "jamoma/audio/ramped.hpp"
#include "jamoma/audio/shared_signal.hpp"
#include "jamoma/data.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"

#include <atomic>
#include <cstddef>
#include <functional>
#include <memory>
#include <vector>

namespace jamoma::audio {

/** The most signals sent to one input (j.send~) that are added; more are ignored. */
inline constexpr std::size_t kMaxInputSources = 64;

/** What an input lets others read. It lives as long as anybody holds it. */
struct InputFeed {
    /** @param channels The channel count. */
    explicit InputFeed(std::size_t channels) : raw(std::make_shared<SharedSignal>(channels)), dry(std::make_shared<SharedSignal>(channels)) {}

    const std::shared_ptr<SharedSignal> raw;    /**< What entered the input. */
    const std::shared_ptr<SharedSignal> dry;    /**< What the input sent on: silence while muted or bypassed. */
    std::atomic<bool> bypass{false};            /**< The input is bypassed. */
};

/** The input of a model: attributes `mute` and `bypass`. */
class JAMOMA_API AudioInput : public jamoma::Data {
public:
    /** @param channels The channel count. */
    explicit AudioInput(std::size_t channels = 1);
    ~AudioInput() override;

    /** Silence while on. @param on The state. */
    void set_mute(bool on);
    /** Silence to the algorithm while on, and the output of the same instance passes on what entered. @param on The state. */
    void set_bypass(bool on);

    /** @return What others read of this input. */
    std::shared_ptr<InputFeed> feed() const { return feed_; }

    /** When the chain is made. @param frames The block size. @param sample_rate Samples per second. */
    void prepare(std::size_t frames, double sample_rate);

    /** Audio thread. @param in One array for each channel. @param out The same; may be the arrays of `in`. @param frames The block length. */
    void process(const double* const* in, double* const* out, std::size_t frames) noexcept;

    /**
     * Main thread: another signal that enters this input (a j.send~), added to the cord signal one block late, before mute and bypass. At most
     * kMaxInputSources are taken in; more are ignored. @param source The sender's signal; the same one is added once.
     * @return False if the input had no place for it.
     */
    bool add_source(std::shared_ptr<SharedSignal> source);
    /** Main thread: stops adding a signal. @param source The signal passed to add_source(); unknown: nothing. */
    void remove_source(const SharedSignal* source);
    /**
     * @return A function that does what remove_source() does but is safe to call after this object is gone (then it does nothing): a sender keeps one for each
     * input it feeds, so that it can let go of an input that has moved to another address.
     */
    std::function<void(const SharedSignal*)> source_remover();
    /** @return True once after each prepare() if a source had another block size or rate (and so added silence). */
    bool take_mismatch() noexcept;

private:
    struct Extra;                              /**< The added sources, defined in the source file. */
    /** Takes a signal out of the sources. @param extra The sources. @param source The signal. */
    static void remove_from(Extra& extra, const SharedSignal* source);
    const std::size_t channels_;               /**< The channel count. */
    const std::shared_ptr<InputFeed> feed_;    /**< What others read. */
    std::shared_ptr<Extra> extra_;             /**< The added sources (shared, so that a remover can outlive this object). */
    std::atomic<bool> mute_{false};            /**< Muted. */
    Ramped gate_{1.0};                         /**< 1 open, 0 while muted or bypassed. */
    std::vector<double> block_;                /**< The block that entered, all channels. */
    std::vector<double> gains_;                /**< The gate over the block. */
    std::vector<double*> pointers_;            /**< Into `block_`. */
    std::size_t capacity_ = 0;                 /**< The block size prepared for. */
};

/** The output of a model: attributes `mute`, `mix` (0 dry to 100 processed) and `gain` (a linear factor). */
class JAMOMA_API AudioOutput : public jamoma::Data {
public:
    /** @param channels The channel count. */
    explicit AudioOutput(std::size_t channels = 1);
    ~AudioOutput() override;

    /** Silence while on. @param on The state. */
    void set_mute(bool on);
    /** @param percent 0 (the input) to 100 (what the algorithm made), clipped. Not finite: ignored. @param ms The time to get there. */
    void set_mix(double percent, double ms = kSwitchMs);
    /** @param linear The factor; below 0 counts as 0. Not finite: ignored. @param ms The time to get there. */
    void set_gain(double linear, double ms = kSwitchMs);

    /** Main thread: the input this output belongs to. @param input Its feed, or null for none. */
    void link(std::shared_ptr<const InputFeed> input);

    /** @return What leaves the output, for others to read. */
    std::shared_ptr<SharedSignal> signal() const { return signal_; }

    /** When the chain is made. @param frames The block size. @param sample_rate Samples per second. */
    void prepare(std::size_t frames, double sample_rate);

    /** Audio thread. @param in What the algorithm made, one array for each channel. @param out The result; may be the arrays of `in`. @param frames The block length. */
    void process(const double* const* in, double* const* out, std::size_t frames) noexcept;

    /** @return True once after each prepare() if the input has another block size or rate, so that its signal cannot be mixed in. */
    bool take_mismatch() noexcept { return mismatch_.exchange(false); }

private:
    /** @param percent The new mix. @param ms The time. @return False if it is not finite. */
    bool apply_mix(double percent, double ms);
    /** @param linear The new gain. @param ms The time. @return False if it is not finite. */
    bool apply_gain(double linear, double ms);

    const std::size_t channels_;                      /**< The channel count. */
    const std::shared_ptr<SharedSignal> signal_;      /**< What leaves. */
    Handoff<InputFeed> input_;                        /**< The linked input. */
    std::atomic<bool> mute_{false};                   /**< Muted. */
    std::atomic<double> mix_percent_{100.0};          /**< The attribute `mix`. */
    std::atomic<double> gain_value_{1.0};             /**< The attribute `gain`. */
    Ramped mix_{1.0};                                 /**< The mix, 0 to 1. */
    Ramped gain_{1.0};                                /**< The gain. */
    Ramped gate_{1.0};                                /**< 1 open, 0 muted. */
    Ramped bypass_{0.0};                              /**< 1 while the input is bypassed (followed on the audio thread). */
    std::vector<double> wet_;                           /**< The processed signal, all channels. */
    std::vector<double> dry_;                           /**< The input's signal. */
    std::vector<double> raw_;                           /**< The signal that entered the input. */
    std::vector<double> mixes_;                         /**< The mix over the block. */
    std::vector<double> gains_;                         /**< The gain over the block. */
    std::vector<double> gates_;                         /**< The gate over the block. */
    std::vector<double> bypasses_;                      /**< The bypass over the block. */
    std::vector<double*> wet_p_;                        /**< Into wet_. */
    std::vector<double*> dry_p_;                        /**< Into dry_. */
    std::vector<double*> raw_p_;                        /**< Into raw_. */
    std::size_t capacity_ = 0;                        /**< The block size prepared for. */
    double sample_rate_ = 48000.0;                    /**< Samples per second. */
    bool first_ = true;                               /**< No block since prepare(). */
    bool reported_ = false;                           /**< A mismatch has been noted since prepare(). */
    std::uint64_t seen_dry_ = ~0ull;                  /**< Where the input's signal was at the previous block. */
    std::uint64_t seen_raw_ = ~0ull;                  /**< Where what entered the input was then. */
    std::atomic<bool> mismatch_{false};               /**< Not yet taken. */
};

/** Keeps an output linked to the input at an address, as that input comes and goes. Main thread. */
class JAMOMA_API OutputLink {
public:
    /** @param ns The namespace. @param output The output; must outlive the link. @param input_address The address of its input. */
    OutputLink(jamoma::Namespace& ns, AudioOutput& output, const jamoma::Address& input_address);
    /** Stops following and unlinks. */
    ~OutputLink();
    OutputLink(const OutputLink&) = delete;            /**< A link is never copied. */
    OutputLink& operator=(const OutputLink&) = delete; /**< A link is never assigned. */

private:
    AudioOutput& output_;               /**< The output. */
    std::shared_ptr<void> observer_;    /**< The observer of the address. */
};

} // namespace jamoma::audio
