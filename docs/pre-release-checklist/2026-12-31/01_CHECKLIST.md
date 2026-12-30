# SearchMaster: release checklist, 2026-12-31

Moment: check. Standard v2.153.1, fetched from the standard repo's default branch. Last release 2.2.0-release
(2026-12-26), 83 commits since without merges. HEAD 07c242a on feat/2026-12-30-pre-release.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty; after `git fetch`, `git rev-list --count HEAD..origin/master` prints 0. Branch feat/2026-12-30-pre-release |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:51 v1.150.0 = newest remote tag v1.150.0; the payload byte-identity cases pass in the gate (B4) |
| releasing-§2.B3 | Standard reference current | pass | three places present (SearchMaster.toc:14, README.md:7, CLAUDE.md:4); docs/forever-quirks.md stamped v2.153.1 = current |
| releasing-§2.B4 | Four-suite battery | block | quick gate at HEAD green: 1066 passed, 0 failed, 1 skipped, serially and with `--jobs auto`; luacheck 0/0 in 160 files. Battery: `holds --step tests --version 2.3.0` prints "there is no release battery for 2.3.0 under docs/automated-tests/". The tests step's trial was red on complexity alone: one blind file, tests/test_npc_test_mode.lua (31 of 32 functions listed). Waiting for `BLIND:tests/test_npc_test_mode.lua` |
| releasing-§2.B5 | Interface numbers current | pass | SearchMaster.toc:1-3 `16001`, `AllowLoadGameType: camelot`, `ExcludeLoadGameType: standard`, the roster's Forever-only shape; 16001 = clients-§1's table and `forever=16001`, passed by the chain; `badges_match` true. No Retail slot, so `retail=120107` does not apply |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/forever-quirks.md present, stamped v2.153.1; no docs/midnight-quirks.md, none expected |
| releasing-§2.B7 | Loads clean on each client | n/a | roster Clients `forever`, not dual-client |
| releasing-§2.B8 | No smoke debt since the last release | block | 34 checks new since the tag, 5 with a blank Result (listed below) |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/SearchMaster --state open --label bug` with `severity:critical`, then `severity:high`: both empty, exit 0 |
| releasing-§2.B10 | Changed schema has an upgrade test | n/a | NS.SCHEMA_VERSION 6 at the tag and at HEAD (core/Database.lua:6); no migration or database file changed |
| releasing-§2.B11 | Changed hot paths have a fresh capture | block (waived by the owner 2026-12-28: "skip perf capture for now"; the capture is still to be taken) | both tooltip fills changed after the newest capture (docs/perf-analysis/20261210-122253, committed 2026-12-10, before the tag), and changed again after the waiver was given; handlers listed below |
| releasing-§2.B12 | Version named everywhere | owed | after the bump; the TOC still says 2.2.0 (SearchMaster.toc:7) |
| releasing-§2.B13 | No doc drift outside the README | block | 4 findings, all asked and unanswered (listed below) |
| releasing-§2.B14 | CurseForge page matches the repo | owed | docs/curseforge.json is at HEAD; published (SearchMaster.toc:15, id 1864875); the page is read after the bump (/dev-copilot:wow-update-curseforge-project apply) |
| releasing-§2.B15 | Test and sim data re-looked at | block | no 2.3.0 release bundle, so no ANALYSIS.md records it; it waits on B4. The re-look itself is done: docs/test-sim/2026-12-30/03_FIX_LIST.md has no P1 row, and its six P2 and P3 rows are built (89ac135) |
| releasing-§2.B16 | README passes wow-readme check | block | 1 finding, asked and unanswered: README.md:176 does not say the search lists are saved between logins, about 3.5 MB (`README:Keep the search indexes`). Every other rule passes; 233 lines, Usage 1407 words (cap 1500), rows listed below |
| releasing-§2.B17 | No open MUST deviation at Medium or above | pass | docs/audits/2026-12-30 (standard v2.153.1): 0 High, 0 Medium, 4 Low, 1 Info |
| releasing-§2.B18 | The log can explain a bug; no unsafe debug line | pass | `holds --step debug` prints `holds`; docs/debug-coverage/2026-12-30/03_FIX_LIST.md has three rows and none blocks (W7) |
| releasing-§2.W1 | Older smoke debt | warn | 14 blank: WINDOW-5, IS-16, IS-21, IS-25, IS-29 to IS-38 |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | 0 medium bugs, 0 low, 1 enhancement: #1 Item Search on Retail: find an equivalent data source |
| releasing-§2.W3 | Screenshots older than the look | warn | the newest commit under media/screenshots/ is 6f3f98a (2026-12-27); later commits change what a player sees (listed below). Showcase: captured at 2b36208 (2026-12-25), 42 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players` false: 91 player files changed |
| releasing-§2.W5 | Seed lists against the current build | n/a | no docs/validate-seeds.md; the addon ships no seed list |
| releasing-§2.W6 | Open MUST deviations graded Low | warn | 3: IS-28, a shift-click can open the chat box from addon code (core/Compat.lua:189-192), which smoke IS-38 decides; IS-56, a stale load-order comment (SearchMaster.toc:74-75); IS-57, a test that checks real time (tests/test_recipe_idle.lua:100-101) |
| releasing-§2.W7 | Noisy debug output, small gaps | warn | 3 open rows, all missing detail, no noise: DC-18 (modules/ItemSearchKey.lua:161), DC-19 (modules/NPCSearch.lua:123), DC-20 for LibKa0s (libs/LibKa0s/ForeverDBStore.lua:112). Counts from the same bundle: 63 lines in a normal session, 1 in the steady-state passes, 53 in the report |

