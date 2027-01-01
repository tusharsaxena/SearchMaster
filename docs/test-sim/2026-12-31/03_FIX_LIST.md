# Test and sim mode re-look, 2026-12-31: fix list

Matrix rows refer to `02_COVERAGE.md`. One client, WoW Forever. `release` takes every row that test data, suites, smoke
rows and docs can close.

## P1: wrong or unsafe

None.

## P2: a player-visible gap

All three are **data** in `modules/TestMode.lua`, pinned by one case in `test_test_mode`, "Mild Spices' trainer recipes
read every way", and owe smoke row WINDOW-28.

| ID | Gap | Cells | Fix |
|---|---|---|---|
| TS-1 | Test mode never had more trainers than the hover lists | H2 | Lesser Healing Potion and Minor Healing Potion get eight sample trainers |
| TS-2 | Nor a trainer with no place | H3 | Simple Poultice gets Sample Wandering Trainer, with no spot |
| TS-3 | Nor a recipe only the other side teaches | H4 | Crab Cake gets the Alliance trainer alone, Dry Pork Ribs the Horde one, so each side sees one |

## P3: depth

| ID | Gap | Fix |
|---|---|---|
| TS-4 | The docs follow | **doc**: the module header, `docs/testing.md`, `docs/scope.md`, the smoke index and *Pending sign-off*, `docs/test-cases.md`, the README badge (1080 to 1081) |

## Left for later (carried, not asked again)

| Row | Question id | Priority | Gap | Where it stands |
|---|---|---|---|---|
| D9 | `SIM:2026-12-09:TS-8` | P2 | No canned item is gear or a collectible, so the window's verdict never shows those parts in test mode, nor do comparison tooltips | The owner answered `leave` on 2026-12-28: not in this release. Nothing about it changed. |

## Trade-offs, and the choice made

- **Mild Spices carries them all.** Cooking and First Aid are open to every character, so a tester needs no crafting
  profession. A character who already knows the recipes sees "Known", so the smoke row asks for a low rank.
- **One recipe per side for TS-3.** The data is fixed, and the player's faction decides which one reads plain.
- **Test churn.** None: the older reader case kept its assertions and checks the new trainers' names too.

## Side findings

- `tests/test_item_search_tabs.lua`, the column-grammar case: its comment still says Crafting has no pin because
  ForeverDB names no trainer; the assertion under it now expects the pin. Comment only, left alone.

## Upstream items

None.
