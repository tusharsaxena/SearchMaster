# Summary: LibKa0s v1.145.0 -> v1.146.0

- **Moved:** TooltipBlockRoles 3. The kit stays at revision 82.
- **Adopted:** `block:Header`, in the item and the creature tooltip block (`paintHead`, `modules/ItemSearchTip.lua`), same commit.
- **Declined:** nothing.
- **Gate:** `lua tests/run.lua` 986,0,1 (passed, failed, skipped) on WoW Forever, its one client, the same with
  `--jobs`; luacheck 0/0; the offline perf run 82 frame budgets, 0 over.
