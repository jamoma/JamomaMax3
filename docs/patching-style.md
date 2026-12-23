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

- Applies to every patcher I (Claude) create or insert objects into: new models, abstractions,
  subpatchers and bpatchers, help patchers, integration test patchers and tools, as well as imports
  from the previous version of Jamoma. Nothing in the rules is specific to imports.
- **Author-edited patchers are never re-laid out.** Only objects I added are placed
  by these rules, next to what they connect to. Anything saved by hand in Max stays.
- **The rules apply to every patcher, not only the top-level one**: the inside of every
  subpatcher (`p`), bpatcher and abstraction is laid out by the same rules (rows by
  longest path, aligned columns, straight cords, gaps, crossings). Encapsulating is
  never a way to hide a mess.
- Presentation layouts are never touched; these rules are for patching mode (views with a `j.ui`: rule 36).

**A box is as high as its `linecount`.** Max draws an object or message box as high as its `linecount` says, whatever height the file holds, and rewrites the
rectangle only when the patcher is saved. A tool that sets or keeps a `linecount` must leave that much room below the box; `check_layout_changed.py`
measures overlaps with the drawn height.

## Constants

Every measure in these rules is a named constant. The values below are proposals, not
fixed numbers: change a value here (or in the layout tool's one constants module, which
must match this table) and every rule and check follows. Rules and checks use the names.

**A distance defined by a constant is a recommendation, not the highest priority.** The gaps
(`MIN_GAP_V`, `MIN_GAP_H`, `ROW_PITCH`, `CHAIN_GAP`, `FAN_IN_ROWS`, ...) give the normal spacing; they
yield to what the layout needs, first of all alignment (rule 3) and straight cords (rule 5), and a gap
may be larger where cords, comments or a staircase need the room.

| Name | Value | Meaning |
|---|---|---|
| `GRID` | 2 px | all added objects snap to this grid |
| `BOX_HEIGHT` | 22 px | height of an object box |
| `BOX_PADDING` | 8 px | added to the text width of a box (Fix Width) |
| `ROW_PITCH` | `BOX_HEIGHT` + `MIN_GAP_V` | distance from one row to the next (also the vertical step of a staircase) |
| `MIN_GAP_V` | 22 px | vertical gap between rows; the normal vertical gap |
| `PAIR_GAP_V` | 12 px | vertical gap between the two objects of a two-way pair, or a GUI object and the object that carries its value to the model (rule 12) |
| `MIN_GAP_H` | 14 px | normal smallest horizontal gap |
| `COMMENT_GAP` | 8 px | gap between a comment and what it describes |
| `WINDOW_MAX_W` | 1200 px | widest patcher window |
| `WINDOW_MAX_H` | 800 px | tallest patcher window |
| `UI_GAP` | 64 px | space between a `j.ui` at (0, 0) and the first row of the patch below it (rule 36) |
| `HELP_LEFT` | 25 px | left edge of the content of a help patcher, below its header at (10, 10) (rule 37) |
| `FAN_OUT_DROP` | 50 px | least drop of a diagonal cord from outlet to inlet, however short its span (rule 37) |
| `LONG_DIAGONAL_RATIO` | 10 | an unsegmented diagonal drops at least its horizontal distance divided by this (and `FAN_OUT_DROP`), so the curve Max draws does not bend up again (rule 37) |
| `WINDOW_MARGIN` | 20 px | space between the content and the window edge |
| `FIT_ALLOWANCE` | 2 | upward cords a layout may add to a patcher it makes fit the window ("Fit beats straight") |
| `SCROLLBAR` | 60 px | room added to the content width of a window that scrolls down (rule 39) |
| `SCROLL_PADDING` | 40 px | blank space after the last box of a patcher that scrolls (rule 41) |
| `PORT_INSET` | 9.5 px | distance of the outermost inlet or outlet's centre from the box edge (measured in Max 9 at 100 %: 9.5 px, not the 3.5 of half a port). It decides which box position makes a cord straight when a left port meets a right port |
| `STRAIGHT_TOLERANCE` | 20 px | a cord this close to vertical, but not vertical, is reported |
| `LONGEST_CORD_ROWS` | 4 | longest cord, in rows |
| `CHAIN_GAP` | 16 px | vertical gap between the elements of a single parameter chain (usually 14 to 18 px) |
| `FAN_IN_ROWS` | 2 | rows of free space above an object that several cords run into diagonally |
| `LONG_ATTRIBUTE_WIDTH` | 300 px | width at which boxes with long attribute lists wrap (a box with shorter text stays as it is) |
| `ENCAPSULATE_ABOVE` | 25 | objects in a patcher before encapsulation is suggested |
| `ENCAPSULATE_GROUP` | 5 | objects in a group with one clearly defined task before it is a candidate for encapsulation (the forum rule of thumb; a proposal) |
| `MAX_CROSSINGS` | 3 | most cord crossings in one patcher |
| `MAX_SEND_RECEIVE` | 6 | most named sends and receives in one patcher |

## Rules

**How to read them.** The rules describe the ideal and many of them are fuzzy on purpose. What
they serve is one thing: a reader sees at once how the flow runs. A simple patcher can meet every
rule. A more complex one, where several independent signals or settings have to be coordinated,
cannot, and then a compromise that keeps the flow readable is
right: a long diagonal that is the best option, a branch that stands beside the main chain
instead of in it, more vertical space than the minimum, or a crossing. Take the compromise
that makes the flow easiest to follow, and prefer the rule that is listed first when two rules
conflict (rule 3 before rule 10, for instance).

### Flow

**Rule 1.** Flow runs **top to bottom**: inlets at the top, outlets at the bottom.

**Rule 2.** Parallel chains run **left to right**, in the order of the inlets they serve.

### Alignment and cords

**Rule 3.** **The general principle, one of the most important rules: a sequence of objects
where one feeds the next is left-aligned.** A straight vertical cord is the clearest way to show that a signal trickles down, so the whole guide aims at as many of them as possible. Each object shares its **left edge** with the object
that feeds it, so the cord between them is a straight vertical line. This holds everywhere:
the spine (rule 4), the input columns (rule 8), an `inlet` and the `j.in` it feeds, a `j.out` and
the `outlet` it feeds. The only places to consider an exception are the two cases of rule 5: an
outlet other than the first that connects to a downstream object, and the first outlet that
connects to an inlet other than the first. A slanted cord there looks worse than a box moved
sideways, so the exception is also a straight vertical cord (the outlet directly above the
inlet), not a slant.

**Straight cords come before compactness and symmetry** (decided by the author, 21 December 2026, from `movie%.model`): where one column can be
straight by putting the next box, or the `outlet`, directly under its source, do that. In a patcher where several equal chains are collected, the
collecting `outlet` stands **under the first chain**, so that at least that cord is straight, not centred under them; the other cords run into it
diagonally or segmented. A longer patcher with straight columns is better than a short one with slants.

