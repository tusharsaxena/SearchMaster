# SearchMaster: owed before the release, 2026-12-28

## The owner, in game

B8, thirteen smoke rows to run or rule:

- WINDOW-17 (docs/smoke-tests.md:148), blank: its opening line changed since the tag. Section icons in test mode, on and off.
- WINDOW-26 (docs/smoke-tests.md:194), blank: new since the tag. Test mode's losing auction price.
- IS-75 (docs/smoke-tests.md:665), blank: new since the tag. The Show section icons tooltip ends with its default.
- NS-TIP-34 (docs/smoke-tests.md:905), blank: new since the tag. The one header on the item and creature blocks.
- NS-TIP-37 (docs/smoke-tests.md:934), blank: new since the tag. A creature with one spawn reads "1 spawn" on its tooltip.
- NS-WIN-28 (docs/smoke-tests.md:1050), blank: new since the tag. The same wording in the window.
- NS-TM-8 (docs/smoke-tests.md:1237), blank: new since the tag. Worth per kill's three states and the rares' spawn counts.
- DIAG-8 (docs/smoke-tests.md:1851), blank: new since the tag. No long-frame lines while disabled.
- DIAG-9 (docs/smoke-tests.md:1856), blank: new since the tag. The trace explains a hover.
- DIAG-10 (docs/smoke-tests.md:1862), blank: new since the tag. The trace explains the window.
- DIAG-11 (docs/smoke-tests.md:1868), blank: new since the tag. The trace in combat.
- DIAG-12 (docs/smoke-tests.md:1872), blank: new since the tag. The trace of a click and a setting.
- DIAG-13 (docs/smoke-tests.md:1877), blank: new since the tag. The report names what is on screen.

B11, the capture, is waived for this release (the owner, 2026-12-28: "skip perf capture for now"), so it blocks nothing.
It is still to be taken: one capture by performance-§7 with item and creature hovers, recorded with
`/dev-copilot:wow-perf-analysis`. The code it has to cover:

- modules/ItemSearchTip.lua: `onTooltip` (:1411) paints through `IST.Paint` (:1359), whose label line goes through
  `paintHead` (:1294) and the library's header. Since the first check it also reports to the debug trace.
- modules/NPCSearchTip.lua: `onUnit` (:721) paints the creature block; `worthLines` (:376) writes two rows. The same
  trace calls, and the "1 spawn" wording.
- modules/ItemSearchTipFonts.lua, ItemSearchTipCache.lua, NPCSearchTipCache.lua and NPCSearchModel.lua: the sizes, the
  cached lines and the worth figures those fills use. modules/ItemSearchVerdict.lua: `IVD.PeekJudge` (:857), the
  verdict read behind the badge.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `block:Header` (:520) and `block:Gap` (:499), called on each fill.

## The owner, a decision

Three open questions change files, and the verdict stays blocked until each is answered and its work done. "Leave" is an
answer too: none of them blocks the release by its own grade.

- `DEBUG:noise:modules/NPCSearch.lua:Objectives`, modules/NPCSearch.lua:342. Should the 'quest N objectives' debug line be written only when it changes, instead of once per quest log event while a quest creature's tooltip is held? Recommendation: Yes: a small change with one test, debug output only. It does not block, so it can also wait.
- `DEAD:modules/ItemSearchTip.lua:IST.ProfessionTone`, modules/ItemSearchTip.lua:580. Should IST.ProfessionTone, which only its own tests call, be removed? Recommendation: Yes. No player sees a change. It is harmless, so leaving it for a later release is fine too.
- `DEAD:modules/NPCSearchModel.lua:out.services`, modules/NPCSearchModel.lua:348. Should the creature facts stop reading ForeverDB's services, which nothing uses? Recommendation: Yes. A small removal, no player sees a change. It is harmless, so leaving it for a later release is fine too.

Also:

- The version: 2.3.0 is proposed (03_VERSION.md). `/dev-copilot:wow-release` asks for it.
- Warnings to read: W1 (13 older smoke rows), W2 (bug #21 and 4 enhancements), W3 (screenshots older than the
  tooltips and the window's "1 spawn"), W6 (IS-28, which smoke IS-38 decides), W7 (DC-17, the first question above).

Left out of this release by the owner on 2026-12-28: `SIM:2026-12-09:TS-8`.

## A command

- `/dev-copilot:wow-pre-release SearchMaster` again, once the answers are saved. It runs the rest:
  - `/dev-copilot:wow-apply-fixes` for the two unused names, where the answer is yes (B13).
  - `/dev-copilot:wow-debug-coverage fix` for DC-17, where the answer is yes (W7).
  - `/dev-copilot:wow-automated-tests release=2.3.0 commit` for B4 and B15.
- `/dev-copilot:wow-screenshot-showcase` for W3, if the owner wants new screenshots.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready.

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply` (releasing-§4 step 6), then this checklist again with `after-bump`.
