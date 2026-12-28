# Test and sim mode re-look, 2026-12-28: plan and ledger

Phase 2b, run at once with `release`: the owner's ruling of 2026-12-28 is the approval. Files 01 to 03 are frozen; only
the ledger moves.

## Decided here, by the recommendation

1. **TS-1 to TS-5:** taken. All are test data, suites, smoke rows and docs.
2. **TS-6 and TS-7:** left, and saved as questions in `docs/pre-release-checklist/attempt.json`.
3. **WINDOW-17's Result is cleared,** because its steps changed. No smoke row was marked.

## The gate after the fixes

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 156 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs auto` | 991 passed, 0 failed, 1 skipped |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/perf.lua`, on its own | exit 0, every budget ok |

The three new cases were run first against the old data and failed as their `-- red under:` comments say.

## Ledger

| Row | What | Status | Commit |
|---|---|---|---|
| TS-1 | Worth per kill's three states | Done | TS4-1 + TS4-2 + TS4-3 + TS4-4 + TS4-5 |
| TS-2 | A losing auction price on Ruined Pelt | Done | same commit |
| TS-3 | The rares' spots | Done | same commit |
| TS-4 | WINDOW-17 reworded, WINDOW-26 and NS-TM-8 added, all with a blank Result | Done | same commit |
| TS-5 | Docs | Done | same commit |
| TS-6 | "1 spawns" | Left, a question | |
| TS-7 | The verdict's gear and collectible parts | Left, a question | |
