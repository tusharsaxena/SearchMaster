# Search Master: debug coverage, plan (2026-12-28)

Status: closed

The questions are saved in `docs/pre-release-checklist/attempt.json` under the debug step.

## Ledger

| Row | Id | Ruling | Test | Smoke row | Commit |
|---|---|---|---|---|---|
| DC-1 | `DEBUG:unsafe:modules/ItemSearchTip.lua:onTooltip` | yes, 2026-12-28 | `tests/test_debug_trace.lua`, `tests/test_npc_search_badges.lua` | DIAG-9 | b373c65, 05e233c |
| DC-2 | `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-9 | b373c65 |
| DC-3 | `DEBUG:missing:modules/Window.lua:Show` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-10 | 9806f7c |
| DC-4 | `DEBUG:missing:modules/ItemSearchWindow.lua:paintTab` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-10 | 9806f7c |
| DC-5 | `DEBUG:missing:modules/ItemSearch.lua:Learned` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | none (a saved recipe the table later covers cannot be staged) | 9806f7c |
| DC-6 | `DEBUG:missing:settings/Schema.lua:SchemaRuntime:tooltip.order` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-12 | e56818e |
| DC-7 | `DEBUG:missing:modules/ItemSearchPrices.lua:Visit` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-11 | e56818e |
| DC-8 | `DEBUG:missing:modules/ItemSearch.lua:Ask` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-11 | 9806f7c |
| DC-9 | `DEBUG:missing:modules/ItemSearchVerdict.lua:PeekJudge` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | none (an engine error cannot be staged) | e56818e, d5d9e0f |
| DC-10 | `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip:answer` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-9 | b373c65 |
| DC-11 | `DEBUG:missing:modules/ItemSearchWaypoint.lua:Set` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-12 | e56818e |
| DC-12 | `DEBUG:missing:core/SearchMaster.lua:OnEnable` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-12 | e56818e |
| DC-13 | `DEBUG:missing:diagnostics:state` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-13 | e56818e |
| DC-14 | `DEBUG:noise:modules/ItemSearchTip.lua:onTooltip` | yes, 2026-12-28 | `tests/test_debug_trace.lua`, `tests/test_debug_timing.lua` | DIAG-9 | b373c65 |
| DC-15 | `DEBUG:noise:modules/ItemSearchWindow.lua:paintLeft` | yes, 2026-12-28 | `tests/test_debug_trace.lua` | DIAG-10 | 9806f7c |
| DC-16 | `DEBUG:unsafe:LibKa0s/Verdict.lua:Debug` | file for LibKa0s, 2026-12-28 | | | LibKa0s#175 |

## Counts

| | Before | After |
|---|---|---|
| Lines in a normal session | 49 | 64 |
| Lines in a steady state of 100 passes (six paths) | 301 | 1 |
| Lines in the diagnostics report | 50 | 51 |

The normal session grew by the lines that say why nothing happened (DC-2, DC-3, DC-7, DC-11), what the window shows
(DC-4) and which addons were found (DC-12). The log can now explain each of the five reports in `02_COVERAGE.md`.
The check that ran after the build is `docs/debug-coverage/2026-12-28-2/`.

## Notes from the build

- Reading the rest of the calls after the build found four more strings of DC-1's kind, fixed under it.
- `reportDiagnostics` ceilings moved with DC-13: 325,000 to 329,000 bytes, 132 to 134 API calls, 50 to 51 lines.
- The perf harness turns debug logging off after its report scenarios; the report had left it on for the later ones.

## Notes for the build

- `modules/ItemSearchTip.lua` is at 1497 of 1500 lines (audit row IS-53), so new code goes into another file.
- DC-1, DC-10 and DC-14 touch the same hover lines, and so do DC-4 and DC-15 for the window. Build each group together.
