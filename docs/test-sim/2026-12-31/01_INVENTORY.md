# Test and sim mode re-look, 2026-12-31: inventory

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.1.1), the `sim` step of the pre-release run,
at b21a4d7. Read-only on addon code.

- **Standard:** v2.153.1 (2026-12-30), its remote `master` at 2a41941: the version and commit the last bundle read.
- **Vendored library:** LibKa0s v1.151.0 (v1.150.0 at the last bundle). No simulator (owner ruling R7), so the Sim
  major's contract does not bind.
- **Clients:** WoW Forever only: one column.
- **Base:** `docs/test-sim/2026-12-30/`. Its inventory, and the ones it builds on, stand for everything drawn then.
  This re-look covers 89ac135..b21a4d7 on `core/`, `modules/`, `settings/`, `defaults/`, `locales/` and the TOC.

## 1.1 What the addon draws that changed since the last re-look

| Change (commit) | Surface | On screen |
|---|---|---|
| A trainer's recipe names its best trainer for your side, with the zone and a pin; the hover lists up to six and "and N more" (2b37ece) | the window's Crafting tab | Yes, in five wordings: named with a place, named without one, more trainers than the hover lists, the other side's trainer alone, none known |
| The drop chance bars take the texture picked on General > Skin (589a730) | Drops from, a creature's Drops | Yes |
| Arrow opacity (96392d0) | Search Master's own arrow | Yes, once a pin is clicked |
| Rows regrouped, defaults in the tooltips, dimming, a question before a page's Defaults (d8a6e48, fe295ae, 15b061b) | the settings pages | Not a test-mode surface |
| What was under a key press that found nothing; how the indexes came in (10486c6) | the debug console | Not a test-mode surface |
| Save boxes' drafts dropped on a profile change (156168d) | none: no setting here is a text box | No |

## 1.2 Inventory of test and sim data

- **A. Test mode.** `modules/TestMode.lua` and `modules/TestModeCreatures.lua`. Fixed tables, no randomness, nothing
  stored. One change in the range: four sample trainers and `R.RecipeTaught` (2b37ece). Every recipe but Cooking's had
  all four; Cooking's had none.
- **B to D.** No unlock preview, no simulator, no one-shot preview.
- **E. Sample people.** None: the trainers are invented "Sample ..." NPCs and no player is drawn.
- **F. Suites.** `tests/test_test_mode.lua`, `tests/test_npc_test_mode.lua`; the live trainer cells in
  `tests/test_item_search_tabs.lua` and `tests/test_item_search_window.lua`.
- **G. Smoke rows.** WINDOW-7 to WINDOW-27, NS-TM-1 to NS-TM-10; IS-79, IS-81 and IS-82 for the range's live features.
- **H. Docs.** `docs/scope.md`, `docs/testing.md`, both module headers, the README's *Test mode and looks*.

In a scratch clone, test mode was turned on and every canned item's crafting rows were listed by profession and by
whether an item teaches them. Mild Spices is the one canned item with several trainer recipes of both Cooking and
First Aid, the two professions any character can learn.

## 1.4 The client split

Forever only. No game-content id was added. The new trainers are 990036 to 990040, invented; no client read takes
them. The recipes are the shipped table's own.

## 1.5 Secret values and combat

Forever has no secret values. Test mode still ends at combat start (`test_test_mode`, COMBAT-1). The range draws
nothing new in combat.

## 1.7 The baseline

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 160 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4` | 1080 passed, 0 failed, 1 skipped |
