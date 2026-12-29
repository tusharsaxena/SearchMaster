# Summary: LibKa0s v1.148.0 -> v1.149.0

- **Base:** v1.148.0, from the provenance line. Per-file minors are in `01_DELTA.md`. Test kit 83, unchanged.
- **For free:** one lucky open of a rarely opened chest no longer speaks for its well recorded namesakes (LibKa0s#177).
- **Blockers:** none.
- **Declarations:** icons and forever lines kept.
- **Adopted:** the scale tooltip names five windows and Master scale (LibKa0s#179); the verdict host passes `debugEnabled`
  (LibKa0s#175); a gathering node's skill comes from ForeverDB by the object's id (LibKa0s#176).
- **Declined:** nothing.
- **Owed in game:** PANEL-7, IS-78 and IS-16 (its Result cleared), not run yet.
- **Gate:** `lua tests/run.lua --jobs 3` 1061 passed, 0 failed, 1 skipped on WoW Forever, the one client. `luacheck` 0/0.
  Offline perf: no ceiling moved.
