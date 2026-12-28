# SearchMaster: release checklist, 2026-12-28

Moment: check. Standard v2.151.0, fetched from the standard repo's default branch. Last release 2.2.0-release
(2026-12-26), 45 commits since without merges. HEAD 77ade6c on feat/2026-12-28-pre-release.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty without the record; after `git fetch`, `git rev-list --count HEAD..origin/master` prints 0. Branch feat/2026-12-28-pre-release |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:51 v1.147.0 = newest remote tag v1.147.0; the payload byte-identity cases pass in the gate (B4) |
| releasing-§2.B3 | Standard reference current | pass | three places present (SearchMaster.toc:14, README.md:7, CLAUDE.md:6); docs/forever-quirks.md stamped v2.151.0 = current |
| releasing-§2.B4 | Four-suite battery | block | quick gate at HEAD green: 1014 passed, 0 failed, 1 skipped, serially and with `--jobs auto`; luacheck 0/0 in 158 files. Battery: `holds --step tests --version 2.3.0` prints "there is no release battery for 2.3.0 under docs/automated-tests/". Waiting for your answers: `SIM:2026-12-28:TS-6:followup`, `DOCS:comments:stale-statements-2` and the three `DEAD:` questions listed under B13. The tests step reports today's trial green on all four suites |
| releasing-§2.B5 | Interface numbers current | pass | SearchMaster.toc:1-3 `16001`, `AllowLoadGameType: camelot`, `ExcludeLoadGameType: standard`, the roster's Forever-only shape; 16001 = clients-§1's table and `forever=16001`, which the main session confirmed today; `badges_match` true. No Retail slot, so `retail=120107` does not apply |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/forever-quirks.md present, stamped v2.151.0; no docs/midnight-quirks.md, none expected |
| releasing-§2.B7 | Loads clean on each client | n/a | roster Clients `forever`, not `retail+forever` |
| releasing-§2.B8 | No smoke debt since the last release | block | 16 checks new since the tag, 12 with a blank Result (listed below) |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/SearchMaster --state open --label bug` with `severity:critical`, then `severity:high`: both empty, exit 0 |
| releasing-§2.B10 | Changed schema has an upgrade test | n/a | NS.SCHEMA_VERSION 6 at the tag and at HEAD (core/Database.lua:6); no migration or database file changed |
| releasing-§2.B11 | Changed hot paths have a fresh capture | block | both tooltip fills changed after the newest capture (docs/perf-analysis/20261210-122253, committed 2026-12-10, before the tag); handlers listed below. No waiver in the attempt file |
| releasing-§2.B12 | Version named everywhere | owed | after the bump; the TOC still says 2.2.0 (SearchMaster.toc:7) |
| releasing-§2.B13 | No doc drift outside the README | block | 4 findings, all asked and unanswered (listed below): `DOCS:comments:stale-statements-2`, and three exported names nothing uses, found and asked by this check |
| releasing-§2.B14 | CurseForge page matches the repo | owed | docs/curseforge.json is at HEAD; published (SearchMaster.toc:15, id 1864875); the page is read after the bump (/dev-copilot:wow-update-curseforge-project apply) |
| releasing-§2.B15 | Test and sim data re-looked at | block | no 2.3.0 release bundle, so no ANALYSIS.md records it; it waits on B4. The re-look itself is done: docs/test-sim/2026-12-28-2/03_FIX_LIST.md says "Nothing to fix.", so no P1 row is open |
| releasing-§2.B16 | README passes wow-readme check | pass | no finding; 230 lines, Usage 1367 words (cap 1500), rows listed below |
| releasing-§2.B17 | No open MUST deviation at Medium or above | pass | docs/audits/2026-12-28 (standard v2.151.0): its one Medium row, `IS-47`, is closed by 2c1b55a; core/DebugTiming.lua:234 never starts the watch while stood down and :256 stops it on stand-down |
| releasing-§2.B18 | The log can explain a bug; no unsafe debug line | pass | `holds --step debug` prints `holds`; docs/debug-coverage/2026-12-28-2/03_FIX_LIST.md says "Nothing to fix.", and all 15 DC rows of the first check are answered and applied |
| releasing-§2.W1 | Older smoke debt | warn | 13 blank: WINDOW-5, IS-21, IS-25, IS-29 to IS-38 |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | 1 medium bug (#21), 0 low, 4 enhancements (#20, #19, #12, #1) |
| releasing-§2.W3 | Screenshots older than the look | warn | the newest commit under media/screenshots/ is 6f3f98a (2026-12-27); four later commits change the tooltips: 3c19604, a742331, d8ea6a7, 35a2412. Showcase: captured at 2b36208 (2026-12-25), 24 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players` false: 46 player files changed |
| releasing-§2.W5 | Seed lists against the current build | n/a | no docs/validate-seeds.md; the addon ships no seed list |
| releasing-§2.W6 | Open MUST deviations graded Low | warn | 1: IS-28, a chat link can open the chat box from addon code (core/Compat.lua:189-193). Smoke IS-38 decides it. The other Low rows are met at HEAD (listed below) |
| releasing-§2.W7 | Noisy debug output, small gaps | pass | no open row. Counts from docs/debug-coverage/2026-12-28-2: 64 lines in a normal session (was 49), 1 over the steady state (was 301) |

