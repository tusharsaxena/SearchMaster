# Analysis — 20270101-041142

- **Addon:** SearchMaster 2.2.0 → 2.3.0 (release run; the version is proposed and not bumped yet)
- **Verdict:** green
- **Commit:** 0fa5c36 (feat/2026-12-30-pre-release)
- **Previous run:** 20261226-134324 (the 2.2.0 release run)

## Headline

**RELEASE GATE PASSED for 2.3.0.** All four suites pass on a clean tree, no function is above CCN 15, and
`lizard` saw every function in every file ([`manifest.json`](manifest.json)). The addon grew by 99 test
cases and four linted files since 2.2.0. Nothing here blocks the release. Five files newly passed 1000
lines, and two are within 18 lines of the 1500 cap; the owner has left their split (IS-53) for after 2.3.0.

The bundle ran under the kit's `forever` profile (`KA0S_KIT_CLIENT=forever`). Search Master is a
Forever-only addon, so there is no Retail run to make (clients-§6).

| Gate | Result | Detail |
|---|---|---|
| Lint | PASS | 0 warnings / 0 errors in 160 files |
| Tests | PASS | 0 failed of 1082 |
| Perf | PASS | 17 scenarios, budgets 82/82 |
| Complexity | PASS | ran; lizard 1.24.0 |
| CCN <= 15 | PASS | 0 functions over 15, max CCN 15 |
| Sighted | PASS | blindFiles 0, crashedFiles 0 |

## Suites

| Suite | Status | Result | Artifact | Moved since 20261226-134324 |
|---|---|---|---|---|
| lint | pass (gates the run and the commit) | 0 warnings / 0 errors in 160 files | [`lint.txt`](lint.txt) | 156 → 160 files |
| tests | pass (gates the run and the commit) | 1081 passed, 1 skipped, 0 failed, 1082 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | 983 → 1082 |
| perf | pass (gates the tag, not the commit) | 17 scenarios, budgets 82/82 | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | same scenarios and check count |
| complexity | pass (gates the tag, not the commit) | see below | [`complexity.txt`](complexity.txt) | bigger, not denser |

| Metric | Value |
|---|---|
| Total NLOC | 41764 |
| Functions | 5414 |
| Avg NLOC / function | 7.2 |
| Avg CCN | 2.7 |
| Max CCN | 15 |
| Avg tokens / function | 73.9 |
| Warnings (CCN > 15) | 0 |
| Warning rate (`Fun Rt` / `nloc Rt`) | 0.00 / 0.00 |
| Files in the 1000–1500 band | 13 |
| Files over the 1500 cap | 0 |
| Blind files (parity mismatch) | 0 |
| Crashed files (lizard raised) | 0 |

The one skipped case is the one the previous run carried: the diagnostics contract's opt-out half, which
does not apply because this addon's report turns logging on. The case above it in
[`tests.txt`](tests.txt) covers what the addon does.

`RESULTS.md` was generated twice. The first copy was lost to a `git checkout` before it was committed, so
the same vendored runner wrote it again, in a scratch clone at 0fa5c36 that replayed this bundle's own perf
output and stamp. Its lint, tests, complexity and test-case files came out byte for byte the same as the
ones here. No file the runner wrote into this bundle was touched.

## What moved

- **lint:** four more files, still 0/0. `.luacheckrc` gained one global, `SearchMasterIndexDB`, and no new
  exclusion.
- **tests:** 99 more cases, with two new suites: `test_debug_trace` and `test_index_store`.
- **perf:** 82 of 82 checks within budget. No scenario's `api/iter` moved, and most `ms/iter` figures are
  lower than last time. The largest ms against its budget: `npcIndexStep` 5.285 of 10, `recipeIndexStep`
  5.069 of 10, `itemShowColdMany` 13.684 of 32, `searchTwoLetters` 11.856 of 32. `npcIndexStep` has missed
  its 10 ms before with other suites running; it ran alone here and used about half. Every check also holds
  counts (bytes, API calls, rows, frames), which do not depend on the machine's speed. The mock client
  understates a frame's cost, so the ms figures alone would prove little about the game.
- **perf, bytes:** `npcIndexBuild` rose from 14192.5 to 38142.9 bytes an iteration, because the one-go
  build now runs the same coroutines as the stepped one (`docs/performance.md`). `npcWindowShowWorld` reads
  392839.9 against 173536.1. That is net growth, which moves with the garbage collector, and since IS-59
  (a08b915) the three window shows are judged on gross bytes. `docs/performance.md` has the figures and the
  new ceilings.
- **complexity:** NLOC 38925 → 41764 and 5029 → 5414 functions. Avg NLOC 7.2, avg CCN 2.7 and max CCN 15
  did not move, so the addon got bigger and not denser. The band went from 8 files to 13.

## Complexity watch list

### Functions `lizard` warned on

