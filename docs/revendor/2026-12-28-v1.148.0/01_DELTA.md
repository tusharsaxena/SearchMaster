Delta: LibKa0s v1.147.0 -> v1.148.0

Item RV-SM of Ka0sAddonsCommonTasks `docs/2026-12-28-ISSUE_BATCH/`. The tag is local to `../LibKa0s` (annotated, at
`6e7b6354`) until that run merges.

## Base

`CLAUDE.md`'s provenance line named v1.147.0, and so did it at the last commit that touched either payload:

```sh
c=$(git log -1 --format=%h -- libs/LibKa0s tests/_kit)                       # d8ea6a7
git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9.]+'    # v1.147.0
```

Every tag this addon vendored since its first bundle has one, so no span bundle is owed.

## Payload before the copy

`diff -rq --strip-trailing-cr` of the v1.147.0 tag against `libs/LibKa0s/` and `tests/_kit/`: only the undeclared sound
packs differ. Nothing had forked. After the copy, and before the prune, both diffs against the v1.148.0 tag were empty.

## Per-file minors

Old is this addon's copy, new is the tag. Every file not listed is at the same minor in both.

| File | Old | New |
|---|---|---|
| `StepperIndex.lua` | new | 1 |
| `Verdict.lua` | 4 | 5 |
| `VerdictConstants.lua` | 1 | 2 |
| `VerdictCollect.lua` | 1 | 2 |
| `VerdictFacts.lua` | 1 | 2 |
| `VerdictSettings.lua` | 3 | 4 |
| `CalloutSettings.lua` | 8 | 9 |
| `WaypointArrowSettings.lua` | 4 | 5 |
| `ChartsHeatmap.lua` | new | 1 |
| `WidgetsCopyWindow.lua` | 9 | 10 |
| `WidgetsMarker.lua` | new | 1 |
| `WidgetsToolScale.lua` | new | 1 |
| `ExportWindow.lua` | 4 | 5 |
| `DebugLog.lua` | 27 | 28 |
| `DebugLogWindow.lua` | 6 | 7 |
| `OptionsWidgets.lua` | 48 | 49 |
| `OptionsCompose.lua` | 22 | 23 |
| `OptionsComposeMaster.lua` | 4 | 5 |
| `OptionsAppearance.lua` | 9 | 10 |
| `OptionsSkinPicker.lua` | 15 | 16 |
| `OptionsDefaultLine.lua` | new | 1 |
| `OptionsWindowTab.lua` | new | 1 |
| `IconBrowser.lua` | 6 | 7 |
| `PerfPanel.lua` | 15 | 16 |
| `SimPanel.lua` | 13 | 14 |
| `SimPanelRender.lua` | 8 | 9 |
| `ForeverDB.lua` | 11 | 12 |
| `ForeverDBCreatures.lua` | 4 | 5 |
| `ForeverDBStore.lua` | new | 1 |
| `ForeverDBSources.lua` | new | 1 |
| `Recipes.lua` | 4 | 5 |
| `GatherNodes.lua` | 1 | 2 |

## Test kit

Revision 82 -> 83 (`grep -n 'Kit.VERSION' <tag>/testkit/framework.lua tests/_kit/framework.lua`). `lizard_sighted.lua`
counts a loop whose header spans lines, `degradation.lua` is new (ForeverDB and Recipes stubs only) and the ForeverDB
fixture gains `seen` and `seenq` rows. Both payloads move together, as the pairing rule asks.

## Majors this addon looks up

`grep -rnohE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0"' core modules settings`:

Bus, Compat, Core, DebugLog, Env, ForeverDB, IconBrowser, Launcher, Lifecycle, Media, Options, Perf, Pool, Recipes, Schema,
Skin, Slash, Stepper, Tooltip, TooltipBlock, Verdict, WaypointArrow, Widgets.

## Contract changes under those majors

| Major | Version | What moved under an existing surface | Here |
|---|---|---|---|
| Options | `43.5.49.5.7.3.10.19.6.2.4.23.5.15.8.5.8.10.16.4.1.2.6.3.1.1` | A composed row's tooltip gains `Default: <value>.` at the hover | The composed rows say their default; the one typed sentence (Show section icons) is on a hand-written row and stays |
| Widgets | `35.4.9.19.3.8.9.10.8.2.3.1.1.2.1.1.2.2.1.1` | The fade source is also asked for `toolScale` | `NS.RegisterFadeConfig` hands over the stored `general` table, so it answers |
| DebugLog, Perf, IconBrowser | `28.19.2.7.1`, `19.1.1.16`, `2.4.7.1` | Their windows take the tool window scale | None without `toolScale` |
| Stepper | `3.1` | Nothing, one new member | None |
| WaypointArrow | `6.5.1` | Its composed rows are stamped for the default sentence | The arrow's rows say their default |
| ForeverDB | `12.5.3.1.1.1` | `ItemSources` and `DropsOf` rows may carry `seen` and `looted`; `IndexStatus()` entries carry `how` | A cold read allocates more (perf ceilings); no suite compares a whole drop row |
| Recipes | `5.2.2` | Nothing: the index moved onto `Stepper.Index`, no answer changed | None |
| Verdict | `5.2.1.1.1.1.2.2.3.4.4` | Nothing without `questItems` | None |

## Blockers

None. No host-supplied member's call moved.

## Declarations

- **Icons:** `all (icon browser).` is kept, so nothing is pruned.
- **Forever:** `yes.` is kept, and `SearchMaster.toc` names `LibKa0sForever.xml` right after `LibKa0s.xml`.

## Suites that pin what moves

None by number. The two surface-parity cases went red until the ForeverDB and Recipes stubs gained the new members.
