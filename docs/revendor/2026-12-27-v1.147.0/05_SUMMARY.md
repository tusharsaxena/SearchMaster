# Summary: LibKa0s v1.146.0 -> v1.147.0

- **Moved:** TooltipBlockRoles 4. The kit stays at revision 82.
- **Adopted:** `block:Header`'s gap under the title of both blocks (`modules/ItemSearchTip.lua`), the first heading's own gap left out under it; the gap over the key hint in the block's own line list, since the tooltip's text sizes are settings; the gap size read from `GAP`, `C.ITEM_SEARCH.TIP_HEAD_GAP` gone.
- **Declined:** nothing.
- **Owed in game:** smoke row NS-TIP-36.
- **Gate:** `lua tests/run.lua` 988,0,1 (passed, failed, skipped); luacheck 0/0. `tests/perf.lua`: `itemSearchTipCold` and `itemSearchTipWarm` ceilings raised for the one line more (`docs/performance.md`), the rest within.