**Rule 4.** **The spine.** Where one chain carries the flow, the objects of the main chain that ends in `j.out` (and the first
`outlet`) stand in **one column on the left of the patcher**, aligned on their **left edge**,
with straight cords. Align on the left edge, not on the centre: the widths differ. Chains of
rule 6 join this column from above. A patcher does not always have such a chain: where several
equal branches have to be coordinated (several independent signals or settings that together
decide one result), they stand as parallel
columns, and the chain that joins them stands beside them, not necessarily on the left. The inputs stand to the right of the spine and their cords
run down and to the left into it (rule 6).
A section that **fans out and is then collected again** has its spine on the left: the object that starts the
fan-out, the first branch and the object that collects them stand in one column, and the collecting object goes at the foot of
that spine, not centred under the fan. The other branches reach it as a fan-in (rule 6).
When a branch hangs from the **right-hand output** of the object that starts it (for instance a chain that hangs from the second outlet of an object),
the column of what follows is the one of that branch: the objects below the branch stand at its x, and the **direct cord**
of the first outlet reaches the collecting object as a **Z cord** (rule 11) whose horizontal run lies just above it, in the gap between
rows. Do not run a diagonal there. Where two chains share one parameter, each chain has its own column, and the objects of the second
stand **staggered down** (about 10 px) from the first so that the horizontal runs of their cords lie in separate lanes and never overlap.

**Rule 5.** **Straight cords: the exceptions to rule 3.** Within a row, if an outlet other than the first
connects to a downstream object, or an object connects to an inlet other than the first, consider
placing the objects so that the cord becomes a straight vertical line (the inlet
directly below the outlet). A cord from the first outlet to the first inlet follows
rule 3. A wide object can be moved sideways to make this possible. For test patchers `tools/package/straighten.py` does this: it moves a box (with what only it feeds) or widens a two-port box, and keeps the move only if the layout metrics do not get worse; a box with a cord that has break points stays where it is. The width of an object can
also be set (widened or narrowed) so that its ports line up with those it is connected to: a narrow object with several outlets
is widened so that its outlets are as far apart as their targets, and the object that receives
several cords from one source (for example an object with three inlets under an object with three outlets) is
widened so that its inlets stand directly under the outlets. All the cords are then straight
vertical lines.
This works in both directions: the **receiving** object is widened too, so that its right-hand inlet stands under the outlet that
feeds it (a receiver made 142 or 163 px wide so that its second inlet is directly under the outlet of a wide object).

**Rule 6.** **Fan-in.** Several cords that run into one object from different columns come
in diagonally from the side. Leave a vertical gap above that object of at least `FAN_IN_ROWS`
rows, so that no diagonal runs over a box (rule 10). The more cords come in, the more room they
need, so the gap grows with their number.

A **single parameter chain** (one parameter and its helper objects,
and the one object it feeds) is the simplest case: it stands directly above that object, in its
column (rules 3, 4). The gaps inside the chain are tight, `CHAIN_GAP`, and the gap to the fed
object is the fan-in gap. A chain is never a diagonal from the top of the patcher.

**Rule 7.** **Staircase, for fan-in and for fan-out.** Where several cords meet at one object
(**fan-in**) or leave one object for several (**fan-out**), the objects at the many end can stand
as a **staircase**: each one a step lower and a step to the right of the one before, each step
`MIN_GAP_H` to the side and `ROW_PITCH` lower. The cords then run down and to the left (fan-in:
the sources step down to the right, the object they feed is below and to the left of the last
step) or down and to the right (fan-out: the source is at the top left, the targets step up to
the right, so the cords fan out without crossing). Without a staircase, the objects at the many end stand in a row centred under (or over) the single one. The cord of the first object to the single
object is straight (rule 3); the others are diagonals, a deliberate exception to rule 5. A
staircase never crosses a cord and never runs over a box, uses little width, and may be
**mirrored** (each step to the left of the one before) when the single object is on the right.
Choose the side the single object is on. The steps are all the same size and direction. The
alternative for several parameter chains, which takes much more width, is aligned columns to the
right of the main chain, each in the row of the object it feeds.
*(Drawn by the author: a fan-out of five and a fan-in of five.)*

**Rule 8.** **Ports.** Any patch that has ports (a model, abstraction, subpatcher, bpatcher, a help
or test patcher that is used inside another) has its `inlet` objects in one row at the top and its `outlet` objects in
one row at the bottom, in the order of the ports, whatever the cords to them look like: an outlet moved sideways to stand under its source silently renumbers the ports (rule 44), so the row stays and its cords may be diagonal (decided 20 December 2026). The same goes for `j.in`, `j.in~`, `j.out` and `j.out~`.
Every `inlet` and `outlet` has its **comment** attribute set.
Every `j.in`, `j.in~`, `j.out` and `j.out~` has a **descriptive name** of what comes in
or goes out (not "input 1"), kept in the `@description` attribute once the objects have
one; until then in a comment above the port.

- **`j.in` and `j.out` always sit in fixed bands**: the `j.in` objects in one row at
  the top, the `j.out` objects in one row at the bottom, in the order of their
  numbers, left to right. The `j.in` row is directly below the `inlet` row (an `inlet` and the
  `j.in` it feeds are aligned, rule 3), and the `j.out` row directly above the `outlet` row.
  Each input is one column (the `inlet`, its `j.in` and the first object after it), the columns
  run in the order of the inputs, and the first objects of all the columns (the `j.in` objects
  and the top of a chain) are top-aligned in one row.
  Other objects have no band: they follow the ordinary rules
  (rows and columns, rules 6 and 7 for parameter chains).
- **The object that describes the model sits directly above its own `outlet`** (the info outlet), with the same left edge,
  and its cord is a straight vertical line. It stands to the right of the input columns,
  never parked anywhere else. Its height is free: it stands low in the patch, in the free corner beside the chains, not in the top row
  (in the lower right over its outlet reads best; the tool puts it at the top for now).

**Rule 9.** **No cord runs upward**, except real feedback. A feedback cord is a **segmented
patch cord**, routed to the right of (or, if there is no room, to the left of) the
objects in between, so that it never runs over another object.

**Rule 10.** **No forward cord runs over a box.** This is the preferred layout, but it can be hard to reach, so it has a lower priority than rule 3: where keeping the chain left-aligned means a cord has to run over a box, rule 3 wins. A cord that skips one or more rows is either
straight (rule 5), a diagonal into a fan-in (rule 6) or a staircase (rule 7), or it is
**segmented**: it leaves its outlet downward, turns into a vertical **lane** beside the rows it
spans, at least `MIN_GAP_H` from any box, and turns back at its target. With the two break points of rule 11 that lane is the vertical run below the outlet or above the inlet. Lanes of different
cords do not share the same x. A diagonal that would pass over a box is not allowed.

**Rule 11.** **Segmented cords: every segment is horizontal or vertical, never diagonal.** An
odd number of break points would force a diagonal segment, so the number is always even.
A cord is bent or segmented mainly where it has to cross other cords; where nothing is crossed it
stays straight (rule 3). It is not a strict rule, but it is where a bend makes the patcher easier to read.
Two segmented cords never overlap, and the position of each segment is chosen so that the cord is
easy to follow, by eye.
- A segmented cord to a **downstream** object has **exactly two break points**: down from the
  outlet, across in the gap between two rows, down into the inlet (a Z). The vertical runs are
  straight below the outlet and straight above the inlet, so those two columns must be free of
  other boxes. Where they are not, move the boxes (rule 3) or encapsulate; do not add break points.
- A **feedback** cord, which goes back up (rule 9), has **exactly four break points**: down from
  the outlet, across to the lane beside the objects in between, up the lane, across, down into
  the inlet.
*(Drawn by the author: the Z of a downstream cord and the loop of a feedback cord.)*

