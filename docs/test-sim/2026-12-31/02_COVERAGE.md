# Test and sim mode re-look, 2026-12-31: coverage

Rows for what changed since `docs/test-sim/2026-12-30/`, and the one row still open. Earlier matrices stand as their
fixes left them. Sources: **T** test mode, **K** a headless case, **M** a smoke row. One client, WoW Forever; no
simulator, no unlock preview. The T column is what test mode drew **before** this run's fixes.

| # | Row | T | K | M |
|---|---|---|---|---|
| H1 | A trainer of your side named with the zone and a pin; the other side's marked in the hover | T (every trainer recipe but Cooking's) | `test_item_search_tabs`, `test_item_search_window` | IS-79 |
| H2 | **More trainers than the hover lists: "and N more"** | **—** | K (`test_item_search_tabs`) | IS-79 (live) |
| H3 | **A trainer with no known place: named, no pin** | **—** | K (the same) | — |
| H4 | **Only the other side teaches it: a plain "Trainer", no pin, the hover names them** | **—** | K (the same) | — |
| H5 | No trainer known: a plain "Trainer" | T (Spiced Wolf Meat) | the same | — |
| H6 | "Learn at N" on a trainer's recipe | T (Copper Shortsword, on a Blacksmith under 40) | the same | IS-79 |
| H7 | The drop chance bars in a picked texture | T (every canned Drops tab) | `test_item_search_round7` | IS-82 |
| H8 | Arrow opacity | T (click any canned pin) | `test_item_search_settings` | IS-81 |
| H9 | The settings pages' and the console's changes | n/a: test mode draws neither | the settings and debug suites | IS-80, IS-83, PANEL-8, DIAG-16 |
| D9 | The verdict's gear and new-collectible parts, the comparison tooltips too | — (carried: 2026-12-09 TS-8) | K (`test_item_search_verdict`) | IS-13 (live) |

## Totals (WoW Forever)

| | Before | After this run |
|---|---|---|
| T | 5 | 8 |
| K only | 4 | 1 (D9) |
| Not covered at all | 0 | 0 |
| n/a | 1 | 1 |

## Event-driven features with no scenario step

No simulator (R7), and the range adds no event-driven feature.

## The standards check (v2.153.1)

| Rule | Status |
|---|---|
| preview-mode, *Preview / test mode*: the switch, its surfaces, combat, the marker, the fade, invented ids | Compliant, unchanged. |
| preview-mode, *Kept current at every release*: coverage | H2 to H4 were gaps, closed here. D9 is put off by the owner. |
| preview-mode, *Kept current at every release*: currency | Compliant: no game-content id added. |
| preview-mode, *Kept current at every release*: fidelity | Compliant: the canned reader answers every member the window reads, `RecipeTaught` included. |
| preview-mode, *Sample characters* | Compliant: no person is drawn. |
