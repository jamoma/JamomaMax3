# Milestone 7: finishing what a new user touches

Design, 29 November 2026. Decisions marked **(author)** were made by the author; those marked **(builder's call)** were not discussed and may be changed.

## 1. Intent

A new user opens a model, uses the menus of `j.ui`, and everything in them works. They can read and copy the state of a model, look at and change the
attributes of any parameter, message or return without remembering the allowed values, and are not surprised by losing presets. A first release comes
later (it waits for access to a Windows machine); this milestone prepares for it on macOS.

## 2. Goals

- The menu items of `j.ui` that do nothing work: **Open Model Reference Page**, **Open Model Help Patch**, **Open Model Internal**, **Edit Current State**.
- Choosing a parameter, message or return in the address menu opens an **inspector** in which the attributes can be seen **and edited** (author), with
  possible values chosen from pop-up menus (author).
- Unsaved presets are visible.
- The package describes itself and the README says how to install it. The listening checks of milestone 6 are done by the author.

## 3. Non-goals and anti-goals

Not in this milestone: a release (signing, notarization, download), anything that needs Windows with Max, porting the author's own patches (author),
further models or `j.send~`, multichannel.

Not built: **the preset window** (`Open Preset Interface`). The old code creates the menu item but never adds it to the menu, and the preset menu and
preset editor cover the ground. The grey item is removed from the new menu (author agreed it is not needed).

Not built: opening the state editor by a double click (author: the menu is enough). A double click on the gain and mix dials keeps resetting them.

It would be a failure if the inspector made the user type a word that a menu could offer, showed a value that is no longer true, or changed an
attribute merely by being opened.

## 4. Constraints

- Old behaviour is read only from `~/Developer/Jamoma/JamomaMax`.
- Max 9, macOS; the server keeps building and unit-testing macOS and Windows. Core classes stay free of Max.
- Max tests are readable and quiet. New features go in `CHANGELOG.md` under Unreleased, deliberate differences in `docs/changes.md`.
- Patchers the author has saved are not overwritten.

## 5. Approaches for the inspector

| | What | For | Against |
|---|---|---|---|
| **A. A Max patcher** (chosen, author) | A window with one widget per attribute; `j.receive` keeps them current, `j.send` writes | Ready-made `umenu`, toggles and number boxes; the layout can be edited in Max; Max tests can drive it | A fixed layout per kind; a new attribute is added by hand |
| B. A generated table | A script fills one row per attribute | New attributes appear by themselves | Every menu has to be built and placed by script; little control over the look |

A window drawn in C++ was set aside: Min has no text field.

## 6. The parts

### 6.1 Reference page, help patcher, model patcher

As the old `TTModelInfo` did: `j.model` answers `model:reference/open` (the Max reference page `<class>.model`), `model:help/open` (the help patcher
of `<class>.model`) and `model:internal/open` (brings up the window of the model's patcher). `j.ui` sends these to the `j.model` of its model, so no
patch cord is needed, and still sends them out of its outlet. A model without a reference page or help patcher gives one line in the Max console.

### 6.2 Edit Current State

A Max text window, titled `<class> state editor`, holds the present values of the model's parameters, in the order a preset recalls them and in the
form of the command lines of a presets file (`<address relative to the model> <value>`, without the preset header lines **(builder's call)**), so it
can be copied into a cue script (author: that is a main use). Closing the window applies the text: each line is sent to
its parameter, as a recall does. Lines that cannot be read or whose parameter does not exist are reported; the rest are applied. One editor is open per
model at a time.

**(builder's call)** A text closed unchanged applies nothing (the old object recalled it anyway, which would restart ramps and send old values over
newer ones). As for `preset:edit`, `j.model` gets a message that does what closing does, for patches and tests (`state:edit` opens,
`state:edit/apply <text>` applies). The state editor changes no preset.

### 6.3 The inspector

Opened by choosing a name in the address menu of `j.ui`, or by `model:reference/open <address>`; the message still leaves the outlet of `j.ui`.
It is a patcher of the package, `patchers/components/data/reference_interface/j.reference_interface.maxpat` (the old name; written fresh **(builder's
call)**, not imported: the old patcher is immature and opens in edit mode). It opens locked, in presentation, titled with the address.

It shows the attributes that apply to the node's kind (parameter, message or return), as the new objects list them:

| Widget | Attributes |
|---|---|
| Menu | `type`, `clipmode`, `ramp/drive`, `ramp/function` (from the function library), `dataspace` (all dataspaces), `unit` (the units of the present dataspace, refilled when it changes; `j.unit` lists both) |
| Toggle | `repetitions/filter`, `active` |
| Typed | `value`, `range`, `default`, `stepsize`, `priority`, `description`, `tags` |
| Read only | `ramp/status`, `service`, `ramp/function/parameters`, the `value` of a return **(builder's call)**, and any other attribute the core refuses to set |

- It follows changes made elsewhere while it is open.
- Opening or refreshing it sends nothing to the node.
- An edit takes effect at once in the running patch. It is not saved with the patcher or in presets (apart from the value), so it is gone when the
  patch is reopened. The window says so in one line **(builder's call)**.
- A value the node refuses or changes (clipping, say) is shown as the node reports it.
- Choosing the same address again brings its window forward; different addresses may be open at the same time **(builder's call)**.
- If the node goes away, the window shows that it is gone and sends nothing **(builder's call)**.

The first task is a short experiment in how `j.ui` opens a packaged patcher in its own window and hands it the address. If a clean way cannot be found,
stop and ask the author.

### 6.4 Unsaved presets

As proposed in `docs/later.md`, in this order:

1. "Unsaved" means that the presets differ from what was last read from or written to the file; without a file, from an empty list. Undoing a change
   removes the state. Recalling a preset or changing a parameter is not a change of the presets.
2. `j.ui` shows a small mark in its header, and `j.model` reports the state (0 or 1) when it changes and when asked.
3. An experiment: can a question (Save, Don't Save, Cancel) be asked reliably when a patch with unsaved presets is closed, once per patch, also with
   several models, quitting Max and bpatchers removed by script? The result is reported to the author, who decides whether the question is built.

### 6.5 Package and documentation

- `package/Jamoma/package-info.json`: name `Jamoma`, the version of the CMake project (set to 0.7.0 **(builder's call)**), Max 9 as the minimum,
  macOS only until the package has run in Max on Windows **(builder's call)**.
- `README.md`: what the package is, how to build and install it, what works, and where the differences from the old Jamoma are listed. The history of the
  milestones moves out of the way.
- The listening checks in `docs/conformance/m6-results.md` are done by the author; findings are fixed in this milestone.
- Help patchers and reference pages of `j.ui` and `j.model` describe the new menu items and messages.

## 7. Testing

- Unit tests in the core for the state text (write, read, apply only when changed) and for the unsaved state.
- Max tests: each `j.model` message; the state editor through `state:edit/apply`; the inspector (it shows the attributes, sends nothing on opening,
  writes an edit, follows an outside change, refills the unit menu, copes with a removed node); the `j.ui` menu through `menu:list` and `menu:choose`;
  the unsaved report.
- The new windows are looked at in Max, in the light and dark themes.

## 8. Done when

Every item in both `j.ui` menus does something; the inspector and the state editor pass their tests and the author has tried them; unsaved presets show;
the package has its description and the README is current; all tests pass here and on the server.

## 9. Left to the builder

The layout of the inspector, the wording of messages and console lines, the look of the unsaved mark, and the order of the tasks after the experiment of 6.3.

## 10. Changes after the author's review (30 November 2026)

- 6.1: the reference page is an HTML page made from the running model, opened in the browser (author).
- 6.2: closing the state editor sends only the edited lines (author).
- 6.3: the inspector only shows; nothing can be edited in it (author). The menus, toggles and typed fields are gone.
- New: an altered current preset is marked in the menu with a dot (author). The model views must be readable in the light and dark themes.
- 6.4: no question is asked at closing (author).

After the second review (30 November 2026, author): the inspector is drawn by a new C++ object, `j.inspector` (rows grow with their text; possible
values follow the current one); **Add Band** and **Remove Band** act at the band shown through `array/insert` and `array/remove`; the reference
page is a short table that opens for details, with arrays in one row, in the colours of jamoma.org.

After later reviews (30 November 2026, author): the namespace browser became a native menu (see `2026-11-30-namespace-menu-design.md`), and the
`mapper` views, `j.send` and the colours of `j.ui` were changed as listed in `docs/conformance/m7-results.md`.
