# SearchMaster: release checklist, 2026-12-28

Moment: check. Standard v2.151.0, fetched from the standard repo's default branch. Last release 2.2.0-release
(2026-12-26), 18 commits since without merges. HEAD b3924fd on feat/2026-12-28-pre-release.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty without the record; after `git fetch`, `git rev-list --count HEAD..origin/master` prints 0. Branch feat/2026-12-28-pre-release |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:51 v1.147.0 = newest remote tag v1.147.0; the payload byte-identity cases pass in the gate (B4) |
| releasing-§2.B3 | Standard reference current | pass | three places present (SearchMaster.toc:14, README.md:7, CLAUDE.md:6); docs/forever-quirks.md stamped v2.151.0 = current |
| releasing-§2.B4 | Four-suite battery | block | quick gate at HEAD green: 991 passed, 0 failed, 1 skipped, serially and with `--jobs auto`; luacheck 0/0 in 156 files. Battery: `holds --step tests --version 2.3.0` prints "there is no release battery for 2.3.0 under docs/automated-tests/". Waiting for your answers: the trial was red on complexity (blind file tests/test_item_search_head_icons.lua, 12 of 13 functions listed), questions `IS-48` and `BLIND:tests/test_item_search_head_icons.lua`, one fix; the other file-changing questions hold it too |
| releasing-§2.B5 | Interface numbers current | pass | SearchMaster.toc:1-3 `16001`, `AllowLoadGameType: camelot`, `ExcludeLoadGameType: standard`, the roster's Forever-only shape; 16001 = clients-§1's table and `forever=16001`, which the main session confirmed today (wago.tools and the installed client: 1.60.1.71619); `badges_match` true. No Retail slot, so `retail=120107` does not apply |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/forever-quirks.md present, stamped v2.151.0; no docs/midnight-quirks.md, none expected |
| releasing-§2.B7 | Loads clean on each client | n/a | roster Clients `forever`, not `retail+forever` |
| releasing-§2.B8 | No smoke debt since the last release | block | 8 checks new since the tag, 4 with a blank Result: WINDOW-17, WINDOW-26, NS-TIP-34, NS-TM-8 (listed below) |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/SearchMaster --state open --label bug` with `severity:critical`, then `severity:high`: both empty, exit 0 |
| releasing-§2.B10 | Changed schema has an upgrade test | n/a | NS.SCHEMA_VERSION 6 at the tag and at HEAD (core/Database.lua:6); no migration or database file changed |
| releasing-§2.B11 | Changed hot paths have a fresh capture | block | both tooltip fills changed after the newest capture (docs/perf-analysis/20261210-122253, committed 2026-12-10, before the tag); handlers listed below. No waiver in the attempt file |
| releasing-§2.B12 | Version named everywhere | owed | after the bump; the TOC still says 2.2.0 (SearchMaster.toc:7) |
| releasing-§2.B13 | No doc drift outside the README | block | 8 findings, all already asked and unanswered: `IS-55`, `DOCS:docs/performance.md:budget-check-count`, `DOCS:comments:stale-statements`, four `DEAD:` rows, and one addition to IS-55 (listed below) |
| releasing-§2.B14 | CurseForge page matches the repo | owed | docs/curseforge.json is at HEAD; published (SearchMaster.toc:15, id 1864875); the page is read after the bump (/dev-copilot:wow-update-curseforge-project apply) |
| releasing-§2.B15 | Test and sim data re-looked at | block | no 2.3.0 release bundle, so no ANALYSIS.md records it. The re-look itself is done: docs/test-sim/2026-12-28/03_FIX_LIST.md has no P1 row, and `holds --step sim` prints `holds` |
| releasing-§2.B16 | README passes wow-readme check | block | two findings, asked and unanswered: README.md:61 never mentions the "Indexing done" chat line, README.md:99 does not say the waypoint arrow drags and has a right-click menu. Every other rule passes (listed below) |
| releasing-§2.B17 | No open MUST deviation at Medium or above | block | docs/audits/2026-12-28 (standard v2.151.0): one Medium row, `IS-47`, open. core/DebugTiming.lua:191-200 still sets the OnUpdate from the debug flag alone and core/DebugLogSetup.lua:112 is its only caller; no commit claims the id |
| releasing-§2.B18 | The log can explain a bug; no unsafe debug line | block | docs/debug-coverage/2026-12-28 holds; 5 blocking rows open, DC-1 to DC-5 (listed below), and no ruling in its ledger |
| releasing-§2.W1 | Older smoke debt | warn | 13 blank: WINDOW-5, IS-21, IS-25, IS-29 to IS-38 |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | 1 medium bug (#21), 0 low, 4 enhancements (#20, #19, #12, #1) |
| releasing-§2.W3 | Screenshots older than the look | warn | the newest commit under media/screenshots/ is 6f3f98a (2026-12-27); three later commits change the tooltips: 3c19604, a742331, d8ea6a7. Showcase: captured at 2b36208 (2026-12-25), 10 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players` false: 20 player files changed |
| releasing-§2.W5 | Seed lists against the current build | n/a | no docs/validate-seeds.md; the addon ships no seed list |
| releasing-§2.W6 | Open MUST deviations graded Low | warn | 10: IS-28, IS-48 to IS-55, and the dependent IS-47.1 |
| releasing-§2.W7 | Noisy debug output, small gaps | warn | 10 open rows that do not block: 8 missing (DC-6 to DC-13), 2 noise (DC-14, DC-15). Counts: 49 lines in a normal session, 301 over the steady state, 50 in the report |

