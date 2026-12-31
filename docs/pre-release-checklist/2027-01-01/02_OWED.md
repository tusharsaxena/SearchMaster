# SearchMaster: owed before the release, 2027-01-01

## The owner, in game

B8, twenty smoke rows to run or rule. Beside the one question below, this is all that blocks the bump:

- WINDOW-27 (docs/smoke-tests.md:204), blank: new since tag. Test mode's merged crates and unknown skill.
- WINDOW-28 (docs/smoke-tests.md:209), blank: new since tag. Test mode's recipe trainers.
- IS-35 (docs/smoke-tests.md:415), blank: id line changed since tag. Font sizes across two tooltips.
- IS-78 (docs/smoke-tests.md:696), blank: new since tag. A chest's chance over all its kinds.
- IS-79 (docs/smoke-tests.md:702), blank: new since tag. Who teaches a recipe.
- IS-80 (docs/smoke-tests.md:710), blank: new since tag. The Items page's regrouped tabs.
- IS-81 (docs/smoke-tests.md:717), blank: new since tag. Arrow opacity.
- IS-82 (docs/smoke-tests.md:722), blank: new since tag. The picked bar texture on the drop chance bars.
- IS-83 (docs/smoke-tests.md:728), blank: new since tag. Every tooltip says its default; words and dimming on Items and Prices.
- IS-84 (docs/smoke-tests.md:734), blank: new since tag. A gray section box says which switch it needs.
- NS-SET-1 (docs/smoke-tests.md:1231), blank: id line changed since tag. The Creatures page.
- NS-SET-11 (docs/smoke-tests.md:1284), blank: new since tag. The moved rows keep their values (it starts before the update).
- NS-SET-12 (docs/smoke-tests.md:1290), blank: new since tag. Words and dimming on the Creatures page.
- NS-SET-13 (docs/smoke-tests.md:1295), blank: new since tag. The quest lists say what they do.
- NS-TM-10 (docs/smoke-tests.md:1357), blank: new since tag. Test mode's other rough worths.
- PANEL-7 (docs/smoke-tests.md:1946), blank: new since tag. Tool window scale names this addon's windows.
- PANEL-8 (docs/smoke-tests.md:1951), blank: new since tag. A page's Defaults asks first.
- DIAG-15 (docs/smoke-tests.md:2044), blank: new since tag. A held creature hover writes its quest once.
- DIAG-16 (docs/smoke-tests.md:2049), blank: new since tag. A key press over nothing, and how the indexes came in.
- DIAG-17 (docs/smoke-tests.md:2056), blank: new since tag. The first-run skin picker says why it opened.

B11, the capture, is waived for this release (the owner, 2026-12-28: "skip perf capture for now"), so it blocks nothing.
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

- `DOCS:comments:diagnostics-readers`, modules/ItemSearch.lua:352 (B13). Should six code comments stop saying the diagnostics report reads a
  value that only the tests read? Recommendation: leave it for after this release. Players see nothing, and a changed Lua
  file means running the release battery again. Either answer clears B13: `leave` at once, a yes once the work is done.
- The version: 2.3.0 is proposed (03_VERSION.md). `/dev-copilot:wow-release` asks for it.
- Warnings to read: W1 (15 older smoke rows, listed in 01_CHECKLIST.md), W2 (one enhancement, #1), W3 (screenshots
  older than the tooltips, the window and the settings), W6 (IS-28, which smoke IS-38 at docs/smoke-tests.md:432 decides).

Left out of this release by the owner: `IS-53`, `SIM:2026-12-09:TS-8`, `DEAD:modules/NPCSearchModel.lua:out.services`,
`SETTINGS:words:Items/Search Master window` and `SETTINGS:words:LibKa0s/Icon chooser`.

## A command

- `/dev-copilot:wow-pre-release SearchMaster` again, once the question is answered and the smoke rows have results. On a yes, its
  `/dev-copilot:sync-docs` step corrects the six comments and `/dev-copilot:wow-automated-tests release=2.3.0 commit` runs again.
- `/dev-copilot:wow-screenshot-showcase` for W3, if the owner wants new screenshots.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready. `/dev-copilot:wow-release` runs it.

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply` (releasing-§4 step 6), then this checklist again with `after-bump`.
