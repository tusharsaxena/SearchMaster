# 02 — Deviations: Ka0s Search Master (2026-12-31)

Measured against standard **v2.153.1**, tree `a3934f4`. Grades are impact, not rule strength.
Evidence ids (`E-...`) are in `03_EVIDENCE.md`.

**Verdict: minor deviations.** Nothing graded High or Medium, so nothing here blocks the release by its grade
(`releasing-§2.B17`). IS-59 still matters to the release: it makes the performance suite fail, and the release needs that
suite to pass (`automated-tests-§3`).

## Tally

Basis: the headline counts roots only. There are no `derived from` dependents this time, so both totals are
the same. Recorded deviations and the ungraded items at the end count nowhere.

| Basis | High | Medium | Low | Info | Total |
|---|---:|---:|---:|---:|---:|
| **Headline (roots only)** | 0 | 0 | 4 | 1 | **5** |
| Including `derived from` dependents | 0 | 0 | 4 | 1 | **5** |
| **MUST failures, roots only** | 0 | 0 | 3 | 0 | **3** |
| MUST failures, including dependents | 0 | 0 | 3 | 0 | **3** |

## Recorded deviations (ratified, not counted)

The five rows of `docs/ARCHITECTURE.md` `## Documented deviations`; no trigger was seen to have fired.

| Rule | What |
|---|---|
| `launcher-§6` | The Search Master key's one-time default, Ctrl-Alt-S, and its label |
| `launcher-§6` | The Wowhead key's one-time default, Ctrl-Alt-W |
| `options-ui-§16` | The badge's per-verdict colors beside its size-only font rows |
| `standalone-windows` | The Wowhead Link window has no settings gear |
| `standalone-windows` | The Wowhead Link window keeps a Close button on its bottom edge |

## Root deviations

| ID | Rule | Grade | MUST? | Description | Fix direction |
|---|---|---|---|---|---|
| IS-58 | `options-ui-§32` (item 5 of a row's definition, and *Its parent, if it depends on one*), `options-ui-§21`; anti-pattern #146 | Low | MUST | New. On Items > Contents and Creatures > Contents, the section checkboxes gray out while the tooltip block is off, but their tooltips do not say why. The settings rows behind them do carry the "Needs Add Search Master to item tooltips" sentence; the addon draws these boxes itself, and `SL.TipOf` (`settings/SectionList.lua:151-155`) adds only the default. E-2 | Add the row's "Needs ..." sentence after the default |
| IS-59 | `performance-§9` (*MUST assert only on deterministic quantities*) | Low | MUST | New. The performance suite fails in all six runs of this tree, on the `npcWindowShowWorld` limit of 225,000 bytes a show (`tests/perf.lua:715`). **The addon did not get heavier:** what one show really allocates is 1,915,909 bytes in every run, the same as at the last audit. The check reads how much memory is left over after 50 shows, which depends on when Lua cleans up; it read anywhere from 315,331 to 730,174 for the same code. E-3 | Judge the show on what it allocates with the cleanup stopped, as the checks beside it already do |
| IS-53 | `performance-§10` (*A disposition is a decision with a shelf life*; anti-pattern #53) | Low | no | Recurs; the owner answered "leave" for this release. The six files are as they were, except `tests/test_item_search_window.lua` (1455 to 1485 lines, 15 under the cap). `modules/ItemSearchTip.lua` has 18 left. E-4 | Split after this release, before more features |
| IS-28 | `events-frames-taint-§10` (anti-pattern #131) | Low | MUST | Recurs. With no chat box open, a row's shift-click calls Blizzard's `ChatFrameUtil.OpenChat` from addon code (`core/Compat.lua:189-192`). Whether that harms a later protected chat command is **not known**: smoke IS-38 was written to answer it and has no result. E-5 | The owner runs smoke IS-38; code changes only if it shows a block |
| IS-23 | `automated-tests-§4` | Info | no | Recurs. The newest test record measured `1dc579f`, 117 commits behind HEAD. The checkpoint is the release, so this is not a failure. E-6 | The release run refreshes it |

## Not graded

- **Time budgets went over now and then on a loaded machine:** `npcIndexStep` in several runs, two others once each. All
  bytes and call counts were steady. Run them on a quiet machine at the release (E-3).
- **For LibKa0s, not this addon:** `/sm perf` answers "perf stopped, addon active" while the addon is disabled
  (`libs/LibKa0s/PerfCommands.lua:206-207`). It describes the perf test's own pause, but it reads as wrong.
- **Two answered questions are still to be carried out** by their own steps: a comment in
  `tests/test_item_search_tabs.lua` and a README line on recipe trainers. Not filed again.
- **Seven more files are above 1000 lines**, none past the trigger its watch-list row names. New rows are written
  by the release run (E-4).
- **Issue #12** (QuestieDB) is closed `state:will-not-do`. It declines a feature, not a rule, so no register row is owed.
- **Smoke rows with a blank Result:** 32, listed in E-7. The owner's to run.
