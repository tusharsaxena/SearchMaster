# Search Master: debug coverage, inventory (2026-12-31, second check)

- **Standard:** v2.154.0
- **Evaluated:** d50dcf343f07e431bd9735c7d42c3d834a93b0df
- **Clients:** Forever only (roster). Retail code paths are out of scope; the addon does not ship there.
- **LibKa0s:** v1.152.0, read from the vendored files.
- **Earlier bundle:** `docs/debug-coverage/2026-12-31/` (at 10486c6), which had nothing to fix.
- **Why again:** the library moved to v1.152.0, and `core/SearchMaster.lua`, `settings/OptionsSetup.lua` and test mode's
  sample recipes changed with it.
- **What was read:** every addon line changed since 10486c6, the changed library files, every debug call (listed again
  by search), and the flows no earlier check had played: the skin picker and a profile change. The other rows are
  carried over from the earlier bundle, their code being unchanged; they were not read again line by line.
- **Standard's debug-logging section:** the same text as at v2.153.1. It was read again; of the other sections, only
  the parts that changed.
- **Commit gate:** 1080 passed, 0 failed, 1 skipped (Forever profile); luacheck 0 warnings, 0 errors in 160 files. The
  perf scenarios and the complexity suite were not run here: this check changed no code.

## What changed since the earlier check

- The call that dropped unsaved settings text on a profile change is gone, with the library file it came from. Neither
  wrote a line, and no setting of Search Master uses a plain text box row.
- Test mode's Mild Spices names more trainers. The Crafting tab's `detail:` line covers it, and repaints stay quiet.
- The library's own save box changed inside. Search Master uses none.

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
| The first-run skin picker opens on its own, waits behind another addon's, or is not shown in combat | minor | `core/SkinSetup.lua:251` | None of its own; only the `[Test]` lines of the preview it starts (**DC-21**) |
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
