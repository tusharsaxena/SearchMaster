# SearchMaster: owed before the release, 2027-01-01

## A command

- B4, the only row that blocks: the commit gate of CLAUDE.md at HEAD, under `KA0S_KIT_CLIENT=forever`: `lua tests/run.lua`, the same
  with `--jobs auto`, and `ka0s-bounded luacheck .`. Then `/dev-copilot:wow-release-checklist commit` again. The battery itself holds.
- `/dev-copilot:wow-screenshot-showcase` for W3, if the owner wants new screenshots.

## The owner, in game

No smoke row blocks. B11, the capture, is waived for this release (the owner, 2026-12-28: "skip perf capture for now"), so it blocks nothing.
It is still to be taken: one capture by performance-§7 with item and creature hovers, recorded with
`/dev-copilot:wow-perf-analysis`. The code it has to cover:

- modules/ItemSearchTip.lua: `onTooltip` (:1403) paints through `IST.Paint` (:1351) and `paintHead` (:1286). A thin drop now
  reads as a count.
- modules/NPCSearchTip.lua: `onUnit` (:730) paints the creature block; `worthLines` (:383) writes two rows, the "about"
  mark and the reason for it.
- modules/ItemSearchModel.lua, NPCSearchModel.lua, ItemSearchTipFonts.lua and the two tip caches: the figures, sizes and
  cached lines those fills use. modules/ItemSearchVerdict.lua: `IVD.PeekJudge` (:857), the verdict read behind the badge.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `B:Header` (:520) and `B:Gap` (:499), called on each fill. The vendored
  Verdict files changed too, and the badge rests on them.

## The owner, a decision

- The version: 2.3.0 is proposed (03_VERSION.md). `/dev-copilot:wow-release` asks for it.
- Warnings to read: W1 (15 older smoke rows, still blank, listed in 01_CHECKLIST.md), W2 (one enhancement, #1), W3 (screenshots
  older than the tooltips, the window and the settings), W6 (IS-28, which smoke IS-38 at docs/smoke-tests.md:432 decides).

Left out of this release by the owner: `IS-53`, `SIM:2026-12-09:TS-8`, `DEAD:modules/NPCSearchModel.lua:out.services`,
`SETTINGS:words:Items/Search Master window`, `SETTINGS:words:LibKa0s/Icon chooser` and
`DOCS:comments:diagnostics-readers`.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready. `/dev-copilot:wow-release` runs it.

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply` (releasing-§4 step 6), then this checklist again with `after-bump`.
