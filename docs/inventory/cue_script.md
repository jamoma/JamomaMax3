# cue_script (old behaviour, read for milestone 8)

Sources: `JamomaMax/Jamoma/patchers/models/data/cue_script/` (model, view, help patcher, demo script, the older help page
`cue_script.model.html`).

## Model
- Messages: `script/read`, `script/view`, `script/edit_with`, `script/save`, `get_state`, `cue`; return `cues`. The older help page says
  `loadScript`, `view`, `editWith`, `saveScript`, `getState`.

## Reading
- The file is read into a Max `text` object and watched (`j.filewatcher`, Max's `filewatch`); a change reads it again. Reading pauses a
  running cue.
- `find_cues`: a line starting with `CUE` begins a cue, named by its next word; the cue ends before the next `CUE` or at the end of the file.
  `cues` is sent with the names in file order.

## Running (`trigger_cue`, `cue_gate`, `WAIT_or_pass_on`)
- `cue <name>` pauses the running `uzi`, is put off with `deferlow`, picks the name in a menu and sends the lines of the cue one by one.
- `cue_gate`: text from a `#` on is removed; the `CUE` line itself is not sent.
- `WAIT <ms>`: the lines stop, a `delay` runs, then they go on after a `defer`. A new cue stops the pending delay.
- A line is split into the address and the rest; the rest is sent with a `j.send` set to the address.

## get_state
- For each model at depth 1 in priority order: `# Module <name>`, then `<address> <value...>` for each of its parameters (all depths, priority
  order), in a text window (`text @precision 6`).

## View
- Load, View, Save Script As, Edit with (menu), Get State, a cue menu that ticks the chosen cue, a file dropped on it.

## The demo script against the package (1 December 2026)

Checked in Max (`cue_script_demo_constructs.maxtest.maxpat`): numbers; ramps; `linear` as a unit on `audio/gain` (default dB), also with a
ramp; a ramp function set with `:/ramp/function` (**this did not work at first**: the new address kept the slash in the attribute's name;
fixed); symbol values.

| Demo address | In the package |
|---|---|
| `/filter_help/filtertype` | not there: the model has `type` |
| `/filter_help/filtergain` | not there: the model has `gain` |
| `/output_help/record/filetype` | not there: it is `record/file/type` |
| `/input_help/balance` | not there: `input~` has no balance |
| `/filter_help/view/freeze`, `/output_help/view/freeze` | not built; skipped by the player |
| all other addresses | present |

The old models, which these were imported from, have the same names.

## Units
Setting `dataspace/unit/native` in the old library (`TTData::setDataspaceUnit`) only changes the converters; the stored value is not converted.
So the new objects do not differ there, and nothing in the demo depends on it. One difference was seen and left (see `docs/later.md`): on a
change of dataspace the old library replaced a unit that the new dataspace does not have by its neutral unit.
