# 02 — Deviations: Ka0s Search Master (2026-12-28)

Measured against standard **v2.151.0**, tree `64c78f8`. Grades are impact, not rule strength.
Evidence ids (`E-...`) are in `03_EVIDENCE.md`.

**Verdict: minor deviations.** Nothing graded High; one Medium.

## Tally

Basis: the headline counts roots only. The second line adds the one `derived from` dependent. Recorded
deviations and the ungraded items at the end count nowhere.

| Basis | High | Medium | Low | Info | Total |
|---|---:|---:|---:|---:|---:|
| **Headline (roots only)** | 0 | 1 | 9 | 1 | **11** |
| Including `derived from` dependents | 0 | 1 | 10 | 1 | **12** |
| **MUST failures, roots only** | 0 | 1 | 9 | 0 | **10** |
| MUST failures, including dependents | 0 | 1 | 10 | 0 | **11** |

## Recorded deviations (ratified, not counted)

Three rows of `docs/ARCHITECTURE.md` `## Documented deviations`; no trigger was seen to have fired.

| Rule | What | Decided |
|---|---|---|
| `launcher-§6` | The Search Master key's one-time default, Ctrl-Alt-S, and its noun label | 2026-11-27 |
| `launcher-§6` | The Wowhead key's one-time default, Ctrl-Alt-W | 2026-12-19 |
| `options-ui-§16` | The badge's per-verdict colors beside its size-only font row | 2026-11-28, narrowed 2026-12-08 |

## Root deviations

| ID | Rule | Grade | MUST? | Description | Fix direction |
|---|---|---|---|---|---|
| IS-47 | `slash-commands-§7` (*Every timer, ticker and `OnUpdate` is canceled*) | Medium | MUST | The hitch watch's per-frame script is set and cleared only when debug logging is switched (`core/DebugLogSetup.lua:112`, `core/DebugTiming.lua:198`). No stand-down step stops it. With debug logging on, a disabled Search Master still runs it every frame and can still write "long frame" lines. The same holds under the `perf` hold. **Graded Medium** because it is reachable today and is work the player asked to stop; it needs debug logging on, which is off at every login, so its reach is small. E-1 | Stop the watch in a stand-down step, re-arm it on stand-up if debug is on, and never arm it while stood down |
| IS-48 | `automated-tests-§3` (a blind file is complexity not passing) | Low | MUST | `lizard` lists 12 of 13 functions in `tests/test_item_search_head_icons.lua`, so the complexity suite answers `fail`. The cause is the two-line `for ... in ipairs(call(...)) do` header at `:60-61`. No player can reach it, hence Low, but **the release gate needs this suite to pass**. E-2 | Bind the list to a local before the loop |
| IS-49 | `frame-layering-§5` (anti-pattern #99) | Low | MUST | `modules/Wowhead.lua:186` passes the literal `"FULLSCREEN"` and `:374` a bare `+ 2`; the layers table and its stack comment (`core/Constants.lua`, `C.LAYERS`) do not mention the Wowhead Link window. E-3 | Name both values in `C.LAYERS`; no value changes |
| IS-50 | `standalone-windows` (*A companion window carries no settings mark*; anti-pattern #124) | Low | MUST | The Wowhead Link window is built with `companion = true` (`modules/Wowhead.lua:144`) but a key binding opens it over anything in the game (`:26-28`), so it fails the "Owned" test and owes a settings gear or a register row. It has neither. E-4 | Register row, or the gear |
| IS-51 | `standalone-windows` (*Window controls go in the header, never in a footer*; anti-pattern #121) | Low | MUST | The same window has a Close button on its bottom edge (`modules/Wowhead.lua:201-203`) beside the header's close, with no register row. The layout came from the owner's request of 2026-12-22 (`5a4f416`). E-4 | Register row, or remove the button |
| IS-52 | `options-ui-§32` (anti-pattern #146) | Low | MUST | *Show section icons* (`settings/ItemSearchRows.lua:291-292`), added 2026-12-27, so after v2.138.0, has a tooltip that does not end with its default. E-5 | Add "Default: off." |
| IS-53 | `performance-§10` (*A disposition is a decision with a shelf life*; anti-pattern #53) | Low | MUST | Five band rows in `docs/automated-tests/RESULTS.md` (`:204`, `:205`, `:207`, `:209`, `:210`) have stood through four release runs (2.0.0, 2.1.0, 3.0.0, 2.2.0). Three have passed their own split trigger. `modules/ItemSearchTip.lua` is now 1497 of 1500 lines, 45 more than when its row said nothing else should land first. E-6 | Point the rows at this ID with an owner, and split before the next feature |
| IS-54 | `slash-commands-§7` (*The conformance test*, steps 5 and 8) | Low | MUST | `tests/test_disabled.lua:40-43` calls the Search Master window "every addon surface", leaving out the Wowhead Link window and the waypoint arrow; `:348` and `:360` drive two of the three key buttons. The missing disabled cases are tested elsewhere and pass, but no case was found for the Wowhead key under the `perf` hold. E-7 | Add the two surfaces and the third button |
| IS-55 | `documentation-§5` (*keep the doc set in sync with code*) | Low | MUST | Four stale statements: two probe lists leave out P-Q1 (`docs/ARCHITECTURE.md:278`, `docs/forever-quirks.md:324-325`); `docs/forever-quirks.md:327-329` still says a first hover schedules ForeverDB's load; `docs/ARCHITECTURE.md:313` names `docs/investigations/`, which does not exist, and `:314-315` leaves `docs/pre-release-checklist/` out of the list of folders that do. E-8 | Correct the four |
| IS-28 | `events-frames-taint-§10` (anti-pattern #131) | Low | MUST | Recurs. With no chat box open, a row's shift-click calls Blizzard's `ChatFrameUtil.OpenChat` from addon code (`core/Compat.lua:189-192`). Whether that harms a later protected chat command is **not known**: smoke IS-38 was written to answer it and has no result. E-9 | The owner runs smoke IS-38; code changes only if it shows a block |
| IS-23 | `automated-tests-§4` | Info | no | Recurs. The newest test record measured `1dc579f`, 20 commits behind HEAD. The checkpoint is the release, so this is not a failure. E-2 | The release run refreshes it |

## Dependents

| ID | Derived from | Rule | Grade | MUST? | Description |
|---|---|---|---|---|---|
| IS-47.1 | IS-47 | `slash-commands-§7`, conformance step 4 | Low | MUST | `tests/test_disabled.lua:98-113` checks timers only and never looks for a live `OnUpdate`, which is why IS-47 stayed green. |

## Not graded

- **Settings coverage and panel review** (`options-ui-§25`, `§27`, `§31`): no `docs/settings/` or
  `docs/settings-coverage/` bundle exists, so the per-addon commencement has not started. Coverage items,
  not findings.
- **Debug coverage** (`releasing-§2.B18`): there is no `docs/debug-coverage/` bundle. That is for the
  release check to judge.
- **Smoke rows with a blank Result:** 14, listed in `03_EVIDENCE.md` E-10. The owner's to run.
