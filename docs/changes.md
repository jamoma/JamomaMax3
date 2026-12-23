# Deliberate differences from the old JamomaMax behaviour

Milestone 1 (namespace and data). Everything not listed here behaves as the old objects did, and the old integration
tests (`tests/integration`, folder `Modular/j.parameter`) are the evidence. Differences are either additions, or things left out for a later
milestone (so a patcher that uses them will not find them yet).

## Changed or added behaviour

- **Initialisation order** of a model follows the old rule (priority, then name, then instance); the plan said creation order and that was wrong. No difference from the old objects.
- `j.model` has a left outlet that is not used yet (preset results come with the presets) and the dumpout on the right, as the old help patchers expect.
- `j.model` accepts `@amenities` and stores it; it had no effect in this milestone (see "Audio (milestone 6)").
- **Model lookup is deferred:** a data object finds its model after the patcher has loaded, so for a very short moment after creation it is registered at the top level. Nothing visible changes in a loaded patch.
- `ramp/function` defaults to `none` (behaves as linear); `value` answers nothing until the object is initialised. Both as the old tests expect.

## Left out for now (not in milestone 1)

- Message `dump` on `j.parameter`, `j.message`, `j.return`, `j.model`; attribute `style` is the standard Max one.
- `j.model`: attributes `alias`, `activity`, `presets`, `tags`; messages `preset:*`, `alias/remove`, double-click editing, `model/edit`, `model:help/open`.
- `ramp/drive external`; ramp functions other than `linear` and `none`; dataspaces other than gain, time and position.
- Nested models (a `j.model` inside the patcher of another model) are not given nested addresses; all models are at the top level.
- Objects not yet present: `j.unit` (three of the 82 old tests need it), `j.send`, `j.receive`, `j.remote`, `j.view`, `j.ui`, `j.out`, `j.in`, `j.out~`, `j.in~`, `j.map`, `j.cue`, `j.namespace`, `j.node`. The migrated help patchers show a comment where such an object was.
- Windows is built but untested (no Windows machine yet).


# Milestone 2 (send, receive and their neighbours)

Differences from the old behaviour, on top of the list above. The old test suite has no integration tests for `j.send`, `j.receive`, `j.in` or `j.out`; their behaviour was read from the old source (`docs/inventory/send-receive.md`, `docs/inventory/j.in-j.out.md`) and is tested by own Max tests.

## Changed or added behaviour

- **Binding does not poll.** The old `j.send` / `j.receive` retried up to 100 deferred times to find their model and then reported an error. The new ones resolve the address once the patcher has loaded and follow nodes that appear or go (an observer in the namespace). An object that cannot find its target stays unbound without a console error. A model that is created after the object (by script, long after load) is not followed. *(Closed in milestone 3: see below.)*
- **Wildcards:** a name of `*` in an address matches any name, and any instance unless the address gives one (`/model/*`); an instance of `*` matches any instance. (The old namespace had only the instance form in `find`; the name form is what `j.receive /model/*` needs.)
- **`j.receive` and `j.send` outlets:** `j.receive` outputs the address of the node as a message whose selector is the address; `j.send` reports `address <absolute>` and `error` on its dump outlet, as before. `#0`-style argument substitution in addresses is not done (it belongs to model abstractions with arguments, milestone 3). A `j.send` target that is a model forwards to the member named by the first symbol and only reaches data objects; a target that is another kind of message of the old model is not built.
- **Standalone parameters initialise themselves.** A `j.parameter` with no model sends itself `init` after the patcher has loaded (the old object did; this fixes the old integer-repetition test). `j.message` and `j.return` do not.
- **`dump`** is back on `j.parameter`, `j.message`, `j.return` and `j.model`.
- **Value messages run on the thread that sends them.** Ramp ticks arrive from Max's scheduler thread; the value-carrying messages of the data objects, `j.send`, `j.unit`, `j.in` and `j.out` are handled there directly, as the old objects did (Min would otherwise defer them to the main thread and lose most of a ramp).
- **`j.unit`:** new, with the `temperature` dataspace (Kelvin, Celsius, Fahrenheit; aliases K, C, F) as its default, as the old object. The dataspaces `angle`, `distance`, `color` and the others of the old library are not built (the help patcher shows comments for `color`).
- **`j.in` / `j.out` (data only):** values pass through; `mute` and `freeze` (out) act; `mix`, `gain` and `bypass` are stored and have no effect (the old ones acted on audio only). The nodes `data/in.N` and `data/out.N` hold the last value and are visible to `j.receive`; the attributes `mute`, `freeze` and the others are attributes of the Max object, not of the node, so `j.send` cannot set `data/out.1:mute`. The audio objects (`j.in~`, `j.out~`) are not built.

## Left out for now (not in milestone 2)

- Network OSC (`directory:` addresses beyond parsing, remote applications), `j.remote`, `j.view`, `j.ui`, presets (milestone 3).
- `j.map`, `j.cue` (milestone 3 and 4), `j.namespace`, `j.node` (decided in the milestone 3 plan).
- Messages and attributes removed from the reference pages because they are not built: see the ledger of milestone 2 and `docs/changes.md` above (preset messages of `j.model`; `type` and `dump` of `j.in` / `j.out`).

## Known gaps found in the milestone 2 review

- A `j.send` or `j.receive` binds to the model of its patcher once, after the patcher has loaded. A model that appears later (created by script) or is replaced under another name (`name.1`) is not followed; set the `address` attribute again. (Planned in the first draft of the milestone 2 plan; left out: it needs a model observer.)
- A `j.parameter` still drops a command that arrives while another command (on another thread, for example a ramp tick) is being processed, as the old object did.

# Milestone 3 (views, presets and the panel)

Differences from the old behaviour, on top of the lists above. The old suite has one `j.remote` test and none for `j.view`, `j.ui`, `j.node` or presets; their behaviour was read from the old source (`docs/inventory/presets.md`, `view-model.md`, `j.remote.md`, `j.ui.md`) and is tested by own Max tests and the old `qmetro` model.

## Changed or added behaviour

