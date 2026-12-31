# 03 — Evidence: Ka0s Search Master (2026-12-31)

All commands were run from the repo root on tree `a3934f4` unless said otherwise. Probes and older trees ran in scratch
copies (`git archive`); nothing in the repo was changed for them.

## Checks

| Check | Command | Result |
|---|---|---|
| Tests | `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4` | exit 0, `1080 passed, 0 failed, 1 skipped, 1081 total` |
| Lint | `ka0s-bounded luacheck .` | exit 0, `0 warnings / 0 errors in 160 files` |
| Complexity | `ka0s-bounded bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` | `complexity pass — 0 warnings (fun rate 0.00) ... avg CCN 2.7 (max 15)` |
| Performance | `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/perf.lua`, six runs | **exit 1 in all six** (E-3) |
| Line endings | the byte count of `AUDIT.md`, over `git ls-files` with no exclusions | 6786 files, 0 strays |
| Vendored library | `git -C ../LibKa0s archive v1.152.0 LibKa0s testkit`, then `diff -r` against `libs/LibKa0s` and (`--strip-trailing-cr`) `tests/_kit` | one line: `Only in .../LibKa0s/media/sounds: callout`; the kit is equal |
| Sound packs | `CLAUDE.md` has no `LibKa0s sounds:` line | `library-stack-§7`: no line means none, so the missing folder is right |
| Provenance | `CLAUDE.md:51-53` | `Bundles [LibKa0s](...) v1.152.0 (MIT).`, `LibKa0s icons: all (icon browser).`, `LibKa0s forever: yes.` |
| Re-vendor records | tags vendored since the first record, against `docs/revendor/` | 32 vendored, 32 recorded, none missing |
| Quirks block | `docs/forever-quirks.md:11-317` against the standard's `forever-quirks.md`, line ends stripped | equal; stamp v2.153.1 |
| Private copies of library art | sha1 of every tracked file in `media/` against `libs/LibKa0s/media/` | 0 in common |

LibKa0s v1.152.0 is a tag in the sibling checkout only; it was not on GitHub when this ran.

## E-1 — The disabled state, measured afresh

A probe suite in a scratch copy, on the addon's own mocks. Before: the main window, the Wowhead window and the waypoint
arrow open, ForeverDB loaded, indexes built, debug logging on.