Verdict: blocked by B4, B8, B13, B15, B16, and by 30 open questions that change files, one of which (`BLIND:tests/test_npc_test_mode.lua`) blocks the release by itself: `IS-53`, `LIB:ForeverDB:RecipeTaught`, `STD:docs/automated-tests/README.md:evaluated by bump-version`, `IS-56`, `IS-57`, `SETTINGS:gap:settings/Pages.lua:page-defaults`, `SETTINGS:gap:settings/ItemSearchArrowRows.lua:arrow-opacity`, `SETTINGS:gap:modules/ItemSearchGrid.lua:bar-texture`, `SETTINGS:gap:docs/settings-panel.md:fixed-by-design`, `SETTINGS:move:Items/Badge`, `SETTINGS:move:Items/Contents`, `SETTINGS:move:Creatures/Contents`, `SETTINGS:move:Creatures/Search Master window`, `SETTINGS:words:all/defaults`, `SETTINGS:words:General/Master controls`, `SETTINGS:words:all/page-defaults`, `SETTINGS:words:Items/Item tooltip`, `SETTINGS:words:Items/Contents`, `SETTINGS:words:Items/Badge`, `SETTINGS:words:Items/Search Master window`, `SETTINGS:words:Items/Waypoints`, `SETTINGS:words:Keep or Sell/Prices`, `SETTINGS:words:Creatures/General`, `SETTINGS:words:Creatures/Contents`, `DEBUG:missing:modules/ItemSearchKey.lua:Press`, `DEBUG:missing:modules/NPCSearch.lua:finish`, `DOCS:modules/ItemSearchTabs.lua:ForeverDB names no trainer for a recipe`, `DOCS:core/CompatSearch.lua:the tooltip hook and TomTom`, `README:Keep the search indexes`, `BLIND:tests/test_npc_test_mode.lua`

The fetched list holds B1 to B18 and W1 to W7. Every id matches the command's description; none is retired or stale.

## B4: the commit gate, run at 07c242a

Through `ka0s-bounded`, the suite under `KA0S_KIT_CLIENT=forever`:

- `lua tests/run.lua`: 1066 passed, 0 failed, 1 skipped, 1067 total
- `lua tests/run.lua --jobs auto`: the same totals, 16 shards
- `luacheck .`: 0 warnings / 0 errors in 160 files

The battery's trial is the tests step's of today; it was not repeated here. One case can still turn this gate red on a busy
machine: tests/test_recipe_idle.lua:100 checks real time (`IS-57`). It passed in both runs here and failed in some
earlier runs of this chain.

## B8: smoke checks new since the tag, not cleared

- WINDOW-27 (docs/smoke-tests.md:204), blank: new since the tag. Test mode's merged crates and unknown skill.
- IS-78 (docs/smoke-tests.md:689), blank: new since the tag. A chest's chance over all its kinds.
- NS-TM-10 (docs/smoke-tests.md:1295), blank: new since the tag. Test mode's other rough worths.
- PANEL-7 (docs/smoke-tests.md:1883), blank: new since the tag. Tool window scale names this addon's windows.
- DIAG-15 (docs/smoke-tests.md:1974), blank: new since the tag. A held creature hover writes its quest once.

