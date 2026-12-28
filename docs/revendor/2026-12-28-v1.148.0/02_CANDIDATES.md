# Candidates: LibKa0s v1.147.0 -> v1.148.0

Read from the library's `CHANGELOG.md` block v1.148.0 and the API documents of the moved majors.

## Delivered by the copy alone

- A composed row's tooltip says its default at the hover (LibKa0s#168).
- When ForeverDB_Full arrives with the base's own skinning and vendor rows, those two creature indexes are kept.
- The complexity suite counts a loop whose header spans lines (kit revision 83, LibKa0s#170).

## Candidates

| Surface | What it is | Files here | Kind |
|---|---|---|---|
| `FadeRows{ toolScale = true }` (LibKa0s#167) | Tool window scale: one size for the debug console, copy, perf panel, icon browser and skin picker windows | `settings/General.lua`, `defaults/Profile.lua` | Additive |
| ForeverDB `IndexStatus().how` | How each creature index came to be | `modules/Diagnostics.lua` | Additive |
| ForeverDB `UseIndexStore` (SearchMaster#19) | The base's creature indexes kept in saved data between sessions | `core/ForeverDBSetup.lua`, `modules/ItemSearch.lua` | Additive |
| `seen` and `looted` on a drop row (SearchMaster#21) | How many kills a chance rests on | `modules/NPCSearchModel.lua` | Additive |
| ForeverDB `Readable`, `DescribeSources`, `MergeNamedObjects`, `IsTestSource`, `ChanceText` (LibKa0s#144) | One set of rules for an item's source rows and a chance's words | `modules/ItemSearch.lua` | Replaces a local copy |
| `Kit.assertDegradation` (kit revision 83) | What a library-absent stub answers | `tests/test_surface_parity.lua` | Additive |
| Charts `ctx:renderHeatmap` (LibKa0s#169), Export `marker` and `scale` (LibKa0s#171) | A heatmap; a strip on sample exports | none | Majors not looked up |
| Verdict `questItems` (DropWatcher#26) | A kind for a quest item that can be traded | none | Drop Watcher's |
