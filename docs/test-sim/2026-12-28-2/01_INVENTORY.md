# Test and sim mode re-look, 2026-12-28 (second): inventory

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.0.0), the `sim` step of the second
pre-release pass, on `feat/2026-12-28-pre-release` at a7572c3. Read-only on addon code.

- **Standard:** v2.151.0 (2026-12-28), fetched from its remote `master` (3601228), the commit the first bundle of
  today read. `preview-mode` is unchanged, so are its neighbors.
- **Vendored library:** LibKa0s v1.147.0, unchanged. No simulator (owner ruling R7), so the Sim major's contract does
  not bind.
- **Clients:** `forever` (`roster_clients.py`): one column, WoW Forever.
- **Base:** `docs/test-sim/2026-12-28/` (TS-1 to TS-5 done, TS-6 and TS-7 left). Its inventory and the ones it builds on
  stand for everything drawn then. This re-look covers `810f97a..a7572c3` on `core/`, `modules/`, `settings/`,
  `locales/` and the TOC, which is what outdated it.

## 1.1 What the addon draws that changed since the last re-look

| Change (commit) | Surface | On screen |
|---|---|---|
| A single spawn reads "1 spawn" (35a2412, the first bundle's TS-6) | creature tooltip, label line | Yes. Test mode draws it. |
| Show section icons' tooltip ends "Default: off." (99e7dc3) | settings panel | Yes, in the panel only; test mode does not cover settings rows. |
| The Wowhead Link window's strata and its button's level come from the layers table (b402fa4) | Wowhead Link window | No: the same strata and level. |
| The hitch watch stops while stood down (2c1b55a) | debug console | Console lines only. |
| The refusal and answer lines, and the report's window and Pawn words (b373c65 to 05e233c) | debug console, diagnostics report | Console lines only. The refusals that print to chat gained a console line beside them; the chat text is the same. |
| Four unused names removed (3f083f4, d35c14d, 18e2227, 2cfcf6f) | none | No. No test-mode file read them. |

## 1.2 Inventory of test and sim data

Unchanged since the first bundle: no commit in the range touches `modules/TestMode.lua`, `modules/TestModeCreatures.lua`,
`tests/test_test_mode.lua` or `tests/test_npc_test_mode.lua`. Smoke row NS-TIP-37 was added and uses test mode;
DIAG-8 to DIAG-13 and IS-75 were added and do not.

## The dump

In a scratch clone, test mode was turned on with no ForeverDB and debug logging on, and every canned item, creature and
quest was shown in the window, with the diagnostics report built after each.

- No Lua error, and no report section said it raised.
- Of the 15 canned creatures, 12 read "1 spawn", Sample Ridge Prowler reads "3 spawns" and Sample Quarry Overseer
  "2 spawns"; Sample Wandering Moth has no block, as intended.
- The report's new `window subject=` line named the canned subject and its tab each time, and "none" for the Moth's tab.
- The new `detail:` line named each canned subject, tab and row count, and "nothing known" for the Moth.

## 1.4 The client split

Forever only. No game-content id was added, by the range or by this run.

## 1.5 Secret values and combat

Forever has no secret values. Test mode still ends at combat start (`test_test_mode`, COMBAT-1). The range adds
console lines to work that combat holds; it draws nothing new in combat.

## 1.7 The baseline

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 158 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs auto` | 1014 passed, 0 failed, 1 skipped |

Green.
