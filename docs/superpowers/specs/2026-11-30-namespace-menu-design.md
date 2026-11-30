# The namespace browser as a native menu

Design, 30 November 2026. **Approved by the author, with one change** (see "What it does"). Decisions marked **(author)** were made by the author; those marked
**(builder's call)** were not discussed and may be changed.

## Intent

Choosing an address in a `mapper` view should behave like a pop-up: it opens at the button and goes away when the user chooses, presses Esc or
clicks elsewhere. The patched browser window cannot do this: it gets no report when a click elsewhere takes the focus.

## Approaches

| | For | Against |
|---|---|---|
| **A. A native menu, made by an external** (chosen, author) | Max and macOS do the closing; no window to restore, place or colour | No search; new C++ |
| B. The search window, watching the mouse with a timer | Keeps search | Polling; the same-button toggle needs more of it |
| C. The window rewritten in C++ | Full control of the look | Text entry has to be built; the outside click stays unsolved |

## What it does

- The button of `j.namespacebrowser.view` opens a native menu at the mouse.
- The first level lists the models. Each opens submenus that follow the address, one level for each part (`degrade~` > `audio` > `gain`).
- A menu for an input lists parameters and returns; a menu for an output lists parameters and messages: the others cannot be used there
  **(author)**. A menu that is told neither lists all three. A model or a branch without a listed node is left out.
- A node that has a value and also nodes below it appears as the first item of its own submenu **(builder's call)**.
- Names are in alphabetical order, instances in numerical order **(builder's call)**. The present address is ticked.
- Choosing an item sends its address out of the view, as now. Closing the menu any other way sends nothing.
- The menu is built when it opens, so it is always current. Without any model it has one grey line.

## Parts

- A new external, `j.namespace_menu` **(builder's call)**: `set <address>` (what to tick), `bang` (open), outlet: the chosen address. For
  patches and tests, `menu:list` and `menu:choose <address>`, as in `j.ui`.
- The tree of the menu is built by a Max-free core class.
- `j.namespacebrowser.view` keeps its inlet, outlets, size and address field; each mapper view tells it `input` or `output` as its argument. Typing an address in the
  field still works and is the way to reach an address without browsing.

## Removed **(builder's call)**

The window `j.namespacebrowser.maxpat`, its position script, and the binding, gate and closing logic and tests added for it. With them go the
search field and its clear button. `j.namespace` is not changed.

## Testing

Unit tests for the tree; a Max test of the view through `menu:list` and `menu:choose`. Opening, closing and the look of the menu are checked by
hand, in a dark and a light theme.

## Not included

Search, filtering by kind, and changes to the menus of `j.ui`.
