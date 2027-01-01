# SearchMaster: release checklist, 2027-01-02

HEAD 4fbcabfe on master. Moment: after-bump. Standard v2.154.0. Carried rows speak of the commit they were read at, and their lists are in the ready record: `git show e43fdf7b^:docs/pre-release-checklist/2027-01-02/01_CHECKLIST.md`.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty; on master; HEAD and origin/master are both 4fbcabfe after `git fetch` |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | carried from the ready record of 2027-01-02: CLAUDE.md:51 v1.152.0 = newest remote tag v1.152.0; the two payload cases (libs/LibKa0s and tests/_kit against that release) are in the suite that passed at 54f2a7a (B4) |
| releasing-§2.B3 | Standard reference current | pass | carried from the ready record of 2027-01-02: three places present (SearchMaster.toc:14, README.md:7, CLAUDE.md:4); docs/forever-quirks.md stamped v2.154.0 = current |
| releasing-§2.B4 | Four-suite battery | pass | The gate on this tree, in a clone (e43fdf7b, the same tree as HEAD): Total: 0 warnings / 0 errors in 160 files; 1081 passed, 0 failed, 1 skipped, 1082 total (4 shards). The battery docs/automated-tests/20270101-041142 for 2.3.0 still covers it (`holds --step tests` prints `holds`) |
| releasing-§2.B5 | Interface numbers current | pass | carried from the ready record of 2027-01-02: SearchMaster.toc:1-3 `16001`, `AllowLoadGameType: camelot`, `ExcludeLoadGameType: standard`, the roster's Forever-only shape; 16001 = clients-§1's table and `forever=16001`, passed by the chain; `badges_match` true. No Retail slot, so `retail=120107` does not apply |
| releasing-§2.B6 | Quirks catalogs current | pass | carried from the ready record of 2027-01-02: docs/forever-quirks.md present, stamped v2.154.0; no docs/midnight-quirks.md, none expected |
| releasing-§2.B7 | Loads clean on each client | n/a | carried from the ready record of 2027-01-02: roster Clients `forever`, not dual-client |
| releasing-§2.B8 | No smoke debt since the last release | pass | carried from the ready record of 2027-01-02: `smoke.blocking` is empty: all 55 checks new since the tag are cleared, 20 of them by fd46ce4 on the owner's word of 2027-01-01 (listed below) |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/SearchMaster --state open --label bug` with `severity:critical`, then `severity:high`: both list nothing |
| releasing-§2.B10 | Changed schema has an upgrade test | n/a | carried from the ready record of 2027-01-02: NS.SCHEMA_VERSION 6 at the tag and at HEAD (core/Database.lua:6); no migration or database file changed |
| releasing-§2.B11 | Changed hot paths have a fresh capture | block (waived by the owner 2026-12-28: "skip perf capture for now"; the capture is still to be taken) | carried from the ready record of 2027-01-02: both tooltip fills changed after the newest capture (docs/perf-analysis/20261210-122253, committed 2026-12-10, before the tag); handlers listed below |
| releasing-§2.B12 | Version named everywhere | pass | `SearchMaster.toc` and the README Version History top row (2027-01-02) say 2.3.0, and so does `core/Namespace.lua:10` |
| releasing-§2.B13 | No doc drift outside the README | pass | Only the files changed since the ready record were looked at, 5 of them: each change is the version number (and its release date), the README row. None misstates the code |
| releasing-§2.B14 | CurseForge page matches the repo | pass | The live project, read on authors.curseforge.com after the last save, against master at 4fbcabfe: all 19 fields `same` (`preview` false) |
| releasing-§2.B15 | Test and sim data re-looked at | pass | carried from the ready record of 2027-01-02: docs/automated-tests/20270101-041142/ANALYSIS.md, `## Preview and simulation data`: Deferred, for P2 row D9 only (`SIM:2026-12-09:TS-8`, the owner's `leave`). docs/test-sim/2026-12-31-3/03_FIX_LIST.md has no P1 row |
| releasing-§2.B16 | README passes wow-readme check | pass | carried from the ready record of 2027-01-02: No finding. Its changed lines were read against the code. 237 lines, Usage 1465 words (cap 1500), no sub-section over 300 |
| releasing-§2.B17 | No open MUST deviation at Medium or above | pass | carried from the ready record of 2027-01-02: docs/audits/2026-12-31-2 (standard v2.154.0): 0 High, 0 Medium, 4 Low, 1 Info. IS-58 and IS-60 are closed (below) |
| releasing-§2.B18 | The log can explain a bug; no unsafe debug line | pass | carried from the ready record of 2027-01-02: `holds --step debug` prints `holds`; docs/debug-coverage/2026-12-31-3/03_FIX_LIST.md says nothing to fix |
| releasing-§2.W1 | Older smoke debt | warn | carried from the ready record of 2027-01-02: 15 blank, listed below |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | carried from the ready record of 2027-01-02: 0 medium bugs, 0 low, 1 enhancement: #1 Item Search on Retail: find an equivalent data source |
| releasing-§2.W3 | Screenshots older than the look | warn | carried from the ready record of 2027-01-02: the newest commit under media/screenshots/ is of 2026-12-27; later commits change what a player sees (listed below). Showcase: captured at 2b36208 (2026-12-25), 56 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | carried from the ready record of 2027-01-02: `pkgmeta.nothing_for_players` false: 101 player files changed |
| releasing-§2.W5 | Seed lists against the current build | n/a | carried from the ready record of 2027-01-02: no docs/validate-seeds.md; the addon ships no seed list |
| releasing-§2.W6 | Open MUST deviations graded Low | warn | carried from the ready record of 2027-01-02: 1: IS-28, a shift-click can open the chat box from addon code (core/Compat.lua:189-192), which smoke IS-38 decides |
| releasing-§2.W7 | Noisy debug output, small gaps | pass | carried from the ready record of 2027-01-02: no open row. Counts from the same bundle: 63 lines in a normal session, 1 in the steady-state passes, 53 in the report |

## B13: the files changed since the ready record

- `README.md`
- `SearchMaster.toc`
- `core/Namespace.lua`
- `tests/wow_mock.lua`
- `tests/wow_mock_search.lua`
