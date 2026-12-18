# Patching style: layout rules for patchers we write or generate

Status: draft for review. Once agreed, the layout tool and its checks follow these rules,
and `CLAUDE.md` points here. Worked examples are in `docs/patching-style-examples.md`.

Goal: patchers that look tidy and are easy to read. A reader should see where the
signal or data enters, where it goes, and where it leaves, without following cords
across the patcher.

Sources and prior art: the [Max for Live Production Guidelines](https://www.maxforlive.com/resources/M4L-Production-Guidelines.pdf),
the [Cycling '74 patching workflow tutorial](https://cycling74.com/tutorials/improving-your-patching-workflow/),
the MaxMCP [patch-guidelines](https://www.claudepluginhub.com/skills/signalcompose-maxmcp-plugins-maxmcp/patch-guidelines) skill,
[py2max](https://github.com/shakfu/py2max), and the layered layout in
[flutmax](https://docs.rs/crate/flutmax-codegen/0.1.1/source/src/layout.rs).
No published Max layout rule set for Claude Code was found.

## Scope

- Applies to patchers I (Claude) create or insert objects into, and to imports.
- **Author-edited patchers are never re-laid out.** Only objects I added are placed
  by these rules, next to what they connect to. Anything saved by hand in Max stays.
- **The rules apply to every patcher, not only the top-level one**: the inside of every
  subpatcher (`p`), bpatcher and abstraction is laid out by the same rules (rows by
  longest path, aligned columns, straight cords, gaps, crossings). Encapsulating is
  never a way to hide a mess.
- Presentation layouts are never touched; these rules are for patching mode.

## Constants

Every measure in these rules is a named constant. The values below are proposals, not
fixed numbers: change a value here (or in the layout tool's one constants module, which
must match this table) and every rule and check follows. Rules and checks use the names.

| Name | Value | Meaning |
|---|---|---|
| `GRID` | 2 px | all added objects snap to this grid |
| `BOX_HEIGHT` | 22 px | height of an object box |
| `BOX_PADDING` | 8 px | added to the text width of a box (Fix Width) |
| `ROW_PITCH` | `BOX_HEIGHT` + `MIN_GAP_V` | distance from one row to the next (also the vertical step of a staircase) |
| `MIN_GAP_V` | 22 px | vertical gap between rows; also the smallest vertical gap kept in an existing patch |
| `MIN_GAP_H` | 14 px | smallest horizontal gap kept in an existing patch |
| `COMMENT_GAP` | 8 px | gap between a comment and what it describes |
| `WINDOW_MAX_W` | 1200 px | widest patcher window |
| `WINDOW_MAX_H` | 800 px | tallest patcher window |
| `WINDOW_MARGIN` | 20 px | space between the content and the window edge |
| `STRAIGHT_TOLERANCE` | 20 px | a cord this close to vertical, but not vertical, is reported |
| `LONGEST_CORD_ROWS` | 4 | longest cord, in rows |
| `CHAIN_GAP` | 16 px | vertical gap between the elements of a single parameter chain (14 to 18 in `alphablend%.model`) |
| `FAN_IN_ROWS` | 2 | rows of free space above an object that several cords run into diagonally |
| `LONG_ATTRIBUTE_WIDTH` | 300 px | fixed width of `j.parameter`, `j.message`, `j.return` and `j.model` boxes with long attribute lists (they wrap) |
| `ENCAPSULATE_ABOVE` | 25 | objects in a patcher before encapsulation is suggested |
| `MAX_CROSSINGS` | 3 | most cord crossings in one patcher |
| `MAX_SEND_RECEIVE` | 6 | most `s`, `r`, `send`, `receive` in one patcher |

## Rules

### Flow

**Rule 1.** Flow runs **top to bottom**: inlets at the top, outlets at the bottom.

**Rule 2.** Parallel chains run **left to right**, in the order of the inlets they serve.

**Rule 3.** **Ports of a subpatcher.** A patch that is used as a subpatcher, abstraction or
bpatcher has its `inlet` objects in one row at the top and its `outlet` objects in
one row at the bottom. The same goes for `j.in`, `j.in~`, `j.out` and `j.out~`.
Every `inlet` and `outlet` has its **comment** attribute set.
Every `j.in`, `j.in~`, `j.out` and `j.out~` has a **descriptive name** of what comes in
or goes out (not "input 1"), kept in the `@description` attribute once the objects have
one; until then in a comment above the port.

- **`j.in` and `j.out` always sit in fixed bands**: the `j.in` objects in one row at
  the top, the `j.out` objects in one row at the bottom, in the order of their
  numbers, left to right.
- **`j.model` sits directly above its own `outlet`** (the info outlet), with the same left edge,
  and its cord is a straight vertical line. It stands to the right of the input columns
  (rule 9c), never parked anywhere else. *(From the hand-made layout of `alphablend%.model`.)*
- **`j.parameter`, `j.message` and `j.return` have no band.** They sit with the
  objects they set or report, like any other object (rows and columns, rule 12 for
  parameter chains).

**Rule 4.** **No cord runs upward**, except real feedback. A feedback cord is a **segmented
patch cord**, routed to the right of (or, if there is no room, to the left of) the
objects in between, so that it never runs over another object.

**Rule 4b.** **No forward cord runs over a box.** A cord that skips one or more rows is either
straight (rule 10), a diagonal into a fan-in (rule 10b) or a staircase (rule 12b), or it is
**segmented**: it leaves its outlet downward, turns into a vertical **lane** beside the rows it
spans, at least `MIN_GAP_H` from any box, and turns back at its target. Lanes of different
cords do not share the same x. A diagonal that would pass over a box is not allowed.

**Rule 5.** **Two-way pairs.** When a `j.list2parameter` is connected in both directions with a
`j.parameter @type array` (or similar), it sits to the left of the `j.parameter`.
In the same way a GUI object that is connected in both directions with a `j.remote`
(or similar) sits to the left of the `j.remote`. This is not feedback, so rule 4 does
not apply to these cords.

**Rule 6.** **Trigger fan-out.** The targets of a `t` stand in the order of its outlets, left to
right, so the cords do not cross. The outlets fire right to left, so what must
happen first is on the right. The `t` box is **made wide enough** that each outlet
sits directly above its target, so the cords are straight (rule 10); a narrow
`t b b b` is widened by setting its box width.

### Rows and columns

**Rule 7.** An object's **row** is the length of its longest path from an inlet.
Row pitch = `ROW_PITCH`.

**Rule 8.** Within a row, objects are ordered by the average x of the objects they receive
from (keeps crossings low).

**Rule 9.** A single child sits directly under its parent. A fan-out is centred under its source.

**Rule 9b.** **The spine.** The objects of the main chain that ends in `j.out` (and the first
`outlet`) stand in **one column on the left of the patcher**, aligned on their **left edge**,
with straight cords. Align on the left edge, not on the centre: the widths differ. Chains of
rule 12c join this column from above.

**Rule 9c.** **One column per input.** Each `inlet`, its `j.in` and the first object after it
share one left edge, and the columns run left to right in the order of the inputs. The inputs
stand to the right of the spine and their cords run down and to the left into it (rule 10b).

**Rule 9d.** **The first row.** The first objects of all the columns (the `j.in` objects and
the top of a chain, for instance `j.parameter`) are top-aligned in one row, below the row of
`inlet` objects.

**Rule 10.** **Straight cords.** Within a row, if an outlet other than the first connects to a
downstream object, or an object connects to an inlet other than the first, consider
placing the objects so that the cord becomes a straight vertical line (the inlet
directly below the outlet). A cord from the first outlet to the first inlet follows
rule 9. A wide object can be moved sideways to make this possible; a narrow `t` or
`route` can be widened so that its outlets are as far apart as their targets.

**Rule 10b.** **Fan-in.** Several cords that run into one object from different columns come
in diagonally from the side. Leave a vertical gap above that object of at least `FAN_IN_ROWS`
rows, so that no diagonal runs over a box (rule 4b). *(In `alphablend%.model` the gap above
`jit.gl.pix` is about 94 px for three cords.)*

**Rule 11.** Positions snap to a **`GRID`**.

### Side chains and labels

**Rule 12.** **Parameter chains** (`prepend param ...`, `unpack`, and similar) are laid out in one
of two ways, and the whole parameter part is also a candidate for encapsulation
(rule 18).

- **a. Columns:** aligned columns to the right of the main chain, each in the same
  row as the object it feeds. Takes much horizontal space.
- **b. Staircase** (preferred when several chains feed the same object): the chains
  are staggered diagonally, each one a step lower and a step to the right of the one
  before, with the object they feed below and to the left of the last step. The
  cords then run down and to the left, never cross each other and never run over a
  box. Each step is `MIN_GAP_H` to the side and `ROW_PITCH` lower than the one before.
  Example: six `p parameter` boxes, all feeding one `p` at the bottom left. It uses
  little width. The diagonal cords are a deliberate exception to rule 10. The staircase may
  be **mirrored**: each step to the left of the previous one, with the object they feed below and to the right of the last step. Choose the
  side the object they feed is on, so that no cord runs over a box.

- **c. A single chain** (one parameter, its helpers such as `zl compare` and
  `prepend param ...`, and one object it feeds) stands **directly above the object it feeds,
  in that object's column** (rule 9b), each element under the previous one with the same left
  edge. The gaps inside the chain are tight, `CHAIN_GAP`; the gap from the last element to the
  fed object is as long as the fan-in of that object needs (rule 10b). It is never a diagonal
  from the top of the patcher. *(From `alphablend%.model`.)*

**Rule 13.** A comment sits directly above or to the left of what it describes, at `COMMENT_GAP`. A comment never shares a row with an unrelated object.

**Rule 13b.** **Sections are marked with heading comments**: in a
patcher with more than one section (ports, parameters, processing, output, and so on) a short
comment above the first object of each section names it, placed by rule 13. No colour
panels and no empty space as the only marker. A section that has been encapsulated is
named by its `p` instead.

**Rule 14.** Box widths follow Fix Width (see the box-width rule: ceil(Arial 12 text width) + `BOX_PADDING`).

Exception: **boxes with long attribute lists** (`j.parameter`, `j.message`, `j.return`,
`j.model`) are given a fixed width and wrap (Max wraps only at the box width, so each
attribute cannot be forced onto a new line; choose the width so that attributes mostly
start a line). The existing patchers mostly use 120 to 160 px (4 to 10 lines). A one-line box of such an
object would be up to 960 px wide (`j.parameter saturation ...` in `brcosa%.model`).
The fixed width is `LONG_ATTRIBUTE_WIDTH` = 300 px, as a minimum: **choose the width so that the
box wraps to at most 2 or 3 lines** (in `alphablend%.model` the `j.model` is 396 px wide, 2 lines,
and the `j.parameter` 270 px, 3 lines).

### Size and encapsulation

**Rule 15.** **The patch fits on the screen**: ideally the whole patcher is visible without
scrolling. Window at most `WINDOW_MAX_W` wide (as in the test patchers) and `WINDOW_MAX_H` tall.
Nothing sits outside the window. A row too wide for the window wraps, or the
patch is encapsulated (rules 16 to 18). The window is the content plus `WINDOW_MARGIN`.

**Rule 16.** **Consider encapsulation when a patcher has more than `ENCAPSULATE_ABOVE`
objects** (not counting comments, ports and toggles). The value is 25;
the check only reports, it does not block. *(The Max forum rule of thumb is "a group of five or more
objects that do one task".)*

**Rule 17.** **A group of objects that fulfils one specific task** is a candidate for a
subpatcher, however few the objects are, if the task has a name worth reading.

**Rule 18.** **Parameter chains** are good candidates for encapsulation.

**Rule 19.** **Names of subpatchers use underscores, not camelCase**, and say what the task is:
`p set_alpha_mode`, not `p setAlphaMode` or `p stuff`. *(Applies to `p`, bpatcher
and abstraction names; the file names of abstractions too.)*

### Inserting into an existing patcher

**Rule 20.** A new object goes **beside the object it connects to**, not appended at the bottom.
The result must follow all these rules. This often means that the part of the patch
after the insertion is **moved farther down** (or to the right) as one block, keeping
its relative layout. Only for patchers that are mine; see Scope.

**Rule 21.** Keep the existing gaps (at least `MIN_GAP_V` vertical, `MIN_GAP_H` horizontal), unless the patch
clearly improves by changing them.

### Initialisation and waiting (important for tests)

**Rule 22.** **No timed wait for initialisation, opening or closing.** A patcher gets its order from
the flow of messages: triggers (right to left), a ready signal, or `deferlow`. A
`delay` that makes a test pass only on a fast computer waits for the wrong event.

**Rule 23.** **Ready signals**, to start something when the thing it needs is there:

- `j.initialized`: a model is initialised (the bang is deferlowed);
- `j.init`: two bangs, when a model starts to initialise and when all `j.parameter`
  and submodel defaults are recalled;
- `loadbang`: the patcher itself is loaded, nothing more;
- `dspstate~`: audio is running (only where audio matters).

Order of events when a patcher opens, from the Cycling '74
[patcher lifecycle](https://docs.cycling74.com/userguide/patcher_lifecycle/) page:
objects are created; cords are connected (only after every object exists, so output
while objects are created may go nowhere); parameter-mode objects output; `pattr`
`@autorestore` restores; `loadmess` and `loadbang`; `live.thisdevice` (the same as
`loadbang` outside Max for Live); the window is made and active objects output;
`patcherargs` output (deferred until the window is ready); `dspstate~` last. Within
each phase a subpatcher comes before its parent. The page itself advises making no
assumption about the order and using `trigger` to make it explicit.

**Rule 24.** **Work that Max or an object has put off** (binding at load, the reaction to a new or
deleted object) is waited for with `deferlow`, one for each time the work is put off.
It is not waited for with a `delay`.

**Rule 25.** **`delay`, `del` and `pipe` are only for an assertion about a process that unfolds
over time** (a ramp, the network, a message handed to the scheduler thread). The
box has a comment next to it that says why, and the time is worked out from the
process (the ramp time plus a stated margin), not a round number found by trying.

**Rule 26.** **Opening and closing of patchers** (a test that loads, closes or recreates a patcher)
waits for the event that says it is done, not for a time. Opening: the events of
rule 23, the one that matches what the test needs (work that is deferred to the
window phase, such as `patcherargs`, comes after `loadbang`). Closing: `closebang`
(children first; it does not fire for an open subpatcher whose parent window is
closed) and then `freebang` (children first). The lifecycle page does not describe
abstractions or bpatchers separately; **we assume they work as subpatchers** until a
failing test proves otherwise. It also names no event for "everything is loaded", so such an event
is a Jamoma one (`j.initialized`, `j.init`) or a `deferlow` after the last phase.

- **Objects made and deleted by script in a loop** (as in the recreate tests): the loop
  counts its own rounds and sends a bang after the last one, and the test waits for that
  bang, not for a time. Each round that Max puts off gets a `deferlow` (rule 24).
  A `delay` for the whole loop is not used (rule 25 needs a time worked out from the
  process, and the number of rounds is the process). (To be confirmed by a short
  test in Max when the guide is applied.)

**Rule 27.** **Avoid `patcherargs`.** Its attributes can arrive after the object that uses them has
already acted: its output is deferred until the window is ready, after `loadbang` (and
seen in `test.list.equals`, see `docs/windows-setup.md`). Use a
ready signal from rule 23 to start, and set values with messages or object attributes.

### Sends and receives (important for tests)
**Rule 28.** **A cord first.** `s` / `r` (and `send` / `receive`) replace a cord only when
a cord cannot do the job:
- the two ends are in places that cannot be wired (different windows, or a patcher that
  cannot have the inlet or outlet);
- one value goes to many receivers (a real broadcast);
- the cord would run upward or over other objects and cannot be routed around them (rule 4).

A long cord is not a reason by itself: move the objects (rules 8 to 10) or encapsulate
(rules 16 to 19). In a test, the object under test stands in the patcher that talks to
it, and what a step needs from the test comes in through its inlets and goes out
through its outlets (rule 3).

**Rule 29.** **Names.** A name says what is carried, in lower case with underscores
(`alpha_mode_set`, not `px` or `to_input`). One sender and one receiver for each name,
unless it is a broadcast; a name with only one end is a mistake and is reported.

**Rule 30.** **Few of them.** A patcher (a test, a step, a model) has at most
`MAX_SEND_RECEIVE` of `s`, `r`, `send`, `receive`. More than that is reported and is a
sign that the patcher needs another structure (cords, a subpatcher, or the script form
below). `j.send` and `j.receive` are not counted: they are the objects under test, or the
model's own namespace.

**Rule 31.** **Assertion in one place.** What makes a value and what checks it stand
together in the same patcher, with cords from the value through the check to the
`test.assert` (or to the step's outlet), so that a reader sees an assertion without
following names. A holder, a check or a reset is not sent to another place.

## Checks (run by the tool; a failure blocks the commit)

| Check | Pass condition |
|---|---|
| Overlap | no two boxes overlap |
| Window | every box lies inside the window; window at most `WINDOW_MAX_W` x `WINDOW_MAX_H` |
| Upward cords | none, except cords marked as feedback and the pairs of rule 5 |
| Cord over a box | no cord runs over a box that is not its source or target (rule 4b) |
| `j.model` | directly above its `outlet`, same left edge, straight cord (rule 3) |
| Columns | spine, input columns and chains share their left edges (rules 9b, 9c, 12c); first objects top-aligned (rule 9d) |
| Crossings | not more than before the change, and at most `MAX_CROSSINGS` per patcher |
| Longest cord | at most `LONGEST_CORD_ROWS` rows, unless it is a send to the top or a cord of a staircase (rule 12b) |
| Staircase | steps all the same size and direction, no cord crosses another or runs over a box |
| Ports | all inlets in one row at the top, all outlets in one row at the bottom, comments set |
| Trigger order | the targets of a `t` are in the order of its outlets and each outlet is above its target |
| Names | subpatcher names are lower case with underscores |
| Size | more than `ENCAPSULATE_ABOVE` objects: reported, not blocked (encapsulation is a judgement) |
| Straight cords | cords from a non-first outlet or to a non-first inlet that are nearly, but not exactly, vertical (within `STRAIGHT_TOLERANCE`) are reported |
| Delays | every `delay`, `del` and `pipe` has a comment that says why; none that follows a `loadbang`, `j.init` or `j.initialized` and waits for set-up (reported for old patchers, blocked for new ones) |
| `patcherargs` | none in new patchers |
| Send and receive | names with one end only: blocked; more than `MAX_SEND_RECEIVE` in a patcher: reported for old patchers, blocked for new ones |
| Grid | all added objects on the `GRID` |

Beyond the script, I look at a Max screenshot of one patcher of each kind.

### What the layout tool does and what is done by hand

`tools/package/layout_style.py` only moves boxes and bends cords (`patching_rect`,
`midpoints`, window `rect`). It never changes cords, boxes or their order. A patcher is
called "in style" only when both parts are done.

| By the tool | By hand (the tool does not do these) |
|---|---|
| Rules 1, 2, 3 (the rows of ports), 4, 5, 7 to 11, 15 (window); 14 only for the fixed width of long attribute lists | Rule 3 (comments, `@description`), 6 and 10 (widening `t` and `route`), 12 (parameter chains: columns, staircase and single chains), 13 and 13b (comments, headings), 16 to 19 (encapsulation and names), 22 to 31 (tests) |

A patcher the tool keeps as it was (it does not improve on it) is reported as kept, not as
done.

*Not yet in the tool (18 December 2026):* the place of `j.model` (rule 3), the spine and the input columns
(rules 9b to 9d), the fan-in gap (10b), single chains (12c), widths that wrap to 2 or 3 lines (14) and bends for every
forward cord that would run over a box (4b; it bends only some). Until they are, these are done by hand. The tool
still places by rows and barycentres, which is why it put `alphablend%.model` as it did.

## Open questions

- Rule 26: a test in Max that a loop counting its own rounds is enough.

Work that follows from these rules (reviewing all tests, `@description` on the ports, the
`test.script` helper) is listed in `docs/later.md`.

## Test patchers

Max test patchers (`tests/integration`) follow all these rules; the extra rules for them
are in `tests/integration/README.md`. The current shapes of test (the "blocks" and the
"chain of steps") are the reason for the trouble with sends and receives.

**What was counted on 18 December 2026** (351 tests): 10,835 `s` and `r` boxes, 30 % of all
35,748 boxes in the tests. 163 tests have 20 or more. The most: `delay~_basic` 359,
`j.xfade~_basic` 267, `hipnoscope_basic` 220, `keyscreen%_keys` 220, `echo~_basic` 206. Of
2,255 names, 1,219 have exactly one sender and one receiver; the others are broadcasts or
have an end missing.

**Why:** in both shapes the objects under test stand apart from the steps and every
message to them, and every answer back, goes by a name; each step also has its own
"begin" name for the holder reset.

**Planned third shape, the script** (see `docs/later.md`). A step is one readable list
of what is done, in order (a `test.script` object: one line for each command, a wait
between the lines worked out from the flow, rules 22 to 25). The commands go by cords to
the object under test, which stands in the step; the answer goes by cords through the
check to the step's outlet. No `s` / `r` at all. The long tests keep one step for each
behaviour, so a failure still names the behaviour. To settle when it is built: how a step
that needs the shared model (loaded once) is arranged.
