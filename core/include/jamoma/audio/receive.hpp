// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file receive.hpp
 * @brief Audio received by address (j.receive~): the sum of the ports and values an address matches.
 */

#pragma once

#include "jamoma/address.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"

#include <cstddef>
#include <memory>

namespace jamoma::audio {

/** The most sources one receiver adds up; more are ignored. */
inline constexpr std::size_t kMaxSources = 64;

/**
 * Follows an address (wildcards allowed) as nodes come and go and adds their sound to a signal: an output after its gain, an input after mute and
 * bypass, both **one block late**; any other data object its value (or the attribute the address names) as a constant. set_address() and
 * set_active() belong to the main thread, process() to the audio thread, which neither locks nor allocates.
 */
class JAMOMA_API AudioReceive {
public:
    /** @param ns The namespace to follow. */
    explicit AudioReceive(jamoma::Namespace& ns);
    ~AudioReceive();
    AudioReceive(const AudioReceive&) = delete;            /**< Never copied. */
    AudioReceive& operator=(const AudioReceive&) = delete; /**< Never assigned. */

    /** @param address What to receive; an attribute `signal`, or none, means the sound of a port. Empty: nothing. */
    void set_address(const jamoma::Address& address);
    /** @return The address as set. */
    jamoma::Address address() const;
    /** @param on Off: silence. */
    void set_active(bool on) noexcept;
    /** @return Whether it is on. */
    bool active() const noexcept;

    /** When the chain is made. @param frames The block size. @param sample_rate Samples per second. */
    void prepare(std::size_t frames, double sample_rate);

    /** Audio thread. @param in The object's own signal input. @param out The input plus every source; may be `in`. @param frames The block length. */
    void process(const double* in, double* out, std::size_t frames) noexcept;

    /** @return True once after each prepare() if a source has another block size or rate. */
    bool take_mismatch() noexcept;

    struct Impl;                    /**< The state, defined in the source file. */

private:
    std::shared_ptr<Impl> impl_;    /**< The state (callbacks hold it weakly). */
};

} // namespace jamoma::audio
