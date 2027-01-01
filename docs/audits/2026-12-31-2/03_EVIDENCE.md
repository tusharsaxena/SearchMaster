# 03 — Evidence: Ka0s Search Master (2026-12-31, second run)

All commands were run from the repo root on tree `a08b915` unless said otherwise. Probes and changed copies ran in a scratch
copy (`git archive HEAD`); nothing in the repo was changed for them.

## Checks

| Check | Command | Result |
|---|---|---|
| Tests | `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4` | exit 0, `1080 passed, 0 failed, 1 skipped, 1081 total` |
| Lint | `ka0s-bounded luacheck .` | exit 0, `0 warnings / 0 errors in 160 files` |
| Complexity | `ka0s-bounded bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` | `complexity pass — 0 warnings (fun rate 0.00) ... avg CCN 2.7 (max 15)` |
| Performance | `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/perf.lua`, three runs | exit 1, 0, 0; the one failure is time alone (E-3) |
| Line endings | `git ls-files --eol`, all tracked files, no exclusions | 806 `w/crlf` under `eol=crlf`, 1 `w/lf` under `eol=lf`, 5984 binary; 0 strays |
| `.gitattributes` | the greps of `AUDIT.md` | pin `* text=auto eol=crlf` (`:26`), `*.sh` and `*.py` carve-outs (`:36-37`), 21 binary lines |
| Package ignores | the dot-entry loop of `AUDIT.md` | nothing printed |
| Vendored library | `git -C ../LibKa0s archive v1.152.0 LibKa0s testkit`, then `diff -r` against `libs/LibKa0s` and (`--strip-trailing-cr`) `tests/_kit` | one line: `Only in .../LibKa0s/media/sounds: callout`, right because `CLAUDE.md` declares no sounds; the kit is equal |
| Provenance | `CLAUDE.md:51-53` | `Bundles [LibKa0s](...) v1.152.0 (MIT).`, `LibKa0s icons: all (icon browser).`, `LibKa0s forever: yes.`; no such line in `README.md` |
| Re-vendor records | tags vendored since the first record, against `docs/revendor/` | 32 vendored, 32 recorded, none missing |
| Quirks block | `docs/forever-quirks.md:11-317` against the standard's `forever-quirks.md`, line ends stripped | equal; stamp v2.153.1 (`:10`); the file did not change in v2.154.0 |
| Private copies of library art | sha1 of every tracked file in `media/` against `libs/LibKa0s/media/` | 0 in common |
| Marks | `SetAtlas`, `CreateAtlasMarkup`, one-character `SetText` over the 84 authored files the TOC loads | 0 hits; `NS.MakeCloseButton` is the only close control (`modules/ItemSearchWindow.lua:384`, `modules/Wowhead.lua:148`) |
| Issue store | `gh issue list --state all --limit 200` | one `state:will-not-do`, #12 |

## E-1 — The disabled state, measured afresh

A new probe suite in a scratch copy, on fresh addons built on the addon's own mocks. Before: the main window, the Wowhead
window and the waypoint arrow open, ForeverDB loaded, debug logging on, an item, a cloth item and a creature hovered. The
creature id used has no data in the fixture, so its tooltip has one line in every state and proves nothing.

