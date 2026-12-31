# Summary: LibKa0s v1.151.0 -> v1.152.0

- **Base:** v1.151.0, from the provenance line. Options 46, OptionsWidgets 52, WidgetsSaveBox 3, OptionsSaveBox gone. Test kit 84,
  unchanged.
- **Taken out:** what `01_DELTA.md` lists under *What this addon owed*.
- **Adopted, declined, skipped:** nothing.
- **Declarations:** no TOC line and no README credit changed.
- **Gate:** WoW Forever, the one client. `lua tests/run.lua` 1080 passed, 0 failed, 1 skipped, sharded and serial. `luacheck` 0/0
  in 160 files. Highest complexity 15. `tests/perf.lua` is not green on a loaded machine: `npcWindowShowWorld` is over its
  225,000-byte ceiling in every run and `npcIndexStep` over its 10 ms in some, and both at the commit before this one too.
  No ceiling moved; both are to be measured on a quiet machine.
