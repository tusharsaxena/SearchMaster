# Test and sim mode re-look, 2026-12-30: coverage

Rows for what changed since `docs/test-sim/2026-12-28-3/`, two older gaps found on the way, and the one row still open.
Earlier matrices stand as their fixes left them. Sources: **T** test mode, **K** a headless case, **M** a smoke row. One
client, WoW Forever; no simulator, no unlock preview. The T column is what test mode drew **before** this run's fixes.

| # | Row | T | K | M |
|---|---|---|---|---|
| G1 | A thin drop as a count, on a creature and on an item | T (Sample Quarry Overseer, Small Glimmering Shard) | `test_npc_test_mode` | NS-TM-9 |
| G2 | A rough worth: one drop, seen on 1 corpse | T (Sample Quarry Overseer) | `test_npc_test_mode` | NS-TM-9 |
| G3 | **A rough worth: several thin drops, none over half** | **—** | K (`test_npc_search_*`) | — |
| G4 | **A rough auction figure beside a sure vendor one; "seen on 2 of 14 corpses"** | **—** | K (the same) | — |
| G5 | **A rough vendor figure beside a sure auction one** | **—** | K (`test_npc_search_model`) | — |
| G6 | **Two same-named objects on one row, their opens added up, and the hover's Merged line** | **—** | K (`test_item_search_sources`) | IS-78 (live) |
| G7 | **A node whose skill nobody knows: "?"** | **—** | K (`test_item_search_sources`) | IS-16 (live) |
| G8 | A chance under 0.1% | T (Small Glimmering Shard off Sample Gnoll Scout, 0.05%) | `test_item_search_sources` | NS-WD-2 |
| G9 | The quest under the pointer, and a quest ForeverDB lacks | n/a: it needs a live quest | K (`test_item_search_key`) | IS-76, WH-11 |
| G10 | Tool window scale | n/a: test mode opens no tool window | K (`test_item_search_fade`) | PANEL-5, PANEL-7 |
| D9 | The verdict's gear and new-collectible parts, Comparison tooltips too | — (carried: 2026-12-09 TS-8) | K (`test_item_search_verdict`) | IS-13 (live) |

G6 and G7 are older than this range: no canned set ever had two objects of one name, or a node off the curated list.

## Totals (WoW Forever)

| | Before | After this run |
|---|---|---|
| T | 3 | 8 |
| K only | 6 | 1 (D9) |
| Not covered at all | 0 | 0 |
| n/a | 2 | 2 |

## Event-driven features with no scenario step

No simulator (R7), and the range adds no event-driven feature.

## The standards check (v2.153.1)

| Rule | Status |
|---|---|
| preview-mode, *Preview / test mode*: the switch, its surfaces, combat, the marker, the fade, invented ids | Compliant, unchanged. |
| preview-mode, *Kept current at every release*: coverage | G3 to G7 were gaps, closed here. D9 is put off by the owner. |
| preview-mode, *Kept current at every release*: currency | Compliant: no game-content id added. |
| preview-mode, *Kept current at every release*: fidelity | Compliant: every canned subject still draws. The range dropped the unused services read and its canned table together. |
| preview-mode, *Sample characters* | Compliant: no person is drawn. |
