# Test and sim mode re-look, 2026-12-31: plan and ledger

Phase 2b, run at once with `release`: the owner's ruling of 2026-12-28 is the approval. Files 01 to 03 are frozen; only
the ledger moves.

## Decided here, by the recommendation

1. **TS-1 to TS-4:** taken. All are test data, a suite case, a smoke row and docs.
2. **D9:** left, as the owner answered. No new question.
3. **No smoke row was marked.** WINDOW-28 is new, with a blank Result.

## The gate after the fixes

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 160 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4`, and `--jobs 1` | 1081 passed, 0 failed, 1 skipped |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/perf.lua` | exit 0, every budget ok |

The new case was run first against the old data and failed there, at TS-1's count.

## Ledger

| Row | What | Status | Commit |
|---|---|---|---|
| TS-1 | More trainers than the hover lists | Done | TS-1 + TS-2 + TS-3 + TS-4 |
| TS-2 | A trainer with no place | Done | same commit |
| TS-3 | The other side's trainer alone | Done | same commit |
| TS-4 | Docs | Done | same commit |
