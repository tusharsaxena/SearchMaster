# 05 — Execution plan: Ka0s Search Master (2026-12-30)

Gate after every step: `KA0S_KIT_CLIENT=forever lua tests/run.lua` with 0 failed, and
`~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` at 0/0. When a test is added, regenerate
`docs/test-cases.md` and the README Tests badge with it. A fix commit's subject starts with the row's id.

Counts, as in `02_DEVIATIONS.md`: **5 roots** (Low 4, Info 1), no dependents; **3 MUST failures**, all Low.
Nothing here blocks the release (`releasing-§2.B17`).

## Small and safe

- [ ] **P1 (IS-56)** Correct the comment at `SearchMaster.toc:74-75`.

- [ ] **P5 (IS-57)** Drop the two real-clock checks at `tests/test_recipe_idle.lua:100-101`. Best done before the
      release's test run, which they can fail at random.

## Later

- [ ] **P2 (IS-53)** Split the six files, in the order of `04_TECHNICAL_DESIGN.md`, before new features land in them.

## The owner, in game

- [ ] **P3 (IS-28)** Run smoke IS-38 on WoW Forever and record the result. Code changes only if it shows a block.

## At the release

- [ ] **P4 (IS-23)** The release run writes a fresh test record, with the sixth file's watch-list row under IS-53.