The other 29 are cleared.

## B11: the hot-path changes since 2.2.0-release

- modules/ItemSearchTip.lua: `onTooltip` (:1403) paints through `IST.Paint` (:1351) and `paintHead` (:1286). A thin drop now
  reads as a count.
- modules/NPCSearchTip.lua: `onUnit` (:730) paints the creature block; `worthLines` (:383) writes two rows, the "about"
  mark and the reason for it.
- modules/ItemSearchModel.lua, NPCSearchModel.lua, ItemSearchTipFonts.lua and the two tip caches: the figures, sizes and
  cached lines those fills use. modules/ItemSearchVerdict.lua: `IVD.PeekJudge` (:857), the verdict read behind the badge.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `B:Header` (:520) and `B:Gap` (:499), called on each fill. The vendored
  Verdict files changed too, and the badge rests on them.

Commits after the waiver that touch these files: e98030a, 4b6cfb3, fb7818e, a7a5e39, d4196de, 8a2c663, b7ce102.

Not hot paths: core/DebugTiming.lua's `OnUpdate` (:241) is the debug log's long-frame watch, set only while debug logging
is on and the addon is running, and cleared otherwise (`T.Watch`, :233). No other changed file, vendored or not, has a
hot-path marker in its diff.

## B13: doc drift

`holds --step docs` prints `holds`, and since the docs step's commit, 7aaa8fe, only README.md and the attempt file changed.
Run again here: docs/test-cases.md equals a fresh `--list`; paths and line numbers cited in the live docs and the addon's
files; and a scan for exported names nothing uses. No finding beyond these four, each asked and unanswered:

- `DOCS:modules/ItemSearchTabs.lua:ForeverDB names no trainer for a recipe` (modules/ItemSearchTabs.lua:38), a stale comment.
- `DOCS:core/CompatSearch.lua:the tooltip hook and TomTom` (core/CompatSearch.lua:6 and core/Compat.lua:5), two stale file headers.
- `STD:docs/automated-tests/README.md:evaluated by bump-version` (docs/automated-tests/README.md:22), names the wrong command.
- `IS-56` (SearchMaster.toc:74-75), a stale load-order comment. The audit found it; it is the same kind of finding.

## B16: the README check (read-only)

- Finding: README.md:176, `README:Keep the search indexes`.
- Pass: H1, badge row and links (Tests 1066/1066, Forever 1.60.1), clients sentence, section order, no numbered list, no
  library inventory, FAQ and Troubleshooting tables, Reporting a bug, Issues, Version History (top row 2.2.0 = the TOC),
  Credits last.
- Usage, in words: Getting started 208, The keep-or-sell badge 125, The Search Master window 247, Waypoints and the window's
  frame 163, Creatures 187, Creature drops 175, Wowhead links 77, Test mode and looks 196, the configuration line 29
  (README.md:167). Total 1407 (target about 1250, cap 1500).

## B17 and W6: the audit's rows, read at HEAD

- No row is closed by a commit since the audit (`audit.claimed` is empty).
- Open, MUST, Low: IS-28, IS-56, IS-57. Each was read at HEAD at the lines the table names, and each still stands.
- Not a MUST: IS-53 (Low), IS-23 (Info).

## W1: older smoke checks, blank

WINDOW-5 :81, IS-16 :272, IS-21 :303, IS-25 :330, IS-29 :364, IS-30 :375, IS-31 :386, IS-32 :392, IS-33 :398, IS-34 :404, IS-35 :408, IS-36 :415, IS-37 :420, IS-38 :425 (docs/smoke-tests.md)

## W3: commits newer than the screenshots that change what a player sees

- Tooltips: 3c19604 (one header), a742331 (Vendor worth and Auction worth, section icons off), d8ea6a7 (gaps),
  35a2412 ("1 spawn"), fb7818e (thin drops as counts, "about"), a7a5e39 (chance text).
- Window: 8c3778c ("1 spawn"), fb7818e and a7a5e39 again. Settings: e98030a (Tool window scale).
