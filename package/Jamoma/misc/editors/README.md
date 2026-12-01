# Cue scripts and preset files in a text editor

For [TextMate](https://macromates.com) and [Sublime Text](https://www.sublimetext.com), with two syntaxes:

- **Cue script**, for scripts run by `cue_script`: colouring, snippets and a list of the cues;
- **Presets**, for the preset files of models (`*.presets.txt`): colouring and a list of the presets.

Both editors have the same. Sublime Text shows them as **Jamoma > Cue script** and **Jamoma > Presets**; TextMate, which has one list of
languages, as **Jamoma: Cue script** and **Jamoma: Presets**.

## Install

**On macOS, with the repository:** `scripts/install-editors.sh` installs both, and run again it updates them. It leaves out an editor that is
not there, and does not overwrite a copy that was changed or that it did not install itself unless given `--force`. A copy you installed by
hand and that differs from the repository counts as such: use `--force` the first time. If a change does not show, quit the editor and open it
again.

**By hand:**

**TextMate:** double-click `textmate/Jamoma.tmbundle`. If you have a bundle "OSC for Jamoma" from earlier, delete it first (**Bundles > Edit Bundles**).

**Sublime Text:** choose **Browse Packages** in the application's settings menu and copy the folder `sublime/Jamoma` there (and remove a folder `OSC for Jamoma` from earlier).

## Which files get the syntax

The editors choose **Cue script** themselves for a file

- whose name ends in `.cuescript.txt` or `.cuescript`, such as `piece.cuescript.txt`, or
- whose first line is `# OSC for Jamoma` (to Jamoma it is a comment).

A file whose name ends in `.presets.txt` gets **Presets**; Jamoma writes such files itself, so no line needs to be added.

For any other file choose the syntax by hand (TextMate: the menu at the bottom of the window; Sublime Text: **View > Syntax**). Tried in
TextMate 2 and Sublime Text 4 on macOS.

**TextMate** remembers a language you chose for files of one ending, and such a rule of your own (in
`~/Library/Application Support/TextMate/Global.tmProperties`) comes before the two ways above. If you once chose a language for a `.txt`
file, a `*.presets.txt` file or a script marked only by its first line gets that language instead: choose the Jamoma language once for a
`.presets.txt` file, and name scripts `*.cuescript.txt`.

## Use

- **The list of cues or presets:** TextMate, the symbol menu at the bottom of the window (Shift-Command-T). Sublime Text, **Goto Symbol** (Command-R,
  Ctrl+R on Windows).
- **Folding:** TextMate folds from a line ending in `# (fold)` to one ending in `# (end)`. Sublime Text folds indented lines only.
- **Snippets** (cue scripts only): type the word and press Tab. Those that set an attribute are written after the address and a colon, as in
  `/filter/frequency:` followed by `func`.

| Word | Writes |
|---|---|
| `cue` | A new cue |
| `end` | `# (end)` |
| `wait` | `WAIT 1000` |
| `ramp` | `ramp 1000` |
| `value` | `value` |
| `default` | `default` |
| `step` | `stepsize` |
| `bounds` | `range 0 1` |
| `clip` | `clipmode`, with the modes |
| `repeat` | `repetitions/filter` |
| `drive` | `ramp/drive`, with the drives |
| `func` | `ramp/function`, with the functions |
| `ease` | `ramp/function easeInOutSine` |
| `base` | `base`, a setting of `exponential` and `logarithm` |
| `coeff` | `coefficient`, of `lowpass` |
| `offset`, `width` | `offset`, `width`, of `tanh` |
| `powerVal`, `sym` | `powerValue`, `symmetry`, of `power` |
| `data` | `dataspace`, with the dataspaces |
| `unit` | `unit` |
| `doc` | `description` |
| `pri` | `priority` |
| `type` | `type`, with the types |

## Origin

Made from the bundle "OSC for Jamoma" of the [JamomaDoc](https://github.com/jamoma/JamomaDoc) repository (`Tools/Textmate bundle`, commit
`b5cd92d`). What was changed is listed in `docs/changes.md` of JamomaMax3.
