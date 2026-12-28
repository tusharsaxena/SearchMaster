# Search Master: debug coverage, inventory (2026-12-28, second check)

- **Standard:** v2.151.0
- **Evaluated:** 05e233c14817cd0a8a619d9782e49ab1e9d870a3
- **Clients:** Forever only (roster). Retail code paths are out of scope; the addon does not ship there.
- **LibKa0s:** v1.147.0, read from the vendored files.
- **Earlier bundle:** `docs/debug-coverage/2026-12-28/`. Its fifteen approved rows are built; this check runs after them.
- **Commit gate:** 1014 passed, 0 failed, 1 skipped (serial and `--jobs auto`, Forever profile); luacheck 0
  warnings, 0 errors in 158 files; no function over CCN 15; every perf budget met.

## Flows and decision points

| Flow | Class | Where | Trace today |
|---|---|---|---|
| Login, enable, session summary | main | `core/SearchMaster.lua:196`, `core/SearchMaster.lua:218` | Library `[Init]`, `[Launcher]` |
| Schema migration | main | `core/Database.lua:116` | `[Migrate]`, held until logging is on |
| Profile switch, copy, reset | main | `core/SearchMaster.lua:201`, `core/SearchMaster.lua:205`, `core/SearchMaster.lua:209` | `[Set]` |
| Setting written | main | `settings/Schema.lua:203` | Library `[Set]`, table values readable |
| Stand-down and stand-up | main | `core/LifecycleSetup.lua:72` | Library `[Lifecycle]` |
| ForeverDB loads, fails or is missing | main | `modules/ItemSearch.lua:239`, `modules/ItemSearch.lua:298`, `modules/ItemSearch.lua:537` | `[SEARCH]`, `[TIMING]` |
| ForeverDB_Full loads or is refused | minor | `modules/ItemSearch.lua:417`, `modules/ItemSearch.lua:472` | `[SEARCH]` |
| Item hover writes a block | main | `modules/ItemSearchTip.lua:1435` | `[TIMING]` with the verdict; once per subject and answer, and when slow |
| Item hover refused | main | `core/DebugTrace.lua:51` | `[TIP]`, once per reason |
| Creature hover writes a block | main | `modules/NPCSearchTip.lua:748` | `[TIMING]` with the worth per kill; held the same way |
| Creature hover refused | main | `core/DebugTrace.lua:68` | `[TIP]`, once per reason |
| Search typed, run, painted | main | `modules/ItemSearchWindowSearch.lua:266`, `modules/ItemSearchWindowSearch.lua:231`, `modules/ItemSearchWindow.lua:911` | `[SEARCH]`, with the reason for an empty list |
| Window opened, subject shown, tab, filter | main | `core/DebugTrace.lua:187` | `[SEARCH] detail:` on change, `[TIMING]` on open and show |
| Window, key, verb or link refused | main | `core/DebugTrace.lua:167` | `[SEARCH]`, naming the guard |
| Search Master key, Wowhead key | main | `modules/ItemSearchKey.lua:109`, `modules/Wowhead.lua:343` | `[TIMING]` with the act |
| Learned recipes pruned | main | `modules/ItemSearch.lua:587` | `[SEARCH]`, held until logging is on |
| Old vendor prices pruned | main | `modules/ItemSearchPrices.lua:172` | `[SEARCH]` |
| Vendor prices and recipes recorded | minor | `modules/ItemSearchPrices.lua:169`, `modules/ItemSearchLearn.lua:90` | `[SEARCH]`; skips and holds on change |
| Work held for combat | minor | `core/DebugTrace.lua:206`, `core/DebugTrace.lua:214` | `[SEARCH]`, once a hold and once when it goes on |
| Creature indexes, name index, recipe index | minor | `modules/NPCSearch.lua:123`, `modules/ItemSearch.lua:337` | `[SEARCH]`, `[TIMING]` |
| Verdict and worth per kill | minor | `core/DebugTrace.lua:91`, `core/DebugTrace.lua:241` | On the hover's line; a caught error once |
| Badges in view, badge fill, late items | minor | `modules/NPCSearchBadges.lua:260`, `modules/NPCSearchBadges.lua:265`, `modules/NPCSearchBadges.lua:483` | `[TIMING]`, one line per pass |
| Waypoint set, refused, reached | minor | `core/DebugTrace.lua:258`, `modules/ItemSearchWaypoint.lua:147` | `[SEARCH]`, one line a click |
| Default keys, moved keys | minor | `modules/ItemSearchKey.lua:162`, `modules/ItemSearchKey.lua:225` | `[SEARCH]` |
| Optional addons found | minor | `core/DebugTrace.lua:322` | `[Init]`, once a session; the report |
| Test mode on, off, refused, ended by combat | main | `core/SearchMaster.lua:97` to `:122` | `[Test]` |
| A handler or a stand-down step raised | minor | `core/SearchMaster.lua:49`, `core/SearchMaster.lua:64` | `[Init]` |
| Long frames | minor | `core/DebugTiming.lua:227` | `[TIMING]` |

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
| `[TIMING]` for the recipe index | `debug`, `modules/ItemSearch.lua:375` |
| Waypoint arrow failures | `debug`, `modules/ItemSearchWaypoint.lua:205` |

No addon line repeats one of these.

## Sections of the diagnostics report

`identity`, `settings`, `state`, `search`, `creatures`, `integrations`, `skin`, `rejected`, all in
`modules/Diagnostics.lua`. Every one answers a question a bug report raises; none is noise.
