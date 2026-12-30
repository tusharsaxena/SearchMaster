# Plan: `LIB:ForeverDB:RecipeTaught`

One commit.

- **Files:** `modules/ItemSearchCells.lua` (the source, the Status, the tooltip, the spot), `modules/ItemSearchTabs.lua` (the
  pin column), `modules/ItemSearchGrid.lua` (`spotTitle`, so the waypoint is named for the trainer),
  `modules/ItemSearchWindow.lua` (`ctx.taught`), `modules/TestMode.lua` (four sample trainers), `locales/enUS.lua`, the
  three suites, `docs/data-flow.md` and `docs/smoke-tests.md`. `modules/ItemSearch.lua`, which the question named, needs no
  change: the window reads the library through the reader it already has.
- **Before the change:** "a not-known recipe's Status says where it is learned" already pins "Trainer" for a recipe
  ForeverDB says nothing about. It must pass unchanged.
- **What proves it:** the exact Status, tooltip rows, spot and spot title for a trainer of your side, one of the other side
  only, one with no spot, a long list, no answer, a known recipe and a profession you lack; and in the window, the row's pin
  shown and its click handing over the trainer's name. Each was red before the code.
- **Not touched:** a recipe an item teaches, the item tooltip's block and the saved data.
