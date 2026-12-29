# Decisions

Decided by Ka0sAddonsCommonTasks `docs/2026-12-29-ISSUE_BATCH_2/` (`03_SPEC.md` section 4), so nothing was asked again and
no decline is filed.

| Candidate | Decision |
|---|---|
| Scale tooltip | Adopted now |
| `debugEnabled` | Adopted now, on the one verdict host |
| `GatherNode(name, id)` | Adopted for the skill: `IS.GatherSkill` passes the object's id. `GatherKind` stays for the kind, because it also files fishing nodes |
| Charts `valueW` | Not used here: no chart |

## The windows Tool window scale names

The library windows that take the scale are the ones that call `W.ApplyToolScale`. Which of them this addon opens:

| Key | Here | Evidence |
|---|---|---|
| `debugConsole` | yes | `core/DebugLogSetup.lua:101` builds it, `settings/Slash.lua:62` toggles it (`/sm debug`) |
| `copy` | yes | The console's own Copy button (`libs/LibKa0s/DebugLog.lua`, `EnsureCopyWindow`) |
| `performance` | yes | `core/PerfSetup.lua:30` builds it, `settings/Slash.lua:18` opens it (`/sm perf`) |
| `icon` | yes | `settings/ItemSearchPage.lua:115`, one `IconChooser` a section, drawn by `settings/Pages.lua:49` |
| `skinPicker` | yes | `core/SkinSetup.lua:246` (`/sm skin`), and the first run (`:238`) |
| `export` | no | No `LibKa0s-Export-1.0` in `core`, `modules` or `settings` |
| `simulator` | no | No `LibKa0s-Sim-1.0` in `core`, `modules` or `settings` |

`masterScale = true`: Master controls compose a row labelled "Master scale", read from the running schema.