Verdict: blocked by B4, B8, B11, B13, B15, B16, B17, B18, and by 35 open questions that change files, 7 of them marked as blocking the release (listed in 02_OWED.md)

The fetched list holds B1 to B18 and W1 to W7. Every id matches the command's description; none is retired or stale.

## B4: the commit gate, run at b3924fd

Under `KA0S_KIT_CLIENT=forever`, through `ka0s-bounded`:

- `lua tests/run.lua`: 991 passed, 0 failed, 1 skipped, 992 total
- `lua tests/run.lua --jobs auto`: the same totals, 16 shards
- `luacheck .`: 0 warnings / 0 errors in 156 files

The battery's trial is the tests step's of today (d7e7aac); it was not repeated here.

## B8: smoke checks new since the tag, not cleared

- WINDOW-17 (docs/smoke-tests.md:148), blank: its opening line changed since the tag. Section icons in test mode, on and off.
- WINDOW-26 (docs/smoke-tests.md:194), blank: new since the tag. Test mode's losing auction price.
- NS-TIP-34 (docs/smoke-tests.md:902), blank: new since the tag. The one header on the item and creature blocks.
- NS-TM-8 (docs/smoke-tests.md:1225), blank: new since the tag. Worth per kill's three states and the rares' spawn counts.

Cleared: IS-46, IS-74, NS-TIP-35, NS-TIP-36.

## B11: the hot-path changes since 2.2.0-release (3c19604, a742331, d8ea6a7)

- modules/ItemSearchTip.lua: `onTooltip` (:1416) paints through `IST.Paint` (:1359), whose label line now goes through
  `paintHead` (:1294) and the library's header.
- modules/NPCSearchTip.lua: `onUnit` (:729) paints the creature block; `worthLines` (:376) writes two rows.
- modules/ItemSearchTipFonts.lua, ItemSearchTipCache.lua, NPCSearchTipCache.lua and NPCSearchModel.lua: the sizes, the
  cached lines and the worth figures those fills use.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `block:Header` (:520) and `block:Gap`, called on each fill.

No changed file adds an `OnUpdate`, a script or an event handler. The other vendored changes, Charts.lua and
ChartsRender.lua, are charts, which no Search Master file calls.

## B13: doc drift

What was run here: the docs step's sync (d4e7e32) is today's full analysis, `holds --step docs` prints `holds`, and only
the attempt file changed since. Its open findings were read again at HEAD, every file path cited in the live docs and
the addon's Lua was resolved (each one that does not resolve names another repo's file or a retired one, or is an
upstream or planned file), and the case total in docs/test-cases.md:1300 (991) matches the gate.

