# 02 — Deviations: Ka0s Search Master (2026-12-30)

Measured against standard **v2.153.1**, tree `a0153e9`. Grades are impact, not rule strength.
Evidence ids (`E-...`) are in `03_EVIDENCE.md`.

**Verdict: minor deviations.** Nothing graded High or Medium. Nothing here blocks the release by its grade, but IS-57 can
turn the test gate red at random on a busy machine.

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
| `standalone-windows` | The Wowhead Link window has no settings gear (was IS-50) |
| `standalone-windows` | The Wowhead Link window keeps a Close button on its bottom edge (was IS-51) |

## Root deviations

| ID | Rule | Grade | MUST? | Description | Fix direction |
|---|---|---|---|---|---|
| IS-56 | `toc-file-§5` (*A line whose position is load-bearing MUST carry a comment ... which ordered table and what must come first*) | Low | MUST | New. `SearchMaster.toc:74-75` says `core\AnnounceSetup.lua`'s stand-up step "is the first in NS.STAND_UP". Since the IS-47 fix, `core\DebugTiming.lua` (`SearchMaster.toc:69`) adds its step earlier. The order is still right, because that step queues no job; only the comment is wrong. The same comment in `core/AnnounceSetup.lua:16-18` was corrected and this one was not. E-2 | Reword the comment |
| IS-57 | `testing-§7` (*MUST NOT assert on wall-clock time*), `performance-§9` | Low | MUST | New to an audit; in the code since 2026-12-23. `tests/test_recipe_idle.lua:100-101` checks real milliseconds: the largest recipe-index step against twice its 5 ms budget. The one allowed exception is the kit's budget check in `tests/perf.lua`, which already covers this step (`recipeIndexStep`). It failed in one of six full runs of the suite today on a loaded machine, with no code change. E-8 | Drop the two timing checks from the suite; `tests/perf.lua` keeps them |
| IS-53 | `performance-§10` (*A disposition is a decision with a shelf life*; anti-pattern #53) | Low | no | Recurs, narrower. The MUST is met: the five rows name this ID and its owner. The work it tracks is still owed. The rows say each split comes "before the next feature in this file", and SearchMaster#21 has since landed in three of the five (`modules/ItemSearchTip.lua`, `modules/ItemSearchModel.lua`, `tests/test_item_search_tip.lua`). A sixth file, `tests/test_npc_search_tip.lua`, is now 1433 lines, past the 1400 at which its own row says to split it. `modules/ItemSearchTip.lua` has 18 lines left before the 1500 cap. E-3 | Split after this release, before more features; the tests and `ItemSearchTip.lua` first |
| IS-28 | `events-frames-taint-§10` (anti-pattern #131) | Low | MUST | Recurs. With no chat box open, a row's shift-click calls Blizzard's `ChatFrameUtil.OpenChat` from addon code (`core/Compat.lua:189-192`). Whether that harms a later protected chat command is **not known**: smoke IS-38 was written to answer it and has no result. E-4 | The owner runs smoke IS-38; code changes only if it shows a block |
| IS-23 | `automated-tests-§4` | Info | no | Recurs. The newest test record measured `1dc579f`, 87 commits behind HEAD. The checkpoint is the release, so this is not a failure. E-5 | The release run refreshes it |

## Not graded

- **`docs/automated-tests/README.md:22`** says `/dev-copilot:bump-version` judges the release gate, which the
  standard changed in v2.151.0 (`automated-tests-§3`). The standard step of this same release chain has already
  asked the owner about it, so it is not filed a second time here.
- **Settings coverage and panel review** (`options-ui-§25`, `§27`, `§31`): no `docs/settings/` or
  `docs/settings-coverage/` bundle exists, so the per-addon commencement has not started. Coverage items,
  not findings.
- **Seven more files are above 1000 lines**, each with no watch-list row yet or not past the trigger its row names. New
  rows are written by the release run (E-3).
- **Issue #12** (QuestieDB) is closed `state:will-not-do`. It declines a feature, not a rule, so no register row is owed.
- **Smoke rows with a blank Result:** 17, listed in `03_EVIDENCE.md` E-7. The owner's to run.