| | Before | Disabled | Perf hold | Login while disabled |
|---|---:|---:|---:|---:|
| Event and message registrations | 32 | 2 | 2 | 1 |
| Timers waiting | 7 | 2 | 2 | 0 |
| Tooltip lines on two items (1 is the game's own) | 22, 12 | 1, 1 | 1, 1 | 1, 1 |
| Main window, Wowhead window, arrow shown | all | none | none | none |
| Saved-data writes and chat lines when all 27 events then fired | | 0 and 0 | 0 and 0 | 0 writes (4 events) |
| Registrations and timers after that | | 0 and 0 | 0 and 0 | |

- **What is left belongs to the library, not this addon:** `PLAYER_ENTERING_WORLD` on LibKa0s's own shared frames
  (`libs/LibKa0s/ForeverDBLoad.lua:359`, `libs/LibKa0s/Stepper.lua:443`), let go the first time it fires, and the tooltip
  block's two next-frame sweeps (`libs/LibKa0s/TooltipBlock.lua:447`).
- **Teardown:** `core/SearchMaster.lua:153-155`, `addon:UnregisterAllEvents()`, `addon:CancelAllTimers()`,
  `NS.BusStandDown()`, behind the one latch.
- **Coming back:** 30 registrations and the full tooltips; from a login while disabled, 31 with the library's one.
- **Slash commands, on against off, 17 each:** the bare `/sm`, `help`, `config`, `version`, `list`, `get`, `set`, `reset`,
  `debug`, `diagnostics`, `perf` and `resetall` give the same first line in both states (`help` adds one line, the
  notice). `show`, `test` and `wowhead` print one line while off, "Ka0s Search Master is disabled — enable it with
  /sm enable", and write nothing. `disable` echoes `enabled = false`.

## E-2 — IS-60

- `tests/test_disabled.lua:225-226` — `-- red under: drop addon:UnregisterAllEvents() from NS.StandDown
  (core/SearchMaster.lua):` / `-- OnEnterCombat runs on PLAYER_REGEN_DISABLED, ends test mode and prints.`
- That is not what happens. `NS.StandDown` clears test mode (`core/SearchMaster.lua:148`) before the event
  fires, and `OnEnterCombat` (`:119-128`) returns at once with test mode off; with it on it sends a message and refreshes
  the panel, and prints nothing.
- `tests/test_disabled.lua:231` — `for event in pairs(events) do M.__fire(event) end`: the count of handlers reached is
  thrown away. `:239` checks reach only for the handlers fired by force afterwards.

Runs of the suite in a scratch copy, with `core/SearchMaster.lua` changed as named:

| Change | Step 6 | Steps that failed |
|---|---|---|
| `addon:UnregisterAllEvents()` taken out (the comment's own) | **PASS** | 2-3, 4b, 10 |
| The whole stand-down replaced by `NS.Window.StandDown()` alone (a draw gate) | **PASS** | 2-3, 4, 4 (OnUpdate), 4b, 5, 8, 10 |
| Test mode forced on before the events fire, events left registered | **PASS** | not read |
| **Proposed check** (`assertEqual(M.__fire(event), 0, ...)`), unchanged addon | PASS | none of the disabled steps |
| **Proposed check**, `UnregisterAllEvents()` taken out | **FAIL**: `SPELL_TEXT_UPDATE reached a handler while disabled (expected 0, got 1)` | not read |

## E-3 — IS-59 is fixed, and the time budgets

- `tests/perf.lua:729` — `local GROSS_CEILINGS = { npcWindowShowMany = 4280000, npcWindowShowWorld = 1955000,
  npcWindowShowRelated = 74800 }`, read at `:758`.
- Three runs, the same figure each time: 4,195,615, 1,915,909 and 73,331 gross bytes a show. The net figure for the
  world-drops show still moved (358,221; 332,730; 614,754) and no longer decides anything.
- The seven ceilings still on net bytes repeat: at most 2.4 bytes apart over the three runs, each under its limit.
- Run 1 missed one budget, on time alone: `npcIndexStep step OVER ms=10.206/10 ... over=ms`; the other two runs read 8.8
  and 5.8 ms. Load average 11.09. Bytes and calls were equal in all three.

## E-4 — IS-58

- `settings/SectionList.lua:154` — `return s.tip .. " " .. words.LINE:format(row.default and words.ON or words.OFF)`.
- `settings/SectionList.lua:165` — `cb:SetDisabled(spec.disabled ~= nil and spec.disabled() == true)`.
- `settings/ItemSearchRows.lua:275` and `settings/CreatureRows.lua:174` — the schema rows carry `needs = NEEDS_BLOCK`.
- Measured with the tooltip block off: 0 of 6 item boxes and 0 of 8 creature boxes name the parent; the schema row behind
  the first of each does ("Needs Add Search Master to item tooltips (Items > Item tooltip)."). The help line above each
  list does not say it either.
- `tests/test_item_search_settings.lua:270` checks the default alone, so the suite cannot see the gap.

## E-5 — Save boxes (v2.154.0, anti-pattern #151)

`grep -n 'EditBox\|OnEnterPressed\|OnEditFocusLost\|InputBoxTemplate\|SaveBox'` over `core`, `modules` and `settings`. Two
boxes, neither storing anything:

- the window's search box, the library's (`modules/ItemSearchWindow.lua:457`), with a plain stand-in when the library is
  absent (`:446`): exempt, a search box;
- the Wowhead Link window's address box (`modules/Wowhead.lua:156`), which puts the address back when typed over
  (`:170-175`): exempt, a copy box.

No settings page builds one. Nothing is owed.

## E-6 — IS-53 and file sizes

`git ls-files '*.lua' | grep -vE '^(libs/|tests/_kit/)' | xargs wc -l` covers all 160 authored files, `tests/` included and
vendored code left out. Above 1000 lines: `tests/test_item_search_window.lua` 1485, `modules/ItemSearchTip.lua` 1482,
`modules/ItemSearchWindow.lua` 1434, `tests/test_npc_search_tip.lua` 1433, `tests/test_item_search_tip.lua` 1311,
`modules/NPCSearchModel.lua` 1267, `modules/ItemSearchModel.lua` 1236, `modules/ItemSearchVerdict.lua` 1090,
`core/CompatSearch.lua` 1077, `modules/ItemSearchCells.lua` 1041, `tests/test_item_search.lua` 1031, `locales/enUS.lua`
1006, `tests/test_item_search_verdict.lua` 1001.

## E-7 — IS-28

- `core/Compat.lua:189-192` — `local util = ChatFrameUtil and ChatFrameUtil.OpenChat` ... `open(link)`
- `docs/smoke-tests.md:440`, the end of smoke IS-38: "No Lua error. Result:" with nothing after it.

## E-8 — IS-23

Newest record `docs/automated-tests/20261226-134324`, measured `1dc579f`; `git rev-list --count 1dc579f..HEAD` answers 119.

## E-9 — Blank smoke results

`tr -d '\r' < docs/smoke-tests.md | grep -nE 'Result: *$'`: 32 rows, at lines 83, 208, 215, 283, 314, 348, 381, 392, 398,
404, 410, 414, 421, 426, 431, 440, 701, 709, 716, 721, 727, 733, 1232, 1243, 1283, 1288, 1353, 1909, 1938, 1945, 2036 and
2043.

## Limits

- Nothing here was seen in the game client.
- IS-28's harm is unmeasured, and the disabled state was measured with the test mock, not in game.
