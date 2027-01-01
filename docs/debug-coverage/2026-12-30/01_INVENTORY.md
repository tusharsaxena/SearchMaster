# Search Master: debug coverage, inventory (2026-12-30)

- **Standard:** v2.153.1
- **Evaluated:** 1dd4463df8ff4be4812e2e4a27c62616d2de8b7a
- **Clients:** Forever only (roster). Retail code paths are out of scope; the addon does not ship there.
- **LibKa0s:** v1.150.0, read from the vendored files.
- **Earlier bundle:** `docs/debug-coverage/2026-12-28-3/`, one finding (DC-17), built since in commit d4196de (SearchMaster#22).
- **Why again:** the addon has changed since then. New flows: one quest read for both keys over the map log and
  two quest trackers, the ForeverDB indexes saved between sessions, and thinly recorded drops. The item-name
  index no longer has a step of its own.
- **Standard's debug-logging section:** unchanged since v2.151.0, which the earlier bundles were checked against.
- **Commit gate:** 1061 passed, 0 failed, 1 skipped (Forever profile); luacheck 0 warnings, 0 errors in 160 files; no
  function over CCN 15. One case that reads the real clock can fail on a busy machine; the audit asks about it
  as IS-57. The perf scenarios were not run: this check changes no code.

## Flows and decision points

| Flow | Class | Where | Trace today |
|---|---|---|---|
| Login, enable, session summary | main | `core/SearchMaster.lua:196`, `core/SearchMaster.lua:219` | Library `[Init]`, `[Launcher]` |
| Schema migration | main | `core/Database.lua:116` | `[Migrate]`, held until logging is on |
| Profile switch, copy, reset | main | `core/SearchMaster.lua:202`, `core/SearchMaster.lua:206`, `core/SearchMaster.lua:210` | `[Set]` |
| Setting written | main | `settings/Schema.lua:203` | Library `[Set]`, table values readable |
| Stand-down and stand-up | main | `core/LifecycleSetup.lua:72` | Library `[Lifecycle]` |
| ForeverDB loads, fails or is missing | main | `modules/ItemSearch.lua:238`, `modules/ItemSearch.lua:296`, `modules/ItemSearch.lua:508` | `[SEARCH]`, `[TIMING]` |
| ForeverDB_Full loads or is refused | minor | `modules/ItemSearch.lua:388`, `modules/ItemSearch.lua:443` | `[SEARCH]` |
| Item hover writes a block | main | `modules/ItemSearchTip.lua:1427` | `[TIMING]` with the verdict; once per subject and answer, and when slow |
| Item hover refused | main | `core/DebugTrace.lua:51` | `[TIP]`, once per reason |
| Creature hover writes a block | main | `modules/NPCSearchTip.lua:757` | `[TIMING]` with the worth per kill; held the same way |
| Creature hover refused | main | `core/DebugTrace.lua:68` | `[TIP]`, once per reason |
| Search typed, run, painted | main | `modules/ItemSearchWindowSearch.lua:266`, `modules/ItemSearchWindowSearch.lua:231`, `modules/ItemSearchWindow.lua:911` | `[SEARCH]`, with the reason for an empty list |
| Window opened, subject shown, tab, filter | main | `core/DebugTrace.lua:191` | `[SEARCH] detail:` on change, `[TIMING]` on open and show |
| Window, key, verb or link refused | main | `core/DebugTrace.lua:171` | `[SEARCH]`, naming the guard |
| Search Master key, Wowhead key, over an item, a creature or a quest in the log or a tracker | main | `modules/ItemSearchKey.lua:139`, `modules/Wowhead.lua:337` | `[TIMING]` with the act and the item, creature or quest; over a frame it cannot read, only the act (DC-18) |
| Learned recipes pruned | main | `modules/ItemSearch.lua:558` | `[SEARCH]`, held until logging is on |
| Old vendor prices pruned | main | `modules/ItemSearchPrices.lua:172` | `[SEARCH]` |
| Vendor prices and recipes recorded | minor | `modules/ItemSearchPrices.lua:169`, `modules/ItemSearchLearn.lua:90` | `[SEARCH]`; skips and holds on change |
| Work held for combat | minor | `core/DebugTrace.lua:210`, `core/DebugTrace.lua:218` | `[SEARCH]`, once a hold and once when it goes on |
| A quest's objectives read for a creature's rows | minor | `modules/NPCSearch.lua:335` | `[SEARCH]`, naming the read that answered; once per quest and again on change (DC-17, built) |
| Creature indexes and item names, built or read from the saved copy | minor | `modules/NPCSearch.lua:123` | `[SEARCH]`, `[TIMING]`; the same words for both (DC-19); the report says which |
| Saved indexes kept or emptied | minor | `core/IndexStore.lua:23`, `settings/ItemSearchRows.lua:335` | Library `[Set]`; the report's `index store` line |
| Recipe index | minor | `modules/ItemSearch.lua:346` | Library `[TIMING]` |
| Verdict and worth per kill | minor | `core/DebugTrace.lua:91`, `core/DebugTrace.lua:245` | On the hover's line; a caught error once |
| Badges in view, badge fill, late items | minor | `modules/NPCSearchBadges.lua:260`, `modules/NPCSearchBadges.lua:265`, `modules/NPCSearchBadges.lua:483` | `[TIMING]`, one line per pass |
| Waypoint set, refused, reached | minor | `core/DebugTrace.lua:262`, `modules/ItemSearchWaypoint.lua:147` | `[SEARCH]`, one line a click |
| Default keys, moved keys | minor | `modules/ItemSearchKey.lua:190`, `modules/ItemSearchKey.lua:253` | `[SEARCH]` |
| Optional addons found | minor | `core/DebugTrace.lua:326` | `[Init]`, once a session; the report |
| Test mode on, off, refused, ended by combat | main | `core/SearchMaster.lua:97` to `:122` | `[Test]` |
| A handler or a stand-down step raised | minor | `core/SearchMaster.lua:49`, `core/SearchMaster.lua:64` | `[Init]` |
| Long frames | minor | `core/DebugTiming.lua:227` | `[TIMING]` |

## Lines the library writes for this addon

| Line | Turned on by |
|---|---|
| `[Debug]`, `[Init]` | `initSummary`, `core/DebugLogSetup.lua:123` |
| `[Set]` | `debug`, `settings/Schema.lua:203` |
| `[Cfg]` | `debug`, `settings/OptionsSetup.lua:53` |
| `[Cmd]` | `debug`, `settings/Slash.lua:143` |
| `[Launcher]` | `debug` and `debugAtEnable`, `core/LauncherSetup.lua:65` |
| `[Lifecycle]` | `debug`, `core/LifecycleSetup.lua:72` |
| Verdict engine lines | `debug` and `debugEnabled`, `core/VerdictSetup.lua:114` |
| `[TIMING]` for the recipe index | `debug`, `modules/ItemSearch.lua:346` |
| Waypoint arrow failures | `debug`, `modules/ItemSearchWaypoint.lua:205` |

No addon line repeats one of these.

## Sections of the diagnostics report

`identity`, `settings`, `state`, `search`, `creatures`, `integrations`, `skin`, `rejected`, all in
`modules/Diagnostics.lua`. Every one answers a question a bug report raises; none is noise.
