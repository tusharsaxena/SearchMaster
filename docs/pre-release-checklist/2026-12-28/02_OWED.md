# SearchMaster: owed before the release, 2026-12-28

## The owner, in game

B8, twelve smoke rows to run or rule:

- WINDOW-17 (docs/smoke-tests.md:148), blank: its opening line changed since the tag. Section icons in test mode, on and off.
- WINDOW-26 (docs/smoke-tests.md:194), blank: new since the tag. Test mode's losing auction price.
- IS-75 (docs/smoke-tests.md:665), blank: new since the tag. The Show section icons tooltip ends with its default.
- NS-TIP-34 (docs/smoke-tests.md:905), blank: new since the tag. The one header on the item and creature blocks.
- NS-TIP-37 (docs/smoke-tests.md:934), blank: new since the tag. A creature with one spawn reads "1 spawn".
- NS-TM-8 (docs/smoke-tests.md:1232), blank: new since the tag. Worth per kill's three states and the rares' spawn counts.
- DIAG-8 (docs/smoke-tests.md:1846), blank: new since the tag. No long-frame lines while disabled.
- DIAG-9 (docs/smoke-tests.md:1851), blank: new since the tag. The trace explains a hover.
- DIAG-10 (docs/smoke-tests.md:1857), blank: new since the tag. The trace explains the window.
- DIAG-11 (docs/smoke-tests.md:1863), blank: new since the tag. The trace in combat.
- DIAG-12 (docs/smoke-tests.md:1867), blank: new since the tag. The trace of a click and a setting.
- DIAG-13 (docs/smoke-tests.md:1872), blank: new since the tag. The report names what is on screen.

B11, one capture by performance-§7 with item and creature hovers, recorded with `/dev-copilot:wow-perf-analysis`. The
standard also lets the owner waive this row, with a reason. The code it has to cover:

- modules/ItemSearchTip.lua: `onTooltip` (:1411) paints through `IST.Paint` (:1359), whose label line goes through
  `paintHead` (:1294) and the library's header. Since the first check it also reports to the debug trace.
- modules/NPCSearchTip.lua: `onUnit` (:721) paints the creature block; `worthLines` (:376) writes two rows. The same
  trace calls, and the "1 spawn" wording.
- modules/ItemSearchTipFonts.lua, ItemSearchTipCache.lua, NPCSearchTipCache.lua and NPCSearchModel.lua: the sizes, the
  cached lines and the worth figures those fills use. modules/ItemSearchVerdict.lua: `IVD.PeekJudge` (:857), the
  verdict read behind the badge.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `block:Header` (:520) and `block:Gap` (:499), called on each fill.

## The owner, a decision

Five open questions change files, and the verdict stays blocked until each is answered and its work done:

- `SIM:2026-12-28:TS-6:followup`, modules/ItemSearchBrowse.lua:224. Should the Search Master window's creature line also read "1 spawn" for a creature with a single spawn? Recommendation: Yes. The same small wording fix in the second place it is drawn, with one test.
- `DOCS:comments:stale-statements-2`, modules/NPCSearchBadges.lua:52. Should four more code comments that describe older behavior be corrected, with no code changed? Recommendation: Yes. Comments only, and they would then agree with the ones just corrected.
- `DEAD:modules/ItemSearchBrowse.lua:B.TITLE`, modules/ItemSearchBrowse.lua:35. Should the unused table B.TITLE (the window's group names) be removed? Recommendation: Yes. One line, no player sees a change.
- `DEAD:settings/ItemSearchRows.lua:Settings.ValidSectionOrder`, settings/ItemSearchRows.lua:75. Should the unused name Settings.ValidSectionOrder be removed? Recommendation: Yes. One line, no player sees a change.
- `DEAD:settings/CreatureRows.lua:Settings.CREATURE_ORDER_KEYS`, settings/CreatureRows.lua:125. Should the unused name Settings.CREATURE_ORDER_KEYS be removed? Recommendation: Yes. One line, no player sees a change.

Also:

- The version: 2.3.0 is proposed (03_VERSION.md). `/dev-copilot:wow-release` asks for it.
- Warnings to read: W1 (13 older smoke rows), W2 (bug #21 and 4 enhancements), W3 (screenshots older than the
  tooltips), W6 (IS-28, which smoke IS-38 decides).

Left out of this release by the owner on 2026-12-28: `SIM:2026-12-09:TS-8`.

## A command

- `/dev-copilot:wow-pre-release SearchMaster` again, once the answers are saved. It runs the rest:
  - `/dev-copilot:wow-apply-fixes` for the window's "1 spawns" and the three unused names.
  - `/dev-copilot:sync-docs` for B13: the four stale comments.
  - `/dev-copilot:wow-automated-tests release=2.3.0 commit` for B4 and B15.
- `/dev-copilot:wow-screenshot-showcase` for W3, if the owner wants new screenshots.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready.

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply` (releasing-§4 step 6), then this checklist again with `after-bump`.
