# 03 — Evidence: Ka0s Search Master (2026-12-30)

Every command ran on tree `a0153e9`; the five repeat test runs of E-8 ran with this bundle committed on top. The machine was busy throughout (load average 12 to 26).

## Commands and results

| Check | Command | Scope | Result |
|---|---|---|---|
| Tests | `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs auto` | whole suite | `1061 passed, 0 failed, 1 skipped, 1062 total (16 shards)`; one of six runs failed a timing case, see E-8 |
| Lint | `ka0s-bounded luacheck .` | repo config | `0 warnings / 0 errors in 160 files` |
| Complexity | `ka0s-bounded bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` | authored Lua | `pass — 0 warnings ... 5332 funcs ... avg CCN 2.7 (max 15)` |
| Performance | `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/perf.lua` | 83 budget checks | see E-6 |
| File sizes | `git ls-files '*.lua' \| grep -vE '^(libs/\|tests/_kit/)' \| xargs wc -l` | tracked authored Lua, `tests/` in, vendored out | 160 files, 0 over 1500, 13 over 1000 |
| Line endings | the byte-count check from the playbook | all 6741 tracked files, no exclusions | 0 disagree with `* text=auto eol=crlf` |
| Vendored library | `diff -r --strip-trailing-cr` of the v1.150.0 tag's `LibKa0s` against `libs/LibKa0s` | whole folder | only `media/sounds/callout`, not declared |
| Vendored kit | the same for `testkit` against `tests/_kit` | whole folder | empty |
| Re-vendor records | tags in `CLAUDE.md`'s history against `docs/revendor/*` | since the oldest record | 30 tags, none missing a record |
| Quirks block | `diff` of `docs/forever-quirks.md:11-317` against the standard's `forever-quirks.md` | whole block | empty |
| Provenance | `grep -n 'Bundles \[LibKa0s\]' CLAUDE.md README.md` | two files | one hit, `CLAUDE.md:51`, v1.150.0 |
| Issues | `gh issue list --state all --limit 200 --json number,title,state,body,labels,url` | whole store | 22 issues; #1 open (triaged), #12 will-not-do, the rest done |

`ka0s-bounded` is `~/.claude/dev-copilot/bin/ka0s-bounded`.

## E-1 — Two results checked twice

**1. The disabled state is clean.** Read from the source first, then measured with a probe suite in a scratch
copy (nothing was added to this repository). The probe turned debug logging on, opened the Search Master
window and the Wowhead Link window, set a waypoint, hovered an item and a creature, and then applied each
hold in turn.

| Measured | Before | Disabled | `perf` hold |
|---|---:|---:|---:|
| Registrations | 32 | 2 | 2 |
| Windows and arrow shown | 3 of 3 | 0 | 0 |
| Chat lines on four more hovers | - | 0 | 0 |
| SavedVariables writes on four more hovers | - | 0 | 0 |
| Console lines on four more hovers | - | 0 | 0 |

- The two registrations left are `PLAYER_ENTERING_WORLD` on two LibKa0s frames (`libs/LibKa0s/ForeverDBLoad.lua:359`,
  `libs/LibKa0s/Stepper.lua:443`), shared by every addon. Each drops the event the first time it fires.
- Two timers were still queued. Both are the library's next-frame hides (`libs/LibKa0s/TooltipBlock.lua:447`,
  delay 0), which hide parts of a tooltip that has already closed. None belongs to the addon.
- `core/DebugTrace.lua:32` can answer "the addon is stood down" for a tooltip, which looked like console
  output from a disabled addon. **It is not reached:** the stand-down takes the tooltip callbacks out
  (`modules/ItemSearchTip.lua:1477` `TipBlock.UnhookType("Item", postCall)`, `modules/NPCSearchTip.lua:833`).
  As a control, the same hovers with only the tooltip switched off did write their two lines.
- `tests/test_disabled.lua` covers the ten steps of `slash-commands-§7`.

**2. No shared subsystem is missing.** Console, options, slash, performance and test framework are LibKa0s
modules here, each with a descriptor and a stub. That is the compliant shape, so no "missing feature" is filed.

## E-2 — IS-56

- `SearchMaster.toc:74-75` — "straight after core\SearchMaster.lua, so its stand-up step (the load-time notice's /
  Announce host, LN-AD-ItemSearch) is the first in NS.STAND_UP, before any idle job is queued."
- `SearchMaster.toc:69` — `core\DebugTiming.lua`, above `core\AnnounceSetup.lua` at `:76`
- `core/DebugTiming.lua:261` — `NS.STAND_UP[#NS.STAND_UP + 1] = function() T.Watch(on()) end`
- `core/AnnounceSetup.lua:16-18` — "its stand-up step comes first in NS.STAND_UP but for core/DebugTiming.lua's, which queues no job"

