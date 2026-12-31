# 02 — Deviations: Ka0s Search Master (2026-12-31, second run)

Measured against standard **v2.154.0**, tree `a08b915`. Grades are impact, not rule strength. Evidence ids (`E-...`) are
in `03_EVIDENCE.md`.

**Verdict: minor deviations.** Nothing is graded High or Medium, so nothing here blocks the release (`releasing-§2.B17`).

## Tally

Basis: the headline counts roots only. There are no `derived from` dependents, so both totals are the same. Recorded
deviations and the ungraded items at the end count nowhere.

| Basis | High | Medium | Low | Info | Total |
|---|---:|---:|---:|---:|---:|
| **Headline (roots only)** | 0 | 0 | 4 | 1 | **5** |
| Including `derived from` dependents | 0 | 0 | 4 | 1 | **5** |
| **MUST failures, roots only** | 0 | 0 | 3 | 0 | **3** |
| MUST failures, including dependents | 0 | 0 | 3 | 0 | **3** |

## Recorded deviations (ratified, not counted)

The five rows of `docs/ARCHITECTURE.md` `## Documented deviations`; no trigger was seen to have fired, and v2.154.0
changed none of the rules they cite.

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
| IS-60 | `slash-commands-§7` (*The conformance test every addon ships*: step 6 names the mutation that reddens it), `testing-§12` | Low | MUST | New here; the test is older. The check that a disabled Search Master stays quiet when game events fire cannot fail. Its comment says it goes red when the events are left registered; it stays green under that very change, and even when disabling does nothing but hide the main window. **The addon itself is fine:** a separate probe found it quiet (E-1), and other steps of the same suite do catch both changes. E-2 | Assert that each event reached no handler while disabled, and correct the comment |
| IS-58 | `options-ui-§32` (item 5 of a row's definition, and *Its parent, if it depends on one*), `options-ui-§21`; anti-pattern #146 | Low | MUST | Recurs. On Items > Contents and Creatures > Contents, the section checkboxes gray out while the tooltip block is off, but their tooltips do not say why. The settings rows behind them do carry the "Needs ..." sentence; the addon draws these boxes itself, and `SL.TipOf` (`settings/SectionList.lua:154`) adds only the default. E-4 | Add the row's "Needs ..." sentence after the default |
| IS-53 | `performance-§10` (*A disposition is a decision with a shelf life*; anti-pattern #53) | Low | no | Recurs, unchanged since this morning; the owner answered "leave" for this release. `tests/test_item_search_window.lua` is 15 lines under the cap, `modules/ItemSearchTip.lua` 18. E-6 | Split after this release, before more features |
| IS-28 | `events-frames-taint-§10` (anti-pattern #131) | Low | MUST | Recurs. With no chat box open, a row's shift-click calls Blizzard's `ChatFrameUtil.OpenChat` from addon code (`core/Compat.lua:189-192`). Whether that harms a later protected chat command is **not known**: smoke IS-38 was written to answer it and has no result. E-7 | The owner runs smoke IS-38; code changes only if it shows a block |
| IS-23 | `automated-tests-§4` | Info | no | Recurs. The newest test record measured `1dc579f`, 119 commits behind HEAD. The checkpoint is the release, so this is not a failure. E-8 | The release run refreshes it |

## Not graded

- **One time budget was missed in one run of three**, on a machine with a load average of 11: `npcIndexStep`, 10.2 ms
  against 10. All bytes and call counts were steady. Run them on a quiet machine at the release.
- **Two paragraphs of `docs/performance.md` (`:459` and `:555`) still give the old 225,000-byte limit.** The newer section
  at `:1248` says what replaced it. For the docs step.
- **For LibKa0s, not this addon:** `/sm perf` answers "perf stopped, addon active" while the addon is disabled.
- **Two answered questions are still to be carried out** by their own steps: a comment in
  `tests/test_item_search_tabs.lua` and a README line on recipe trainers.
- **Issue #12** (QuestieDB) is closed `state:will-not-do`. It declines a feature, not a rule, so no register row is owed.
- **Smoke rows with a blank Result:** 32, listed in E-9. The owner's to run.
