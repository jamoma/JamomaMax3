# The `j.ui` menu windows: notes for milestone 7

## A packaged patcher in its own window (experiment, 29 November 2026, Max 9, macOS)

Old code (`source/j.ui/j.ui.internals.cpp`, `ui_data_interface`): `locatefile_extended`, `dictionary_read`, `object_new_typed(CLASS_NOBOX, jpatcher, dictionary)`,
attributes set on the patcher, `vis`, then the address handed over as patcher arguments and read by a script.

The method that works, and that Task 5 uses:

1. `locatefile_extended(<name>, &path, &type, <'JSON'>, 1)`, `dictionary_read`, `object_new_typed(CLASS_NOBOX, gensym("jpatcher"), 1, <atom holding the dictionary>)`.
   Freeing the dictionary right afterwards did no harm.
2. Attach a listener to the patcher (`object_attach_byptr_register`): a small nobox Max class with a `notify` method (`A_CANT`). A window that is closed
   frees its patcher, and the listener gets `free` with the patcher as sender. This avoids replacing the `notify` that Min gives a UI object.
3. Set `locked`, `openinpresentation`, `toolbarvisible`, `title`; send `vis`, then `loadbang`.
4. `openinpresentation` has no effect on a patcher made this way, and the lock cannot be read from the patcher: set both on the view,
   `jpatcher_get_firstview`, `object_attr_setchar(view, "presentation", 1)`, `patcherview_set_locked(view, 1)`.
5. Hand over the address: find the box with the scripting name `inspector` and send it `address <a>` (`object_method_typed` on `jbox_get_object`).
   No patcher arguments and no script are needed.
6. `jpatcher_set_dirty(p, 0)`, so closing or quitting asks nothing.
7. An open window is brought forward with `front`. The owner, when freed, detaches the listener and calls `object_free` on each of its patchers.

Seen to work: two windows for two addresses; the second request for an address fronting the first window; the owner noticing a window closed with
`wclose` and opening it again; deleting the `j.ui` with windows open; quitting Max with a window open without a question.

Not tried: closing a window by hand with the mouse (the same close as `wclose`; to be looked at in Task 5).
