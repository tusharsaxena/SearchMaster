# Test and sim mode re-look, 2026-12-28 (second): coverage

Rows for what changed since `docs/test-sim/2026-12-28/`, and the one row it left open. Earlier matrices stand as their
fixes left them. Sources: **T** test mode, **K** a headless case, **M** a smoke row. One client, WoW Forever; no
simulator, no unlock preview.

| # | Row | T | K | M |
|---|---|---|---|---|
| E1 | The creature tooltip's label line, one spawn: "1 spawn" | T (Sample Gnoll Scout and 11 others) | `test_npc_search_tip` | NS-TIP-37 |
| E2 | The same line, more than one spawn | T (Sample Ridge Prowler, Sample Quarry Overseer) | `test_npc_test_mode` | NS-TIP-37, NS-TM-8 |
| E3 | The Show section icons tooltip | n/a: a settings row | `test_item_search_head_icons` | IS-75 |
| E4 | The console's lines and the diagnostics report | n/a: test mode covers displays, not the console | `test_debug_trace` | DIAG-8 to DIAG-13 |
| D9 | The verdict's gear and new-collectible parts, Comparison tooltips too | — (carried: 2026-12-09 TS-8) | K (`test_item_search_verdict`) | IS-13 (live) |

## Totals (WoW Forever)

T 2, K only 1 (D9), not covered at all 0, n/a 2. No row changed in this run.

## Event-driven features with no scenario step

No simulator (R7), and the range adds no event-driven feature a player sees.

## The standards check (v2.151.0)

| Rule | Status |
|---|---|
| preview-mode, *Preview / test mode*: the switch, its surfaces, combat, the marker, invented ids | Compliant, unchanged. |
| preview-mode, *Kept current at every release*: coverage | Compliant: the one display change in the range, E1, is drawn by test mode. D9 is put off by the owner. |
| preview-mode, *Kept current at every release*: currency | Compliant: no id added. |
| preview-mode, *Kept current at every release*: fidelity | Compliant: every canned subject still draws, and nothing removed in the range was read by the canned data. |
| preview-mode, *Sample characters* | Compliant: no person is drawn. |
