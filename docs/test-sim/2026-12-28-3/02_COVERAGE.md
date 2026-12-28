# Test and sim mode re-look, 2026-12-28 (third): coverage

Rows for what changed since `docs/test-sim/2026-12-28-2/`, and the one row still open. Earlier matrices stand as their
fixes left them. Sources: **T** test mode, **K** a headless case, **M** a smoke row. One client, WoW Forever; no
simulator, no unlock preview.

| # | Row | T | K | M |
|---|---|---|---|---|
| F1 | The window's creature line, one spawn: "1 spawn" | T (Sample Gnoll Scout and 11 others) | `test_item_search_browse` | NS-WIN-28 |
| F2 | The same line, more than one spawn | T (Sample Ridge Prowler, Sample Quarry Overseer) | `test_item_search_browse` | NS-WIN-28 |
| F3 | The same line, no spawn known: no count | T (Sample Wandering Moth) | `test_item_search_browse` | — (the line leaves the part out; nothing to read) |
| D9 | The verdict's gear and new-collectible parts, Comparison tooltips too | — (carried: 2026-12-09 TS-8) | K (`test_item_search_verdict`) | IS-13 (live) |

## Totals (WoW Forever)

T 3, K only 1 (D9), not covered at all 0, n/a 0. No row changed in this run.

## Event-driven features with no scenario step

No simulator (R7), and the range adds no event-driven feature.

## The standards check (v2.151.0)

| Rule | Status |
|---|---|
| preview-mode, *Preview / test mode*: the switch, its surfaces, combat, the marker, invented ids | Compliant, unchanged. |
| preview-mode, *Kept current at every release*: coverage | Compliant: the one display change in the range, F1, is drawn by test mode. D9 is put off by the owner. |
| preview-mode, *Kept current at every release*: currency | Compliant: no id added. |
| preview-mode, *Kept current at every release*: fidelity | Compliant: every canned subject still draws, and nothing removed in the range was read by the canned data. |
| preview-mode, *Sample characters* | Compliant: no person is drawn. |