- **Models that come later, go, or are replaced are followed.** `j.send`, `j.receive`, `j.remote` and the data objects find their model again when it appears, is replaced or is deleted (an observer on the patcher-to-model map). This closes the milestone 2 gap. A `j.model` inside the patcher of another model is registered below it (`/outer/inner`), also when the outer one appears later.
- **A model without a name takes its class from the file name:** `qmetro.model.maxpat` is `/qmetro`, `qmetro.view.maxpat` is the view of class `qmetro`. Other patchers keep the milestone 1 rule (the file name with dots replaced).
- **`#1`, `#0` in abstractions:** Max itself replaces a whole-token `#1` (`qmetro.model #1`), and that is all that works. A `#1` inside a longer word (`m#1`) is **not** replaced: Max leaves it. `jamoma::substitute_arguments` exists in the core, tested, and is not used by any object yet.
- **`j.view`:** binds to the model named by its argument, else by the first argument of its bpatcher (either one absolute, or relative to the model of what contains the view: the model an enclosing view is bound to, or an enclosing model patcher, whichever is closer; since milestone 4 a `j.model` without an argument in a bpatcher likewise takes its name from the bpatcher argument; since milestone 4 `model:address <address>` also sets the address later, as in the old object), else to the model of the same class in the containing patcher (an argument `j.model`, which the old qmetro view writes, means the same). It does not register a node in the namespace (the old one was `j.model` compiled with a flag); what it is bound to is worked out when asked, so it follows models coming and going. A relative address in `j.send`, `j.receive` and `j.remote` inside a view is relative to the model the view is bound to. `dump` answers `model:address <address>` or `model:waiting`. `activity` and `alias` are accepted and have no effect. A `bang` (as the panel button of `j.ui` sends into a view that is a second panel) is ignored. `j.receive model:address` gives the address of the model the view (or model patcher) belongs to, as the old object did, so that a view can tell the views inside it. A view may also name an address below a model (for example `eq/filter.1`, one filter of the equalizer), not only a model. Such a view counts as bound while the model is there, whether or not that part exists at the moment (filters are added and removed while the patch runs); a wrong name below a model therefore shows as bound, with nothing in it, instead of waiting.
- **Presets** live in the core `Model` (`Model::presets()`), not in the `j.model` object. Messages: `preset`, `preset:new [<position>] <name>`, `preset:update`, `preset:delete`, `preset:clear`, `preset:names` (answers `preset:names ...` on the dump outlet), `preset:move`, `preset:copy`, `preset:rename`, `preset:interpolate <a> <b> <0..1>`, `preset:mix <preset> <factor> ...`, `preset:read [file]`, `preset:write [file]` (with `/again`). Positions in messages count from 1. `new` of an existing name stores again in place. Interpolation: numbers and lists of numbers of the same length are interpolated, any other value is taken from the nearer preset (the second at exactly 0.5); the old ramp-function branch is not built. Mix is normalised per entry by the factors of the presets that have it.
- **Preset files:** the text format of the old model file is read and written fully (`- preset "name"`, `- description "..."`, comments, `<address> <value...>`); the model reads `<patcher name>.presets.txt` (for `qmetro.model.maxpat`: `qmetro.model.presets.txt`) from the Max search path after its first initialisation and recalls `default`. The XML format of the old cue and application files is read and written by the core and is **not** connected to `j.model`. A file that is damaged is read as far as possible and reported on the console; a missing file, or one without presets, changes nothing. `WAIT` lines of old preset scripts are reported and skipped.
- **The `data` amenity:** a model has the parameter `data/active` (integer 0 or 1, default 1) unless `amenities` leaves `data` out; presets store and recall it. The audio amenities are accepted and have no effect.
- **Which shipped models have `data/active`:** only those whose patcher listens to it (`hi`, `mapper`, `osc_receive`, `qmetro`). The others say `@amenities none`, or `@amenities audio` for audio models, so their panel has no active button and their presets no `data/active`. `tools/package/check_amenities.py` checks this.
- **`j.remote`** has the outlets of the old object: `set <value>` (left), the value, a reserved outlet (the old object selected a UI object with it), dump. Every change of the node, the answer to the remote's own command included, comes out of both of the first two outlets (the old test reads it); `set <value>`, as before, sends the value to the node without output from this object (until milestone 4 it only showed the value here, which was wrong). A UI object that is dragged while a ramp runs stops the ramp (any command does). `highlight` is accepted and has no effect; the connected UI object is not inspected (both outlets always carry the value).
- **`j.ui`** is a drawn panel (Min has no text field): the address (or `waiting for a model:address`) and its menus (see "Help patcher review" below for their places since then). Create New Preset asks for a name since milestone 4 (see "j.ui additions" below); a preset is renamed with `preset:rename`. Where the file, preset editor and window items go has changed since (see "Help patcher review" below). No preset slider, no audio widgets. The colours changed in milestone 4 (see "j.ui colours" below). `dump` reports the state (`model:address`, `preset:count`, `presets`, `preset:current`). The size snaps to the grid of the old version, whole units of 150 pixels across and 35 pixels down (at least one of each; half a unit rounds down), whenever Max resizes the box; the attribute `snap` (default 1) switches it off. If the model has `data/active` (the `data` amenity), the header shows the old active button (filled while the model is on, a ring when it is off; a click switches it, and it follows the parameter); the message `active [0|1]` does the same from a patch and `dump` reports `active <0|1>`. The audio buttons of the old header (gain, mix, mute, bypass) are not built yet; they come with the audio objects. For the subwindow button and the freeze button see "j.ui additions" below.
- **A bang of a node of type none** (for example a `j.return trigger @type none`) reaches `j.receive` as a bang and `j.remote` as `set bang` out of the left outlet (so that a button blinks, as in the old object) and a bang out of the value outlet. Before, both dropped it as an empty value.
- **`j.receive`, `j.send` and `j.remote` follow their model quietly.** They bind again when a model comes, goes or is replaced, but only after the change has settled (one deferred call for a burst of changes) and only if the address that the written one resolves to is another than the one bound. A model of another patcher that is opened or closed therefore changes nothing and nothing is reported again; before, every receiver reported all its values again, and a relative wildcard such as `*/*` could for a moment resolve against the root and pick up the values of other models. The test `j_receive_other_models` checks it.
- **`j.maxhelpui`** (the title and description header that old help patchers loaded as a bpatcher) is gone: the help patchers use the header of Max, `jsui helpdetails.js` on the first tab and `jsui helpname.js` on the other tabs. The import cleaner (`tools/package/clean_patcher.py`) does this for imported help patchers. A patcher of your own that loads `j.maxhelpui.maxpat` shows a missing file. The test `package_references` checks that every bpatcher, `js` file and picture that a package patcher loads is in the package.
- **`j.node`** is a model registered at `<model>/<name>` with a priority: `Model::init` orders it among its siblings and initialises what is below it at its place.
- **`tags`** is accepted by `j.in`, `j.out` and `j.ui` (the old help patchers write `@tags jit_matrix`); no effect.

## Left out for now (not in milestone 3)

- `j.cue`, `j.map`, `j.namespace`, `j.textslider`, the audio objects and their amenities, network OSC, array objects (milestone 4 or later).
- File watching for presets files, `preset:edit` (the text editor window), aliases (`alias`, `alias/remove` are accepted by name only), `model:help/open` and `model/edit`.
- Text entry in the panel, the preset slider panel, the light/dark follow of the panel, embedded `#1` in names.

## Known gaps

- Windows: nothing of milestone 3 has been built or run there (see `docs/conformance/m3-results.md`).
- The look of `j.ui` and its menus had not been checked by eye in milestone 3 (see `docs/conformance/m4-results.md` for milestone 4).
- `tools/maxtest/open_help.py` and `run_maxtests.py` still end Max with `pkill` if it has not quit by itself after 30 seconds (milestone 1 leftover).

## j.namespace (milestone 4)

- Built: `address`, `output`, `format`, `relative`, `update`, `sort`, `depth`, `namespace`, exploring, and the selection (`select`, `select/all`, `select/none`, `selection/refresh`). A selection is shared by name (`namespace`, also used by `j.cue`); without a name it is private and is not output.
- **Filters** (built in milestone 5; in milestone 4 they were not): `filter/set`, `filter/remove`, `filter/info`, `@filter/list` and the ready-made filters `data`, `parameter`, `message`, `return`, `model`, `view`, `none`, `remote`, `in`, `out`, `in~`, `out~`, `genericTag` and `noGenericTag`. As before, changing a filter clears the selection at and below the explored address. Differences: `view`, `remote`, `in`, `out`, `in~` and `out~` list nothing, because those objects are not nodes in this version; the texts are C++ (ECMAScript) regular expressions.
- An address that does not exist gives an empty result of size 0. `update` explores again only when the result changes.

## j.map (milestone 4)

- Built: the mapper and all 38 functions of the old function library, the four thresholds, `reset` and `dump`. No `clipmode` and no output clipping by default, as before.
- The parameters of a function (`base`, `powerValue`, `curveList`, ...) are set by message, not as arguments at creation; the name alone is answered with the value. (In milestone 4 `j.map` listed and accepted them only as `power/value`; since milestone 5 each has one name, the old one.)
- Numbers that are not finite never leave the outlet: a limit that is not finite is ignored, an input that is not a number gives the lower output limit. An unknown function or symmetry is refused with a console error; the base of `exponential` and `logarithm` is kept between 0.000001 and 100000.
- `ramp` applies to what is sent to the output parameter, not to the outlet.
- The graphical editor of freehand curves (`j.function_edit`) is not built.

## j.cue (milestone 4)

- Built: the cue manager with its messages (new, update, append, recall, next and previous, output, interpolate, mix, move, delete, order, rename, copy, clear, optimize, get and set, selecting what is stored, text and XML files, the editor).
- The text file keeps the description in a comment line `# description: ...`, which the old object ignores. A file ending in `.xml` is read and written as XML.
- A file or an edited text without any cue changes nothing and reports it. A recall that starts at an address does not change the current cue. Recall reports the lines whose parameter does not exist.
- `sequence` is not built (it was not part of the object of this version).

## Preset editor (milestone 4)

- `preset:edit` opens the presets as text in Max's editor window; closing it replaces the presets. New: `preset:edit/apply <text>` does the same from a patch (`\n` stands for a line break). The same window is used by `j.cue edit`.

## Model arguments and `osc_receive` (milestone 4)

- A `j.model` without an argument of its own takes its name from the first argument its patcher was loaded with, in a bpatcher or as an abstraction (`osc_receive.model osc_rcv` registers as `osc_rcv`), as the old object did; `j.view` finds its model the same way. The text of the box is read for this, as the old code did. So `qmetro.module q1` registers its model as `/q1` (until now it was `/qmetro`). Subpatchers (`p`) take no name from their box, and an argument that starts with `#` or `@` is not a name.
- **`osc_receive`** is ported. One change in the patcher: the old one listened to `:data/active`, which names an attribute and not the parameter, so by the reading of the old address rules the switch had no effect; it now listens to `data/active`.

## j.ui additions (milestone 4)

- **Create New Preset** asks for the name as before. A name that is taken is numbered (`<name> 1`), an empty one becomes `preset <n>` (the old object sent the name on as it was). New: `preset:name <name>` does the same without the dialog.
- **Second panel:** the button with a plus sign is shown when the outlet feeds an inlet of a subpatcher; a click (or the new message `panel`) sends `bang`, titles the subpatcher with the model address and opens it. A cord made while the patcher is edited shows the button at the next redraw, for instance on locking. The outlet also carries the menu messages.
- **Not built:** the freeze button and `view/freeze`. Nothing in the old version created or read `view/freeze`, and the freeze button was never shown. `data/freeze` stays a reserved address.

