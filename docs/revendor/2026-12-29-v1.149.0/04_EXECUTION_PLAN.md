# Execution plan

One commit, R2-SM.

1. The payload whole, the provenance line, the prune by `tools/prune-icons.lua`.
2. Tests first, red without the change: `tests/test_item_search_fade.lua` (the windows the scale tooltip names),
   `tests/test_item_search_verdict.lua` (no line built while logging is off) and `tests/test_item_search_sources.lua` (chests of
   one name, their samples pooled; red with ForeverDBSources minor 1).
3. `toolScale = TOOL_SCALE` in `settings/General.lua`, `debugEnabled` in `core/VerdictSetup.lua`.
4. Docs, and smoke rows PANEL-7 and IS-78.
