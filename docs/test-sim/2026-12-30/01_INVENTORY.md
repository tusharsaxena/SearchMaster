# Test and sim mode re-look, 2026-12-30: inventory

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.1.0), the `sim` step of the pre-release run,
on `feat/2026-12-30-pre-release` at 2cb46cd. Read-only on addon code.

- **Standard:** v2.153.1 (2026-12-30), its remote `master` at 2a41941. `preview-mode` is byte for byte what the last
  bundle read (v2.151.0, 3601228).
- **Vendored library:** LibKa0s v1.150.0 (v1.147.0 at the last bundle). No simulator (owner ruling R7), so the Sim
  major's contract does not bind.
- **Clients:** WoW Forever only: one column.
- **Base:** `docs/test-sim/2026-12-28-3/`. Its inventory, and the ones it builds on, stand for everything drawn then.
  This re-look covers f92a799..2cb46cd on `core/`, `modules/`, `settings/`, `defaults/`, `locales/` and the TOC.

## 1.1 What the addon draws that changed since the last re-look

| Change (commit) | Surface | On screen |
|---|---|---|
| A thin drop, seen on fewer than 20 corpses, reads as a count ("1 of 1") and ranks after the sure ones (fb7818e, SearchMaster#21) | an item's Drops from, a creature's Drops, Top drops, the item block | Yes |
| A worth that rests mostly on thin drops is marked "about" and says why (fb7818e) | the creature block's Worth per kill, the window's worth and its hover | Yes, in several wordings: one drop or several; the vendor figure, the auction figure or both |
| Chance text: `0.05%` where it said `<0.1%` (a7a5e39, LibKa0s#144) | every chance | Yes |
| Same-named chests judged by their samples added up (8a2c663, LibKa0s#177) | an item's Drops from and its hover's Merged line | Yes |
| A gathering node's skill read from ForeverDB by the object's id (b7ce102, LibKa0s#176) | Gathered from's Skill | Yes; "?" when nobody knows it |
| The Search Master key opens the quest under the pointer; a quest ForeverDB lacks takes the client's title (9fe9c9f, 8dbbe70) | the window's quest view | Only with a live quest under the pointer |
| Tool window scale (e98030a); the saved indexes and their setting (9e3a13b) | the tool windows' size; nothing for the indexes | Not a test-mode surface |

## 1.2 Inventory of test and sim data

- **A. Test mode.** `modules/TestMode.lua` (12 items, 3 creature-only collectibles, 15 creatures, 5 objects, 17 quests)
  and `modules/TestModeCreatures.lua` (the creature lookups). Fixed tables, no randomness, nothing stored. One change in the
  range: Sample Quarry Overseer's shard at "1 of 1" (fb7818e).
- **B to D.** No unlock preview, no simulator, no one-shot preview.
- **E. Sample people.** None: every creature is an invented "Sample ..." and no player is drawn.
- **F. Suites.** `tests/test_test_mode.lua`, `tests/test_npc_test_mode.lua`; `tests/test_item_search_sources.lua` pins the
  canned items' source rows.
- **G. Smoke rows.** WINDOW-7 to WINDOW-26, NS-TM-1 to NS-TM-9, NS-WIN-28.
- **H. Docs.** `docs/scope.md`, `docs/testing.md`, both module headers, the README's *Test mode and looks*.

## The dump

In a scratch clone, with this run's first four fixes in, every canned creature, quest and item was shown with no
ForeverDB, and each creature's sample tooltip, its worth hover's rows and each item's Drops from hovers were read
back. No Lua error; the figures are the ones the new cases pin.

## 1.4 The client split

Forever only. No game-content id was added, by the range or by this run: the new sample objects are 990106 and 990107,
invented like the rest, and no client read takes them. An object's id also goes to ForeverDB's own API for a node's skill
when ForeverDB is loaded; it knows none of these.

## 1.5 Secret values and combat

Forever has no secret values. Test mode still ends at combat start (`test_test_mode`, COMBAT-1). The range draws
nothing new in combat.

## 1.7 The baseline

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 160 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4` | 1061 passed, 0 failed, 1 skipped |

Green. Four shards rather than `auto`: the audit's IS-57 case checks real time and can fail on a loaded machine.