| Function | CCN | Location | Disposition |
|---|---|---|---|

None.

### Files by `layout-§1` band

This run's rulings; [`RESULTS.md`](../RESULTS.md) carries them with each file's history.

| Band | File | LOC | Disposition |
|---|---|---|---|
| 1000–1500 (on notice) | `core/CompatSearch.lua` | 1077 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 980 → 1077, the one quest resolver for the map log and both trackers (SM-20A, SM-20B) and the trace of a key press that found nothing (DC-18). Many short guarded client reads, not tangle. No peel now; if it reaches 1250, peel the quest-under-the-pointer reads (`climb`, `blockQuest`, `ellesmereQuest`, `Compat.QuestOfFrame`) into a file of their own |
| 1000–1500 (on notice) | `locales/enUS.lua` | 1006 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 987 → 1006, the wording of this release's new and regrouped settings (SET-04 and its group) and the chance text (SM-21B). Accepted: a flat table of strings with no logic; it grows with the text a player reads |
| 1000–1500 (on notice) | `modules/ItemSearchCells.lua` | 1041 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 981 → 1041, the trainer's row for a recipe (2b37ece) and drops shown as counts (SM-21B). One builder per list, not tangle. No peel now; if it reaches 1250, peel the drop and gathering rows into a file of their own |
| 1000–1500 (on notice) | `modules/ItemSearchModel.lua` | 1236 | At the 2.3.0 release run (`20270101-041142`): 1307 → 1236, down because the source rows and gathering kinds moved to LibKa0s (SM-144), and back under its 1250. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `modules/ItemSearchTip.lua` | 1482 | At the 2.3.0 release run (`20270101-041142`): 1452 → 1482, the shared block header (3c19604) and the small gap (d8ea6a7); 18 under the cap. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `modules/ItemSearchVerdict.lua` | 1090 | At the 2.3.0 release run (`20270101-041142`): 1087 → 1090, under its trigger |
| 1000–1500 (on notice) | `modules/ItemSearchWindow.lua` | 1434 | At the 2.3.0 release run (`20270101-041142`): 1436 → 1434; 66 under the cap. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `modules/NPCSearchModel.lua` | 1267 | At the 2.3.0 release run (`20270101-041142`): 1217 → 1267, thin drops counted closer to a typical rate (SM-21A) and the two worths (a742331); under its trigger |
| 1000–1500 (on notice) | `tests/test_item_search.lua` | 1031 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 997 → 1031, the thin-drop cases (SM-21A) less what moved to the library (SM-144). Case count, not tangle. Split by its own section headings (client reads, load, learner) if it reaches 1250 |
| 1000–1500 (on notice) | `tests/test_item_search_tip.lua` | 1311 | At the 2.3.0 release run (`20270101-041142`): 1286 → 1311. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `tests/test_item_search_verdict.lua` | 1001 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 971 → 1001, one case that no verdict debug line is built while logging is off (8a2c663). Case count, not tangle. Split the breakdown and event cases out if it reaches 1250 |
| 1000–1500 (on notice) | `tests/test_item_search_window.lua` | 1485 | At the 2.3.0 release run (`20270101-041142`): 1455 → 1485; 15 under the cap, the closest of all. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `tests/test_npc_search_tip.lua` | 1433 | At the 2.3.0 release run (`20270101-041142`): 1288 → 1433, the worth section, the counts and the header's cases; **its trigger of 1400 fired**. The sixth file of **IS-53** since the audit of 2026-12-30 (`docs/audits/2026-12-30`; owner: tusharsaxena). The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |

## Preview and simulation data

- **Answer:** Deferred
- **Asked:** 2027-01-01, by `/dev-copilot:wow-pre-release`. Read from `docs/test-sim/2026-12-31-3/`, made
  for this release (0fa5c36).
- **Files reviewed:** test-mode data: `modules/TestMode.lua`, `modules/TestModeCreatures.lua`; suites:
  `tests/test_test_mode.lua`, `tests/test_npc_test_mode.lua`. There is no simulator (owner ruling R7).
- **Commits since the previous release touching them:** 8 (`<since>` is the `2.2.0-release` tag)
- **Note:** The newest look found nothing new to fix and no P1 row is open. The answer is Deferred because
  one P2 row is left for later: **D9** (`SIM:2026-12-09:TS-8`). No canned item is gear or a collectible, so
  the window's verdict never shows those parts in test mode, nor do comparison tooltips. The owner answered
  `leave` on 2026-12-28. Earlier looks for this release did refresh the data: 810f97a, 89ac135 and f8a88a8.

## Actions

1. Split the six files of **IS-53** after 2.3.0 and before their next feature. This release already added
   features to some of them. The tightest are
   `tests/test_item_search_window.lua` (15 lines under the cap) and `modules/ItemSearchTip.lua` (18).
2. **B11** is waived by the owner (2026-12-28): the in-game performance capture is still to be taken.
