# Test and sim mode re-look, 2026-12-31 (third): inventory

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.2.0), the `sim` step of the pre-release run,
at 75e24e1. Read-only on addon code.

- **Standard:** v2.154.0, its remote `master` at e0d5927, the same commit the last bundle was checked against. The rules
  on test mode and on the release re-look were read again; the neighboring sections were not.
- **Vendored library:** LibKa0s v1.152.0, unchanged. No simulator (owner ruling R7), so the Sim major's contract does
  not bind.
- **Clients:** WoW Forever only: one column.
- **Base:** `docs/test-sim/2026-12-31-2/`. Its inventory, and the ones it builds on, stand for everything drawn then.
  This re-look covers 9475515..75e24e1, read as a diff.

## 1.1 What the addon draws that changed since the last re-look

Nothing in the window, the tooltips or test mode. `modules/`, `defaults/`, `locales/` and the TOC did not change.
What did:

| Change (commit) | On screen in test mode |
|---|---|
| A gray section box's hover text names the switch it needs (e990feb; `settings/SectionList.lua`) | No: a settings page |
| The two quest lists' hover text says what each does (eed4b89; `settings/CreatureRows.lua`, `settings/CreaturePage.lua`) | No: a settings page |
| A debug line when the first-run skin picker opens, waits or stays away (08b5d4d; `core/SkinSetup.lua`) | No: the debug console. The picker still starts test mode as its preview; the line is written on the way in |
| Suite changes (3ad394b and the commits above) and a comment (eb94b77) | No: test code |

## 1.2 Inventory of test and sim data

- **A. Test mode.** `modules/TestMode.lua` and `modules/TestModeCreatures.lua`, unchanged since f8a88a8. Fixed tables,
  no randomness, nothing stored.
- **B to D.** No unlock preview, no simulator, no one-shot preview.
- **E. Sample people.** None: every sample is a creature, object or quest.
- **F. Suites.** `tests/test_test_mode.lua` and `tests/test_npc_test_mode.lua`, unchanged. The new DC-21 case in
  `tests/test_debug_trace.lua` also asserts that the picker still starts test mode.
- **G. Smoke rows.** WINDOW-7 to WINDOW-28, NS-TM-1 to NS-TM-10. None was added or changed. WINDOW-28 is still pending.
- **H. Docs.** `docs/scope.md`, `docs/testing.md`, both module headers, the README's *Test mode and looks*.

## 1.4 The client split

Forever only. No game-content id was added, and the TOC's Interface number did not change.

## 1.5 Secret values and combat

Forever has no secret values. Test mode still ends at combat start (`test_test_mode`, COMBAT-1).

## 1.7 The baseline

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 160 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4` | 1081 passed, 0 failed, 1 skipped |

The performance scenarios were not run: no addon code changes in this step.
