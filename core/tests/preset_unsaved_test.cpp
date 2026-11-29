// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file preset_unsaved_test.cpp
 * @brief Unit tests for "unsaved presets": the presets differ from what was last read or written.
 */

#include <catch2/catch_test_macros.hpp>

#include <memory>

#include "jamoma/data.hpp"
#include "jamoma/model.hpp"
#include "jamoma/preset.hpp"

using jamoma::Address;
using jamoma::Data;
using jamoma::DataType;
using jamoma::PresetManager;
using jamoma::Service;

namespace {

/** A model `/m` with one parameter. */
struct SavedRig {
    jamoma::Namespace ns;                            /**< The namespace. */
    Data a{Service::Parameter};                      /**< `/m/a`. */
    jamoma::Subscription subscription;               /**< Its registration. */
    PresetManager presets{ns, Address::parse("/m")}; /**< The manager under test. */

    SavedRig()
    {
        a.set_type(DataType::Decimal);
        subscription = ns.subscribe(Address::parse("/m/a"), a);
        a.command({1.0});
    }
};

} // namespace

/** A new manager has nothing to lose; a preset made and removed again leaves nothing to lose either. */
TEST_CASE("presets are unsaved only while they differ from the saved ones")
{
    SavedRig r;
    CHECK_FALSE(r.presets.unsaved());
    r.presets.new_preset("one");
    CHECK(r.presets.unsaved());
    r.presets.remove("one");
    CHECK_FALSE(r.presets.unsaved());
}

/** Recalling and changing parameters are not changes of the presets. */
TEST_CASE("recall and parameter changes leave presets saved")
{
    SavedRig r;
    r.presets.new_preset("one");
    r.presets.mark_saved();
    r.a.command({5.0});
    CHECK_FALSE(r.presets.unsaved());
    r.presets.recall("one");
    CHECK_FALSE(r.presets.unsaved());
}

/** Renaming, moving and updating with another value are changes; updating with the same value is not. */
TEST_CASE("editing presets makes them unsaved")
{
    SavedRig r;
    r.presets.new_preset("one");
    r.presets.new_preset("two");
    r.presets.mark_saved();
    r.presets.update("one");
    CHECK_FALSE(r.presets.unsaved());
    r.a.command({2.0});
    r.presets.update("one");
    CHECK(r.presets.unsaved());
    r.presets.mark_saved();
    r.presets.rename("one", "first");
    CHECK(r.presets.unsaved());
    r.presets.rename("first", "one");
    CHECK_FALSE(r.presets.unsaved());
    r.presets.move("two", 0);
    CHECK(r.presets.unsaved());
}

/** Marking as saved tells the observers. */
TEST_CASE("mark saved notifies observers")
{
    SavedRig r;
    r.presets.new_preset("one");
    int told = 0;
    bool unsaved_when_told = true;
    const auto watch = r.presets.observe([&] {
        ++told;
        unsaved_when_told = r.presets.unsaved();
    });
    r.presets.mark_saved();
    CHECK(told == 1);
    CHECK_FALSE(unsaved_when_told);
}

/** A model that is made again takes the presets and what was saved with it. */
TEST_CASE("the saved text moves to another manager")
{
    SavedRig r;
    r.presets.new_preset("one");
    r.presets.mark_saved();
    PresetManager other(r.ns, Address::parse("/other"));
    other.replace_all(r.presets.presets());
    CHECK(other.unsaved());
    other.restore_saved_text(r.presets.saved_text());
    CHECK_FALSE(other.unsaved());
}