**Rule 12.** **Two-way pairs.** When two objects are connected in both directions (a GUI object and the object that carries its value to the model, a
converter and the object it fills, or similar), the one that is acted on (the GUI object, the
converter) stands first and the other directly below it, shifted sideways only so that the cord between them is a **straight
vertical line** (rule 5; the boxes may overlap in width, they do not touch because they are in different rows). The cord back is
a feedback cord with four break points (rule 11): down from the outlet, across to a lane beside the pair, up, across above the
first object and down into its inlet. Do not give up the vertical cord to put one object beside the other.
The cord between the two is short and says nothing more than "these belong together", so the vertical gap between them may shrink to
`PAIR_GAP_V` (12 px) instead of `MIN_GAP_V`; this holds for a GUI object and the object that carries its value in a view.

**Rule 13.** **Fan-out.** The targets of an object with several outlets stand in the order of its outlets, left to
right, so the cords do not cross. The outlets fire right to left, so what must
happen first is on the right. The box is **made wide enough** that each outlet
sits directly above its target, so the cords are straight (rule 5); a narrow
box is widened by setting its width. Where the targets are the inlets of one object,
that object can be widened instead (or as well) so that its inlets stand under the outlets.
**The order the cords are wired in is part of the layout.** When the targets do not depend on one another, the outlets are wired to the targets in the order the targets stand, left to right, so the cords do not cross and the targets run right to left, as the outlets fire. A fan-out whose cords cross each other is a sign that the wiring, not the position, is the problem. Only where one target must run before another does that order decide, and the crossings are accepted. A rewired fan-out changes the order of execution: it is never done by a tool, and the test is run again after it.

### Rows and columns

**Rule 14.** An object's **row** is the length of its longest path from an inlet.
Row pitch = `ROW_PITCH`. Objects with the same purpose (the same kind of object doing the same job in parallel
branches) stand in the same row, even where the longest path puts them
in different ones. `ROW_PITCH` is a minimum: add vertical space wherever it keeps a cord from
running over or close to a box, or keeps crossing cords from clogging the patcher.

**Rule 15.** Within a row, objects are ordered by the average x of the objects they receive
from (keeps crossings low).

**Rule 16.** Positions snap to a **`GRID`**.

### Side chains and labels

**Rule 17.** A comment sits directly above or to the left of what it describes, at `COMMENT_GAP`. A comment never shares a row with an unrelated object.

**Rule 18.** **Sections are marked with heading comments**: in a
patcher with more than one section (ports, parameters, processing, output, and so on) a short
comment above the first object of each section names it, placed by rule 17. No colour
panels and no empty space as the only marker. A section that has been encapsulated is
named by its `p` instead.

**Rule 19.** Box widths follow Fix Width (see the box-width rule: ceil(Arial 12 text width) + `BOX_PADDING`). This is the first thing to do to any patcher that is arranged, fixtures included: it often saves a whole column. `tools/package/fix_widths.py` does it (boxes with long attributes, comments and the minimum width of a box with several inlets excepted).

Exception: **boxes with long attribute lists** are given a fixed width and wrap (Max wraps only at the box width, so each
attribute cannot be forced onto a new line; choose the width so that attributes mostly
start a line). The existing patchers mostly use 120 to 160 px (4 to 10 lines). A one-line box of such an
object would be up to about 960 px wide.
The width is `LONG_ATTRIBUTE_WIDTH` = 300 px: a box whose text on one line would be wider than that is set to 300 px
and wraps; a box with shorter text keeps its own width. 300 px is the width such a box wraps at, not a minimum
and not a target to widen to. **A box wraps to at most 3 lines**: if 300 px would give more, make it wider
only as far as is needed to get to 3 lines. The tool does this, and writes the matching `linecount`: Max sizes a wrapping box from its `linecount`, not from the width
stored in the file, so a stored width that is too narrow for the `linecount` makes the box wider than the file says.
A box that stands **between parallel chains** may be made narrower than 300 px, and so wrap to more than 3 lines, where that is
what keeps the ports of the chains in line (a box of 130 px between two columns). Straight cords come first.

### Size and encapsulation

**Rule 20.** **The patch fits on the screen**: ideally the whole patcher is visible without
scrolling. Window at most `WINDOW_MAX_W` wide (as in the test patchers) and `WINDOW_MAX_H` tall.
Nothing sits outside the visible patching area. A row too wide for the window wraps, or the
patch is encapsulated (rules 21 to 23). The window is the content plus `WINDOW_MARGIN` on every side, (measured in Max 9: the toolbars lie outside the stored rectangle, which is the
patching area). The size of every box counts, so the stored width and `linecount` of a wrapping box must agree (rule 19): Max
sizes it from the `linecount`, and a box stored narrower than it is drawn sticks out of the window.

**Fit beats straight.** When two layouts of a patcher are possible and one of them fits the window (rule 20) where the other does not, the one that fits is
chosen, even if it has up to `FIT_ALLOWANCE` (2) more upward cords. It never has more overlaps: an overlap hides a box; a crossing hides which cord goes where, but crossings are advisory (see the checks table), an upward
cord only makes a cord longer to follow. The reason is that a reader of a patcher that scrolls cannot see the whole of it, and that is worse than one cord that goes back up. The
rule applies to each patcher on its own, so it cannot be used to pay for the upward cords of one patcher with the fit of another. `layout_style.py` makes the choice by this rule
(`layout_one`), and `check_layout_changed.py` accepts it: each patcher of the file that no longer reaches beyond its window buys `FIT_ALLOWANCE` upward cords.

