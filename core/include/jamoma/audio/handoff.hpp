// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file handoff.hpp
 * @brief Hands an object that does not change to the audio thread without locks, and frees old ones on the thread that publishes.
 */

#pragma once

#include <algorithm>
#include <atomic>
#include <memory>
#include <mutex>
#include <vector>

namespace jamoma::audio {

/**
 * A hand-off from one publishing side to **one** reading thread. The reader calls acquire(), uses what it gets and calls release(); it never
 * allocates, frees or waits. An object is dropped only when it is neither the current one nor held by the reader (one hazard pointer).
 * @tparam T What is handed over.
 */
template <class T>
class Handoff {
public:
    /** Makes `next` the current object. @param next The object, or null. */
    void publish(std::shared_ptr<const T> next)
    {
        std::lock_guard<std::mutex> lock(mutex_);
        const T* raw = next.get();
        if (next) {
            kept_.push_back(std::move(next));
        }
        current_.store(raw);
        drop();
    }

    /** Reading thread. @return The current object (may be null), safe to use until release(). */
    const T* acquire() noexcept
    {
        const T* p = current_.load();
        for (;;) {
            hazard_.store(p);
            const T* again = current_.load();
            if (again == p) {
                return p;
            }
            p = again;
        }
    }

    /** Reading thread: the object from acquire() is no longer used. */
    void release() noexcept { hazard_.store(nullptr); }

    /** Publishing side: drops the objects that nobody can reach any more. */
    void collect()
    {
        std::lock_guard<std::mutex> lock(mutex_);
        drop();
    }

private:
    /** Drops what is neither current nor held; the mutex is locked. */
    void drop()
    {
        const T* current = current_.load();
        const T* held = hazard_.load();
        kept_.erase(std::remove_if(kept_.begin(), kept_.end(), [&](const std::shared_ptr<const T>& p) { return p.get() != current && p.get() != held; }), kept_.end());
    }

    std::atomic<const T*> current_{nullptr};       /**< What the reader gets. */
    std::atomic<const T*> hazard_{nullptr};        /**< What the reader holds. */
    std::mutex mutex_;                             /**< Guards `kept_`. */
    std::vector<std::shared_ptr<const T>> kept_;   /**< Keeps the current and the held object alive. */
};

} // namespace jamoma::audio