## j.ui colours (milestone 4)

- The old panel had fixed light colours (light grey panel and header, black text and highlight). A colour attribute at its default is now automatic and follows the patcher and the Max theme (see `CHANGELOG.md`); a patcher that saved colours keeps them as chosen colours. A colour set to exactly the new default value counts as the default. The Inspector shows the default values, not the colours drawn.
- The package's own patchers save no `j.ui` colours, and the import cleaner (`tools/package/clean_patcher.py`) removes them from imported patchers.

## j.textslider (milestone 4)

- **Colours:** the old object had fixed light colours (a grey track, a near-white bar, black text). The new defaults follow the colour theme of Max (see `CHANGELOG.md`); where a theme gives no colour, the defaults are a dark set. A patcher that saved the old colours keeps them as chosen colours. A colour set to exactly the new default value counts as the default and follows the theme.
- The pointer stays visible while dragging and is not put back at the knob on release.
- **A click no longer moves the value** (22 December 2026): `clickjump` is gone, so that an accidental click during a performance cannot make, for
  instance, a gain jump. A drag starts from the current value. A patcher that saved `clickjump` opens as before and ignores it.
- **Typed values** are new: click the slider, type a number (digits, minus, point) and press Return or Tab, or click elsewhere. The number is
  limited to `range`; Escape cancels. Return or Tab also releases the slider: it takes no more keys until it is clicked again (so does Escape when nothing is typed).
  While the slider has the keyboard it has a frame in `knobcolor`, and its value is highlighted until something is
  typed.
- **Text and value** (29 November 2026): both are shown, the text left and the value right, each 10 pixels from the edge and centred from top to bottom. When they do not fit with 8 pixels between them, the text is shown, and the value in its place while the mouse is over the slider or drags it. `showvalue 0` hides the value (before, it kept the value from replacing the text).
- **`textpos` is gone:** it placed the text by hand. A patcher that saved it opens as before and ignores it; the message `textpos` is not understood.
- **Font:** the new attribute `fontsize` sets the size of the Arial text, 12 by default (before, always 10); a new slider is 22 pixels high. The patcher's default font and the Format palette do not set it (Max's own font attributes would take `textcolor` away).
- **`fromzero`** is new (22 December 2026): the bar runs between zero and the value, to either side, for ranges around zero; off by default, when the bar fills from the left as before. The view of `emboss%` uses it for its three masks.
- **`prepend`** is new: a symbol put in front of every value that is output; empty (the default) gives the value alone, as before. The new message `noprepend`, `prepend` without a value, or an emptied Inspector field removes it.
- **Contrast:** an automatic background is shaded where it would be hard to tell from the patcher, and an automatic border is a grey that stands out on it.

## Help patcher review (27 November 2026)

Corrections after the author went through the help patchers:

- **Priority 0** means none and comes after every other priority, when a model initialises and in sorted lists; a preset is stored level by level (as the old objects).
- **`j.remote set <value>`** sends the value to the node without output from this object (it only showed the value before).
- **`j.unit`** sends `UnitMenu` (not `UnitsMenu`), `units.get` takes a dataspace, and `getdataspace`, `getinput`, `getoutput` answer.
- **Ramps follow the easing functions** of the function library; `ramp/function/parameters` lists the parameters, which are set and read by their names. The drives are `max`, `system` and `none`.
- **Addresses** may name attributes with a slash (`x:ramp/function`).
- **Attributes** that are true or false show as toggles, those with fixed values as menus (the unit of a parameter does not: it depends on the dataspace).
- **`j.model alias` and `alias/remove`** are built: a model and what is below it can also be reached under a second address.
- **`j.init`** follows its model when it moves while the patch loads (models inside models report again), and takes the address of a model as argument. While a patch loads, a model inside a model is initialised by that one, in order of priority, and not on its own first (the old version printed a few more start reports then).
- **`j.ui`** has the two menus of the old header, opened at the top of the panel: the circle with a downward triangle at the far left (the model and its presets) and the
  address beside it (the models of the same class, and the user-defined and generic parameters, messages and returns). Differences: choosing a parameter, message or return sends
  `model:reference/open <address>` out of the outlet instead of opening the inspector window; **Edit Current State** and **Open Preset Interface** are grey (not built);
  the preset file items act on the `j.model` of the model, as before; the reference, help and internal items only send their message out of the outlet; a model of the same class can be chosen only in a view. New: `menu:list` and `menu:choose`.


# Milestone 5: arrays

`j.parameter_array`, `j.message_array`, `j.return_array` (and `j.remote_array`) behave as the old ones, except:

- Values sent to all instances reach them in index order (the old order came from an internal table).
- Setting an attribute leaves the selection as it is (the old code left it pointing at the last instance).
- Instance 256 can be selected (the old code failed there).
- `+` and `-` step every instance when all are selected (the old code stepped only one).
- A float in the right inlet selects an instance, rounded down (the old code treated it as a value).
- Instances made when an array grows get the attributes set so far; the ones that exist are left alone (the old code applied the box attributes to all of them again).
- `dump` answers the attributes of the watched instance and `format` on the dump outlet (the old arrays answered nothing).
- `set` and `setArray` of `j.remote_array` show nothing here for any instance (the old object held back only the first answer when all were selected).
- `j.remote_array` has no `description` and `tags` attributes, like `j.remote`.
- `<model>:initialized` can be followed by `j.receive` and `j.initialized` as before (0 while the model initialises, 1 when it is done). Models have no other attribute that can be followed this way.
- `mapper`: the parts of its help patcher that show the audio model `degrade~` and the model `mouse` are replaced by comments; the same holds for `j.initialized.maxhelp`. The presets of `mapper` still name addresses of those models.
- `j.map` answers its attributes when their names are sent without a value, as before (milestone 4 did not; `mapper` needs it for `function/parameters`).
- `j.route` behaves as the old object. An empty `searchstring` matches nothing (the old code read outside its text), positions left over from a longer earlier `searchpositions` are not searched any more, and there is no limit on the length of the search text.
- Attribute queries: `j.map`, `j.route`, `j.remote`, `j.remote_array`, `j.send`, `j.receive`, `j.model`, `j.view`, `j.node`, `j.in`, `j.out`, `j.cue`, `j.namespace` and `j.unit` answer `<name> <value>` on the dump outlet to an attribute name sent without a value, and to `get<name>`, as the old objects did (before milestone 5 most did not). The data objects and data arrays answered the bare name before and answer `get<name>` since milestone 5 too. In `j.ui` and `j.textslider` a colour name without a value restores the automatic colour.
- A `bang` to `j.remote` goes to the node, which outputs its value to every object on it (before milestone 5 it was lost).
- `array/resize` with something other than a number is an error and leaves the array as it is.
- The `angle`, `distance`, `speed`, `orientation` and `none` dataspaces and the `speed` unit of `time` are built. They behave as before, including the rounded factors for inches and feet. One difference: converting a quaternion at straight up or down to `euler` no longer risks giving no number.
- **An array in a vector dataspace starts as a vector.** The old `TTData` gave every array the default `0.`, one number, whatever its dataspace, so a position, a colour or an orientation started as a single value. Here an array whose dataspace has vector units (`position`, `color`, `orientation`) starts with as many numbers as its unit has, all 0: `xyz`, `aed`, `openGL`, `daz` 3, `xy` and `ad` 2, every `color` unit 3, `euler` 3; `quaternion` `0. 0. 0. 1.` and `axis` `0. 0. 0. 0.` (the rotation of nothing: four zeros are no quaternion). The default and the value follow a change of the unit, unless `@default` was set or a value was sent. Scalar dataspaces, no dataspace and the other types keep the single `0.`. Tested in `type_array/default_vector` and in `data_test.cpp`.
- The `color` dataspace (units `cmy`, `hsl`, `hsv`, `rgb`, `rgb8`) is built. Differences from the old code: a grey converted to `hsv` has hue 0 (the old gave no number), and hues outside 0 to 360 wrap around (360 degrees in `hsv` gave magenta before).
- The `mouse` model (with its view, module, presets and help patcher) and `j.function_edit` (with its help patcher) are imported, with default colours and Arial as other imported patchers. The help patchers that showed a placeholder for them, and for `j.unit` with the `color` dataspace, show the real objects again.
- The left outlet of `j.model` reports the changes of returns, and of generic parameters and returns, again, as the old object did (since milestone 4 it reported only the other parameters, so a model such as `mouse` sent nothing out).
- The model `osc_receive` listens on UDP port 12000 by default (before: 11111, on which some network equipment broadcasts packets that are not OSC, filling the Max console with errors). A patcher that sends to 11111 has to send to 12000, or set the `port` parameter of the model to 11111.
- The left outlet of `j.view` reports again, as `<name> <value>`, the changes seen by the named remotes of the view (`j.remote <address> <name>`, relative addresses only) and by the parameters and returns in the view patcher. Not as before: two remotes with the same name are both reported under that name (the old namespace numbered the second one), views inside a view do not pass their reports on, and the elements of `j.remote_array` are not reported. Messages sent into the view are still repeated out of the outlet.