Verdict: blocked by B4, B8, B11, B13, B15, and by 5 open questions that change files: `SIM:2026-12-28:TS-6:followup`, `DOCS:comments:stale-statements-2`, `DEAD:modules/ItemSearchBrowse.lua:B.TITLE`, `DEAD:settings/ItemSearchRows.lua:Settings.ValidSectionOrder`, `DEAD:settings/CreatureRows.lua:Settings.CREATURE_ORDER_KEYS`

The fetched list holds B1 to B18 and W1 to W7. Every id matches the command's description; none is retired or stale.

## B4: the commit gate, run at 77ade6c

Under `KA0S_KIT_CLIENT=forever`, through `ka0s-bounded`:

- `lua tests/run.lua`: 1014 passed, 0 failed, 1 skipped, 1015 total
- `lua tests/run.lua --jobs auto`: the same totals, 16 shards
- `luacheck .`: 0 warnings / 0 errors in 158 files

The battery's trial is the tests step's of today; it was not repeated here.

## B8: smoke checks new since the tag, not cleared

- WINDOW-17 (docs/smoke-tests.md:148), blank: its opening line changed since the tag. Section icons in test mode, on and off.
- WINDOW-26 (docs/smoke-tests.md:194), blank: new since the tag. Test mode's losing auction price.
- IS-75 (docs/smoke-tests.md:665), blank: new since the tag. The Show section icons tooltip ends with its default.
- NS-TIP-34 (docs/smoke-tests.md:905), blank: new since the tag. The one header on the item and creature blocks.
- NS-TIP-37 (docs/smoke-tests.md:934), blank: new since the tag. A creature with one spawn reads "1 spawn".
- NS-TM-8 (docs/smoke-tests.md:1232), blank: new since the tag. Worth per kill's three states and the rares' spawn counts.
- DIAG-8 (docs/smoke-tests.md:1846), blank: new since the tag. No long-frame lines while disabled.
- DIAG-9 (docs/smoke-tests.md:1851), blank: new since the tag. The trace explains a hover.
- DIAG-10 (docs/smoke-tests.md:1857), blank: new since the tag. The trace explains the window.
- DIAG-11 (docs/smoke-tests.md:1863), blank: new since the tag. The trace in combat.
- DIAG-12 (docs/smoke-tests.md:1867), blank: new since the tag. The trace of a click and a setting.
- DIAG-13 (docs/smoke-tests.md:1872), blank: new since the tag. The report names what is on screen.

Cleared: IS-46, IS-74, NS-TIP-35, NS-TIP-36.

## B11: the hot-path changes since 2.2.0-release (3c19604, a742331, d8ea6a7, b373c65, e56818e, d5d9e0f, 35a2412)

- modules/ItemSearchTip.lua: `onTooltip` (:1411) paints through `IST.Paint` (:1359), whose label line goes through
  `paintHead` (:1294) and the library's header. Since the first check it also reports to the debug trace.
- modules/NPCSearchTip.lua: `onUnit` (:721) paints the creature block; `worthLines` (:376) writes two rows. The same
  trace calls, and the "1 spawn" wording.
