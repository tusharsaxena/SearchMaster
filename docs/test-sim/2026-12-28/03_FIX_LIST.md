# Test and sim mode re-look, 2026-12-28: fix list

Matrix rows refer to `02_COVERAGE.md`. One client, WoW Forever. `release` takes every row that test data, suites,
smoke rows and docs can close.

## P1: wrong or unsafe

None.

## P2: a player-visible gap

| ID | Gap | Cells | Fix | Files | Test (red without the fix) | Smoke |
|---|---|---|---|---|---|---|
| TS-1 | Worth per kill never showed two equal figures, nor two figures that both say something | D2, D3 | **data**: TS-2's price gives Sample Gnoll Scout a price that loses; Sample Den Mother gets money, 6s 40c on average | `modules/TestModeCreatures.lua` | `test_npc_test_mode`, "Worth per kill draws its three states" | NS-TM-8 |
| TS-2 | Test mode never drew a losing auction price: both price lines, and the panel's "Auction trails vendor" | D7 | **data**: Ruined Pelt gets an auction price of 14c, about 3c after the cut and deposit against the vendor's 5c; its word stays Vendor | `modules/TestMode.lua` | `test_test_mode`, "Ruined Pelt has an auction price the vendor beats" | WINDOW-26 |

## P3: depth

| ID | Gap | Cells | Fix | Files | Test (red without the fix) | Smoke |
|---|---|---|---|---|---|---|
| TS-3 | The two rares stood at one spot while their rows say 3 and 2 spawns | D8 | **data**: as many spots as the row says, the old one first | `modules/TestMode.lua` | `test_npc_test_mode`, "the canned rares stand at as many spots as their rare row says" | NS-TM-8 |
| TS-4 | WINDOW-17 expects icons without turning on Show section icons | D5 | **smoke**: reworded, its 2026-12-16 Result cleared | `docs/smoke-tests.md` | none | WINDOW-17 |
| TS-5 | The docs follow | | **doc**: both module headers, `docs/testing.md`, `docs/scope.md`, the smoke index and *Pending sign-off*, `docs/test-cases.md`, the README badge (988 to 991) | as named | none | none |

## Left for later

| ID | Question id | Priority | Gap | Why it waits |
|---|---|---|---|---|
| TS-6 | `SIM:2026-12-28:TS-6` | P3 | A creature with one spawn reads "1 spawns" on its tooltip's label line (`modules/NPCSearchTip.lua:453`), in test mode on most sample creatures | It changes what the addon draws: a singular string and a branch. |
| TS-7 | `SIM:2026-12-09:TS-8` (carried) | P2 | D9: no canned item is gear or a collectible, so the window's verdict never shows its gear or new-collectible parts in test mode, nor does Comparison tooltips too | It needs a stand-in for the library's gear judge, which would hide the library's own answer, and the comparison tooltip is the client's. Put off on 2026-12-09, 2026-12-14, 2026-12-16 and 2026-12-26 for that reason. Suite cases and smoke IS-13 cover both with live items. |

## Trade-offs, and the choice made

- **Ruined Pelt carries the losing price.** It already is the Vendor word's item and nothing else moves its verdict,
  so all five badge words stay. Sample Gnoll Scout, the first creature, now shows two equal figures instead of a dash;
  the dash is still on most of the others.
- **Den Mother gets coins rather than a new priced item.** One row of money, and no item's verdict moves.
- **No state word and no scenario.** The states sit on creatures the tester clicks anyway.
- **Test churn.** No existing case changed. Three were added.

## Side findings (reported, left alone)

- Smoke rows IS-47 and IS-48 also pick section icons without saying that Show section icons must be on. IS-74 covers
  the switch, so nothing is unchecked.

## Upstream items

None.
