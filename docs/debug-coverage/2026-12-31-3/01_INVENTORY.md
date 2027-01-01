# Search Master: debug coverage, inventory (2026-12-31, third check)

- **Standard:** v2.154.0
- **Evaluated:** 08b5d4d2c8d9e702a0602e8accd970fd42bcaeba
- **Clients:** Forever only (roster). Retail code paths are out of scope; the addon does not ship there.
- **LibKa0s:** v1.152.0, read from the vendored files.
- **Earlier bundle:** `docs/debug-coverage/2026-12-31-2/` (at d50dcf3), which had one finding, DC-21.
- **Why again:** DC-21 is built, and three settings files changed since.
- **What was read:** every addon line changed since d50dcf3 and the library's skin picker and its queue. The other rows
  are carried over, their code being unchanged; they were not read again line by line.
- **Standard's debug-logging section:** unchanged since v2.151.0. Its lists of refusals, held lines and library lines
  were read again.
- **Commit gate:** 1081 passed, 0 failed, 1 skipped (Forever profile), serial and with 4 jobs; luacheck 0 warnings, 0
  errors in 160 files; no function above CCN 15; the perf scenarios inside all 82 budgets.

## What changed since the earlier check

- The skin picker that opens on its own writes one `[Skin]` line: shown, not shown in combat, or waiting.
- The hover texts of the section boxes (Items and Creatures) and of the two quest lists say more
  (`settings/SectionList.lua`, `settings/CreatureRows.lua`, `settings/CreaturePage.lua`). They are words on a settings
  page: no new flow, and no line is owed.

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
| Item hover refused | main | `core/DebugTrace.lua:52` | `[TIP]`, once per reason |
| Creature hover writes a block | main | `modules/NPCSearchTip.lua:757` | `[TIMING]` with the worth per kill; held the same way |
| Creature hover refused | main | `core/DebugTrace.lua:69` | `[TIP]`, once per reason |
| Search typed, run, painted | main | `modules/ItemSearchWindowSearch.lua:266`, `modules/ItemSearchWindowSearch.lua:231`, `modules/ItemSearchWindow.lua:912` | `[SEARCH]`, with the reason for an empty list |
| Window opened, subject shown, tab, filter | main | `core/DebugTrace.lua:224` | `[SEARCH] detail:` on change, `[TIMING]` on open and show |
| Window, key, verb or link refused | main | `core/DebugTrace.lua:204` | `[SEARCH]`, naming the guard |
| Search Master key, Wowhead key, over an item, a creature or a quest in the log or a tracker | main | `modules/ItemSearchKey.lua:139`, `modules/Wowhead.lua:337` | `[TIMING]` with the act and the item, creature or quest; over a frame it cannot read, that frame and whether EllesmereUI's tracker is shown (DC-18, built) |
| Learned recipes pruned | main | `modules/ItemSearch.lua:558` | `[SEARCH]`, held until logging is on |
| Old vendor prices pruned | main | `modules/ItemSearchPrices.lua:172` | `[SEARCH]` |
| Vendor prices and recipes recorded | minor | `modules/ItemSearchPrices.lua:169`, `modules/ItemSearchLearn.lua:90` | `[SEARCH]`; skips and holds on change |
| Work held for combat | minor | `core/DebugTrace.lua:243`, `core/DebugTrace.lua:251` | `[SEARCH]`, once a hold and once when it goes on |
| A quest's objectives read for a creature's rows | minor | `modules/NPCSearch.lua:335` | `[SEARCH]`, naming the read that answered; once per quest and again on change (DC-17, built) |
| Creature indexes and item names, built or read from the saved copy | minor | `modules/NPCSearch.lua:123` | `[SEARCH]`, `[TIMING]`; how many were saved, built and kept (DC-19, built) |
| Saved indexes kept or emptied | minor | `core/IndexStore.lua:23`, `settings/ItemSearchRows.lua:355` | Library `[Set]`; the report's `index store` line |
| Recipe index | minor | `modules/ItemSearch.lua:346` | Library `[TIMING]` |
| Verdict and worth per kill | minor | `core/DebugTrace.lua:92`, `core/DebugTrace.lua:278` | On the hover's line; a caught error once |
| Badges in view, badge fill, late items | minor | `modules/NPCSearchBadges.lua:260`, `modules/NPCSearchBadges.lua:265`, `modules/NPCSearchBadges.lua:483` | `[TIMING]`, one line per pass |
| Waypoint set, refused, reached | minor | `core/DebugTrace.lua:295`, `modules/ItemSearchWaypoint.lua:147` | `[SEARCH]`, one line a click |
| Default keys, moved keys | minor | `modules/ItemSearchKey.lua:191`, `modules/ItemSearchKey.lua:254` | `[SEARCH]` |
| Optional addons found | minor | `core/DebugTrace.lua:359` | `[Init]`, once a session; the report |
| A trainer named for a recipe on the Crafting tab | minor | `modules/ItemSearchCells.lua:776` | The tab's `detail:` line; its pin's click is a waypoint's line |
| A page's Defaults asked first, done, or refused in combat | main | `settings/Pages.lua:107` | Library `[Set]` with the rows reset; library `[Cfg]` for the refusal; the question alone writes nothing |
| The picked bar texture drawn, or the flat color when no media pack has it | minor | `core/SkinSetup.lua:164` | Library `[Set]`; the report's `settings` section names the texture |
| Test mode on, off, refused, ended by combat | main | `core/SearchMaster.lua:97` to `:122` | `[Test]` |
| A handler or a stand-down step raised | minor | `core/SearchMaster.lua:49`, `core/SearchMaster.lua:64` | `[Init]` |
| The first-run skin picker opens on its own, waits behind another addon's, or is not shown in combat | minor | `core/SkinSetup.lua:253` | `[Skin]`, one line each time; held until logging is on (DC-21, built) |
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
