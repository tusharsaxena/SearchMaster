# 01 — Current state: Ka0s Search Master (2026-12-31)

- **Tree:** branch `feat/2026-12-30-pre-release`, `a3934f42fcff237f3e7c531e134d9e37e203e377`, clean at the
  start. Version 2.2.0 (`SearchMaster.toc`), 2.2.0-release tagged, unreleased changes on top.
- **Standard:** **v2.153.1 (2026-12-30)**, read from the sibling checkout `../WowAddonStandards` at
  `2a41941c8c3a2b9353ee26bb52b428234448a5c8`. The checkout was provably current: `status --porcelain`
  empty, HEAD equal to `ls-remote origin refs/heads/master`. No fetched copy existed, so no `diff -rq`.
- **Clients:** `Forever` only (`WowAddonStandards/standards/ADDONS.md`, the Ka0s Search Master row).
- **Kind:** addon (`dev-copilot-profile`: `kind=addon profile=wow`).
- **Previous audit:** `docs/audits/2026-12-30/` (same standard, tree `a0153e9`). Prefix `IS-` reused.
- **Why again:** a commit since that audit changed code outside a release chain, so it no longer held.

## How far the reading went

`AUDIT.md` was read whole. The standard is the version the last audit used, so no rule changed. The code changed under
`core`, `defaults`, `settings`, `modules`, `Bindings.xml` and `SearchMaster.toc` since `a0153e9` was read in full as a
diff. **Rules that did not change were not re-read one by one** against code that did not change; for those this run
relies on the earlier audits and on the mechanical checks, all run again. An unchanged rule that no check covers,
broken by older code, could be missed here. The disabled state was measured afresh, not carried over.

## Snapshot by section

| Section | State on this tree |
|---|---|
| `layout`, `toc-file`, `naming-cheatsheet` | 160 authored Lua files, none over 1500 lines; 13 above 1000, the largest `tests/test_item_search_window.lua` at 1485. Interface 16001 only. The load-order comment of IS-56 is right now. |
| `library-stack` | LibKa0s v1.152.0. The ship folder matches the tag except for the sound packs under `media/sounds`, which are not declared and so must be left out; `tests/_kit` matches. Provenance, icons and forever lines sit together in `CLAUDE.md`. Every vendored version has its record in `docs/revendor/`. |
| `architecture`, `savedvariables` | One setup file per library module, each with a stub (`tests/test_surface_parity.lua`). |
| `slash-commands` | Library dispatcher. One latch, two holds (`disabled`, `perf`). The stand-down was measured with a new probe and is clean (`03_EVIDENCE.md` E-1). |
| `events-frames-taint` | No `hooksecurefunc`. `Compat.LinkInChat` still opens chat from addon code (IS-28). |
| `clients` | ForeverDB is loaded only by the library's scheduler. The Forever quirks block carries the v2.153.1 stamp. |
| `standalone-windows`, `frame-layering` | Library header, tabs and footer. The Wowhead Link window's two departures are on the register. |
| `skinning`, `localization` | Library roles and catalog marks. No `SetAtlas`; no file in `media/` is a copy of one in the library's `media/`. The drop chance bars take the texture picked on the Skin tab and stay flat until one is picked, as the owner ruled on 2026-12-30. |
| `options-ui` | Regrouped since the last audit. A page's Defaults asks first. One tooltip gap (IS-58). Two settings bundles, both closed. |
| `launcher` | Library launcher. Two runtime default keys, both on the register. |
| `debug-logging` | Library console and diagnostics. |
| `performance` | Harness wired, 83 budget checks a run. **The performance suite fails on this tree** (IS-59). |
| `automated-tests` | Newest record `20261226-134324`, 117 commits behind (IS-23). Complexity passes: 0 warnings, highest CCN 15. |
| `testing` | 1080 passed, 0 failed, 1 skipped. No test checks real milliseconds any more. |
| `documentation` | Tier 1 and Tier 2 files present, four map tables, hub 363 lines. README title, badges and Usage length are in shape. |
| `packaging`, `lint`, `line-endings` | Clean. |

## Since the previous audit

| ID | State now |
|---|---|
| IS-56 | Fixed: `SearchMaster.toc:74-76`. |
| IS-57 | Fixed: the two real-clock checks are gone from `tests/test_recipe_idle.lua`. |
| IS-53 | The owner answered "leave" for this release. Still open; not asked again. |
| IS-28 | Open. Smoke IS-38 still has no result. |
| IS-23 | Recurs as Info. |

New findings: **IS-58**, **IS-59**. The `IS-n` rows in `docs/smoke-tests.md` are a separate series; this bundle calls
those "smoke IS-n".
