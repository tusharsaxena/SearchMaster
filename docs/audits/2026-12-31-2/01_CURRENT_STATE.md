# 01 — Current state: Ka0s Search Master (2026-12-31, second run)

- **Tree:** branch `feat/2026-12-30-pre-release`, `a08b9153b22771bae22aa2b99a8e90e8a0ac6e80`, clean at the start.
  Version 2.2.0, unreleased changes on top.
- **Standard:** **v2.154.0 (2026-12-31)**, read from the sibling checkout `../WowAddonStandards` at
  `e0d5927ba4b214e60a2c6542a2f2ed0e1246ba60`: `status --porcelain` empty, HEAD equal to
  `ls-remote origin refs/heads/master`. No fetched copy existed, so no `diff -rq`. The checkout stood at v2.153.1
  (`2a41941`) when this run began and v2.154.0 was merged and pushed during it; everything below is measured against
  v2.154.0.
- **Clients:** `Forever` only (`WowAddonStandards/standards/ADDONS.md`, the Ka0s Search Master row).
- **Kind:** addon (`dev-copilot-profile`: `kind=addon profile=wow`); the whole standard binds.
- **Previous audit:** `docs/audits/2026-12-31/` (v2.153.1, tree `a3934f4`). Prefix `IS-` reused.
- **Why again:** `tests/perf.lua` changed since that audit (`a08b915`), and the standard has moved.

## How far the reading went

Read for this run: everything v2.153.1 to v2.154.0 changed in the rules and in `AUDIT.md` (the save box, `options-ui-§36`,
anti-pattern #151), most of `AUDIT.md`'s mechanical checks, the headline of each anti-pattern, `testing-§12`, the
disabled-state suite's steps in `slash-commands-§7`, and `localization-§7`. **The other sections were not re-read line by
line**: between the two audits only `tests/perf.lua` and `docs/performance.md` changed. A rule that no check here covers,
broken by older code, could be missed. The disabled state was measured afresh with a new probe, not carried over.

## Snapshot by section

| Section | State on this tree |
|---|---|
| `layout`, `toc-file` | 160 authored Lua files, none over 1500 lines; 13 above 1000, the largest `tests/test_item_search_window.lua` at 1485. Interface 16001 only. `Bindings.xml` at the root, no `default` attribute. |
| `library-stack` | LibKa0s v1.152.0, published. The ship folder matches the tag except the undeclared sound packs; `tests/_kit` matches. Every vendored version has its record in `docs/revendor/`. |
| `architecture`, `savedvariables` | One setup file per library module, each with a stub. Bus names are constants (`core/Bus.lua`), PascalCase. |
| `slash-commands` | Library dispatcher, one latch, two holds. The stand-down is clean (E-1). Its suite's step 6 cannot fail (IS-60). |
| `events-frames-taint` | One guarded registration helper with a rejected list. `Compat.LinkInChat` still opens chat from addon code (IS-28). |
| `clients` | ForeverDB is loaded only by the library's scheduler. |
| `standalone-windows` | Library header, tabs, footer and search box. **Save boxes (new in v2.154.0): none owed** (E-5). Two departures of the Wowhead Link window are on the register. |
| `skinning`, `localization` | No `SetAtlas`; close controls go through the one wrapper; no file in `media/` is a copy of the library's. Characters in display strings are in the safe set. |
| `options-ui` | One tooltip gap (IS-58). No save box on a settings page (`options-ui-§36`). |
| `launcher` | Library launcher; two runtime default keys, both on the register. |
| `debug-logging` | Library console and diagnostics. |
| `performance` | Harness wired, 83 budget checks a run. The byte checks pass again (IS-59 fixed). |
| `automated-tests` | Newest record `20261226-134324`, 119 commits behind (IS-23). Complexity passes: 0 warnings, highest CCN 15. |
| `testing` | 1080 passed, 0 failed, 1 skipped. |
| `documentation` | Tier 1 and Tier 2 files present, four map tables, no unmapped page, hub 363 lines. README title, badges and Usage (1,441 words) in shape. The Forever quirks block equals the standard's text, which v2.154.0 did not change; its stamp says v2.153.1. |
| `packaging`, `lint`, `line-endings` | Clean. |

## Since the previous audit

| ID | State now |
|---|---|
| IS-59 | **Fixed** in `a08b915`: the three window shows are judged on gross bytes (E-3). |
| IS-58 | Open. Asked, not answered yet. |
| IS-53 | Open. The owner answered "leave" for this release; not asked again. |
| IS-28 | Open. Smoke IS-38 still has no result. |
| IS-23 | Recurs as Info. |

New finding: **IS-60**. The `IS-n` rows in `docs/smoke-tests.md` are a separate series; this bundle calls those
"smoke IS-n".
