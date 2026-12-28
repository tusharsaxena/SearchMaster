# Summary: LibKa0s v1.147.0 -> v1.148.0

- **Base:** v1.147.0, from the provenance line. Per-file minors are in `01_DELTA.md`. Test kit 82 -> 83.
- **For free:** composed rows say their default at the hover; two of the three creature indexes are kept when
  ForeverDB_Full arrives with the same rows.
- **Blockers:** none. The ForeverDB and Recipes stubs gained seven members.
- **Declarations:** icons and forever lines kept. No TOC line and no README credit changed.
- **Adopted:** Tool window scale (`general.toolScale`), in the re-vendor's own commit.
- **Later items:** SM-19A, SM-19B, SM-21A, SM-21B and SM-144. Nothing declined, so no issue was filed.
- **Owed in game:** PANEL-5 and PANEL-6, not run yet.
- **Gate:** `lua tests/run.lua` 1018 passed, 0 failed, 1 skipped; the same with `--jobs`. `luacheck` 0/0. Complexity: none
  over CCN 15.
- **Offline perf:** eight ceilings moved (`docs/performance.md`): a drop row holds its sample, the unbroken index build runs
  in the stepped build's coroutines, and the settings have one row more. Every timing stayed inside its budget.
