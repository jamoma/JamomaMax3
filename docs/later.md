# Noted for later

Ideas that are wanted but belong to no milestone yet. Nothing here is decided in detail or built.

## Unsaved presets (noted 26 November 2026)

When presets were created, renamed or deleted since the patch was opened, the changes are lost without a word if the patch is closed before the presets file is written. Neither the old `j.model` and `j.ui` (as far as their sources were searched) nor the new ones warn about this.

Steps 1 and 2 were built in milestone 7. Proposed, as its own small feature, in this order:

1. **Show unsaved changes:** a small mark in the header of `j.ui`, and a report from `j.model` that a patch can react to.
2. **Compare with the file:** "unsaved" means that the presets differ from what was last read or written (so Update Current Preset and reordering count, and undoing a change removes the mark).
3. **Then try a question at closing time:** find out by a short experiment whether Max allows it reliably. If it does, ask once per patch (Save, Don't Save, Cancel), with an attribute that switches it off for installations.

**Experiment for step 3 (29 November 2026, Max 9, macOS).** A throwaway `j.model` logged what it was told while a patcher closed with `wclose`
and while Max quit:

- The patcher calls an object's method `closebang` (not meant for externals in the SDK headers), then notifies `willfree` and `free`. This happened
  both on closing the window and on quitting.
- `okclose`, the method Max asks a text editor's owner, was not called. No call or notification was found whose answer could stop the close.

So a question with **Cancel** does not seem possible. A question with only Save and Don't Save, asked from `closebang`, might be: it was **not
tried** (whether a dialog can be shown there, closing by hand, several models, removing a bpatcher by script). **Recommendation:** do not build the
question; keep the mark. The author has not decided.

Things to keep in mind: an object learns that it goes away when it is freed and cannot stop the close from there; several models in one patch, quitting Max and scripts that remove a bpatcher must not give a row of dialogs; marking the patcher as changed would offer to save the patch, which does not write the presets file.

## Menu items of `j.ui` that are not built (noted 28 November 2026)

The two menus of the panel are in their old places, but some items do nothing yet. No milestone includes them.

| Menu item | Today | In the old version |
|---|---|---|
| Open Model Reference Page, Open Model Help Patch, Open Model Internal | The message (`model:reference/open`, `model:help/open`, `model:internal/open`) only leaves the outlet of `j.ui`; `j.model` does not answer it | `j.model` opened the window |
| Choosing a parameter, message or return (menu on the address) | `model:reference/open <address>` leaves the outlet | An inspector window showed all attributes (`Jamoma/patchers/components/data/reference_interface/j.reference_interface.maxpat`) |
| Edit Current State | Grey | A text editor with the current state of the model |
| Open Preset Interface | Grey | A window to handle the presets (`Jamoma/patchers/components/data/preset_interface/j.preset_interface.maxpat`) |

The two old patchers use `j.receive`, `j.send`, `j.map`, `j.unit` and the script `Jamoma/javascript/j.interfaceArguments.js`, which now exist or can be imported (see the rules
for imported patchers). The window of Edit Current State can build on the preset editor.
