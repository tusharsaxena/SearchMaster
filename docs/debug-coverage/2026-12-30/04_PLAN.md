# Search Master: debug coverage, plan (2026-12-30)

Status: closed (2026-12-31)

The questions are saved in `docs/pre-release-checklist/attempt.json` under the debug step.

## Ledger

| Row | Id | Ruling | Test | Smoke row | Commit |
|---|---|---|---|---|---|
| DC-18 | `DEBUG:missing:modules/ItemSearchKey.lua:Press` | yes, as recommended (2026-12-31) | `tests/test_debug_trace.lua` | DIAG-16 | 10486c6 |
| DC-19 | `DEBUG:missing:modules/NPCSearch.lua:finish` | yes, as recommended (2026-12-31) | `tests/test_debug_trace.lua` | DIAG-16 | 10486c6 |
| DC-20 | `DEBUG:missing:LibKa0s/ForeverDBStore.lua:check` | yes, as recommended (2026-12-31) | | | reported as LibKa0s#186 |

## Measured again

Headless, with this bundle's script. Two lines changed their words; none was added.

| | Before | After |
|---|---|---|
| Lines in a normal session | 63 | 63 |
| Lines in a steady state of 100 passes | 1 | 1 |
| Lines in the diagnostics report | 53 | 53 |

The log can now say what was under a key press that found nothing, and whether the search indexes were read from the
saved copy or built.
