# The namespace menu: plan

Spec: `docs/superpowers/specs/2026-11-30-namespace-menu-design.md`. Executed by the builder in one session; the author asked for it to be built.

1. Core `namespace_menu` (`core/namespace_menu.*`, test first): `std::vector<MenuNode> namespace_menu(const Namespace&, MenuUse)` with
   `MenuNode{label, address (empty: only a submenu), children}`.
2. External `j.namespace_menu [input|output]`: `set <address>`, `bang`, `menu:list`, `menu:choose <address>`; outlets: chosen address, dump.
3. `j.namespacebrowser.view` uses it; the mapper views pass `input` and `output`. Max test of the view, first.
4. Remove the browser window, its script and tests. Reference page, help, `docs/changes.md`, `CHANGELOG.md`.
5. Unit tests, tool checks and the namespace browser and mapper Max tests; a look at the menu in Max.