## E-3 — IS-53

- `docs/automated-tests/RESULTS.md:204`, `:205`, `:207`, `:209`, `:210` — each says "no split before the release
  after 2.2.0; owed before the next feature in this file".
- `docs/automated-tests/RESULTS.md:211` — `tests/test_npc_search_tip.lua`, 1288: "Split by section (drops, quests, In your
  log, Still need) if it reaches 1400".
- `git log e2bebd5..HEAD -- <file>`, where `e2bebd5` wrote the five rows:

| File | Record | Now | Landed since |
|---|---:|---:|---|
| `modules/ItemSearchTip.lua` | 1452 | 1482 | `fb7818e` SM-21B (feature), debug lines, removals |
| `modules/ItemSearchWindow.lua` | 1436 | 1433 | debug lines only |
| `modules/ItemSearchModel.lua` | 1307 | 1236 | `4b6cfb3` SM-21A, `fb7818e` SM-21B (features), code moved to the library |
| `tests/test_item_search_tip.lua` | 1286 | 1311 | cases for SM-21A and SM-21B |
| `tests/test_item_search_window.lua` | 1455 | 1455 | nothing |
| `tests/test_npc_search_tip.lua` | 1288 | 1433 | cases for SM-21B and test mode |

- The other seven above 1000 lines: `modules/NPCSearchModel.lua` 1267 (its trigger is 1400),
  `modules/ItemSearchVerdict.lua` 1090, `core/CompatSearch.lua` 1056, `tests/test_item_search.lua` 1031,
  `locales/enUS.lua` 1007, `modules/ItemSearchCells.lua` 1002, `tests/test_item_search_verdict.lua` 1001.

## E-4 — IS-28

- `core/Compat.lua:189-192` — `local util = ChatFrameUtil and ChatFrameUtil.OpenChat` ... `open(link)`
- `docs/smoke-tests.md:426`, the end of smoke IS-38: "No Lua error. Result:" with nothing after it.

## E-5 — IS-23

- Newest record: `docs/automated-tests/20261226-134324`, measured `1dc579f`.
- `git rev-list --count 1dc579f..HEAD` answers 87.

## E-6 — One time budget, over once in four runs

`npcIndexStep` has a budget of 10 ms per step. The first run measured `ms=10.689/10 ... over=ms`; three more
runs measured 7.706, 9.204 and 8.568, and all 83 checks passed in each. Bytes and API calls were the same every
time. The machine was loaded, so this is not filed, but the margin is thin: run it on a quiet machine at the release.

## E-7 — Blank smoke results

`docs/smoke-tests.md`, 17 rows, by the line of the Result: `:83` WINDOW-5, `:269` IS-16, `:300` IS-21,
`:334` IS-25, `:367` IS-29, `:378` IS-30, `:384` IS-31, `:390` IS-32, `:396` IS-33, `:400` IS-34, `:407` IS-35,
`:412` IS-36, `:417` IS-37, `:426` IS-38, `:687` IS-78, `:1871` PANEL-7, `:1962` DIAG-15.

## E-8 — IS-57

- `tests/test_recipe_idle.lua:26` — `mm.debugprofilestop = function() return os.clock() * 1000 end` (the real clock)
- `tests/test_recipe_idle.lua:100` — `assertTrue(stats.largest <= budget * 2, ("largest step %.2f ms"):format(stats.largest))`
- `tests/test_recipe_idle.lua:101` — `assertEqual(stats.over, 0, "no step over the stepper's own OVER_FACTOR line")`
- Added by `fffeb7a` (2026-12-23), after the exception's v2.136.0 wording; the kit's `perf_budget.lua` is named in the
  comment at `:99` but not used.
- Six full runs: five `1061 passed, 0 failed`; one `1060 passed, 1 failed`, the failure being "recipe idle: every step
  keeps to the step budget". The failing run's message was not kept, so which of the two lines failed is not known.
- `tests/perf.lua` already judges the same step: `budget: recipeIndexStep step ok ms=5.120/10`.
- Census: `git ls-files 'tests/test_*.lua' | xargs grep -nE '\.largest|\.over\b|os\.clock|perf_budget'`. Two other suites
  read the real clock (`tests/test_announce.lua:129`, `tests/test_debug_timing.lua:318`); the search found no
  millisecond check in them.

## Limits

- Nothing here was seen in the game client.
- IS-28's harm is unmeasured, and the disabled state was measured with the test mock, not in game.
