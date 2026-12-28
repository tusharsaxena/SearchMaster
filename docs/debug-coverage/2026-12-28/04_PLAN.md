# Search Master: debug coverage, plan (2026-12-28)

Status: awaiting rulings

The questions are saved in `docs/pre-release-checklist/attempt.json` under the debug step.

## Ledger

| Row | Id | Ruling | Test | Smoke row | Commit |
|---|---|---|---|---|---|
| DC-1 | `DEBUG:unsafe:modules/ItemSearchTip.lua:onTooltip` | | | | |
| DC-2 | `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip` | | | | |
| DC-3 | `DEBUG:missing:modules/Window.lua:Show` | | | | |
| DC-4 | `DEBUG:missing:modules/ItemSearchWindow.lua:paintTab` | | | | |
| DC-5 | `DEBUG:missing:modules/ItemSearch.lua:Learned` | | | | |
| DC-6 | `DEBUG:missing:settings/Schema.lua:SchemaRuntime:tooltip.order` | | | | |
| DC-7 | `DEBUG:missing:modules/ItemSearchPrices.lua:Visit` | | | | |
| DC-8 | `DEBUG:missing:modules/ItemSearch.lua:Ask` | | | | |
| DC-9 | `DEBUG:missing:modules/ItemSearchVerdict.lua:PeekJudge` | | | | |
| DC-10 | `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip:answer` | | | | |
| DC-11 | `DEBUG:missing:modules/ItemSearchWaypoint.lua:Set` | | | | |
| DC-12 | `DEBUG:missing:core/SearchMaster.lua:OnEnable` | | | | |
| DC-13 | `DEBUG:missing:diagnostics:state` | | | | |
| DC-14 | `DEBUG:noise:modules/ItemSearchTip.lua:onTooltip` | | | | |
| DC-15 | `DEBUG:noise:modules/ItemSearchWindow.lua:paintLeft` | | | | |
| DC-16 | `DEBUG:unsafe:LibKa0s/Verdict.lua:Debug` | | | | |

## Counts

| | Before | After |
|---|---|---|
| Lines in a normal session | 49 | |
| Lines in a steady state of 100 passes (six paths) | 301 | |
| Lines in the diagnostics report | 50 | |

## Notes for the build

- `modules/ItemSearchTip.lua` is at 1497 of 1500 lines (audit row IS-53), so new code goes into another file.
- DC-1, DC-10 and DC-14 touch the same hover lines, and so do DC-4 and DC-15 for the window. Build each group together.
