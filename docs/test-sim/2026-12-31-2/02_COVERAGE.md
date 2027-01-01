# Test and sim mode re-look, 2026-12-31 (second): coverage

The range adds no row. Earlier matrices stand as their fixes left them: H1 to H9 of `docs/test-sim/2026-12-31/` are
all drawn by test mode, or do not apply. Sources: **T** test mode, **K** a headless case, **M** a smoke row. One
client, WoW Forever; no simulator, no unlock preview.

| # | Row | T | K | M |
|---|---|---|---|---|
| D9 | The verdict's gear and new-collectible parts, the comparison tooltips too | - (carried: 2026-12-09 TS-8) | K (`test_item_search_verdict`) | IS-13 (live) |

## Event-driven features with no scenario step

No simulator (R7), and the range adds no event-driven feature.

## The standards check (v2.154.0)

| Rule | Status |
|---|---|
| preview-mode, *Preview / test mode*: the switch, its surfaces, combat, the marker, the fade, invented ids | Compliant, unchanged. |
| preview-mode, *Kept current at every release*: coverage | Compliant: nothing new is drawn. D9 is put off by the owner. |
| preview-mode, *Kept current at every release*: currency | Compliant: no game-content id added, the same Interface number. |
| preview-mode, *Kept current at every release*: fidelity | Compliant: the data, its readers and its suites are unchanged, and the suites pass on LibKa0s v1.152.0. |
| preview-mode, *Sample characters* | Compliant: no person is drawn. |
| standalone-windows, *Typed text is saved on Enter or Save* (new in v2.154.0) | Does not apply: the addon's two window boxes are a search box and a copy box, both outside the rule, so test mode has no saved or unsaved state to show. |
