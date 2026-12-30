# Summary: LibKa0s v1.149.0 -> v1.150.0

- **Base:** v1.149.0, from the provenance line. `ForeverDBCreatures.lua` goes from minor 5 to 6, and nothing else in the
  library moved. Test kit 83 to 84.
- **For free:** nothing the player sees. The saved indexes are built again once after the update.
- **Blockers:** none. The library-absent stand-in gains `RecipeTaught`, answering nil.
- **Declarations:** icons `all (icon browser).` and forever `yes.` kept, the TOC unchanged. No icon and no Forever file was
  pruned; the 362 undeclared voice pack files were. No README credit moved.
- **Adopted:** nothing yet.
- **Asked:** `LIB:ForeverDB:RecipeTaught`, naming the trainers of a recipe on the Crafting tab.
- **Declined:** nothing.
- **Gate:** WoW Forever, the one client. `lua tests/run.lua` 1061 passed, 0 failed, 1 skipped, and the same with
  `--jobs auto`. `luacheck` 0/0 in 160 files.
- **Offline perf (no part of the gate):** four runs on a machine at a load of 14 to 20. Two passed every budget. The other two
  went over on one time budget each: `npcIndexStep` 10.586 ms of 10, then `itemShowColdMany` 32.718 ms of 32. No byte or
  API ceiling was passed, and `npcIndexStep` passed in the other three runs. No budget was changed.
