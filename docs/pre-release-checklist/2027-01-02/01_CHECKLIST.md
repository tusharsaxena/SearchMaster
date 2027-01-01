# SearchMaster: release checklist, 2027-01-02

Last release: 2.2.0-release (2026-12-26), 142 commits since, merges included. HEAD a7935619 on feat/2026-12-30-pre-release. Moment: check. Standard v2.154.0.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty; after `git fetch`, `git rev-list --count HEAD..origin/master` prints 0; on feat/2026-12-30-pre-release |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:51 v1.152.0 = newest remote tag v1.152.0; the two payload cases (libs/LibKa0s and tests/_kit against that release) are in the suite that passed at 54f2a7a (B4) |
| releasing-§2.B3 | Standard reference current | pass | three places present (SearchMaster.toc:14, README.md:7, CLAUDE.md:4); docs/forever-quirks.md stamped v2.154.0 = current |
| releasing-§2.B4 | Four-suite battery | pass | The gate at HEAD a7935619, in a clone of that commit: Total: 0 warnings / 0 errors in 160 files; Forever 1081 passed, 0 failed, 1 skipped, 1082 total (4 shards). The battery, docs/automated-tests/20270101-041142 for 2.3.0, still covers the tree (`holds --step tests` prints `holds`): only documents changed since |
| releasing-§2.B5 | Interface numbers current | pass | SearchMaster.toc:1-3 `16001`, `AllowLoadGameType: camelot`, `ExcludeLoadGameType: standard`, the roster's Forever-only shape; 16001 = clients-§1's table and `forever=16001`, passed by the chain; `badges_match` true. No Retail slot, so `retail=120107` does not apply |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/forever-quirks.md present, stamped v2.154.0; no docs/midnight-quirks.md, none expected |
| releasing-§2.B7 | Loads clean on each client | n/a | roster Clients `forever`, not dual-client |
| releasing-§2.B8 | No smoke debt since the last release | pass | `smoke.blocking` is empty: all 55 checks new since the tag are cleared, 20 of them by fd46ce4 on the owner's word of 2027-01-01 (listed below) |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/SearchMaster --state open --label bug` with `severity:critical`, then `severity:high`: both empty, exit 0 |
| releasing-§2.B10 | Changed schema has an upgrade test | n/a | NS.SCHEMA_VERSION 6 at the tag and at HEAD (core/Database.lua:6); no migration or database file changed |
| releasing-§2.B11 | Changed hot paths have a fresh capture | block (waived by the owner 2026-12-28: "skip perf capture for now"; the capture is still to be taken) | both tooltip fills changed after the newest capture (docs/perf-analysis/20261210-122253, committed 2026-12-10, before the tag); handlers listed below |
| releasing-§2.B12 | Version named everywhere | owed | after the bump; the TOC still says 2.2.0 (SearchMaster.toc:7) |
| releasing-§2.B13 | No doc drift outside the README | pass | The sync-docs analysis was run over the whole addon again on 2027-01-02. What it found wrong in the live docs is fixed in the commits named below the table |
| releasing-§2.B14 | CurseForge page matches the repo | owed | docs/curseforge.json is at HEAD; published (SearchMaster.toc:15, id 1864875); the page is read after the bump (/dev-copilot:wow-update-curseforge-project apply) |
| releasing-§2.B15 | Test and sim data re-looked at | pass | docs/automated-tests/20270101-041142/ANALYSIS.md, `## Preview and simulation data`: Deferred, for P2 row D9 only (`SIM:2026-12-09:TS-8`, the owner's `leave`). docs/test-sim/2026-12-31-3/03_FIX_LIST.md has no P1 row |
| releasing-§2.B16 | README passes wow-readme check | pass | No finding. Its changed lines were read against the code. 237 lines, Usage 1465 words (cap 1500), no sub-section over 300 |
| releasing-§2.B17 | No open MUST deviation at Medium or above | pass | docs/audits/2026-12-31-2 (standard v2.154.0): 0 High, 0 Medium, 4 Low, 1 Info. IS-58 and IS-60 are closed (below) |
| releasing-§2.B18 | The log can explain a bug; no unsafe debug line | pass | `holds --step debug` prints `holds`; docs/debug-coverage/2026-12-31-3/03_FIX_LIST.md says nothing to fix |
| releasing-§2.W1 | Older smoke debt | warn | 15 blank, listed below |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | 0 medium bugs, 0 low, 1 enhancement: #1 Item Search on Retail: find an equivalent data source |
| releasing-§2.W3 | Screenshots older than the look | warn | the newest commit under media/screenshots/ is of 2026-12-27; later commits change what a player sees (listed below). Showcase: captured at 2b36208 (2026-12-25), 56 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players` false: 101 player files changed |
| releasing-§2.W5 | Seed lists against the current build | n/a | no docs/validate-seeds.md; the addon ships no seed list |
| releasing-§2.W6 | Open MUST deviations graded Low | warn | 1: IS-28, a shift-click can open the chat box from addon code (core/Compat.lua:189-192), which smoke IS-38 decides |
| releasing-§2.W7 | Noisy debug output, small gaps | pass | no open row. Counts from the same bundle: 63 lines in a normal session, 1 in the steady-state passes, 53 in the report |

## What changed since the last record (2027-01-01, at 54f2a7a2)

Only documents. Every row but B1, B4, B13 and B16 is carried, and the facts behind them were read again for this record.

- a793561 Docs: last sync before 2.3.0 (every entry of the minimap button's menu)
- 079f802 Docs: last sync before 2.3.0 (result tabs, when the badge panel shows, Defaults buttons, Tool window scale)

## The last docs sync

- README.md said the results come in separate groups; they are on separate tabs (modules/ItemSearchGroups.lua:8). It said the badge panel shows for every item; it shows only while the Items tab is open (modules/ItemSearchPaneSplit.lua:8). It did not name Tool window scale.
- docs/settings-panel.md gave every page but the landing a Defaults button; Profiles has none. It also left Open settings and Open skin selector out of the minimap menu.
- The one older finding, the six comments on the diagnostics report's readers, stays ruled by the owner 2027-01-01.

# The lists of the last record, carried

Where these name a count, a line or a HEAD, they speak of 54f2a7a2.

Verdict: ready. B11 is waived by the owner. No question is open.

The fetched list holds B1 to B18 and W1 to W7. Every id matches the command's description; none is retired or stale.

## B4: the commit gate

Run at 54f2a7a through `ka0s-bounded`, the suites under `KA0S_KIT_CLIENT=forever`. The roster has Search Master as Forever
only, so there is no Retail pass. Each command exited 0:

- `lua tests/run.lua`: 1081 passed, 0 failed, 1 skipped, 1082 total
- `lua tests/run.lua --jobs 4`: the same totals. CLAUDE.md says `--jobs auto`; 4 was the cap on this machine today
- `luacheck .`: 0 warnings / 0 errors in 160 files

The skip is the diagnostics contract's opt-out case, which does not apply to this addon.
The battery ran at 0fa5c36. Every file changed since is under docs/.

## B8: the 20 checks cleared on the owner's word, 2027-01-01

Each reads `pass (the owner's word, 2027-01-01)`. The other 35 new checks were cleared before.

- WINDOW-27 (docs/smoke-tests.md:204): Test mode's merged crates and unknown skill.
- WINDOW-28 (docs/smoke-tests.md:209): Test mode's recipe trainers.
- IS-35 (docs/smoke-tests.md:415): Font sizes across two tooltips.
- IS-78 (docs/smoke-tests.md:696): A chest's chance over all its kinds.
- IS-79 (docs/smoke-tests.md:702): Who teaches a recipe.
- IS-80 (docs/smoke-tests.md:710): The Items page's regrouped tabs.
- IS-81 (docs/smoke-tests.md:717): Arrow opacity.
- IS-82 (docs/smoke-tests.md:722): The picked bar texture on the drop chance bars.
- IS-83 (docs/smoke-tests.md:728): Every tooltip says its default; words and dimming on Items and Prices.
- IS-84 (docs/smoke-tests.md:734): A gray section box says which switch it needs.
- NS-SET-1 (docs/smoke-tests.md:1231): The Creatures page.
- NS-SET-11 (docs/smoke-tests.md:1284): The moved rows keep their values (it starts before the update).
- NS-SET-12 (docs/smoke-tests.md:1290): Words and dimming on the Creatures page.
- NS-SET-13 (docs/smoke-tests.md:1295): The quest lists say what they do.
- NS-TM-10 (docs/smoke-tests.md:1357): Test mode's other rough worths.
- PANEL-7 (docs/smoke-tests.md:1946): Tool window scale names this addon's windows.
- PANEL-8 (docs/smoke-tests.md:1951): A page's Defaults asks first.
- DIAG-15 (docs/smoke-tests.md:2044): A held creature hover writes its quest once.
- DIAG-16 (docs/smoke-tests.md:2049): A key press over nothing, and how the indexes came in.
- DIAG-17 (docs/smoke-tests.md:2056): The first-run skin picker says why it opened.

## B11: the hot-path changes since 2.2.0-release

- modules/ItemSearchTip.lua: `onTooltip` (:1403) paints through `IST.Paint` (:1351) and `paintHead` (:1286). A thin drop now
  reads as a count.
- modules/NPCSearchTip.lua: `onUnit` (:730) paints the creature block; `worthLines` (:383) writes two rows, the "about"
  mark and the reason for it.
- modules/ItemSearchModel.lua, NPCSearchModel.lua, ItemSearchTipFonts.lua and the two tip caches: the figures, sizes and
  cached lines those fills use. modules/ItemSearchVerdict.lua: `IVD.PeekJudge` (:857), the verdict read behind the badge.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `B:Header` (:520) and `B:Gap` (:499), called on each fill. The vendored
  Verdict files changed too, and the badge rests on them.

The last commits that change how one of these runs are d4196de, 8a2c663 and b7ce102 (2026-12-29), a day after the waiver.
What came later in these files is comments (15b061b).

Not hot paths: core/DebugTiming.lua's `OnUpdate` (:241) is the debug log's long-frame watch, set only while debug logging
is on and the addon is running, and cleared otherwise (`T.Watch`, :233). No other changed file, vendored or not, has a
hot-path marker in its diff.

## B13: doc drift

`holds --step docs` lists files changed since the last docs sync, eb94b77 (2026-12-31), so the analysis was run here, writing nothing:

- The diff of every live doc, settings file and core file changed since then (IS-58, SET-01, DC-21, the v2.154.0 stamp), read
  against the code. Each commit brought its own doc lines, and they match.
- docs/test-cases.md equals a fresh `--list` (1081 cases, 1 skipped), and the README badge agrees.
- docs/ARCHITECTURE.md's documentation map against docs/, both ways; 23 slash verbs in settings/Slash.lua, as the map says.
- Finding: six comments say the diagnostics read a value, and modules/Diagnostics.lua calls none of the six functions; only
  the tests do. modules/ItemSearch.lua:352 (`IS.RecipeStepper`), modules/ItemSearchTip.lua:1138 (`IST.BadgeOf`),
  modules/ItemSearchTipIcons.lua:331 (`ISTI.Of`), modules/ItemSearchTipCache.lua:100 (`ISC.Of`),
  modules/NPCSearchTipCache.lua:126 (`NTC.Of`), modules/NPCSearchBadges.lua:432 (`NB.State`). Asked as
  `DOCS:comments:diagnostics-readers`; the owner answered `leave` on 2027-01-01, so it does not block.
- Every path and line number cited in the live docs and in the addon's comments. What does not resolve here names another
  repo (LibKa0s, Ka0sAddonsCommonTasks, Ka0s Drop Watcher), a file the text calls removed or not applicable, or a setting's path.
- Exported functions with no caller in the addon. Those left read live code for the tests,
  as the check of 2026-12-28 ruled, or are stand-ins the library calls.
- docs/performance.md:459 and :555 name `npcWindowShowWorld`'s old 225,000-byte ceiling, which the audit passed to the docs
  step. Both stand in sections dated 2026-12-19 that record that day's change, and :1244 gives today's ceiling. Not drift.

## B16: the README check (read-only)

- Pass: H1, badge row and links (Tests 1081/1081, Forever 1.60.1), clients sentence, section order, no numbered list, no
  angle-bracket placeholder, no library inventory, slash parity, FAQ and Troubleshooting tables, Reporting a bug, Issues,
  Version History (top row 2.2.0 = the TOC), Credits last.
- Usage, in words: Getting started 208, The keep-or-sell badge 125, The Search Master window 282, Waypoints and the window's
  frame 166, Creatures 187, Creature drops 175, Wowhead links 77, Test mode and looks 196, the configuration line 29
  (README.md:169). Total 1445 (target about 1250, cap 1500); no part is over its cap of 300.

## B17 and W6: the audit's rows, read at HEAD

- IS-58, closed by e990feb: settings/SectionList.lua:157 adds the row's "Needs ..." words after the default.
- IS-60, closed by 3ad394b: tests/test_disabled.lua:232 asserts that no event reaches a handler while disabled.
- Open, MUST, Low: IS-28, read at core/Compat.lua:189-192.
- Not a MUST: IS-53 (Low; the owner answered `leave` for this release) and IS-23 (Info; the new battery refreshed that record).

## W1: older smoke checks, blank

WINDOW-5 :81, IS-16 :279, IS-21 :310, IS-25 :337, IS-29 :371, IS-30 :382, IS-31 :393, IS-32 :399, IS-33 :405, IS-34 :411, IS-36 :422, IS-37 :427, IS-38 :432, NS-SET-3 :1244, PANEL-1 :1907 (docs/smoke-tests.md)

## W3: commits newer than the screenshots that change what a player sees

- Tooltips: 3c19604 (one header), a742331 (Vendor worth and Auction worth, section icons off), d8ea6a7 (gaps),
  35a2412 ("1 spawn"), fb7818e (thin drops as counts, "about"), a7a5e39 (chance text).
- Window: 2b37ece (recipe trainers), 589a730 (bar texture), 8c3778c ("1 spawn"), fb7818e and a7a5e39 again.
- Settings: e98030a (Tool window scale), d8a6e48 (regrouped tabs), 96392d0 (Arrow opacity), 15b061b (words and dimming).