| | Before | Disabled | Perf hold | Login while disabled |
|---|---:|---:|---:|---:|
| Event and message registrations | 32 | 2 | 2 | 1 |
| Timers waiting | 4 (9 after hovers) | 2 | 2 | 0 |
| Tooltip lines on two items and a creature (1 is the game's own) | 22, 12, 24 | 1, 1, 1 | 1, 1, 1 | 1, 1, 1 |
| Main window, Wowhead window, arrow shown | all | none | none | not opened |
| Saved-data writes and chat lines when all 27 events then fired | | 0 and 0 | 0 and 0 | 0 and 0 |

- **What is left belongs to the library, not this addon.** The registrations are `PLAYER_ENTERING_WORLD` on LibKa0s's own
  shared frames (`libs/LibKa0s/ForeverDBLoad.lua:359` and `libs/LibKa0s/Stepper.lua:443`), let go the first time the event
  fires: none were left after it. The two timers are the library's next-frame sweeps
  (`libs/LibKa0s/TooltipBlock.lua:466`). Firing the event leaves one idle-queue timer (`Stepper.lua:394`).
- The debug console's per-frame watch has no `OnUpdate` in either hold.
- **Teardown:** `core/SearchMaster.lua:153-155`, `addon:UnregisterAllEvents()`, `addon:CancelAllTimers()`,
  `NS.BusStandDown()`, behind the one latch.
- **Coming back:** login while disabled, then enabling, gave 32 registrations and the full tooltips.
- **Slash commands while disabled:** the bare `/sm` and `config` open the panel; `help`, `version`, `list`, `get`, `set`,
  `reset`, `diagnostics`, `perf` and `enable` answer normally; `resetall` and `debug` print nothing in chat and raise no
  error. `show`, `test` and `wowhead` each print one line, "Ka0s Search Master is disabled — enable it with /sm enable",
  and write nothing. `disable` echoes `enabled = false`.
- **The suite can fail:** with `UnregisterAllEvents` taken out of the stand-down in a scratch copy,
  `tests/test_disabled.lua` failed in three cases (2-3, 4b and 10). Its ten steps are all there.

## E-2 — IS-58

- `settings/SectionList.lua:154` — `return s.tip .. " " .. words.LINE:format(row.default and words.ON or words.OFF)`:
  the words and the default, nothing after.
- `settings/SectionList.lua:165` — `cb:SetDisabled(spec.disabled ~= nil and spec.disabled() == true)`: the box is grayed.
- `settings/ItemSearchPage.lua:50` — `disabled = function() return NS.GetSetting("tooltip.enabled") ~= true end`;
  `settings/CreaturePage.lua:53` — `disabled = off`.
- `settings/ItemSearchRows.lua:275` and `settings/CreatureRows.lua:174` — the schema rows carry `needs = NEEDS_BLOCK`.
- Measured on *Drops from*: the box says "... Default: on."; its schema row says "... Needs Add Search Master to item
  tooltips (Items > Item tooltip)."
- The help line above the list (`settings/ItemSearchPage.lua:51`, `settings/CreaturePage.lua:54`) does not say it either.
- `tests/test_item_search_settings.lua:270` checks the default alone, so the suite cannot see the gap.

## E-3 — IS-59

- `tests/perf.lua:715` — `npcWindowShowMany = 1150000, npcWindowShowWorld = 225000, npcWindowShowRelated = 78100 }`
- `tests/perf.lua:57` — `local bytes = math.max(0, (collectgarbage("count") - kb0) * 1024 / iters)`: net growth.
- `tests/perf.lua:62-64` — the file's own words: net growth "follows the collector's steps and the heap's size as much
  as the code".

`npcWindowShowWorld`, bytes a show, three runs each on older trees and six on this one:

| Tree | Net (what is judged, limit 225,000) | One fresh show, gross, collector stopped |
|---|---|---:|
| `1dc579f` (2026-12-26) | 173,367; 173,536; 173,367 | 1,912,255 every run |
| `a0153e9` (last audit) | 144,736; 145,230; 144,160 | 1,915,909 every run |
| `a3934f4` (this tree) | 351,688; 629,824; 404,459; 730,174; 420,008; 315,331 | 1,915,909 every run |

The rows built (12 of 612) and a reopen's gross bytes (122,677) are also the same as at the last audit. No other byte limit
was broken.

**Time budgets.** All 83 checks were made in every run. Over their time in the twelve runs above: `npcIndexStep` (10 ms) in
five, 11.9 to 19.0 ms; `itemShowColdMany` (32 ms) in two, 32.7 and 37.8; `npcHoverIconsFirst` (32 ms) in one, 33.0. The
machine's load average was about 12, and older trees went over too, so none is filed.

## E-4 — IS-53 and file sizes

`git ls-files '*.lua' | grep -vE '^(libs/|tests/_kit/)' | xargs wc -l` covers all 160 authored files, `tests/`
included and vendored code left out. Above 1000 lines, with the 2026-12-30 figure where it moved:

- Tracked by IS-53: `tests/test_item_search_window.lua` 1485 (1455), `modules/ItemSearchTip.lua` 1482,
  `modules/ItemSearchWindow.lua` 1434 (1433), `tests/test_npc_search_tip.lua` 1433, `tests/test_item_search_tip.lua` 1311,
  `modules/ItemSearchModel.lua` 1236.
- The others: `modules/NPCSearchModel.lua` 1267, `modules/ItemSearchVerdict.lua` 1090, `core/CompatSearch.lua` 1077 (1056),
  `modules/ItemSearchCells.lua` 1041 (1002), `tests/test_item_search.lua` 1031, `locales/enUS.lua` 1006 (1007),
  `tests/test_item_search_verdict.lua` 1001.

## E-5 — IS-28

- `core/Compat.lua:189-192` — `local util = ChatFrameUtil and ChatFrameUtil.OpenChat` ... `open(link)`
- `docs/smoke-tests.md:440`, the end of smoke IS-38: "No Lua error. Result:" with nothing after it.

## E-6 — IS-23

- Newest record: `docs/automated-tests/20261226-134324`, measured `1dc579f`.
- `git rev-list --count 1dc579f..HEAD` answers 117.

## E-7 — Blank smoke results

`docs/smoke-tests.md`, 32 rows, by the line of the Result: `:83` WINDOW-5, `:208` WINDOW-27, `:215` WINDOW-28,
`:283` IS-16, `:314` IS-21, `:348` IS-25, `:381` IS-29, `:392` IS-30, `:398` IS-31, `:404` IS-32, `:410` IS-33,
`:414` IS-34, `:421` IS-35, `:426` IS-36, `:431` IS-37, `:440` IS-38, `:701` IS-78, `:709` IS-79, `:716` IS-80,
`:721` IS-81, `:727` IS-82, `:733` IS-83, `:1232` NS-SET-1, `:1243` NS-SET-3, `:1283` NS-SET-11, `:1288` NS-SET-12,
`:1353` NS-TM-10, `:1909` PANEL-1, `:1938` PANEL-7, `:1945` PANEL-8, `:2036` DIAG-15, `:2043` DIAG-16.

## Limits

- Nothing here was seen in the game client.
- IS-28's harm is unmeasured, and the disabled state was measured with the test mock, not in game.
