# Summary: LibKa0s v1.150.0 -> v1.151.0

- **Base:** v1.150.0, from the provenance line. `Options.lua` goes from minor 43 to 44 and `OptionsWidgets.lua` from 49 to 50;
  `OptionsSaveBox.lua` and `WidgetsSaveBox.lua` are new at minor 1. The test kit stays at revision 84.
- **For free:** nothing the player sees. No setting of this addon is a text box.
- **Blocker, fixed in this commit:** a host owes `O.DropSaveDrafts()` when its profile changes. `reloadProfile`
  (`core/SearchMaster.lua`), the one path of a switch, a copy and a reset, now calls it, and one new case covers the three.
  The library-absent stand-in gains `SaveBox`, `SaveBoxState` and `DropSaveDrafts`.
- **No smoke row:** the changelog asks for one over an addon's text rows, and this addon has none.
- **Declarations:** icons `all (icon browser).` and forever `yes.` kept, the TOC unchanged. No icon and no Forever file was
  pruned; the 362 undeclared voice pack files were. No README credit moved.
- **Candidates:** none, so nothing was asked, adopted or declined at this tag. `LIB:ForeverDB:RecipeTaught` is built from the
  v1.150.0 bundle.
- **Gate:** WoW Forever, the one client. `lua tests/run.lua` 1067 passed, 0 failed, 1 skipped, and the same with four jobs.
  `luacheck` 0/0 in 160 files.