- `IS-55`: docs/ARCHITECTURE.md:278. Unanswered.
- `DEAD:modules/ItemSearchGrid.lua:ISG.PaintLabel`: modules/ItemSearchGrid.lua:636. Unanswered.
- `DEAD:settings/Schema.lua:NS.ResolvePath`: settings/Schema.lua:214. Unanswered.
- `DEAD:modules/ItemSearchModel.lua:IS.Cap`: modules/ItemSearchModel.lua:1283. Unanswered.
- `DEAD:modules/TipMarks.lua:TM.ItemName`: modules/TipMarks.lua:58. Unanswered.
- `DOCS:comments:stale-statements`: core/Constants.lua:158. Unanswered.
- `DOCS:docs/performance.md:budget-check-count`: docs/performance.md:942. Unanswered.
- docs/ARCHITECTURE.md:314-315 also leaves `docs/debug-coverage/` out of the folders that exist today; the folder was
  added after the audit. It is the same sentence as `IS-55`, whose fix should add both.

## B16: the README check (read-only)

- Unanswered: `README:the Indexing done chat line` (README.md:61) and `README:the waypoint arrow's drag and right-click
  menu` (README.md:99).
- Pass: H1, badge row and links (Tests 991/991, Forever 1.60.1), clients sentence, section order, no logo, no numbered
  list, no angle-bracket placeholder, no library inventory, FAQ and Troubleshooting tables, Reporting a bug, Issues,
  Version History (top row 2.2.0 = the TOC), Credits last, slash parity with settings/Slash.lua, relative links.
- 225 lines. Usage, in words: Getting started 158, The keep-or-sell badge 125, The Search Master window 232, Waypoints and
  the window's frame 136, Creatures 162, Creature drops 175, Wowhead links 77, Test mode and looks 196, the configuration
  line 29 (README.md:159). Total 1290 (target about 1250, cap 1500).

## B18: blocking debug rows, open

- DC-1, `DEBUG:unsafe:modules/ItemSearchTip.lua:onTooltip`: modules/ItemSearchTip.lua:1423
- DC-2, `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip`: modules/ItemSearchTip.lua:1417
- DC-3, `DEBUG:missing:modules/Window.lua:Show`: modules/Window.lua:42
- DC-4, `DEBUG:missing:modules/ItemSearchWindow.lua:paintTab`: modules/ItemSearchWindow.lua:1045
- DC-5, `DEBUG:missing:modules/ItemSearch.lua:Learned`: modules/ItemSearch.lua:580

## W1: older smoke checks, blank

WINDOW-5 :81, IS-21 :292, IS-25 :319, IS-29 :353, IS-30 :364, IS-31 :375, IS-32 :381, IS-33 :387, IS-34 :393, IS-35 :397, IS-36 :404, IS-37 :409, IS-38 :414 (docs/smoke-tests.md)

## W2: open issues

- Medium bug: #21 Worth per kill trusts any drop chance (state:untriaged). It is about the figure this release splits in two.
- Enhancements: #20 Ctrl-Alt-S and Ctrl-Alt-W over quests; #19 Reindex only when the data source changed; #12 QuestieDB as an
  optional data source; #1 Item Search on Retail.

## W7: open debug rows that do not block

- DC-6, `DEBUG:missing:settings/Schema.lua:SchemaRuntime:tooltip.order`: settings/Schema.lua:187
- DC-7, `DEBUG:missing:modules/ItemSearchPrices.lua:Visit`: modules/ItemSearchPrices.lua:143
- DC-8, `DEBUG:missing:modules/ItemSearch.lua:Ask`: modules/ItemSearch.lua:539
- DC-9, `DEBUG:missing:modules/ItemSearchVerdict.lua:PeekJudge`: modules/ItemSearchVerdict.lua:852
- DC-10, `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip:answer`: modules/ItemSearchTip.lua:1440
- DC-11, `DEBUG:missing:modules/ItemSearchWaypoint.lua:Set`: modules/ItemSearchWaypoint.lua:242
- DC-12, `DEBUG:missing:core/SearchMaster.lua:OnEnable`: core/SearchMaster.lua:218
- DC-13, `DEBUG:missing:diagnostics:state`: modules/Diagnostics.lua:23
- DC-14, `DEBUG:noise:modules/ItemSearchTip.lua:onTooltip`: modules/ItemSearchTip.lua:1440
- DC-15, `DEBUG:noise:modules/ItemSearchWindow.lua:paintLeft`: modules/ItemSearchWindow.lua:918

DC-16 (`DEBUG:unsafe:LibKa0s/Verdict.lua:Debug`, libs/LibKa0s/Verdict.lua:226) is LibKa0s's, not a row of this addon.
