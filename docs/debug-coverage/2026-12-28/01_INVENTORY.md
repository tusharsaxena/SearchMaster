# Search Master: debug coverage, inventory (2026-12-28)

- **Standard:** v2.151.0
- **Evaluated:** dbdba2da3a9822548a0bbcf110cf43fd460bcd49
- **Clients:** Forever only (roster). Retail code paths are out of scope; the addon does not ship there.
- **LibKa0s:** v1.147.0, read from the vendored files.
- **Earlier bundle:** none. This is the first.
- **Commit gate:** 988 passed, 0 failed, 1 skipped (`--jobs auto`, Forever profile); luacheck 0 warnings, 0 errors in 156 files.

## Flows and decision points

| Flow | Class | Where | Trace today |
|---|---|---|---|
| Login, enable, session summary | main | `core/SearchMaster.lua:196`, `:218` | Library `[Init]`, `[Launcher]` |
| Schema migration | main | `core/Database.lua:116` | `[Migrate]`, held until logging is on |
| Profile switch, copy, reset | main | `core/SearchMaster.lua:202`, `:206`, `:210` | `[Set]` |
| Setting written | main | `settings/Schema.lua:203` | Library `[Set]`; table values unreadable (DC-6) |
| Stand-down and stand-up | main | `core/LifecycleSetup.lua:72` | Library `[Lifecycle]` |
| ForeverDB loads, fails or is missing | main | `modules/ItemSearch.lua:239`, `:298`, `:533` | `[SEARCH]`, `[TIMING]` |
| ForeverDB_Full loads or is refused | minor | `modules/ItemSearch.lua:414` to `:469` | `[SEARCH]` |
| Item hover writes a block | main | `modules/ItemSearchTip.lua:1416` | `[TIMING]`, also for no facts and no rows |
| Item hover refused | main | `modules/ItemSearchTip.lua:1387`, `:1417`, `:1422` | None (DC-2) |
| Creature hover writes a block | main | `modules/NPCSearchTip.lua:729` | `[TIMING]`, also for no indexes, no facts and no rows |
| Creature hover refused | main | `modules/NPCSearchTip.lua:603`, `:721` | None (DC-2) |
| Search typed, run, painted | main | `modules/ItemSearchWindowSearch.lua:226`, `:261` | `[SEARCH]`, with the reason for an empty list |
| Window opened, subject shown | main | `modules/ItemSearchWindow.lua:1201`, `:1334` | `[TIMING]`, no result (DC-4) |
| Window refused | main | `modules/Window.lua:42`, `:46` | None (DC-3) |
| Window tab, filter or sort changed | main | `modules/ItemSearchWindow.lua:240` to `:287` | No line names it (DC-4) |
| Search Master key, Wowhead key | main | `modules/ItemSearchKey.lua:109`, `modules/Wowhead.lua:342` | `[TIMING]` with the act; refusals none (DC-3) |
| Learned recipes pruned | main | `modules/ItemSearch.lua:580` | None (DC-5) |
| Old vendor prices pruned | main | `modules/ItemSearchPrices.lua:159` | `[SEARCH]` |
| Vendor prices and recipes recorded | minor | `modules/ItemSearchPrices.lua:156`, `modules/ItemSearchLearn.lua:80` | `[SEARCH]`; skips and holds none (DC-7) |
| Work held for combat | minor | `modules/ItemSearch.lua:539`, `modules/NPCSearch.lua:177` | None (DC-8) |
| Creature indexes, name index, recipe index | minor | `modules/NPCSearch.lua:123`, `modules/ItemSearch.lua:334` | `[SEARCH]`, `[TIMING]` |
| Verdict and worth per kill | minor | `modules/ItemSearchVerdict.lua:1029` | No answer in the trace (DC-10); caught errors none (DC-9) |
| Badges in view, badge fill, late items | minor | `modules/NPCSearchBadges.lua:259`, `:265`, `:484` | `[TIMING]`, one line per pass |
| Waypoint set, refused, reached | minor | `modules/ItemSearchWaypoint.lua:242` | Arrow only (DC-11) |
| Default keys, moved keys | minor | `modules/ItemSearchKey.lua:154`, `:161`, `:216` | `[SEARCH]` |
| Optional addons found | minor | `core/SearchMaster.lua:218` | Report only (DC-12) |
| Test mode on, off, refused, ended by combat | main | `core/SearchMaster.lua:97` to `:122` | `[Test]` |
| A handler or a stand-down step raised | minor | `core/SearchMaster.lua:49`, `:64` | `[Init]` |
| Long frames | minor | `core/DebugTiming.lua:186` | `[TIMING]` |

The verdict's flow is minor because its absence leaves the hover's own line readable; the block still shows.
The recorders are minor because the search works without them.

## Lines the library writes for this addon

| Line | Turned on by |
|---|---|
| `[Debug]`, `[Init]` | `initSummary`, `core/DebugLogSetup.lua:119` |
| `[Set]` | `debug`, `settings/Schema.lua:203` |
| `[Cfg]` | `debug`, `settings/OptionsSetup.lua:53` |
| `[Cmd]` | `debug`, `settings/Slash.lua:143` |
| `[Launcher]` | `debug` and `debugAtEnable`, `core/LauncherSetup.lua:65` |
| `[Lifecycle]` | `debug`, `core/LifecycleSetup.lua:72` |
| Verdict engine lines | `debug`, `core/VerdictSetup.lua:112` |
| `[TIMING]` for the recipe index | `debug`, `modules/ItemSearch.lua:372` |
| Waypoint arrow failures | `debug`, `modules/ItemSearchWaypoint.lua:205` |

No addon line repeats one of these.

## Sections of the diagnostics report

`identity`, `settings`, `state`, `search`, `creatures`, `integrations`, `skin`, `rejected`, all in
`modules/Diagnostics.lua`. Every one answers a question a bug report raises; none is noise.
