# Test and sim mode re-look, 2026-12-28 (third): inventory

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.0.0), the `sim` step of the follow-up
pre-release pass, on `feat/2026-12-28-pre-release` at 711ebb9. Read-only on addon code.

- **Standard:** v2.151.0 (2026-12-28), its remote `master` at 3601228, the same commit today's two earlier bundles
  read. `preview-mode` and its neighbors are unchanged.
- **Vendored library:** LibKa0s v1.147.0, unchanged. No simulator (owner ruling R7), so the Sim major's contract does
  not bind.
- **Clients:** WoW Forever only: one column.
- **Base:** `docs/test-sim/2026-12-28-2/` (nothing to fix). Its inventory, and the ones it builds on, stand for
  everything drawn then. This re-look covers `a7572c3..711ebb9` on `core/`, `modules/`, `settings/`, `defaults/`,
  `locales/` and the TOC, which is what outdated it.

## 1.1 What the addon draws that changed since the last re-look

| Change (commit) | Surface | On screen |
|---|---|---|
| A single spawn reads "1 spawn" (8c3778c, `SIM:2026-12-28:TS-6:followup`) | the window's creature line | Yes. Test mode draws it. |
| Comments that described older behavior corrected (4f56bf0) | none | No: comments only. |
| Three unused names removed: `B.TITLE`, `Settings.ValidSectionOrder`, `Settings.CREATURE_ORDER_KEYS` (f3974e1, eead2df, 68fe564) | none | No. Nothing in the addon or its tests reads them. |

## 1.2 Inventory of test and sim data

Unchanged since the second bundle: no commit in the range touches `modules/TestMode.lua`,
`modules/TestModeCreatures.lua`, `tests/test_test_mode.lua` or `tests/test_npc_test_mode.lua`. Smoke row NS-WIN-28 was
added; it uses test mode and its Result is blank.

## The dump

In a scratch clone, test mode was turned on with no ForeverDB, and every canned creature, quest and item was shown in
the window. For each creature the window's line and the sample tooltip beside it were read back.

- No Lua error.
- The window and the tooltip agree on all 15 canned creatures: 12 read "1 spawn", Sample Ridge Prowler (990004)
  "3 spawns", Sample Quarry Overseer (990005) "2 spawns", and Sample Wandering Moth (990041) has no count in either.
- Sample Gnoll Scout's line, as the harness draws it: "Level 7–8 · Normal · Hostile · Worth per kill: 44c ·
  Map 1429 · 1 spawn · id 990001". In the client the zone's name and coin icons stand in for "Map 1429" and "44c".

## 1.4 The client split

Forever only. No game-content id was added, by the range or by this run.

## 1.5 Secret values and combat

Forever has no secret values. Test mode still ends at combat start (`test_test_mode`, COMBAT-1). The range draws
nothing new in combat.

## 1.7 The baseline

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 158 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua` | 1015 passed, 0 failed, 1 skipped |
| The same with `--jobs auto` | 1015 passed, 0 failed, 1 skipped |

Green.