## The menus of `j.ui` (milestone 7)

- **Open Model Help Patch** and **Open Model Internal** open their window again: `j.model` answers `model:help/open` and `model:internal/open`, as
  the old object did. The help patcher opens without the reference sidebar. A model without a help patcher gives one line in the console.
- **Open Model Reference Page** opens a page made from the running model, in the web browser (no longer the Max reference page): parameters,
  messages and returns as in the old `<class>.model.html` pages, in the colours of jamoma.org. Each row shows name, description, type, range and
  unit, and opens to show the other attributes; the instances of an array share a row; generic items come last. New: `model:reference/write [file]` writes it without
  opening it. The dump outlet of `j.model` answers these messages with the file, or `missing`.
- `j.ui` still sends the three messages out of its outlet; a `j.view` they reach now ignores them.
- **Edit Current State** opens the text window again (messages `state:edit` and `state:edit/apply` of `j.model` are new). It holds one
  `<address> <value>` line for each parameter, addresses relative to the model. Closing it sends only the lines that were edited; the old object
  recalled the whole text. A double click on the panel no longer opens it.
- **The inspector** (a choice in the address menu, or `model:reference/open <address>` to `j.model`) is written new: a window around the new
  object `j.inspector`, with the name of the old `j.reference_interface.maxpat`. It shows the attributes and follows the node, lists the possible
  values of `type`, `clipmode`, `dataspace`, `unit`, `ramp/drive` and `ramp/function`, and changes nothing (the old window could edit them). A node
  that is gone is shown as `(gone)`. It opens locked in presentation, a second request for an address brings its window forward, and the windows
  belong to the `j.model` and close with it.
- **Unsaved presets** show (new): a dot on the menu circle of `j.ui`, and `presets/unsaved 0|1` from the dump outlet of `j.model` (and in the
  `dump` of `j.ui`). Presets are unsaved while they differ from the file last read or written; a change with `preset:edit` counts, a recall does
  not. Nothing is asked when a patch is closed.
- **An altered preset** shows (new): once a value has left the current preset, its line in the menu has a dot in place of the tick
  (`menu:list` adds `altered`). Lines of a preset with a unit are not compared.
- `preset:recall <name or position>` is a message of `j.model` again, beside `preset`.
- An address ending in `:inc` or `:dec` steps a parameter again.
- `j.parameter_array`, `j.message_array` and `j.return_array` take `array/insert <n>` and `array/remove <n>` (new): an instance is put in or taken
  out at that number, and the later ones move with their values and attributes.
- `equalizer~.model` has the messages `band/insert <n>` and `band/remove <n>` (new). **Add Band** of the large view puts a band, with the default
  settings, after the one shown and shows it; **Remove Band** removes the one shown. The old buttons added and removed the last band.
- The panels of the model views (`input~`, `output~`, the large `equalizer~` and `mapper` views) follow the Max theme (`live_surface_bg`), so that
  their text and dials can be read in light themes; the old views had fixed or Max's default dark panels.
- The small `mapper` view opens the large one with the panel button of `j.ui`, as other views do. The old view had a second button of its own
  with `pcontrol`, and an empty subpatcher that gave `j.ui` its button; the first button lay on the active button. The large view still binds to
  its model only once its window is used.
- **Open Preset Interface** is gone from the menu code. The old object made the item but never showed it, and the window is not built.
- **Both menus of `j.ui`** begin with the class of the model, in grey (new in the menu of the model and its presets). Choosing the line closes
  the menu and does nothing else.
- **Numbers** that become text (reference page, inspector, state editor, presets files) are written out: `100.0` and `16000.0`, no longer
  `1e+02` and `1.6e+04`. Only very large and very small numbers have an exponent.
- **The mapper views fetch the range** of an input or output as soon as it is chosen, as **Get** does (new; the old views left 0 and 1 until
  **Get** was pressed). A preset or a message that sets `input` or `output` leaves the minimum and maximum alone.
- **Input and output of the `mapper` can be cleared:** the new **⨯** beside each address field sets `input` or `output` to `none`, and `none`
  now releases both. The old model dropped it on the way to the output, which went on addressing the old parameter. Minimum and maximum stay.
- **The namespace browser is a menu** (new). The button of `j.namespacebrowser.view` opens a native menu (`j.namespace_menu`) with submenus that
  follow the addresses, where the old object opened a window with a search field. A `mapper` input is offered parameters and returns, an output
  parameters and messages. There is no search; an address can still be typed in the field.
- **The large `mapper` view** has a number for each threshold (new; they could only be set by message). Its pad shows the curve and the red
  position lines again, and the pad follows the colour theme of Max.
- **The output up threshold of the `mapper`** now takes effect: the old model had no connection from it to `j.map`, so it stayed at 1 and
  returned to 1 when the output was chosen again.
- **Threshold actions of the `mapper` are sent only when their threshold is crossed.** The old model also sent an action when it was typed or
  set, for example by a preset.
- **A lit bypass button of `j.ui`** is amber with a black letter; the old dark blue could hardly be told from a dark header. A lit mute button
  is a stronger red with a white letter in every theme. The active
  button and the **+** button keep their ring while lit, as the other buttons of the header do.
- `limiter~`: the description of `limiter/active` speaks of the limiter, no longer of the saturation effect.

## Audio (milestone 6)

- Audio read by address (`j.receive~`) is one block late, however the patch was built (the old object was 0 or 1 block late). A part of a patch that is muted from the start may be 2 blocks late after it is unmuted, if its source is processed after the receiver.
- `j.in~` and `j.out~` (one channel each, nodes `audio/in[.instance]` and `audio/out[.instance]`):
  - Changes of `mute`, `bypass`, `mix` and `gain` are reached over 10 ms (the old objects switched at once and ramped the gain over one block). When audio
    starts, the values apply at once.
  - `gain` of an output that nothing sets is 1 (0 dB). The old object stored 100, left from the time the value was a MIDI value.
  - An input with another vector size or sample rate than its output (one of them in `poly~` or `pfft~`) is not mixed in, and the output says so once in the
    Max window each time audio starts.
  - Signals are sent into `j.in~` by `j.send~` (milestone 9, below).
- A model with audio ports gets `audio/mute`, `audio/bypass`, `audio/mix` and `audio/gain` as before (the `audio` amenity). Attributes given to a model's
  patcher or abstraction (`limiter~.model limiter @amenities none`) are set on its `j.model` again, as the old object did. A ramp of `audio/gain` or
  `audio/mix` reaches the audio in glides of 20 ms.
- `j.ui` shows the audio controls of its model (gain and mix dials, mute and bypass buttons), left of the active and panel buttons. They act on `audio/*`
  only (the old buttons also reached `data/*/mute`), the shift-click highlighting of the old panel is not built, and `gain <dB>`, `mix <percent>`,
  `mute [0|1]` and `bypass [0|1]` are new messages that do what the controls do.
  A second panel that is a view opens titled with the model that view is bound to (before: the model of the panel clicked), and its window is fitted to its
  first `j.ui` (as placed in the presentation, if the view opens in it): width and height reach the panel's right and lower edge. The toolbars stay, and the
  patcher does not count as changed, so the size saved in the view file is not touched.
  The button with the plus sign (and the message `panel`) now also closes the second panel; it is lit while the panel's window is open, however that was
  opened or closed (looked at four times a second), and `dump` answers `panel/open`. The active button carries the letter `a`.
  A double click on the gain or mix dial gives the default value of the parameter (0 dB, 100 percent); this is new.
- `j.send~`: the signal is added to a `j.in~` **one block late**, whichever object Max runs first (the old object was 0 or 1 block late). The target can be a `j.in~` or a value object (it gets the mean of each block, set every 2 ms at control rate); a `j.out~` is not a target (the old page said it could, the old code did not). A sender with another vector size or sample rate (`poly~`, `pfft~`) is silent, and the `j.in~` warns once each time audio starts. At most 64 senders add to one input.
- `j.receive~`: a source with another vector size or sample rate (one side in `poly~` or `pfft~`) is silent, with one warning each time audio starts. At most
  64 sources are added up. An address that names an attribute (`audio/out.L:gain`) gives its value as a constant signal.