**Rule 21.** **Consider encapsulation when a patcher has more than `ENCAPSULATE_ABOVE`
objects** (not counting comments, ports and toggles), **or when the other rules cannot fit it into the
window** (`WINDOW_MAX_W` x `WINDOW_MAX_H`, rule 20). The value is 25;
the check only reports, it does not block. *(The Max forum rule of thumb is "a group of five or more
objects that do one task".)*

**Rule 22.** **A group of objects that jointly performs a clearly defined task within the patch**
is a candidate for a subpatcher, provided the group has at least `ENCAPSULATE_GROUP` objects (not
counting comments and ports) and the task has a name worth reading. This applies in any patcher,
also one with fewer than `ENCAPSULATE_ABOVE` objects.

**Repeated blocks are always encapsulated, in two levels.** When a patcher holds several copies of the same kind of block (one per value it
measures, one per preset, one per partial), each block is a subpatcher of its own, and the blocks that belong to the same subject are
then grouped in one more subpatcher (the minimum and the maximum watch of one partial: `p partial_3`). This is not left to taste: the
number of boxes at the level above is then the number of subjects, not of blocks, and the row of outlets follows that count. A group of
two or more such blocks meets rule 22 whatever the count of objects in it. The blocks have one interface (rule 45), in a fixture as much as anywhere else.

**Encapsulation also makes a patch smaller, not only simpler.** A patcher that is too wide or too tall for the
window when its boxes are laid out by the rules (for instance because several wide boxes, such as long
boxes with attribute lists, have to stand side by side) is shortened by replacing the group that takes the most
width or height with one `p` box. Pick the group by its size on the page, and by how few cords it has to the rest:
ideally one inlet and one outlet. The cords that ran from many objects into one object then meet at the
subpatcher's outlet. The subpatcher is laid out by the same rules, and its own window is held to the same limits
(rule 20); encapsulating is never a way to hide a mess (Scope). Do not encapsulate to save space if the patch would
fit anyway, and do not shrink a box below its rule 19 width instead.

**Rule 23.** **Parameter chains** are good candidates for encapsulation. So is a **receive and what only it feeds**, when it is repeated (a receive of a shared name and the `route` that picks one value from it, eight times in a step): each pair is one subpatcher with one outlet, named for the value (`p from_model_hhh`), which takes the receivers and the long cords out of the patcher around it.

**Rule 24.** **Names of subpatchers use underscores, not camelCase**, and say what the task is:
`p set_alpha_mode`, not `p setAlphaMode` or `p stuff`. *(Applies to `p`, bpatcher
and abstraction names; the file names of abstractions too.)*

### Inserting into an existing patcher

**Rule 25.** A new object is placed where the rules above would put it, as if the patch were laid
out from scratch. In a chain it goes directly below the object that feeds it, on the same left
edge, and the part of the patch after the insertion moves down as one block, keeping its relative
layout. A side branch goes to the next free column on the right. It is never appended at the
bottom just because there is room. The existing gaps are only recommendations (see Constants), so
they may change to fit the insertion. Only for patchers that are mine; see Scope.

Inserting is a new layout of the part it touches, worked out with the rules and checked by eye, never
a search for the positions with the fewest crossings. The general patterns:

- **Straight verticals first.** Every cord that can be a straight vertical is one (rules 3 and 5). To
  get there, make an object wider (an object with several outlets, or the receiver of several cords)
  until each outlet stands over the inlet it feeds. Width is cheap; bends are not.
- **A new object stands directly under the outlet that feeds its first inlet**, one row below the
  object that feeds it. Further inputs come from their own columns, left to right in the order of
  the inlets they feed, each object that splits a value standing directly under its source.
- **Cords that must be diagonal get room.** A diagonal returns to the side of the chain it joins and
  has a real drop (`FAN_OUT_DROP`, `LONG_DIAGONAL_RATIO`). More vertical space between rows is the
  usual cure: it lets a cord cross another without touching a box, and makes each path easy to
  follow with the eye. Crossing a cord is better than running over a box.
- **Room is made, not found.** If an insertion needs another row, everything below it moves down
  together, as one block, and the window grows. Other chains are not squeezed.
- **Look before reporting.** Run the check, then look at the picture of the patcher and ask whether
  every cord is easy to follow. A count of crossings is not that.

### Initialisation and waiting (see also "Test patchers")

**Rule 26.** **No timed wait for initialisation, opening or closing.** A patcher gets its order from
the flow of messages: an object that fires its outlets in a fixed order, a ready signal, or a deferred step. A
timed wait that makes a test pass only on a fast computer waits for the wrong event.

**Rule 27.** **Ready signals**, to start something when the thing it needs is there:

- **The model is initialised** (the signal is deferred);
- **The model starts to initialise, and all its parameter and submodel defaults are recalled** (two signals);
- **The patcher itself is loaded**, nothing more;
- **Audio is running** (only where audio matters).

Order of events when a patcher opens, from the Cycling '74
[patcher lifecycle](https://docs.cycling74.com/userguide/patcher_lifecycle/) page:
objects are created; cords are connected (only after every object exists, so output
while objects are created may go nowhere); stored values are restored; the load signals fire;
the window is made and active objects output; objects with deferred output speak once the window is ready;
the audio signal comes last. Within each phase a subpatcher comes before its parent. The page itself
advises making no assumption about the order and making it explicit with an object that fires its outlets in order.

**Rule 28.** **Work that Max or an object has put off** (binding at load, the reaction to a new or
deleted object) is waited for with a deferred step, one for each time the work is put off.
It is not waited for with a timed wait.

**Rule 29.** **A timed wait is only for an assertion about a process that unfolds
over time** (a ramp, the network, a message handed to the scheduler thread). The
box has a comment next to it that says why, and the time is worked out from the
process (the ramp time plus a stated margin), not a round number found by trying.

**Checked in tests.** `tools/package/check_waits.py` (the pre-commit hook and the tool tests, so CI) blocks a timed wait whose comment gives a
set-up reason, and a test with a model that opens with a timed wait. A test of a model starts from `j.initialized /<model>`
(`ready(address)` in the test builder). Tests that have no ready signal to wait for yet are listed in `tools/package/known_waits.txt`.

**Rule 30.** **Opening and closing of patchers** (a test that loads, closes or recreates a patcher)
waits for the event that says it is done, not for a time. Opening: the events of
rule 27, the one that matches what the test needs (work that is deferred to the
window phase comes after the load signal). Closing: the close signal
(children first; it does not fire for an open subpatcher whose parent window is
closed) and then the free signal (children first). The lifecycle page does not describe
abstractions or bpatchers separately; **we assume they work as subpatchers** until a
failing test proves otherwise. It also names no event for "everything is loaded", so such an event
is a Jamoma one (the model's ready signals) or a deferred step after the last phase.

- **Objects made and deleted by script in a loop** (as in the recreate tests): the loop
  counts its own rounds and sends a bang after the last one, and the test waits for that
  bang, not for a time. Each round that Max puts off gets a deferred step (rule 28).
  A timed wait for the whole loop is not used (rule 29 needs a time worked out from the
  process, and the number of rounds is the process). (To be confirmed by a short
  test in Max when the guide is applied.)

**Rule 31.** **Avoid patcher arguments read by an object.** They can arrive after the object that uses them has
already acted: their output is deferred until the window is ready, after the load signal (seen
in a test, see `docs/windows-setup.md`). Use a
ready signal from rule 27 to start, and set values with messages or object attributes.

### Sends and receives (see also "Test patchers")
**Rule 32.** **A cord first.** Named sends and receives replace a cord only when
a cord cannot do the job:
- the two ends are in places that cannot be wired (different windows, or a patcher that
  cannot have the inlet or outlet);
- one value goes to many receivers (a real broadcast);
- the cord would run upward or over other objects and cannot be routed around them (rule 9).

A long cord is not a reason by itself: move the objects (rules 3 to 7) or encapsulate
(rules 21 to 24). In a test, the object under test stands in the patcher that talks to
it, and what a step needs from the test comes in through its inlets and goes out
through its outlets (rule 8).

**Rule 33.** **Names.** A name says what is carried, in lower case with underscores
(`alpha_mode_set`, not `px` or `to_input`). One sender and one receiver for each name,
unless it is a broadcast; a name with only one end is a mistake and is reported.

**Rule 34.** **Few of them.** A patcher (a test, a step, a model) has at most
`MAX_SEND_RECEIVE` named sends and receives. More than that is reported and is a
sign that the patcher needs another structure (cords, a subpatcher, or the script form
below). The sends and receives under test are not counted: they are the objects under test, or the
model's own namespace.

**Rule 35.** **Assertion in one place.** What makes a value and what checks it stand
together in the same patcher, with cords from the value through the check to the
assertion object (or to the step's outlet), so that a reader sees an assertion without
following names. A holder, a check or a reset is not sent to another place.

**Rule 36.** **A view with a `j.ui`.** The `j.ui` stands at the **very top left** of the patching view, at (0, 0), at the size of
its presentation, and the rest of the patch starts below it (`UI_GAP` under its lower edge). The rules above apply to the patching
view only: **presentation rectangles are never touched**. The window, however, is large enough to show every object in edit
mode (rule 20), also when the patcher opens in presentation. A control and the object that carries its value follow rule 12; labels of controls are
comments to their left (rule 17).

### Help patchers

**Rule 37.** **Help patchers.** The layout rules above apply. In addition, because comments are the documentation here:
- **Header.** The first pane has the *js helppatch* header (`helpdetails.js`), every other tab `helpname.js`, at **(10, 10)**, which is where Max's own
  help patchers put it (1037 of the 1106 headers in the help patchers of Max 9 are at (10, 10)). Its height follows its
  description, about 88 + 17 px per wrapped line, 700 px wide. Nothing else starts before its lower edge plus `MIN_GAP_V`.
- **One left edge.** The content of the help patch (everything below the header) is aligned on one left edge, **x = 25**, which is
  where Max's own help patchers start their content, a little further in than the header. There is no second margin.
- **Reading order.** The patch reads top to bottom as a procedure. Each step has a comment **directly above** the object or group it
  explains (rule 17), as an instruction in the imperative ("Start the toggle to send pictures through."), one comment per step.
- **Explanations.** A comment that explains an object rather than a step stands **to the right** of it, on its row, one `COMMENT_GAP`
  away. A short label that names something ("picture 1") is a label (rule 17).
- **Width.** Comments wrap at 640 px, narrower than the header, never wider than it. A shorter text keeps one line.
- **Long shallow cords.** Max draws an unsegmented diagonal as a curve, and a cord that is long and nearly horizontal bends up again
  at its end, which makes it hard to follow. The test is how it reads: it must be easy to see where it goes, with air around it, and
  it must never bend upward. Measured in Max 9: a drop of 22 px over 281 px bends up; a drop of 49 px over 451 px does not. So the drop
  from outlet to inlet is at least **a tenth of the horizontal distance** (`LONG_DIAGONAL_RATIO` 10) and not less than `FAN_OUT_DROP` (50 px, more than `ROW_PITCH`: a fan-out cord of 131 px sideways with a drop of 54 px reads well);
  the objects below the cord move down to make room. This holds in every patcher, not only in help patchers.
- **Window.** The window is the content plus `WINDOW_MARGIN` at the bottom and on the right, so nothing is cut off, also when that is
  taller than `WINDOW_MAX_H` (a help patcher shows pictures and may need more); width stays at 760 px, the width of the header plus margins.
- **No repetition.** A comment never repeats the description in the header.
- **Embedded modules.** An embedded patcher (a module or view) is placed at its presentation size, on the left edge like any object.
  What feeds each inlet of the embedded patcher stands directly above that inlet, so the cord is a straight vertical (rule 5); a chain for
  the right inlet therefore stands further to the right, over the right inlet, not in the next free column.

### Test patchers

Max test patchers (`tests/integration`; more in `tests/integration/README.md`) are patchers like any other. Every rule of this guide applies to a test patcher, whether it is created, revised or edited. Some rules exist only because of tests or matter most
in them; they are collected here so that a reader of a test finds them in one place.

- **Waiting and order** (rules 26 to 30, in "Initialisation and waiting"): no timed wait for initialisation, opening or closing; ready signals; work that is put off; a timed wait only for a process that unfolds over time, with a comment; opening and closing of patchers.
- **Sends and receives** (rules 32 to 35, in "Sends and receives"): a cord first; names; few of them; one place for an assertion.
- **What the top level shows** (rules 38, 42): the toggle and the assertion of every assertion, the steps that lead to them, and nothing else; the logic is embedded.
- **Size and scrolling** (rules 39, 41): the top level scrolls only downwards; a subpatcher scrolls in one direction; every window is wide enough to show all of its content; what scrolls ends with padding.
- **Order and sizes of assertions** (rule 40 and below): a grid runs in execution order; an assertion box is never narrower than its longest word.
- **What may not move** (rules 42 and 44): a fixture that holds the initialiser of its models, or objects that make others at run time, stays on the top level; the order of the ports of a subpatcher never changes, whatever tool moves its boxes.
- **Tools:** `tools/package/encapsulate_fixture.py` (the fixture into `p fixture`), `tidy_test.py` (assertion sizes, straight cords, windows, padding), `straighten.py`, `pad_scrolling.py`; `check_layout_changed.py` enforces them on commit.

**Rule 38.** **Assertions on the top level.** In a test patcher the toggle and the
assertion object of **every** assertion are visible on the top level of the test,
never hidden inside a subpatcher: a reader opens the test and sees all that it
asserts, and a toggle that is on tells at a glance which checks pass. A step that is
a subpatcher has an outlet for each of its results, and these outlets go to the toggles and assertions on the top level.

**Rule 39.** **Scrolling in tests.** This holds for every test patcher, whether it is created, revised or edited. The top level of a test patcher extends beyond its window only **downwards**: the window is at most `WINDOW_MAX_W` wide and everything fits across it. A window that scrolls down is as wide as its content plus 60 px (`SCROLLBAR`), so all of it is visible, and no taller than `WINDOW_MAX_H`. A subpatcher of a test (a step, a fixture, a measuring chain) may extend beyond its window in **one** direction, down or right, never both; the layout chooses the direction that reads best. When you create, revise or edit a test, its subpatchers follow this rule too, not only the top level.

**Rule 40.** **The order of a grid of assertions.** The outlets of a step fire from right to left, so the last outlet runs first. The toggles and assertions of a step that stands in a grid are laid out in the order they run: the first to run at the top right, each row filling from right to left, then the next row below. **Results that arrive one at a time**, in the order of a script (a router fed by a script object), are laid out in the order they arrive instead: the first at the top left, each row read from left to right, then the next row below; the grid then reads top down in the order the checks pass. The cords from the step to the grid cross each other and run over boxes; that is accepted here, and the layout check counts only overlaps on the top level of a test.

**Rule 41.** **Padding at the end of a scroll.** A patcher that scrolls (rule 39) ends with blank space: `SCROLL_PADDING` beyond its last box in the direction it scrolls. Where the patcher's own content cannot give that space, an **empty comment box** does (id `scroll_padding`, 20 x 20, placed so its far edge is `SCROLL_PADDING` beyond the content; below the content for a patcher that scrolls down, to the right of it for one that scrolls right). This holds for subpatchers as much as for the top level: every patcher of a test that scrolls has its padding box. `tools/package/pad_scrolling.py <file>` adds, moves and removes these boxes and fits the windows; the layout check counts a scrolling patcher without one as a scrolling violation. The box is not content: layout checks and the window size ignore it.


**Rule 42.** **The top level shows the outcome.** What a reader needs to see on the top level of a test is the outcome of its assertions: the toggles and the assertion objects (rule 38), and what leads to them in order (the starter, the steps, `test.terminate`). The logic that does the actual test processing, such as the model under test, the units around it and the plumbing that feeds it, is embedded in subpatchers. For a test built as a chain of steps it is **one** subpatcher `p fixture` placed below `test.terminate`, which talks to the steps through `send` and `receive`, never through cords. For a script test (comments read by a script object) the script, the device and the plumbing are in one subpatcher whose outlets carry the results to the toggles and assertions. If the move is not practical, the fixture may stay on the top level, but then a comment says so and the top level stays tidy: the fixture in one contained area (top, bottom or a boxed region), apart from the flow and the assertions. Subpatchers follow rules 39 and 41. `tools/package/encapsulate_fixture.py <test>` makes the move and lays the fixture out; `tools/package/tidy_test.py <test>` then wraps the assertions at `LONG_ATTRIBUTE_WIDTH`, makes cords straight where that costs nothing (`straighten.py`, rule 5: a box moves sideways, a two-port box is widened) and fits the windows and padding. Every patcher of a test, subpatchers included, follows the straight-cord rule.

**What belongs to the fixture and what stays on the top level** (found by running the revised tests in Max, 20 December 2026). A step is a subpatcher **with an outlet**: it hands a result to a toggle and an assertion. A subpatcher without an outlet (a `p view`, a window that only shows something) is part of the fixture and moves with it. The fixture is **not** moved into `p fixture`, and stays on the top level in a contained area with its comment, in these cases:
- **A `j.init` stands on the top level next to other `j.` objects (models, parameters).** `j.init` initialises only the models of **its own patcher level**. A model moved into `p fixture` is then never initialised, the test never reaches `test.terminate` and stalls (18 tests stalled this way). A `j.init` on the top level and the models it serves stay together; if the models have to move, the `j.init` moves with them.
- **The fixture makes objects at run time** (an object that sends a script to its own patcher that creates a `j.ui`, as in `j_ui_grid`): moved into a subpatcher the objects are made in the wrong patcher and the test fails.
- **A cord joins the fixture and something that has to stay** (a step or an assertion). The tool then reports "NOT changed" and leaves the test as it was.

A fixture that is wider than the window is moved first and laid out in rows within the window, then the grid of steps is made (otherwise the grid is skipped as "wider than the window" and the test scrolls both ways).

**Rule 43.** **An assertion box is as wide as its longest word.** Max wraps the text of a box at spaces only, and an assertion name is one long word. A `test.assert` box is therefore at least as wide as its name plus 16 px (and at least `LONG_ATTRIBUTE_WIDTH` when its text does not fit on one line), with `linecount` set to the lines the text takes; a narrower box cuts the name off. `tidy_test.py` sets the sizes. **All the assertions of a grid have the same width, the widest one's of the test** (decided 20 December 2026), and the columns of the grid stand at the same x in every step, so the columns line up from the first step to the last; on the `echo~` test this took the top level from 1096 to 813 px with nothing else changing.

**Rule 44.** **The order of the ports of a subpatcher never changes.** This holds for every patcher, not only for tests. Max numbers the inlets and outlets of a subpatcher (`p name`) by the **left-to-right position** of their `inlet` and `outlet` boxes inside it, and the file has no other number for them. Moving such a box sideways past a neighbour renumbers the ports and silently rewires every cord that leaves or enters the subpatcher: the first and second outlet of a `p delete_a_node` were swapped this way by the straightening tool, and the test was wrong without any error. Layout, straightening and every other tool and hand edit therefore keep the left-to-right order of the `inlet` boxes and of the `outlet` boxes of every subpatcher as it was. A box that would have to cross a neighbour to make a cord vertical stays where it is.

**Rule 45.** **Blocks of one kind have one interface.** This holds for every patcher, not only for tests. When a patcher holds several blocks of the same kind (rule 22: the same objects with the same cords between them, one per value, per channel, per partial), every block becomes a subpatcher with **the same ports in the same order**:
- the order is decided by the **role** of the inner box a port serves (the inner boxes from top to bottom, then their port numbers), never by where the outside source of a given block happens to stand. The signal is always the first inlet and the reset the second, also in the block whose reset stands left of its signal;
- **one inlet for what one outside source feeds together**: a source that feeds two inner boxes of a block reaches them through one inlet, which fans out inside; sources that feed different inner boxes get an inlet each;
- a port that a block does not use is left unconnected, so that all blocks can be swapped for one another;
- the `inlet` boxes (and the `outlet` boxes) inside stand left to right in the order of the ports (rule 44), and the names of the blocks say what differs between them (`p measure_left`, `p measure_r880`, `p tone_440`).

Blocks are found by structure, not by name: the smallest connected group of boxes that occurs again with the same objects and cords is the pattern; every place it occurs, also inside a larger group, is a block; then the same is done with what is left (a chain that held the first blocks is a block of its own once they are taken out). Boxes that feed many others (a model, a click, a clock) are not part of any block. A fixture is no exception (rule 42): the repeated measuring chains and signal chains of a fixture are blocks. `tools/package/encapsulate_group.py` does it, checks the result for duplicate cords and wrong port counts (two identical cords into one inlet make Max report "outlet already connected"), and lays the patcher out again.

**Rule 46.** **Layers: the cords run down, the sources stand on top.** This holds for every patcher. A box stands **below** every box that feeds it, so no cord runs up (a cord back to a box that is on the way is feedback and stays as it is).
- The boxes that nothing feeds, and the boxes that feed many (a model, a click, a clock), stand in the first row. The other boxes stand in rows by the longest path to them.
- A box stands straight under its **main feeder**: a box that feeds only it and a few others (the tone that a measure watches) wins; where all feeders are shared, the one with most boxes below it (the main source) wins, never a click or trigger that merely reaches every block. Blocks that belong together are in one column, the measure under its tone (rule 5), and all blocks of one kind stand in **one row**, also those that are fed straight from the source. Boxes under one source stand in the order of the outlets they come from, left to right (rule 13), so the targets of the left outlet stand left of those of the right outlet. A block that only measures what another block makes stands directly under it.
- **Several sources feeding the same boxes** fan out together. The source that feeds the main flow decides the order of the boxes. A source with one outlet and many targets (a click, a trigger) stands to the side, beyond all its targets, so that all its cords run down and none has to go back up.
- **The spine.** The model, or whatever the patcher is about, stands on the left with what is most closely related up- and downstream: its feeders directly above its inlets (the feeder of the second inlet above the right part of the box), what it feeds directly below.
- **A source of many** (a counter, a click and the message that triggers it) stands to the right, **above its rightmost target and a little above the row of its targets**, so its cords only run down and to the left. A chain that feeds one box from outside stands above that box, over the inlet it goes to.
- **Small blocks stand next to what feeds them** (the two bookkeeping blocks beside the subtractions they watch), not in a row of their own.
- A row that would be wider than the window is first made narrower (rule 19), then what does not belong to the flow is encapsulated (rule 47); only then does it continue in a row below it. Boxes moved down and to the left to make room are what causes cords back up, so that is the last resort, and never a source whose cords go to boxes in the row above (a wide row is better than a cord that has to go back up); a cord that would run up is removed by moving its target and everything that follows it further down, not by moving the source up.

`tools/package/layer_layout.py` lays a group of boxes out this way and `tools/package/push_down.py` moves the targets of upward cords down.

**Rule 47.** **What does not belong to the flow is one subpatcher.** This holds for every patcher. Boxes that no cord joins to the main flow (the largest connected group) are a separate concern: relays between names and addresses, start and stop of the audio, bookkeeping. When they are eight boxes or more together they are **one subpatcher without ports**, named for what they do (`p relays`), not a row of pairs along the bottom. A comment, and an initialiser (its reach is the models of its own level), stay where they are. The flow then has the window to itself: two fixtures that scrolled both ways fit with the section in one box, and the cords that had to run back up to it are gone. Whether so many relays are needed at all is open question 2.

**Rule 48.** **In a view the `j.ui` is in the background.** The `j.ui` has the attribute **Include in Background** (`"background": 1`) and is the **first box** of the patcher (Send to Back). Then every control stands in front of it. A `j.ui` in front of them covers the controls and they no longer react to the mouse (`texture2matrix%.view`, found 20 December 2026: moving the `j.ui` to the back of the box order was not enough, only the attribute made the controls work in Max). The layout tool keeps the order and the attributes of the boxes, so it never fixes this; it only reports it (`layout_style.py --check`).

**Rule 49.** **In a view every widget is inside the `j.ui`.** In Presentation Mode all widgets lie fully within the area of the `j.ui`. None hides
its outer border, or the widgets that the `j.ui` draws in its menubar (the preset circle, the address and the buttons and dials). This is a rule
for the presentation, so it is followed by hand: the layout tool does not move presentation rectangles (rule 36). What counts is what Max
draws, which for some objects is larger than the presentation rectangle: look at the view in Max.

## Checks (run by the tool; a failure blocks the commit)

| Check | Pass condition |
|---|---|
| Overlap | no two boxes overlap |
| Window | every box lies inside the window; window at most `WINDOW_MAX_W` x `WINDOW_MAX_H` (tests: rule 39) |
| Upward cords | none, except cords marked as feedback and the pairs of rule 12 |
| Cord over a box | preferably no cord runs over a box that is not its source or target (rule 10; rule 3 has priority, so this is reported, not blocked) |
| Model info object | directly above its `outlet`, same left edge, straight cord (rule 8) |
| Columns | spine, input columns and chains share their left edges (rules 8, 4, 6); first objects of the columns top-aligned (rule 8) |
| Crossings | **advisory** (decided 20 December 2026): fewer is better, the tools aim at it and `check_layout_changed.py` reports it, but it never blocks; a few more crossings are accepted for straight cords and a clear flow. `MAX_CROSSINGS` per patcher is the level above which a patcher is worth a second look |
| Longest cord | at most `LONGEST_CORD_ROWS` rows, unless it is a send to the top or a cord of a staircase (rule 7) |
| Staircase | steps all the same size and direction, no cord crosses another or runs over a box |
| Ports | all inlets in one row at the top, all outlets in one row at the bottom, comments set |
| Fan-out order | the targets of an object with several outlets are in the order of its outlets and each outlet is above its target |
| Names | subpatcher names are lower case with underscores |
| Size | more than `ENCAPSULATE_ABOVE` objects: reported, not blocked (encapsulation is a judgement) |
| Straight cords | cords from a non-first outlet or to a non-first inlet that are nearly, but not exactly, vertical (within `STRAIGHT_TOLERANCE`) are reported |
| Delays | every timed wait has a comment that says why; none that follows a ready or load signal and waits for set-up (reported for old patchers, blocked for new ones); in tests `check_waits.py` blocks it (rule 29) |
| Patcher arguments read by an object | none in new patchers |
| Send and receive | names with one end only: blocked; more than `MAX_SEND_RECEIVE` in a patcher: reported for old patchers, blocked for new ones |
| Grid | all added objects on the `GRID` |
| Scrolling (tests) | the top level of a test does not extend past its window to the right; a subpatcher does not extend in both directions; a patcher that scrolls has its padding box (rules 39, 41) |
| Assertion size (tests) | a `test.assert` box is as wide as its longest word (rule 43; set by `tidy_test.py`; a changed test must not have more such boxes than before, a new one none) |
| `j.ui` at the back | in a view the `j.ui` has `background` 1 and is the first box of the patcher (rule 48; reported by `layout_style.py --check`) |
| Interface order | the left-to-right order of the `inlet` boxes, and of the `outlet` boxes, of every subpatcher is the same as in the committed version (rule 44; a failure blocks the commit; `straighten.py` accepts a move only if the order is kept) |

Beyond the script, I look at a Max screenshot of one patcher of each kind.

### What the layout tool does and what is done by hand

`tools/package/layout_style.py` only moves boxes and bends cords (`patching_rect`,
`midpoints`, window `rect`). It never changes cords, boxes or their order. A patcher is
called "in style" only when both parts are done.

| By the tool | By hand (the tool does not do these) |
|---|---|
| Rules 1, 2, 3, 5, 8 (the rows of ports), 9, 12, 14 to 16, 20 (window); 19 only for the fixed width of long attribute lists (for tests, see the table below) | Rule 8 (comments, `@description`), 13 and 5 (widening objects with several outlets), 6 and 7 (single chains, staircase and columns), 17 and 18 (comments, headings), 21 to 24 (encapsulation and names), 26 to 35 (tests) |

A patcher the tool keeps as it was (it does not improve on it) is reported as kept, not as
done.

**Tools for test patchers** (`tools/package/`; all move or add boxes only, none changes what a test does):

| Tool | What it does | Rule |
|---|---|---|
| `encapsulate_fixture.py <test>` | moves everything that is not a toggle, an assertion, a step, a starter, `test.terminate` or a comment into `p fixture` below `test.terminate`, lays it out and packs it in rows within the window; stops if a cord joins the fixture and the rest; a `p` without an outlet counts as fixture | 42 |
| `tidy_test.py <test>` | sizes every `test.assert` box (as wide as its longest word, `linecount` set), runs `straighten.py`, fits every window and adds the padding | 39, 41, 43, 5 |
| `straighten.py <file>` | moves a box (with what only it feeds) sideways so a cord becomes vertical, and widens a two-port box so both its cords can be; a move is kept only if the layout metrics do not get worse and the order of the ports of every subpatcher is unchanged (rule 44); boxes with cords that have break points stay | 5, 44 |
| `grid_test.py <test>` | for a chain of steps: the flow (a first step may be preceded by several starters, a counter and a selector) in one column, the toggles and assertions of each step in a grid beside it (rule 40), the objects under test packed in rows below; a group of them that is wider than the window is laid out again first | 38, 40 |
| `reflow.py <test>` | after boxes got bigger (an assertion box sized by rule 43): sizes the assertions, straightens, stretches the top level at every line where boxes overlap (right for boxes side by side, down for boxes one above the other; nothing is rearranged), fits the width (`fit_width.py`) and pads; kept only if the file is not worse | 39, 43 |
| `encapsulate_group.py <test>` | finds the repeated blocks of the `p fixture` of a test by structure, makes each a subpatcher with the same ports in the same order (rule 45), checks cords and port counts, lays the fixture out in layers (`layer_layout.py`), moves targets of upward cords down (`push_down.py`) and fits it; kept only if the test is not worse | 22, 45, 46 |
| `fix_widths.py <file>` | gives every object and message box the width of its text plus the padding, at least 29.5 px (rule 19) | 19 |
| `encapsulate_group.py` (second step) | `encapsulate_separate` makes boxes that nothing joins to the main flow one subpatcher without ports (rule 47) | 47 |
| `layer_layout.py` | lays a group of boxes out in rows so that every cord runs down, the main flow is straight and fan-out targets stand in the order of the outlets; `tuck_sources` then puts feeders above the inlets they go to and sources of many above their rightmost target (rule 46) | 46 |
| `push_down.py <file>` | moves the target of every upward cord, and what follows it, down below its source; moves boxes apart that then overlap | 46 |
| `fit_width.py <test>` | brings the top level inside its window by taking out blank space: everything left to the margin, the empty strips between columns narrowed, and, if that is not enough, the fewest columns on the right moved below the rest as one block (the break points of cords that join it to the rest are dropped); then pads | 39 |
| `pad_scrolling.py <file>` | clamps every window to `WINDOW_MAX_W` x `WINDOW_MAX_H`, makes a window that scrolls down wide enough for its content, and adds, moves or removes the `scroll_padding` comment in every patcher that scrolls | 39, 41 |
| `check_layout_changed.py` | on commit and in `ctest`: a changed patcher must not be worse than before, a new one must be clean (overlaps, upward cords, scrolling, assertion width; crossings are advisory); the top level of a test is exempt from crossings and cords over boxes (rule 40) | all above |

These tools are what rules 38 to 43, and rule 5 for tests, mean in practice: run `encapsulate_fixture.py` once when the fixture is moved, then `tidy_test.py` after every
change to a test, then `check_layout_changed.py`. Choosing the grid (the order of the toggles and assertions, rule 40) and moving the script of a script test into a subpatcher
are still done by hand or by the one-off scripts of the person doing it; there is no tool for them yet.

*Done in the tool (18 December 2026, from a hand layout):* the model info object stands one row above its outlet (rule 8; tried
first, dropped if the layout gets worse or too wide); a box that collects a long branch (three or more rows) stands in the column of the
branch and the direct cord comes in as a Z cord just above it, two Z cords in one gap keep their runs 10 px apart (rule 4); an object
with three or more outlets is widened so that its last outlet is over its target, and a box that receives its last inlet from
one is widened to stand under that outlet, only where the column is free (rule 5); a long box that straight cords pass through is
narrowed beside them (rule 19, exception).

*Not yet in the tool:* the input columns (rule 8), the fan-in gap and single chains (rule 6), a general stagger of whole parallel chains
(rule 4; the tool separates only the cord runs), widths that wrap to 2 or 3 lines (rule 19) and bends for every forward cord that would
run over a box (rule 10; it bends only some). Until they are, these are done by hand. The tool still places by rows and barycentres, which
is why its result for a model can differ from these rules: for one of the models it gives 3 crossings and 1 cord over a box against 7 and 0
in the hand layout, and the Z cord of the second chain still runs over a box of its neighbour.

## Open questions

- **Rule 30, objects made by script a set number of times** (the principle is decided and written in rule 30): early tests kept the patcher open with a delay; the loop now counts its own rounds and signals when the last one is done, and the test carries on to the next assertion and ends on that signal, never on a timer. Still to do: a short test in Max that confirms counting the rounds is enough where Max defers part of each round (rule 28), and a check of the `recreate` tests against it.
- **Sends and receives between steps and fixture** (settled 20 December 2026): the names stay the contract between steps and watchers on one side and the fixture on the other, and the relays between names and OSC addresses are one subpatcher without ports (rule 47). Steps and watchers do not use `j.send` or `j.receive` themselves: that would repeat the addresses in every one of them. What remains open is only the planned script shape (see "Notes on tests"), where a step has no named sends at all.
- Rules 38 to 43, found by applying them to the first seven tests (December 2026). Each is a case the rules do not decide; the tests stay as the rules leave them until the guide says what to do:
  - **Encapsulation of watch blocks** is decided by rules 21 to 23 and the new paragraph "Repeated blocks are always encapsulated" (the first version of the guide said only "consider"). Applied to `10harmonics~_basic`: each watch block is a `p watch_<value>`, and the min / max pair of a partial is grouped in `p partial_<n>`. `p factor` went from 2023 x 940 to 1085 x 630, `p fundamental_220` and `p factor` have no more than 3 crossings.
  - **Where a step's outlets go** (settled 20 December 2026): rule 8 wins. The outlets stand in one row at the bottom; the cords to them may be diagonal. Straight cords to outlets at different heights (take B) were refused because one outlet nudged sideways changes the numbering. What makes such a step clearer is not the position of its outlets but the encapsulation of repeated receive and route pairs (rule 23) and a fan-out wired in the order of its targets (rule 13): the step `after_initialisation` went from 31 to 28 crossings and from 44 to 36 boxes.
  - **Cords that cross inside a subpatcher** (settled 20 December 2026): crossings are advisory everywhere, not only in subpatchers made by rule 42. Two takes of the `soundfile~` fixture showed the reason: the one with 17 crossings and straight cords was preferred over a drawing with fewer crossings, 8 cords running up and none straight. Of five fixtures two (`multidelay~`, `echo~`) cannot be drawn without crossings at all. So the requirement is to encourage fewer, never to block.
  - **A fixture that cannot move and is wider than the window** (settled 20 December 2026): no test has this any more. A `p view` is part of the fixture, which moves; the five fixtures that scrolled both ways fit through narrower boxes (rule 19), the separate concern in one subpatcher (rule 47) and layers (rule 46). Should a fixture with a real cord to a step and wider than the window turn up, the order of remedies in rule 46 applies and scrolling down only is accepted.
  - **The width of the spine** (found 20 December 2026): the author made the model box of one fixture wider than Fix Width gives so that each outlet stands over its target (straight cords); rule 19 and rule 5 disagree there. Not decided; the tool leaves widths alone after `fix_widths.py`.
  - **A `p fixture` that is wider than its window** (settled 20 December 2026): the five tests whose fixture scrolled both ways (`soundfile~_basic`, `multidelay~_basic`, `spectral_gate~_basic`, `echo~_basic`, `amogwai~_basic`) were not too wide because of the window rule but because their measuring and signal chains were not encapsulated. With the repeated blocks as subpatchers (rule 45) and the fixture laid out in layers (rule 46) each one scrolls down only, with fewer crossings and fewer upward cords than before, so no allowance against rule 39 is needed.
  - **Grid columns** (settled 20 December 2026): one common width for all assertions of a test and fixed columns (rule 43). Built as `common_grid.py` (one width for the test, else one width per column; a test keeps its own widths when even that would make it scroll sideways, rule 20 wins: 21 of 352 tests, those with assertions spread over four to seven columns).
  - **Script tests** (settled 20 December 2026): the comments, the script object and the device under test are in one `p script`; the router that sends each check's result on stands on the top level beside the toggles and assertions (the `alphablend%` pilot), so the reader sees where each result comes from. No named sends and receives between them. The comments of a script test must stay together in one patcher, and `test_script.js` has to find them there.

Work that follows from these rules (reviewing all tests, `@description` on the ports, the
script helper) is listed in `docs/later.md`.

## Notes on tests

The current shapes of test (the "blocks" and the "chain of steps") are the reason for the trouble with sends and receives.

**What was counted on 18 December 2026** (351 tests): 10,835 send and receive boxes, 30 % of all
35,748 boxes in the tests. 163 tests have 20 or more. The most: the largest tests have 206 to 359. Of
2,255 names, 1,219 have exactly one sender and one receiver; the others are broadcasts or
have an end missing.

**Why:** in both shapes the objects under test stand apart from the steps and every
message to them, and every answer back, goes by a name; each step also has its own
"begin" name for the holder reset.

**Planned third shape, the script** (see `docs/later.md`). A step is one readable list
of what is done, in order (a script object: one line for each command, a wait
between the lines worked out from the flow, rules 26 to 29). The commands go by cords to
the object under test, which stands in the step; the answer goes by cords through the
check to the step's outlet. No named sends or receives at all. The long tests keep one step for each
behaviour, so a failure still names the behaviour. To settle when it is built: how a step
that needs the shared model (loaded once) is arranged.