- modules/ItemSearchTipFonts.lua, ItemSearchTipCache.lua, NPCSearchTipCache.lua and NPCSearchModel.lua: the sizes, the
  cached lines and the worth figures those fills use. modules/ItemSearchVerdict.lua: `IVD.PeekJudge` (:857), the
  verdict read behind the badge.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `block:Header` (:520) and `block:Gap` (:499), called on each fill.

Not hot paths: core/DebugTiming.lua's `OnUpdate` (:241) is the debug log's long-frame watch, set only while debug
logging is on and the addon is running, and cleared otherwise (`T.Watch`, :233). The other vendored changes, Charts.lua
and ChartsRender.lua, are charts, which no Search Master file calls.

## B13: doc drift

`holds --step docs` names one file changed since the docs step's sync, docs/performance.md, whose one edit (77ade6c)
says 82 frame-budget checks, the count the tests step reports from the perf run. What was run again here: file paths and
line numbers cited in the live docs and the addon's Lua (each path that does not resolve names another repo's file, a
retired one or a planned one), the case total (docs/test-cases.md:1327, 1014, matches the gate), slash parity, and a
scan for exported names nothing uses.

- `DOCS:comments:stale-statements-2`: modules/NPCSearchBadges.lua:52, tests/test_item_search.lua:633,
  tests/test_locale.lua:12, tests/test_item_search_settings.lua:547. Unanswered.
- Unused exported names, a `DEAD:` question each, asked by this check: `B.TITLE` (modules/ItemSearchBrowse.lua:35), `Settings.ValidSectionOrder` (settings/ItemSearchRows.lua:75) and
  `Settings.CREATURE_ORDER_KEYS` (settings/CreatureRows.lua:125). No code, test or doc reads them; for the last two, the local
  of the same value is what the file uses.

## B16: the README check (read-only)

- Pass: H1, badge row and links (Tests 1014/1014, Forever 1.60.1), clients sentence, section order, no logo, no numbered
  list, no angle-bracket placeholder, no library inventory, FAQ and Troubleshooting tables, Reporting a bug, Issues,
  Version History (top row 2.2.0 = the TOC), Credits last, slash parity with settings/Slash.lua, relative links.
- Usage, in words: Getting started 208, The keep-or-sell badge 125, The Search Master window 232, Waypoints and the
  window's frame 163, Creatures 162, Creature drops 175, Wowhead links 77, Test mode and looks 196, the configuration
  line 29 (README.md:164). Total 1367 (target about 1250, cap 1500).

## B17 and W6: the audit's rows, read at HEAD

- Closed: IS-47 (2c1b55a, core/DebugTiming.lua:234), IS-49 (b402fa4, modules/Wowhead.lua:186), IS-50 (7d15a97,
  docs/ARCHITECTURE.md:327), IS-51 (111ddb9, docs/ARCHITECTURE.md:328), IS-52 (99e7dc3, settings/ItemSearchRows.lua:292),
  IS-53 (e2bebd5, docs/automated-tests/RESULTS.md:204), IS-54 (38543ea, tests/test_disabled.lua:40), IS-55 (bd4a00d,
  docs/forever-quirks.md:325).
- IS-48 is met too (f345c6a, tests/test_item_search_head_icons.lua:66). It is not in `closed_deviations`, because the
  helper cannot read an id from a subject that also carries `BLIND:<path>`. It is graded Low, so B17 does not need it.
- IS-47.1, IS-47's dependent, is met by the same commit (tests/test_disabled.lua:142).
- Open: IS-28 (Low). IS-23 is not a MUST.

## W1: older smoke checks, blank

WINDOW-5 :81, IS-21 :292, IS-25 :319, IS-29 :353, IS-30 :364, IS-31 :375, IS-32 :381, IS-33 :387, IS-34 :393, IS-35 :397, IS-36 :404, IS-37 :409, IS-38 :414 (docs/smoke-tests.md)

## W2: open issues

- Medium bug: #21 Worth per kill trusts any drop chance (state:untriaged). It is about the figure this release splits in two.
- Enhancements: #20 Ctrl-Alt-S and Ctrl-Alt-W over quests; #19 Reindex only when the data source changed; #12 QuestieDB as an
  optional data source; #1 Item Search on Retail.
