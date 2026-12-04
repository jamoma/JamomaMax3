// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file send.hpp
 * @brief Audio sent to an address (j.send~): to an input (j.in~), whose signal it joins, or to a data node, which gets the mean of each block.
 */

#pragma once

#include "jamoma/address.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"

#include <cstddef>
#include <memory>

namespace jamoma::audio {

/**
 * Follows an address (wildcards allowed) as nodes come and go. An **input** (an `AudioInput`, the address without an attribute or with `signal`)
 * gets the block added to its signal **one block late**, whichever object runs first; any other `Data` gets the **mean of the block** as a command
 * (samples that are not numbers are left out of the mean). An output is not a target. set_address(), prepare() and deliver() belong to the main
 * thread, process() to the audio thread, which neither locks nor allocates.
 */
class JAMOMA_API AudioSend {
public:
    /** @param ns The namespace to follow. @param channels The channels of the signal that is sent (the mean is that of the first). */
    explicit AudioSend(jamoma::Namespace& ns, std::size_t channels = 1);
    ~AudioSend();
    AudioSend(const AudioSend&) = delete;            /**< Never copied. */
    AudioSend& operator=(const AudioSend&) = delete; /**< Never assigned. */

    /** @param address An absolute address, an input or data nodes. Empty: nothing is sent. */
    void set_address(const jamoma::Address& address);
    /** @return The address as set. */
    jamoma::Address address() const;

    /** When the chain is made. @param frames The block size. @param sample_rate Samples per second. */
    void prepare(std::size_t frames, double sample_rate);

    /** Audio thread: publishes the block and keeps its mean for deliver(). @param in One array for each channel. @param frames The block length. */
    void process(const double* const* in, std::size_t frames) noexcept;

    /** Main thread (a clock): sends the mean of the newest block to the data nodes, if there is one that has not been sent. @return True if a mean was sent. */
    bool deliver();

    /** @return True once after an input had no place for this signal (kMaxInputSources others feed it); it is not asked again until the address is set or the input appears anew. */
    bool take_refused() noexcept;

    /** @return True once after each prepare() if a block was longer than prepared for (and so not sent). */
    bool take_mismatch() noexcept;

    struct Impl;                    /**< The state, defined in the source file. */
private:
    std::shared_ptr<Impl> impl_;    /**< The state (callbacks hold it weakly). */
};

} // namespace jamoma::audio