- The audio models are the old patchers, imported with default colours and Arial (without their `.html` pages).
- Exception: the `filtergraph~` objects of the `equalizer~` and `filter~` views keep their old colours. The large equalizer view stacks three of them, and with default colours the top one hid the curves below.
- `j.panorama~` is now called **`j.stereo_balance~`**: with two inputs it sets the balance of a stereo signal without mixing the channels; with one it pans. The old name is an alias (`package/Jamoma/init`), so patchers that use it open unchanged. The old `j.balance~` (matching the level of a signal to a reference) is not built yet; it is to be called `j.level_balance~`.
- `j.dcblock~`, `j.stereo_balance~` and `j.overdrive~` (an argument sets the channels, 2 without one): `mute` and `bypass` are faded over 10 ms (the old objects
  switched at once). The attribute `sampleRate` and the messages `test`, `calculate`, `resetBenchmarking` and `getProcessingBenchmark` of the old framework
  are not built. A sample that is not a number does not stay in a filter.
- `j.limiter~` delays its output by `lookahead` samples and eases the gain down ahead of a peak, as the old documentation describes; the old code did
  not delay. Sound below the threshold passes unchanged; the old code also turned it down by a threshold below 0 dB. `bypass` passes the input
  without delay, so a model's `audio/mix` between 0 and 100 mixes the dry signal with a delayed one. The other points about `j.overdrive~` hold for it.
- A `j.in~` that stops being processed while its `j.out~` runs (inside a disabled subpatcher) is heard as silence by that output.
- A model that is placed again because its parent model goes or its name changes keeps the values of its audio controls, as its parameters keep
  theirs. A parent model that appears initialises it again, audio controls included.
- `j.stats` behaves as before; a number that is not finite is ignored, and a window that grows no longer reads values from before (it forgets, as before).
- `balance~`: `shape` and `mode` now reach the panner. In the old patcher an `unpack s s` never passed their single word on; `j.pass` with the names
  replaces it and the `select` after it. Its module is not imported yet. The old presets wrote `Mode` with a capital M, which names no parameter, so recalling one never set the mode;
  they now write `mode`.
- Help patchers: `startwindow` objects are removed, so that opening one never starts sound; `js helpstarter.js`, a script that is not in the old
  repository either, is removed from four model help patchers; `j.send~` is a comment (not built yet).
- The view of `balance~` lay in the folder of another model (`imaging/panning`) in the old repository; it is now beside its model and in the help patcher.
- `filter~` (model, view, module, presets and help patcher) is the old one, imported with default colours and Arial, with a reference page for its help header.

## Cue scripts (milestone 8)

The `cue_script` model and view are the old patchers; the script handling inside the model is now the object `j.cue_script`. Differences:

- A name that the script does not have is reported, and a running cue goes on (the old patch stopped it).
- A cue named by a number is found however the number is written (`cue 1` finds `CUE 01`).
- Lines that are not understood, a second cue with a name already used, and a `WAIT` without a time are reported with their line numbers when the
  script is read (the old patch said nothing). An address that nothing answers to is reported once in each run of a cue; lines to `view/freeze`
  and `view/highlight`, which are not built, are skipped without a word.
- `#` inside double quotes is text, not the start of a comment.
- A line with an address alone sends the message without a value.
- `script/save` with a name without a folder writes beside the top-level patch, not beside the model.
- A file saved without changes leaves a running cue alone. A file that has no cue leaves the script in use as it is.
- The window of `script/view` takes an edited text into use when it is closed; the file changes only with `script/save`.
- The message names of the older version (`loadScript`, `view`, `editWith`, `saveScript`, `getState`) are gone: use `script/read`,
  `script/view`, `script/edit_with`, `script/save` and `get_state`.
- The text of `get_state` has an empty line after the lines of each model.
- The help patcher has no tab for the TextMate bundle (it showed a web page) and no `cue_conventions` box (development notes).
- The demo script is `cue_script.demo.cuescript.txt` (was `cue_script.demoscript.txt`), so that the editor packages give it their syntax.
- The demo script has the present parameter names: `/filter_help/type` (was `filtertype`), `/filter_help/gain` (was `filtergain`),
  `/output_help/record/file/type` (was `record/filetype`); the line for `/input_help/balance`, which no model has, is gone.

## The editor bundle "OSC for Jamoma"

From JamomaDoc (2014), now in `package/Jamoma/misc/editors`, with a Sublime Text package made from it. Differences from the old bundle:

- Snippets write the present names, to be typed after `address:` and so without a slash: `default` and `stepsize` (were `/value/default`,
  `/value/stepsize`), `range` (was `/range/bounds`),
  `repetitions/filter` (was `/repetitions/allow`, which meant the opposite), the drives `max`, `system` and `none` (were `scheduler`, `async`,
  `queue`; with a name that is not a drive nothing ramps) and the present ramp functions (no `cosine` and no window functions).
- Removed, as nothing here takes them: `granularity`, `mix:weight`, `name`, `view:freeze`, and `KEYCUE`, `/CONFIG`, `/AUTOFOLLOW` and
  `global` of `cue_manager`. A `KEYCUE` line is not understood, and the lines below it belong to the cue above.
- The snippets for the settings of ramp functions (`base`, `coefficient`, `offset`, `powerValue`, `symmetry`, `width`) write the setting
  alone, to be typed after `address:`.
