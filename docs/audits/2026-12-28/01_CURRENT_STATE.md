# 01 — Current state: Ka0s Search Master (2026-12-28)

- **Tree:** branch `feat/2026-12-28-pre-release`, `64c78f87f1640644efd71fc61c46e3792424078c`, clean at the start. Version 2.2.0
  (`SearchMaster.toc`), 2.2.0-release tagged, unreleased changes on top.
- **Standard:** **v2.151.0 (2026-12-28)**, read from the sibling checkout `../WowAddonStandards` at
  `3601228b49458042c1bc51dc2b8b39b6bdd8388b`. The checkout was provably current: `status --porcelain`
  empty, HEAD equal to `ls-remote origin refs/heads/master`. No fetched copy existed, so no `diff -rq`.
- **Clients:** `Forever` only (`WowAddonStandards/standards/ADDONS.md`, the Ka0s Search Master row).
- **Kind:** addon (`dev-copilot-profile`: `kind=addon profile=wow`).
- **Previous audit:** `docs/audits/2026-12-08/` (v2.127.0). Prefix `IS-` reused.

## How far the reading went

`AUDIT.md` was read whole. The section files were read as follows: the sections that changed since the
previous audit's standard (`969d90b`, v2.127.0) as diffs, plus the clauses cited in `02_DEVIATIONS.md` in
full. **Rules unchanged since v2.127.0 were not re-read one by one.** For those, this run relies on the
2026-12-08 baseline and on the mechanical checks below, which were all run again. An unchanged rule that
no mechanical check covers, and that new code broke, could be missed here.

## Snapshot by section

| Section | State on this tree |
|---|---|
| `layout`, `toc-file`, `naming` | 156 authored Lua files, none over 1500 lines; 8 in the 1000-1500 band, the largest `modules/ItemSearchTip.lua` at 1497. Forever Interface only; the logo is a 128x128 32-bit TGA. |
| `library-stack` | LibKa0s v1.147.0, kit revision 82. The ship folder matches the tag except for one undeclared media sound pack, which the rule allows; `tests/_kit` matches exactly. Provenance, icons and forever lines sit together in `CLAUDE.md`. |
| `architecture`, `savedvariables` | Setup files publish one instance per library module with a stub each (`tests/test_surface_parity.lua`). One write seam, `NS.SetByPath`. |
| `slash-commands` | 23 verbs through the library dispatcher. One latch, two holds (`disabled`, `perf`). The stand-down empties the registration set and the addon's timers; one `OnUpdate` survives it (IS-47). |
| `events-frames-taint` | One guarded `RegisterEvent` path. No `hooksecurefunc`. `Compat.LinkInChat` still opens chat from addon code (IS-28). |
| `clients` | ForeverDB is loaded only by the library's scheduler. |
| `standalone-windows`, `frame-layering` | The Search Master window uses the library's header, tabs, footer and layers table. The Wowhead Link window departs in three places (IS-49, IS-50, IS-51). |
| `skinning`, `localization` | Library roles and catalog marks throughout. No `SetAtlas`, no private copy of library art under `media/`. |
| `options-ui` | Schema rows on library composers. One row added after v2.138.0 lacks its default sentence (IS-52). |
| `launcher` | Library launcher. Two runtime default keys, both on the register. |
| `debug-logging` | Library console and diagnostics. The addon adds its own `[TIMING]` lines (`core/DebugTiming.lua`). |
| `performance` | Harness wired. `tests/perf.lua`: 82 budget checks, 0 over. |
| `automated-tests` | Newest record `20261226-134324`. Complexity does not pass on this tree (IS-48). |
| `testing` | 988 passed, 0 failed, 1 skipped. |
| `documentation` | Tier 1 and Tier 2 files present, four map tables. Some rows are stale (IS-55). |
| `packaging`, `lint`, `line-endings` | Clean. |

## Since the previous audit

| ID | State now |
|---|---|
| IS-26, IS-27, IS-29, IS-30, IS-31, IS-32 | Fixed (`fdf1dab`, `a37ad69`, `77a8c70`, `fbd8796`, `18ac6b6`, `4691440`). |
| IS-28 | Open. Its smoke check exists and has not been run. |
| IS-23 | Recurs as Info: the newest test record is behind HEAD. |
| IS-33, IS-34, IS-35, IS-36 | History, or settled by the standard. |

IS-37 to IS-46 were used by commits outside an audit, so new findings start at **IS-47**. The `IS-n` rows
in `docs/smoke-tests.md` are a separate series; this bundle calls those "smoke IS-n".
