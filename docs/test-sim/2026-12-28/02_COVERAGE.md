# Test and sim mode re-look, 2026-12-28: coverage

Rows for what changed since `docs/test-sim/2026-12-26/`, plus the older gaps the dump found. Earlier matrices stand as
their fixes left them. Sources: **T** test mode, **K** a headless case, **M** a smoke row. One client, WoW Forever; no
simulator, no unlock preview. The T column is what test mode drew **before** this run's fixes.

| # | Row | T | K | M |
|---|---|---|---|---|
| D1 | Worth per kill, no auction price: Auction worth a dim dash | T (Sample Murk Elder and others) | `test_npc_search_tip` | NS-TIP-35 |
| D2 | **Worth per kill, a price the vendor beats: two equal figures** | **—** | K (live) | NS-TIP-20 |
| D3 | **Worth per kill, an auction that wins, with coins in both figures** | in part: Sample Den Mother, Vendor worth nothing | K (live) | NS-TIP-20, NS-TIP-35 |
| D4 | Section headings as words, the default | T | `test_item_search_head_icons` | IS-74 |
| D5 | Section headings with their icons, the switch on | T | `test_test_mode` (six headings) | WINDOW-17, **its steps out of date** |
| D6 | The shared header and its gaps, on an item and on a creature | T | `test_npc_search_tip` | NS-TIP-34, NS-TIP-36 |
| D7 | **The badge's two price lines together, and "Auction trails vendor by N%"** | **—** | K (`test_item_search_verdict`, `test_item_search_panel`) | — |
| D8 | **More than one spawn, on the label line and in the Where tab** | **—** (the rares' rows disagree with their spots) | K (live) | — |
| D9 | The verdict's gear and new-collectible parts, Comparison tooltips too | — (carried: 2026-12-09 TS-8) | K (`test_item_search_verdict`) | IS-13 (live) |

## Totals (WoW Forever)

| | Before | After this run |
|---|---|---|
| T | 4 | 8 |
| T, in part | 1 | 0 |
| K only | 4 | 1 (D9) |
| `—` | 0 | 0 |

## Event-driven features with no scenario step

No simulator (R7), and no event-driven feature was added since the last re-look.

## The standards check (v2.151.0)

| Rule | Status |
|---|---|
| preview-mode, *Preview / test mode*: the switch, its surfaces, combat, the marker, invented ids | Compliant, unchanged. The new data adds no id. |
| preview-mode, *Kept current at every release*: coverage | Not met for D2 and D3 (changed in this release); met by TS-1. |
| preview-mode, *Kept current at every release*: currency | Compliant: no id added. |
| preview-mode, *Kept current at every release*: fidelity | One mismatch in the canned data, D8: a rare's spawns and its spots. Fixed by TS-3. Every canned field is still read, except a rare's own spawn counts, which the addon reads only for a rare with no spots. |
| preview-mode, *Sample characters* | Compliant: no person is drawn. |
