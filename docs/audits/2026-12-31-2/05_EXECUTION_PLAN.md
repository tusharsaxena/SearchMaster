# 05 — Execution plan: Ka0s Search Master (2026-12-31, second run)

Gate after every step: `KA0S_KIT_CLIENT=forever lua tests/run.lua` with 0 failed, and
`~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` at 0/0. When a test is added, regenerate `docs/test-cases.md` and the
README Tests badge with it. A fix commit's subject starts with the row's id.

Counts, as in `02_DEVIATIONS.md`: **5 roots** (Low 4, Info 1), no dependents; **3 MUST failures**, all Low.

## Small and safe

- [ ] **P1 (IS-60)** Make step 6 of `tests/test_disabled.lua` assert that no handler was reached, and correct its comment.
      Done when it fails with `addon:UnregisterAllEvents()` taken out and passes with it back.
- [ ] **P2 (IS-58)** Add the "Needs ..." sentence to the section boxes' tooltips on both pages, with a test.

## Later

- [ ] **P3 (IS-53)** Split the six files before new features land in them. Left out of this release by the owner.

## The owner, in game

- [ ] **P4 (IS-28)** Run smoke IS-38 on WoW Forever and record the result. Code changes only if it shows a block.

## At the release

- [ ] **P5 (IS-23)** The release run writes a fresh test record, on a quiet machine for the time budgets.
