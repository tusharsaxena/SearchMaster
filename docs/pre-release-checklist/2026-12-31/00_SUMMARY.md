# SearchMaster: release checklist, 2026-12-31

- Moment: check
- Standard: v2.153.1
- HEAD: 07c242a on feat/2026-12-30-pre-release
- Last tag: 2.2.0-release (2026-12-26), 83 commits since without merges

Verdict: blocked by B4, B8, B13, B15, B16, and by 30 open questions that change files, one of which (`BLIND:tests/test_npc_test_mode.lua`) blocks the release by itself: `IS-53`, `LIB:ForeverDB:RecipeTaught`, `STD:docs/automated-tests/README.md:evaluated by bump-version`, `IS-56`, `IS-57`, `SETTINGS:gap:settings/Pages.lua:page-defaults`, `SETTINGS:gap:settings/ItemSearchArrowRows.lua:arrow-opacity`, `SETTINGS:gap:modules/ItemSearchGrid.lua:bar-texture`, `SETTINGS:gap:docs/settings-panel.md:fixed-by-design`, `SETTINGS:move:Items/Badge`, `SETTINGS:move:Items/Contents`, `SETTINGS:move:Creatures/Contents`, `SETTINGS:move:Creatures/Search Master window`, `SETTINGS:words:all/defaults`, `SETTINGS:words:General/Master controls`, `SETTINGS:words:all/page-defaults`, `SETTINGS:words:Items/Item tooltip`, `SETTINGS:words:Items/Contents`, `SETTINGS:words:Items/Badge`, `SETTINGS:words:Items/Search Master window`, `SETTINGS:words:Items/Waypoints`, `SETTINGS:words:Keep or Sell/Prices`, `SETTINGS:words:Creatures/General`, `SETTINGS:words:Creatures/Contents`, `DEBUG:missing:modules/ItemSearchKey.lua:Press`, `DEBUG:missing:modules/NPCSearch.lua:finish`, `DOCS:modules/ItemSearchTabs.lua:ForeverDB names no trainer for a recipe`, `DOCS:core/CompatSearch.lua:the tooltip hook and TomTom`, `README:Keep the search indexes`, `BLIND:tests/test_npc_test_mode.lua`

Proposed version: 2.3.0 (minor; the owner confirms it)

Next: the owner answers the open questions and runs the 5 new smoke rows in 02_OWED.md, then `/dev-copilot:wow-pre-release SearchMaster` again (releasing-§4 step 2)

Blockers: 8 passed / 5 blocking / 1 waived by the owner (B11) / 2 owed / 2 n/a / 0 not evaluated.
Warnings raised: 5 (W1, W2, W3, W6, W7).
