# Test and sim mode re-look, 2026-12-31 (second): inventory

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.2.0), the `sim` step of the pre-release run,
at 9475515. Read-only on addon code.

- **Standard:** v2.154.0, its remote `master` at e0d5927 (the last bundle read v2.153.1, 2a41941). `preview-mode` did
  not change between the two, and was read again. The changes elsewhere are the save box rules
  (standalone-windows, options-ui-§36, anti-pattern #151) and the library's counts. The sections that did not change
  were not read again.
- **Vendored library:** LibKa0s v1.152.0 (v1.151.0 at the last bundle). No simulator (owner ruling R7), so the Sim
  major's contract does not bind.
- **Clients:** WoW Forever only: one column.
- **Base:** `docs/test-sim/2026-12-31/`. Its inventory, and the ones it builds on, stand for everything drawn then.
  This re-look covers f8a88a8..9475515.

## 1.1 What the addon draws that changed since the last re-look

Nothing. `modules/`, `defaults/`, `locales/` and the TOC did not change. What did:

| Change (commit) | On screen in test mode |
|---|---|
| A profile change no longer drops unsaved settings text (4972b31; `core/SearchMaster.lua`, `settings/OptionsSetup.lua`) | No: no setting here is a text box |
| LibKa0s v1.152.0 (4972b31): the settings save box is gone and `W.SaveBox` is rebuilt; no other library file changed | No: the addon calls neither |
| Comments in `core/Compat.lua` and `core/CompatSearch.lua` (43fdf29) | No |
| The window-show ceilings read gross bytes (a08b915; `tests/perf.lua`) | No: test code |

## 1.2 Inventory of test and sim data

- **A. Test mode.** `modules/TestMode.lua` and `modules/TestModeCreatures.lua`, unchanged since f8a88a8. Fixed tables,
  no randomness, nothing stored.
- **B to D.** No unlock preview, no simulator, no one-shot preview.
- **E. Sample people.** None: every sample is a creature, object or quest.
- **F. Suites.** `tests/test_test_mode.lua` and `tests/test_npc_test_mode.lua`, unchanged. One settings case went with
  the save box; it covered no test data.
- **G. Smoke rows.** WINDOW-7 to WINDOW-28, NS-TM-1 to NS-TM-10. None was added or changed. WINDOW-28 is not yet run.
- **H. Docs.** `docs/scope.md`, `docs/testing.md`, both module headers, the README's *Test mode and looks*.

## 1.4 The client split

Forever only. No game-content id was added, and the TOC's Interface number did not change.

## 1.5 Secret values and combat

Forever has no secret values. Test mode still ends at combat start (`test_test_mode`, COMBAT-1).

## 1.7 The baseline

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 160 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4` | 1080 passed, 0 failed, 1 skipped |

The performance scenarios were not run: no addon code changes in this step.