- Removed: **Show CUE List** (it needs Ruby 1.8; the editor's symbol list shows the cues) and its **Help** page.
- New snippets: `wait`, `ramp`, `ease` and `unit`. Snippets work in cue scripts only.
- Colouring: `CUE`, `WAIT` and `ramp` only as words of their own, whole addresses, attributes, numbers, and `#` inside quotes as text.
- File names have no colon, so the repository can be checked out on Windows.
- New: a script named `*.cuescript.txt` or `*.cuescript`, or whose first line is `# OSC for Jamoma`, gets the syntax without being asked.
- New: a second syntax, **Presets**, for `*.presets.txt`, with a list of the presets.
- The bundle is named **Jamoma** (was "OSC for Jamoma") and its syntaxes **Cue script** and **Presets**; TextMate, with one list of languages,
  shows them as "Jamoma: Cue script" and "Jamoma: Presets".

## Addresses of attributes

An attribute is written `address:attribute`, as in `/model/gain:ramp/function`. A slash after the colon (`/model/gain:/ramp/function`,
`time:/unit`) is deprecated: it is read as the same and reported in the Max console, once for each spelling, and for a cue script with the line
number when the script is read. To replace it, search the patch (opened as text) or the script for `:/`. Directories keep theirs
(`app:/output`).

## Messages from the scheduler (`j.send`, `j.remote`, `j.receive`)

- Fixed: what these objects get from the scheduler thread (Overdrive on: `metro`, `delay`, MIDI) is handled in the order it arrives. Before, `address` (and `unit`, `active`, `freeze`) could take effect after the values that followed it, and of several addresses set in one event only the last counted, so values reached the previous or the last address. A `deferlow` in front, used to get around this, is not needed. All of it now takes effect later, on the main thread; this includes `bang`, `dump` and the other messages of `j.receive`.

## The `qmetro` help patcher

The two messages that change the unit of `time`, and the comments about them, are removed: after them the metronome received the number in the
new unit. Values with a unit (`time 4 s`) work as before.

## Settings of ramp functions

As in the old library, the settings of the ramp function in use are attributes of the parameter under their own names
(`/model/x:powerValue 3`). Choose the function first: a setting the function does not have is reported like an address that nothing answers
to, and so is a value the function refuses. Choosing a function again starts from its default settings. `power` raises to the power
2^`powerValue`, as the old function did (`powerValue 3` is the eighth power).


## Audio models (milestone 9)

- **Names of values start with a small letter** in `balance~` and `panning~` (`mode`: `fastMode`, `precisionMode`; `shape`: `equalPower`, `linear`, `squareRoot`) and in `crossfade~` (`shape`: `equalPowerFade`, `linearPowerFade`, `squareRootFade`; `mode`: `fastMode`, `precisionMode`), as in `j.xfade~` and `j.stereo_balance~`. The models, views, help patchers and preset files of the package are changed, and those of `input~` and `output~` that set a balance. A preset file, patch or cue script of your own that writes `EqualPower`, `FastMode` and the like must be changed: the match is by case.
- `j.send~`: an input takes in 64 senders. A 65th is not added, and `j.send~` now says so in the Max window (it was dropped without a word). It is not added later by itself; send its `address` again. A sender whose address names no value object no longer searches the namespace every 2 ms.
- **Fixed:** `j.parameter`, `j.message` and `j.return` handle a value and the message `address` from the scheduler (Overdrive) in the order they arrive; a value sent after a new `address` could reach the previous one (as was fixed before in `j.send`).
- **Fixed:** a preset position or factor that is not a finite number (`preset:mix`, `preset:new`, a recall by number) and a channel argument of `j.xfade~` that is not one no longer give an undefined result: a factor counts as 0, and the number of channels as 1.
- `delay~`: the message `delay` (both channels) was connected from the second outlet of `j.message`, which was its value output in the old object; in the new `j.message` the value is the first outlet and the second is the dump outlet, so the connection is moved to the first. Nothing else is changed.
- `echo~`: the description of its `clear` message had commas; they are taken out (a comma in a description is a bad idea in an object box). (The message `clear` could not be reached by an address, `/echo/clear`, when `echo~` was imported; the fix of the instance numbers of value objects, below, mended it.)
- `multidelay~` makes no sound until its default preset is recalled (its limiter is inactive until then, as in the old model); its `delay/max` is 0 until then too, so no delay lines exist.
- `hilbert_modulator~`: a patchcord from the second outlet of `j.in~` (which Max 9's `j.in~` does not have) to an empty message box is removed; the default preset named `modulating_requency` and now names `modulating_frequency`. `lower_sideband/active` **adds** the lower sideband to the upper one (both at the same level), as its description says; it does not replace it.
- `noisegate~`: `lookahead` is stored from 0 to 100 samples but its `delay~` holds 10 samples at most, so values above 10 act as 10 (as in the old model; not changed). The test covers 5 and the default 10.
- `sine~`: `oscillator` takes the names of the menu; `"sawtooth (anti-aliased)"`, `"triangle (anti-aliased)"` and `"rectangle (anti-aliased)"` must be written in quotes (a name with a space is one symbol). The imported model first called them `(aa)`, which the view's menu did not match. The sawtooth runs from 0 to 1 and the triangle and rectangle are ±0.5, all times 0.1.
- `10harmonics~`, `risset_glissando~`: they use the component `j.list2parameter` (imported with its help patcher, `patchers/components/data/list2parameter`). The partial factors of `10harmonics~` take effect when `frequency` is sent again; `factor.N` is set one by one.
- `risset_glissando~`: `js helpstarter.js` is removed from its help patcher, as in the four earlier ones. With one oscillator the level is higher than with ten (the bell weights of the ten add up to less).
- `panning~` (model, view, module, presets and help patcher): the old one, imported. Its old folder also held a second `balance~.view.maxpat`; that file is not imported again, because `balance~` has its own view beside its model (milestone 6). The module uses `panning~.view.maxpat`. In `FastMode` the position is rounded down to 1/510 steps, as the old tables were.
- `j.xfade~` (new in this version; the old object had no reference page text): one channel without an argument, `2N + 1` inlets and `N` outlets and the dump outlet. The position is one value for each signal vector, the first sample of a connected signal (no per-sample position, no smoothing); the attributes are `shape` (equalPower 0, linear 1, squareRoot 2), `mode` (lookupTable 0, calculate 1) and `position` (0 to 1, 0.5), set by number or by name; no `mute`, `bypass` or `clear`. The lookup tables are those of the old library (512 points: `cos(i/511 pi/2)` and `sqrt(1 - i/511)`), computed in double precision.
- `crossfade~` (model, view, module, presets and help patcher): the old one, imported. Its `position` runs from 1 to 2 and is smoothed by a `line~` of 5 ms; because `j.xfade~` takes the position once for each signal vector, a change still arrives in vector-sized steps.
- `spectral_gate~` (model, view, module, presets, help patcher and the `pfft~` patcher `j.spectral_gate~.lib`): the old one, imported. Two changes for Max 9: the model sent `parameter base 10.` to two `j.map` objects, which the present `j.map` does not take (the setting of a function is `base 10.`; without it the response mapping would have run with another base), and a patchcord without a source object is removed. Its `j.xfade~` objects work inside `pfft~` (two for each frame instance, four instances). `threshold` is in the old units: the model changes its sign and turns it into a gain, which is the level a bin of the spectrum must reach (a loud 1 kHz tone of 0.5 is about 512 in these units): -30 gates a tone 40 dB below it, -10 does not. `invert` swaps what passes and what is gated. The default preset has the limiter inside at +6 dB of preamp.
- `soundfile~` (model, view, module, presets and help patcher): the old one, imported. Max 9's `sfplay~` posts "no open file" when it is told `fclose` with no file open, and the model did that at every load (its path starts as `none`); a gate (four small objects) now sends the close only after a file was opened. Nothing plays when the patcher opens, and a loaded file does not play before `file/play`. The Max test uses the sound file `jamoma_test_tone.wav` (made by `tools/maxtest/make_test_tone.py`: 1 s at 24 kHz, 440 Hz left, 880 Hz right); a half second file left gaps at double speed, and the level at double speed is about 12 % below the ideal (the pitch is exact).
- `scope~` (model, view, module, presets and help patcher; the old `scope~.view.html` is not imported): the old one. The model has only parameters (`range`, `monitored_model`, `buffer/pixel`, `buffer/samples`); the oscilloscope is the Max `scope~` in the view, fed by two `j.receive~` that listen to `<monitored model>/audio/out.L:signal` and `.R:signal`. `buffer/pixel` is the `calccount` and `buffer/samples` the `bufsize` of the `scope~`. `range` is in decibels and works as written in the old view: the value changes sign before it becomes a linear range, so `range -6` shows ±1.995. `js helpstarter.js` is removed from the help patcher, as in the others. A monitored model that goes away or never was leaves the scope without a signal and makes no error.
- `hipnoscope` (model, view, 48 presets, the two `jsui` scripts `j.hipno8circles.js` and `j.hipnopuck.js`, the one-blob view generator, `preset_converter` and the help patcher): the old ones, imported. The view needs two arguments, the model and a size (`hipnoscope.view hipnoscope 250`, as `amogwai~` gives it); opened without them it posts that it does not understand `#2`. The eight colour pictures it draws with (`aqua.png` ... `yellow.png`) were only in the old repository (`media/hipnoscope-colours`); they are in `package/Jamoma/media/hipnoscope-colours`. `preset_converter` sent `parameter base 10.` to a `j.map` (the present `j.map` takes `base 10.`, as for `spectral_gate~`). The interpolation of the model (the puck brought inside the unit circle, the distance to each blob in units of its widths, `1 - distance` cut at 0, normalised; all eight equal if none is above 0) is checked for all 48 presets, weight by weight, against the same formula written out in the test. How the view looks has not been judged by a test (see `docs/conformance/m9-author-review.md`).
- `amogwai~` (model, view, module, 12 presets and help patcher): the old one, imported, with two additions to the core that it needs (and that the old objects had):
  - `j.send` can send `preset:mix` to a model, as `<model>:preset:mix` or the old form `<model>/preset:mix`: pairs of a preset (a name, or a position from 1) and a factor, mixed as the message `preset:mix` of `j.model` mixes. `amogwai~` sends the interpolation weights of its `hipnoscope` to its shifter this way, with the presets `preset_offset` x 8 + 2 and the next seven.
  - A line of a preset of the form `<model>/preset <name or position>` recalls that preset of the model below (the presets of `amogwai~` recall a preset of its `hipnoscope`, then set the puck); before, such a line was skipped. A preset cannot recall a preset of its own model this way.
  The mix is made when the interpolation changes (the weights are not sent again when they are the same as before, so a new `preset_offset` takes effect with the next change of the puck or the blobs).
- `brita~` (model, view, module, 9 presets and help patcher): the old one, imported; it is `amogwai~` with the gate `spectral_gate~` (81 presets) in place of the shifter, and uses the same two additions to the core (`preset:mix` to a model, and a preset line that recalls a preset of a model below). Its `preset_offset` x 8 + 10 selects eight presets of the gate, mixed by the interpolation of its `hipnoscope`; `threshold`, `response/attack` and `response/decay` are the numbers that follow the mix.
- `j.xfade~`, names of `shape` and `mode`: they start with a small letter (`equalPower`, `linear`, `squareRoot`, `lookupTable`, `calculate`), as in `j.stereo_balance~`; the old object spelled them with a capital. The match is by case, so the capitalised names are unknown; the numbers are unchanged.
- `j.xfade~`, unknown values: an unknown name for `shape` or `mode` keeps the current value and posts an error; a `position` that is not a finite number is ignored (the old object took it as 0).
- `j.send~` lets go of a `j.in~` that has moved to another address: it no longer feeds it, and feeds the input that takes the old address.
- The `sample` unit of the time dataspace follows the real sample rate (the old Jamoma did too; this version had fixed it at 44100 Hz, so `1 ms` was 44 samples at any rate). `Dataspace::set_sample_rate` is called by `j.in~` and `j.out~` when DSP starts; until then, and in the core tests, it is 44100. A value that is already stored in samples keeps its number when the rate changes later; only a conversion made afterwards uses the new rate, so a preset with `1 ms` recalled before DSP has started is converted at 44100.
- `delay~` presets: Haas Effect Left and Right (15 ms, gain 0), Interaural Time Difference, Echo Threshold, Doubling, Slapback, Comb Filter, Speaker Time Alignment and Latency Compensation, each with a `# Purpose:` comment; the model got a message `clear` that empties the delay buffers. The delays are written in ms in the presets (the sample unit follows the sample rate).
- `j.in~` forwards a message in its inlet to the model, as the old object did: `<name> <value...>` goes to the parameter or message of that name below the model (`<name>:<attribute>` sets an attribute), so an audio model takes messages in its signal inlets. Messages that name nothing in the model are ignored (the old object did not post a message either). `j.model` uses the same code for its own fallback (`externals/common/max_model_forward.hpp`). The messages of `j.model` itself (`preset`, `preset:...`, `state:...`, `model:...`, `init`, `dump` and `alias/remove`) go from `j.in~` to the `j.model` object, as the old object sent every message there. `j.in` (data) does the same with both kinds of message; a message that is neither, such as `jit_matrix` or a name the model does not have, comes out of its outlet (the old `j.in` sent every named message to the model except `jit_matrix`, `jit_gl_texture` and `dictionary`). Muting `j.in` does not stop the messages that go to the model.
- A data object (`j.message`, `j.parameter`, `j.return`) that was given an instance number because its plain name was taken for a while takes the plain name again at the next check of its model. Before, `j.message clear` in `echo~` ended as `clear.2` for good (it, `filter~` and `limiter~` each have one, and the ones of the sub-models first land at the level of the enclosing model while their own model does not exist yet), so `clear` reached nothing. Objects that deliberately share a name still get `.1`, `.2`.
- `echo~.view` and `filter~.view` no longer change the model when they open. `filter/type` went into the view's `filtergraph~` with the way back to the model open, so `filtergraph~` answered with the frequency, gain and Q saved in the view (1000 Hz, -20.2 dB) and overwrote the values of the `default` preset. A `t 1 l 0` now closes the gate while the type goes in, as the views already did for frequency, gain and bandwidth. Max tests `echo~_view_load` and `filter~_view_load`.
- `echo~` presets: Slapback, Tape Echo, Ping-Pong, Dotted Eighth, Dub Echo, Thinning Echo, Small Space, Resonator and Long Loop, each with a `# Purpose:` comment. Their filter gain is 0 dB (it adds to the feedback on every repeat) and Resonator has no limiter lookahead (it would lengthen the loop). Checked once when added; no committed test per preset.
- `multidelay~` presets: Multi-Head Tape, Small Room, Large Hall, Alternating Taps, Slowing Down, Speeding Up, Diffuse Cloud and Harmonic Comb, each with a `# Purpose:` comment. Checked once when added; no committed test per preset.
- `degrade~` presets: Vintage Sampler, 8-Bit Computer, Telephone, Video Game, Bit Crush, Aliasing, Parallel Grit and Destroyed, each with a `# Purpose:` comment. The ratios of the presets named after a sample rate are for a 48 kHz host. Checked once when added; no committed test per preset.
- `saturation~` presets: Gentle Warmth, Tube Style, Console Drive, Distortion, Fuzz, Hard Clip, Parallel Saturation and Wavefolder, each with a `# Purpose:` comment. Above a `depth` of about 50 the `sinus` curve folds peaks back (Wavefolder uses this). Checked once when added; no committed test per preset.
- `limiter~` presets: Safety Limiter, Transparent Master, Loud Master, Brickwall Crush, Pumping, Drum Peak Catcher, Speech Levelling and Clipper, each with a `# Purpose:` comment. The `lookahead` is in samples, so it is shorter in time at higher sample rates. Checked once when added; no committed test per preset.
- `noisegate~` presets: Hiss Cleanup, Voice, Tight Drums, Hard Chop, Peaks Only, Long Tail, Slow Swell and Soft Reduction, each with a `# Purpose:` comment. The `lookahead` of a preset is at most 10 samples, as more is clipped. Checked once when added; no committed test per preset.
- `filter~` presets: Rumble Filter, Behind a Wall, Telephone Band, Resonant Lowpass, Mains Hum Notch, Mud Cut, Presence Boost, Bass Lift and Air, each with a `# Purpose:` comment. Checked once when added; no committed test per preset.
- `balance~` presets: half left, half right and unity centre (position 0, gain +3.0103 dB, which makes up the 3 dB the equal power law takes at the centre), each with a `# Purpose:` comment. Checked once when added; no committed test per preset.
- `panning~` presets: left, half left, centre, half right and right, each with a `# Purpose:` comment; the model now creates `j.stereo_balance~` in place of the old name `j.panorama~`. Checked once when added; no committed test per preset.
- `scope~` presets (display settings only; `monitored_model` is left alone): Detail, Overview, Quiet Signals and Headroom, each with a `# Purpose:` comment. Checked once when added; no committed test per preset.
- `hilbert_modulator~` presets: Barber Pole Up and Down, Thickening, Feedback Suppression, Metallic Shift Up, Inharmonic Shift Down, Pulsing Ring and Robot Voice, each with a `# Purpose:` comment. Checked once when added (a 1000 Hz tone shifted by 150 Hz lands at 1150 Hz: positive frequencies shift up, and `lower_sideband/active` adds 850 Hz); no committed test per preset.
- `tremolo~` presets: Gentle Tremolo, Vintage Amp, Slow Swell, Chopper, Auto Pan, Stereo Tremolo, Rotating and Audio-Rate Growl, each with a `# Purpose:` comment. Checked once when added (the gain moves between 1 - depth and 1; `lfo/phase` offsets the right channel); no committed test per preset.
- `sine~` presets: Concert A, Alignment 1 kHz, Low 100 Hz, High 10 kHz, Middle C, Saw Bass, Soft Triangle and Square, each with a `# Purpose:` comment. Checked once when added: values and pitch recalled as listed; peaks are -20 dBFS for the sines (-18 for the 1 kHz line-up tone) and the triangle, and about -20 dBFS for the anti-aliased sawtooth and rectangle, which overshoot and are therefore at +3 dB (the triangle at +6 dB). No committed test per preset.
- `10harmonics~` presets: Sawtooth, Square, Triangle, Organ, Vowel Ah, Church Bell, Metal Bar, Beating Cluster, Clarinet, Brass, Missing Fundamental, Octave Stack, Stretched Strings, Major Chord, Minor Chord, Singing Bowl and Chorus Unison, each with a `# Purpose:` comment; unused partials are at -120 dB. Checked once when added (values and the recorded partials, also after switching between presets of the same frequency); no committed test per preset.
- `risset_glissando~` presets (the five old ones are kept): Slow Rise, Slow Fall, Fast Climb, Fast Dive, Frozen Octaves, Spiral of Fifths, Tritone Spiral, Augmented, Whole Tone Cloud, Semitone Smear, Deep Engine, High Shimmer and Audible Seams, each with a `# Purpose:` comment; in each, spacing times oscillators fills the range. `audio/gain` brings them all to about -17 dBFS RMS, the level of the octave presets. Checked once when added (values, level and glide rate of a recording); no committed test per preset.
- `spectral_gate~` presets: eight general ones now come first after `default` (Gentle Noise Reduction, Strong Noise Reduction, Hear the Noise, Strongest Partials, Residue, Slow Bloom, Lingering and Bubbles). The 72 old ones follow with `Brita_` in front of their names, values unchanged, and each group of eight has a description of what its presets mostly share (read from the values, not by ear). `brita~` therefore selects from position `preset_offset` x 8 + 10. `preset_converter` has a menu that chooses the model it makes presets for: `brita~` (the gate `spectral_gate~`, 4 parameters, names with `Brita_` in front) or `amogwai~` (the shifter `spectral_shift~`, 5 parameters); it stores them by sending `preset:new` through `j.send`, which a model now takes (`<model>:preset:new` or `<model>/preset:new`: a name, optionally after a position from 1). The new presets are only in the running model until it writes its presets. Sessions that recall an old preset of the gate by name or position must be adjusted. Checked once when changed: the `brita~` and `spectral_gate~` tests and a recall of the new and some renamed presets.
- `crossfade~`: the shape menu of the view works (it did not in the old Jamoma either): it offered `EqualPower`, `Linear` and `SquareRoot`, which the model did not know. The menu now offers `EqualPowerFade`, `LinearPowerFade` and `SquareRootFade`, and the model knows `SquareRootFade`. Checked once with a test on a copy of the view; no committed test.
- **Fixed:** the default preset of a model has the last word over the default presets of the models inside it, also when the model's own `j.model` is made before those of its submodels. `amogwai~` started with the shifter's own default instead of its mix. A `j.model` now initialises one deferred step later, when every model of what was loaded has read its presets. Checked by the `amogwai~` test. A value sent to a model before it is initialised is overwritten by the defaults, and with the extra step this can last a little longer after a patch is loaded.
- **Fixed:** a `j.in~` or `j.out~` that got an instance number because the ports of a submodel held its name for a moment takes its own name once it is free (as value objects do): the shifter `spectral_shift~`, which holds a `limiter~`, had `audio/out.1` and `audio/out.2` instead of `audio/out.L` and `audio/out.R`, so its view and that of `amogwai~` showed no returns. Checked by the `amogwai~` test.
- **Fixed:** `soundfile~.view`: the import had removed the see-through background of the position slider, which then hid the waveform, and replaced the symbol fonts and colours of the play and loop buttons. All are the old ones again. Compared with the old view; no committed test.

## Video models pass textures

**What breaks:** a video model now outputs a `jit_gl_texture`, not a `jit_matrix`. A patch made of video models works as before. A patch that sends
the output of a video model to a matrix object of its own no longer gets the matrix it needs.

**The fix is one box**, `texture2matrix%`, between the model and the matrix object:

```
   old                        new

   [brcosa%.model]            [brcosa%.model]
          |                          |
   [jit.op ...]               [texture2matrix%.model]
                                     |
                              [jit.op ...]
```

`texture2matrix%` reads the picture back from the graphics card, which costs time. Its `async` parameter avoids the waiting, at the price of a frame or so
of delay.

- Video models process on the GPU: they take a `jit_matrix` or a `jit_gl_texture` and output a `jit_gl_texture`. A patcher that needs the output as a matrix puts `texture2matrix%` after the model.
- They need an OpenGL context to output anything: a `window%`, one of the video sources, or a `jit.world` in the patch.
- A `j.in` or `j.out` marked `@tags video` is the node `video/in.N` or `video/out.N` of its model, next to `video/mute` and the others (an audio port is `audio/in`), and not `data/in.N` or `data/out.N`: a `j.receive` of such a port uses `/<model>/video/out.1`.
- `video/mute`, `video/freeze` and `video/bypass` belong to every model whose ports are marked `@tags video`. Mute outputs one black frame and then nothing, freeze holds the frame that was last output, bypass passes input 1 on unprocessed.
- `grab%` always outputs textures. The old parameter `output_texture` is removed.
- `j.ui` sizes the host of its view or module as the old object did, but only for patchers named `.view` or `.module`: a subpatcher of your own with a `j.ui` in it keeps its window. The patchers do not count as changed by it.
- `input%` opens the camera when `cam` is chosen as source and closes it when another source is chosen. In the views of `input%` and `grab%` a toggle "camera on" replaces the close/open menu of `status`; the parameter is as before.
- `yfade%` outputs a frame at both outputs for every frame in: at `yfade` 0 the second output is black, at 1 the first. The old model left that output at its last frame.
- The video models have no custom colours, not even on Jamoma objects (`j.parameter`, `j.remote` and the others), and their text is size 12; the old ones had coloured Jamoma objects and size 10. The import cleaner (`tools/package/clean_patcher.py`) now does the same for every import.
- `chromakey%`, `keyscreen%` and `alphablend%` output opaque pictures. In the old models the alpha plane was mixed or selected with the colours.
- `keyscreen%` no longer compares the alpha of `target` with `tolerance` in mode 0. The old model (`jit.keyscreen`) did, so that mode 0 matched nothing in an opaque picture unless `tolerance` was 1.
- `movie%` takes the size of a file that opens into `dim` only while `adapt` is on. Otherwise `dim`, from a preset for instance, stays as it is.
- `movie%` always outputs textures. The old parameter `output_texture` is removed.
- The `movie%` parameter `vol` is renamed `volume`, and the view has a control for it.
- `j.send` can send `preset:recall` to a model, as `<model>:preset:recall`, `<model>/preset:recall` or `<model>/preset/recall`, with a preset name or a position from 1, as the old `j.send` did.

- Differences of `rgb2gray%`, `posterize%`, `blur%`, `mblur%` and `orsize%` from the old models (all five process on the GPU, see above):
  - `rgb2gray%`: `none` passes the picture unchanged (the old gave no output); the hue of pure red is 0 (the old 255). The output is grey in every colour plane.
  - `posterize%`: no `mix` (video models have none).
  - `blur%`: the kernel is the old one, written for the GPU; at the edge of the texture the edge pixel is repeated.
  - `orsize%`: `mirror` and `rotate2` work (in the old patcher they never triggered anything, because of a cold inlet); `boundmode ignore` keeps what the effect output before, where the old gave black; the offset is a fraction of the picture, not pixels.
- `op%` (on the GPU): values are those of the old model on 8-bit pictures. The output is opaque and a texture. An unknown operator passes the first input and posts an error. It has no `data/active`.
- `emboss%`, `fluoride%`, `wake%` (on the GPU): the output is opaque and a texture, they have no `data/active`, and loading sets the values of the old `default` preset.
- `emboss%`: as before, `mask/red`, `mask/green` and `mask/blue` weigh three directions of the emboss, not three colours.
- `wake%`: the neighbours used by `bleed` are those of the frame before (the old object used the new values of the left and upper ones), so a picture spreads a little differently. Negative results stop at 0 instead of wrapping around. After a change of size the held picture is stretched over the new one instead of being cleared. `normalize` works as before: the held picture, which runs on past white, is scaled down as it is shown, so that its largest value is white. The old object used the largest value of the frame before, the new one that of the frame shown. In pictures wider or higher than 2048 pixels not every pixel is read when looking for that value.
- `emboss%`, `fluoride%`, `wake%`: every number parameter declares its range, which mappings use. Values are limited where one outside makes no sense: `luminance`, `tolerance` and `glow` to 0..1; `tint/*`, `feedforward`, `feedback`, `bleed` and `gain` not below 0 (above the range is allowed); `mask/*` (range -100..100) not at all. The old objects limited none of the parameters that had no range.
- `television%` (on the GPU): the set is drawn on the same 320 x 240 grid as before and shown at the size of the incoming picture. It no longer starts the audio engine: the movements of the picture are computed in the shader, and resemble the old noise signals without repeating them exactly. `updaterate` is how often per second the movement is updated (before, the interval in ms was 1000 divided by it). `stability` keeps its name and meaning, although a higher value gives a less stable picture. The output is opaque and a texture, there is no `data/active`, and every number parameter declares its range.
- `record%`: takes textures or matrices and passes them on to its outlet (before, the outlet gave what `jit.record` gave). The recorded size follows the incoming picture until `dim` is set, and a new input size replaces it again, as before. A `dim` set before the first picture has arrived (by the `hd` preset, for instance) is kept. There is no `data/active`.
- `record%` with the AVFoundation engine of Max (macOS): the codecs are `jpeg`, `h264`, `prores422` and `prores4444`; any other name records `prores4444`. `photojpeg` is recorded as `jpeg`, so that old presets keep working. `quality` is accepted but changes nothing, and `codeclist` gives the four codecs, since the engine has no list of its own.
- The codec menu in the view of `record%` does not list everything in `codeclist`: the FFmpeg engine reports over 200 names, many of which record nothing or a file that does not play. `codeclist` itself is unchanged.
- `record%`: `file/recording` cannot tell that a `write` to a path that cannot be written has failed, since `jit.record` reports it only in the Max console; the length then stays at 0.
- `record%`: the `default` preset no longer sets `dim` (it was 640 x 480), so the recording keeps the size of the incoming picture.
- `preview%`: the parameters `monitoredModel`, `in|out`, `in|out_instance` and `colormode` are replaced by one, `monitored_port`, the address of
  the port to show (for instance `/brcosa%/video/out.1`). Old patches and presets that set the old parameters no longer do anything.
- `texture2matrix%` is a converter, not a video model: its ports are `data/in.1` and `data/out.1`, it has no `video/mute`, `video/freeze` or
  `video/bypass`, and `j.namespace_menu @filter video` does not list it.

### Presets of the video models

- `brcosa%`: the old presets `chateau de preset`, `top` and `contrast` are replaced by new ones, and `default` is now neutral (`contrast` 1,
  `monochrome` 0; before 2 and 1).
- `default` has other values than before in `blur%` (`center`, `ring`, `ripple` 1, 0.25, 0; before 0, 22, 11), `orsize%` (no mirroring, rotation,
  offset or zoom), `chromakey%` (`key/color` green, before grey), `movie%` (`dim` 320 240, before 640 480; `loop/points` is no longer set) and
  `input%` (`movie/file/play` 1, before 0).
