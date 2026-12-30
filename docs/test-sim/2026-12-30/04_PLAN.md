# Test and sim mode re-look, 2026-12-30: plan and ledger

Phase 2b, run at once with `release`: the owner's ruling of 2026-12-28 is the approval. Files 01 to 03 are frozen; only
the ledger moves.

## Decided here, by the recommendation

1. **TS-1 to TS-6:** taken. All are test data, suites, smoke rows and docs.
2. **D9:** left, as the owner answered. No new question.
3. **WINDOW-8 keeps its Result:** its steps still hold; a note says what the shard, Tigerseye and the potion now list.
   No smoke row was marked.

## The gate after the fixes

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 160 files |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs 4` | 1066 passed, 0 failed, 1 skipped |
| `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/perf.lua` | exit 0, every budget ok |

The five new cases were run first against the old data and failed there.

## Ledger

| Row | What | Status | Commit |
|---|---|---|---|
| TS-1 | A worth on several thin drops | Done | TS-1 + TS-2 + TS-3 + TS-4 + TS-5 + TS-6 |
| TS-2 | A rough auction figure alone | Done | same commit |
| TS-3 | Two crates on one row | Done | same commit |
| TS-4 | A vein of unknown skill | Done | same commit |
| TS-5 | A rough vendor figure alone | Done | same commit |
| TS-6 | Docs | Done | same commit |
