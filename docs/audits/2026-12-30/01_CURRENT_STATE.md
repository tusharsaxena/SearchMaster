# 01 — Current state: Ka0s Search Master (2026-12-30)

- **Tree:** branch `feat/2026-12-30-pre-release`, `a0153e94fc0de5f7b15e41ce248212025505c71f`, clean at the
  start. Version 2.2.0 (`SearchMaster.toc`), 2.2.0-release tagged, unreleased changes on top.
- **Standard:** **v2.153.1 (2026-12-30)**, read from the sibling checkout `../WowAddonStandards` at
  `2a41941c8c3a2b9353ee26bb52b428234448a5c8`. The checkout was provably current: `status --porcelain`
  empty, HEAD equal to `ls-remote origin refs/heads/master`. No fetched copy existed, so no `diff -rq`.
- **Clients:** `Forever` only (`WowAddonStandards/standards/ADDONS.md`, the Ka0s Search Master row).
- **Kind:** addon (`dev-copilot-profile`: `kind=addon profile=wow`).
- **Previous audit:** `docs/audits/2026-12-28/` (v2.151.0, tree `64c78f8`). Prefix `IS-` reused.

## How far the reading went

`AUDIT.md` was read whole. The section files that changed between v2.151.0 and v2.153.1 were read as diffs,
plus the clauses cited in this bundle. The code changed under `core`, `defaults`, `settings`, `modules` and
`Bindings.xml` since `64c78f8` was read in full as a diff. **Rules that did not change were not re-read one
by one**; for those this run relies on the earlier baseline and on the mechanical checks, all run again. An
unchanged rule that no check covers, broken by code older than `64c78f8`, could be missed here.

## Snapshot by section

| Section | State on this tree |
|---|---|
| `layout`, `toc-file`, `naming-cheatsheet` | 160 authored Lua files, none over 1500 lines; 13 above 1000, the largest `modules/ItemSearchTip.lua` at 1482. Interface 16001 only. One TOC load-order comment is out of date (IS-56). |
| `library-stack` | LibKa0s v1.150.0, kit revision 84. The ship folder matches the tag except for the media sound pack `callout`, which is not declared and so may be left out; `tests/_kit` matches exactly. Provenance, icons and forever lines sit together in `CLAUDE.md`. |
| `architecture`, `savedvariables` | One setup file per library module, each with a stub (`tests/test_surface_parity.lua`). `SearchMasterIndexDB` keeps the search indexes between sessions, with the setting *Keep the search indexes* that empties it, the shape `savedvariables-§4` allows. |
| `slash-commands` | Library dispatcher. One latch, two holds (`disabled`, `perf`). The stand-down was measured with a probe and is clean (`03_EVIDENCE.md` E-1). |
| `events-frames-taint` | No `hooksecurefunc`. `Compat.LinkInChat` still opens chat from addon code (IS-28). |
| `clients` | ForeverDB is loaded only by the library's scheduler. The Forever quirks block equals the standard's text at v2.153.1. |
| `standalone-windows`, `frame-layering` | Library header, tabs and footer. The Wowhead Link window's two departures are on the register; its layers are in `C.LAYERS`. |
| `skinning`, `localization` | Library roles and catalog marks. No `SetAtlas`; `media/` holds only this addon's logo and screenshots. |
| `options-ui` | Schema rows on library composers; the library's *Tool window scale* row is present and names this addon's windows. |
| `launcher` | Library launcher. Two runtime default keys, both on the register. |
| `debug-logging` | Library console and diagnostics. New since the last audit: refusal and answer lines (`core/DebugTrace.lua`). |
| `performance` | Harness wired. `tests/perf.lua`: 83 budget checks. One time budget went over in one of four runs on a loaded machine (E-6). |
| `automated-tests` | Newest record `20261226-134324`, 87 commits behind (IS-23). Complexity passes on this tree: 0 warnings, highest CCN 15. |
| `testing` | 1061 passed, 0 failed, 1 skipped, in five of six runs. One timing case failed once on the loaded machine (IS-57). |
| `documentation` | Tier 1 and Tier 2 files present, four map tables, hub 360 lines. README title, badges and Usage length are in shape. |
| `packaging`, `lint`, `line-endings` | Clean. |

## Since the previous audit

| ID | State now |
|---|---|
| IS-47, IS-47.1 | Fixed: the hitch watch stops on stand-down (`core/DebugTiming.lua:255-261`), with a test for a live `OnUpdate`. |
| IS-48 | Fixed: the complexity suite passes. |
| IS-49 | Fixed: the Wowhead window's layers are named in `C.LAYERS`. |
| IS-50, IS-51 | Accepted: two register rows, decided 2026-12-28. |
| IS-52, IS-54, IS-55 | Fixed. |
| IS-53 | The watch list now tracks the five files under this ID with an owner, as asked. The splits themselves are still owed, so the ID stays open. |
| IS-28 | Open. Smoke IS-38 still has no result. |
| IS-23 | Recurs as Info. |

New findings start at **IS-56**. The `IS-n` rows in `docs/smoke-tests.md` are a separate series; this bundle
calls those "smoke IS-n".
