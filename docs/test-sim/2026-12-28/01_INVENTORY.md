# Test and sim mode re-look, 2026-12-28: inventory

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.0.0), the `sim` step of a pre-release, on
`feat/2026-12-28-pre-release` at 60da390. Read-only on addon code.

- **Standard:** v2.151.0 (2026-12-28), the sibling `WowAddonStandards` checkout, clean and equal to its remote
  `master` (3601228). `preview-mode`'s *Preview / test mode* was read again. Between v2.142.0, which the last bundle
  named, and v2.151.0 the section changed only in *Kept current at every release*: when the re-look runs and who runs
  it. The neighboring sections were searched for changes that name test mode, samples or previews, not read again
  whole; their unchanged rules rest on the 2026-12-26 check.
- **Vendored library:** LibKa0s v1.147.0. No simulator (owner ruling R7), so the Sim major's contract does not bind.
- **Clients:** `forever` (`roster_clients.py`): one column, WoW Forever.
- **Base:** `docs/test-sim/2026-12-26/` (TS-1 to TS-6, all Done). Its inventory and those of 2026-12-09, 2026-12-14
  and 2026-12-16 stand for everything the addon drew then. This re-look covers `d2605ed..60da390` on `core/`,
  `modules/`, `settings/` and `locales/`, plus a headless dump of every canned item's and creature's block.

## 1.1 What the addon draws that changed since the last re-look

| Change (commit) | Surface | What test mode drew before this run |
|---|---|---|
| Worth per kill is a section with two rows, Vendor worth and Auction worth, the second a dim dash with no auction price (a742331) | creature tooltip | The dash on every creature but one. Sample Den Mother drew an auction figure over a Vendor worth of nothing. **No creature had a price the vendor beats** (two equal figures), nor two figures that both say something. |
| Section heading icons off by default, behind Show section icons (a742331) | both tooltips, the window's section header | Drawn: words by default, icons with the switch on. WINDOW-17 still told the tester to expect icons without the switch. |
| One header through the library's `block:Header` (3c19604), its small gaps (d8ea6a7) | both tooltips | Drawn on every sample tooltip, under the test-data line. |
| Function splits for the complexity limit (370eb26), versions, re-vendors v1.143.0 to v1.147.0 | none | No change on screen. |

The dump also showed two gaps older than this range:

- No canned item had an auction price that loses. So "Vendor:" and "Auction:" were never drawn together, and neither
  was the panel's "Auction trails vendor by N%".
- The two rares' own rows say 3 and 2 spawns (`modules/TestModeCreatures.lua`, `RARE`), but the canned reader gave
  every creature one spot. Their label lines said "1 spawns" and no sample counted past one.

## 1.2 Inventory of test and sim data

- **A. Test mode.** Unchanged since 2026-12-26: `/sm test`, the Master-controls row, the launcher entry and the skin
  picker, all onto `NS.ToggleTestMode` (`core/SearchMaster.lua:92`). Data: the canned items, `HELD`, `CLIENT`,
  `QUEST_STATE`, sources, quests, skins and prices (`modules/TestMode.lua`); the canned creatures, quests, money,
  rares and stock (`modules/TestModeCreatures.lua`). Static and session-only.
- **B. The unlock preview.** None. **C. The simulator.** None (R7).
- **D. One-shot previews.** The item and the creature sample tooltips, the skin picker's test-mode entry.
- **E. Sample people.** None. Invented creatures carry "Sample".
- **F. Suites.** `tests/test_test_mode.lua` (25 cases), `tests/test_npc_test_mode.lua` (13), and the test-mode cases
  in the fade, fold, grip, tip, window, slash, launcher, skin and Wowhead suites.
- **G. Smoke rows.** WINDOW-1..25, NS-TM-1..7, NS-WD-7, WH-10.
- **H. Docs.** The two module headers, `docs/testing.md`, `docs/scope.md`, `docs/smoke-tests.md`, the README's
  *Test mode and looks*.

## 1.4 The client split

Forever only. No game-content id was added since the last re-look, and this run adds none.

## 1.5 Secret values and combat

Forever has no secret values. Test mode still ends at combat start (`test_test_mode`, COMBAT-1). No new combat path.

## 1.7 The baseline

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 156 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs auto` | 988 passed, 0 failed, 1 skipped |

Green.
