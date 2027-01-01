# Test and sim mode re-look, 2026-12-30: fix list

Matrix rows refer to `02_COVERAGE.md`. One client, WoW Forever. `release` takes every row that test data, suites, smoke
rows and docs can close.

## P1: wrong or unsafe

None.

## P2: a player-visible gap

| ID | Gap | Cells | Fix | Files | Test (red without the fix) | Smoke |
|---|---|---|---|---|---|---|
| TS-1 | Test mode never drew "rests on thin drops", the wording for several | G3 | **data**: Sample Forge Sentry gets two thin drops and a few coins | `modules/TestMode.lua`, `modules/TestModeCreatures.lua` | `test_npc_test_mode`, "Sample Forge Sentry's worth is rough" | NS-TM-10 |
| TS-2 | Nor an auction figure marked "about" beside a sure vendor one | G4 | **data**: Sample Ridge Bear drops the potion, 2 of 14, and carries coins | the same | `test_npc_test_mode`, "Sample Ridge Bear's auction figure alone" | NS-TM-10 |
| TS-3 | Nor two chests of one name on one row | G6 | **data**: a second Sample Supply Crate, both with their opens | `modules/TestMode.lua` | `test_test_mode`, "the canned crates of one name" | WINDOW-27 |
| TS-4 | Nor a node of unknown skill | G7 | **data**: Sample Ore Vein, for Copper Ore | `modules/TestMode.lua` | `test_test_mode`, "a canned vein whose skill nobody knows" | WINDOW-27 |

## P3: depth

| ID | Gap | Cells | Fix | Files | Test (red without the fix) | Smoke |
|---|---|---|---|---|---|---|
| TS-5 | The mirror of TS-2: a rough vendor figure beside a sure auction one | G5 | **data**: Sample Crag Basilisk drops the potion at 2% and Tigerseye 1 of 8 | `modules/TestMode.lua` | `test_npc_test_mode`, "Sample Crag Basilisk's vendor figure alone" | NS-TM-10 |
| TS-6 | The docs follow | | **doc**: both module headers, `docs/testing.md`, `docs/scope.md`, the smoke index and *Pending sign-off*, `docs/test-cases.md`, the README badge (1061 to 1066) | as named | none | none |

## Left for later (carried, not asked again)

| Row | Question id | Priority | Gap | Where it stands |
|---|---|---|---|---|
| D9 | `SIM:2026-12-09:TS-8` | P2 | No canned item is gear or a collectible, so the window's verdict never shows those parts in test mode, nor does Comparison tooltips too | The owner answered `leave` on 2026-12-28: not in this release. Nothing about it changed. |

## Trade-offs, and the choice made

- **Creatures that had little to show carry the new states.** The first item and the first creature do not change, and
  neither do the creatures whose figures signed-off smoke rows quote.
- **No state word.** The states sit on creatures the tester clicks anyway.
- **Test churn.** One case changed: "the described sources of every fixture item" pins the canned rows, so it gained
  the new ones.

## Side findings

None.

## Upstream items

None.
