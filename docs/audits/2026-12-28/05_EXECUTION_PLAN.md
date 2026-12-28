# 05 — Execution plan: Ka0s Search Master (2026-12-28)

Gate after every step: `KA0S_KIT_CLIENT=forever lua tests/run.lua` with 0 failed, and
`~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` at 0/0. When a test is added, regenerate
`docs/test-cases.md` and the README Tests badge with it. A fix commit's subject starts with the row's id.

Counts, as in `02_DEVIATIONS.md`: **11 roots** (Medium 1, Low 9, Info 1), **12 with the dependent**;
**10 MUST failures** among the roots, 11 with the dependent.

## Before the release

- [ ] **P1 (IS-47, IS-47.1)** Write the step 4 `OnUpdate` case, see it red, then stop the hitch watch on
      stand-down. The only row here that blocks by its grade (`releasing-§2.B17`).
- [ ] **P2 (IS-48)** Hoist the list out of the loop header. Check: the complexity suite passes with 0 blind
      files. The release's test gate needs it.

## Small and safe

- [ ] **P3 (IS-49)** Name the Wowhead window's strata and level in `C.LAYERS`.
- [ ] **P4 (IS-50)** Register row for the missing gear, or the gear.
- [ ] **P5 (IS-51)** Register row for the bottom Close, or remove it.
- [ ] **P6 (IS-52)** Add "Default: off." to *Show section icons*, with its locale key.
- [ ] **P7 (IS-53)** Point the five watch-list rows at IS-53 with an owner.
- [ ] **P8 (IS-54)** Add the missing surfaces and the third key button to `tests/test_disabled.lua`.
- [ ] **P9 (IS-55)** Correct the four stale statements.

## Later

- [ ] **P10 (IS-53)** Split the five files, `modules/ItemSearchTip.lua` first, before new work lands in them.

## The owner, in game

- [ ] **P11 (IS-28)** Run smoke IS-38 on WoW Forever and record the result. Code changes only if it shows a block.

## At the release

- [ ] **P12 (IS-23)** The release run writes a fresh test record.
