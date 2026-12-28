# SearchMaster: owed before the release, 2026-12-28

## The owner, in game

B8, four smoke rows to run or rule:

- WINDOW-17 (docs/smoke-tests.md:148), blank: its opening line changed since the tag. Section icons in test mode, on and off.
- WINDOW-26 (docs/smoke-tests.md:194), blank: new since the tag. Test mode's losing auction price.
- NS-TIP-34 (docs/smoke-tests.md:902), blank: new since the tag. The one header on the item and creature blocks.
- NS-TM-8 (docs/smoke-tests.md:1225), blank: new since the tag. Worth per kill's three states and the rares' spawn counts.

B11, one capture by performance-§7 with item and creature hovers, recorded with `/dev-copilot:wow-perf-analysis`. The
standard also lets the owner waive this row, with a reason. The code it has to cover:

- modules/ItemSearchTip.lua: `onTooltip` (:1416) paints through `IST.Paint` (:1359), whose label line now goes through
  `paintHead` (:1294) and the library's header.
- modules/NPCSearchTip.lua: `onUnit` (:729) paints the creature block; `worthLines` (:376) writes two rows.
- modules/ItemSearchTipFonts.lua, ItemSearchTipCache.lua, NPCSearchTipCache.lua and NPCSearchModel.lua: the sizes, the
  cached lines and the worth figures those fills use.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `block:Header` (:520) and `block:Gap`, called on each fill.

If the accepted fixes change the hover code again (DC-1, DC-2, DC-10 and DC-14 would), take the capture after them.

## The owner, a decision

35 open questions change files, and the verdict stays blocked until each is answered and its work done.
`IS-48` and `BLIND:tests/test_item_search_head_icons.lua` are the same fix.

- `IS-47` (blocks the release), core/DebugTiming.lua:198. Should Search Master's per-frame debug watch stop when the addon is disabled, with a test that checks it (IS-47.1)? (Row P1 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule slash-commands-§7, graded Medium) Recommendation: Yes. It is the only finding that blocks the release by its grade, and it only shows with debug logging on.
- `IS-48`, tests/test_item_search_head_icons.lua:60. Should a two-line loop in one test file be rewritten so the complexity check can read the whole file? (Row P2 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule automated-tests-§3, graded Low) Recommendation: Yes. Low by impact, but the release's test gate needs the complexity suite to pass.
- `IS-49`, modules/Wowhead.lua:186. Should the Wowhead Link window's layer values move into the addon's layers table? (Row P3 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule frame-layering-§5, graded Low) Recommendation: Yes.
- `IS-50`, modules/Wowhead.lua:144. Should the Wowhead Link window's missing settings gear be recorded as your waiver, rather than adding the gear? (Row P4 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule standalone-windows (title-bar controls), graded Low) Recommendation: Yes, record the waiver. Say "add the gear" for the other way.
- `IS-51`, modules/Wowhead.lua:201. Should the Close button at the bottom of the Wowhead Link window stay, recorded as your waiver? (Row P5 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule standalone-windows (which marks a window owes), graded Low) Recommendation: Yes, keep it and record it: the layout came from your request of 2026-12-22. Say "remove the button" for the other way.
- `IS-52`, settings/ItemSearchRows.lua:292. Should the Show section icons tooltip end with its default? (Row P6 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule options-ui-§32, graded Low) Recommendation: Yes.
- `IS-53`, docs/automated-tests/RESULTS.md:205. Should the five long-standing large-file entries be tracked under this ID, with you as owner and the splits done before the next feature? (Row P7 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule performance-§10, graded Low) Recommendation: Yes. Splitting drawing code just before a release is the riskier choice.
- `IS-54`, tests/test_disabled.lua:41. Should the disabled test also cover the Wowhead Link window, the waypoint arrow and the Wowhead key? (Row P8 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule slash-commands-§7 (conformance steps 5 and 8), graded Low) Recommendation: Yes.
- `IS-55`, docs/ARCHITECTURE.md:278. Should four stale statements in the docs be corrected? (Row P9 of docs/audits/2026-12-28/05_EXECUTION_PLAN.md, rule documentation-§5, graded Low) Recommendation: Yes.
- `DEBUG:unsafe:modules/ItemSearchTip.lua:onTooltip` (blocks the release), modules/ItemSearchTip.lua:1423. Should nine debug sites stop building their text while debug logging is off? (DC-1) Recommendation: Yes. Small strings, but the rule allows none, and hovers are the busiest path the addon has.
- `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip` (blocks the release), modules/ItemSearchTip.lua:1417. Should a hover that writes no block say why? (DC-2) Recommendation: Yes. "Nothing shows in my tooltip" is the likeliest report, and today the trace is silent. Put the helper outside modules/ItemSearchTip.lua, which has 3 lines left under the 1500 cap.
- `DEBUG:missing:modules/Window.lua:Show` (blocks the release), modules/Window.lua:42. Should a window or key press that is refused leave a line in the log? (DC-3) Recommendation: Yes. A copied log does not carry chat. The library already logs the refusals of its own slash gate, so those are not repeated.
- `DEBUG:missing:modules/ItemSearchWindow.lua:paintTab` (blocks the release), modules/ItemSearchWindow.lua:1045. Should the window say in the log which tab it shows, how many rows it has, and why it is empty? (DC-4) Recommendation: Yes. It answers "the window is empty" and "rows are missing".
- `DEBUG:missing:modules/ItemSearch.lua:Learned` (blocks the release), modules/ItemSearch.lua:580. Should the log say when saved learned recipes are deleted? (DC-5) Recommendation: Yes. The rule names pruning as a flow to trace, and this is the only deletion with no line.
- `DEBUG:missing:settings/Schema.lua:SchemaRuntime:tooltip.order`, settings/Schema.lua:187. Should a changed list or color setting show its value in the log? (DC-6) Recommendation: Yes. The library already takes a format function for this; the addon passes none.
- `DEBUG:missing:modules/ItemSearchPrices.lua:Visit`, modules/ItemSearchPrices.lua:143. Should the vendor price and recipe recorders say when they hold or skip their work? (DC-7) Recommendation: Yes. A side feature, so it does not block.
- `DEBUG:missing:modules/ItemSearch.lua:Ask`, modules/ItemSearch.lua:539. Should the log say when loading or indexing waits for combat to end? (DC-8) Recommendation: Yes. The report gives the state at one moment; the trace should show that it was held and then let go.
- `DEBUG:missing:modules/ItemSearchVerdict.lua:PeekJudge`, modules/ItemSearchVerdict.lua:852. Should an error caught while judging an item reach the log? (DC-9) Recommendation: Yes. Without it, a broken scorer looks like a wrong badge.
- `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip:answer`, modules/ItemSearchTip.lua:1440. Should the hover lines carry the answer the block gave: the verdict and its reason, and a creature's worth per kill? (DC-10) Recommendation: Yes. Open bug #21 is about a wrong worth per kill, and no log line today shows the figure. No line is added.
- `DEBUG:missing:modules/ItemSearchWaypoint.lua:Set`, modules/ItemSearchWaypoint.lua:242. Should every waypoint click leave a line, not only the addon's own arrow? (DC-11) Recommendation: Yes. One line per click, in place of the arrow's own line.
- `DEBUG:missing:core/SearchMaster.lua:OnEnable`, core/SearchMaster.lua:218. Should the log open with which optional addons were found? (DC-12) Recommendation: Yes.
- `DEBUG:missing:diagnostics:state`, modules/Diagnostics.lua:23. Should the diagnostics report say what the open window shows? (DC-13) Recommendation: Yes. A report on one item or creature starts with which one it was.
- `DEBUG:noise:modules/ItemSearchTip.lua:onTooltip`, modules/ItemSearchTip.lua:1440. Should holding the pointer still on one item or creature stop filling the log? (DC-14) Recommendation: Yes. A minute on one item could push about 300 lines into a 3000-line log. Slow hovers, which these lines exist for, still show.
- `DEBUG:noise:modules/ItemSearchWindow.lua:paintLeft`, modules/ItemSearchWindow.lua:918. Should the search list's line appear only when the list changed? (DC-15) Recommendation: Yes.
- `SIM:2026-12-28:TS-6`, docs/test-sim/2026-12-28/03_FIX_LIST.md:29. Should a creature with a single spawn read "1 spawn" instead of "1 spawns"? (TS-6) Recommendation: Yes. One new string and one test; nothing else moves.
- `SIM:2026-12-09:TS-8`, docs/test-sim/2026-12-28/03_FIX_LIST.md:30. Should test mode also show the verdict on a piece of gear and on a new collectible, using a stand-in for the library's gear judge? (TS-7, carried since 2026-12-09) Recommendation: Leave. A made-up judge would hide the library's real answer, and the comparison tooltip is the game's own.
- `DEAD:modules/ItemSearchGrid.lua:ISG.PaintLabel`, modules/ItemSearchGrid.lua:636. Should the unused name ISG.PaintLabel be removed? Recommendation: Yes. One line, no player sees a change.
- `DEAD:settings/Schema.lua:NS.ResolvePath`, settings/Schema.lua:214. Should the unused name NS.ResolvePath be removed? Recommendation: Yes. One line, no player sees a change.
- `DEAD:modules/ItemSearchModel.lua:IS.Cap`, modules/ItemSearchModel.lua:1283. Should IS.Cap, which only its own tests call, be removed with those tests? Recommendation: Yes. No player sees a change.
- `DEAD:modules/TipMarks.lua:TM.ItemName`, modules/TipMarks.lua:58. Should TM.ItemName, which only its own test calls, be removed with that test? Recommendation: Yes. No player sees a change.
- `DOCS:comments:stale-statements`, core/Constants.lua:158. Should the code comments that describe older behavior be corrected, with no code changed? Recommendation: Yes. Comments only; the docs already say the same after this sync.
- `README:the Indexing done chat line`, README.md:61 (code: defaults/Profile.lua:36, core/AnnounceSetup.lua:45). Should the README explain the "Indexing done" line that Search Master can print in chat after you log in? Recommendation: Yes. Players see it without asking for it, and Usage stays within its word limits.
- `README:the waypoint arrow's drag and right-click menu`, README.md:99 (code: modules/ItemSearchWaypoint.lua:165, :178). Should the README say that Search Master's own arrow can be dragged and has a right-click menu? Recommendation: Yes. Two short sentences, and clearing a waypoint is something every player will want.
- `BLIND:tests/test_item_search_head_icons.lua` (blocks the release), tests/test_item_search_head_icons.lua:60. Should the loop at line 60 of tests/test_item_search_head_icons.lua be rewritten so the complexity check sees every function in the file? (The same fix as IS-48: one yes covers both.) Recommendation: Yes. It is the only thing failing the release's test gate, and no addon code changes.
- `DOCS:docs/performance.md:budget-check-count`, docs/performance.md:942. Should docs/performance.md say 82 frame-budget checks instead of 83? Recommendation: Yes. One number in one document.

One more question changes nothing here:

- `DEBUG:unsafe:LibKa0s/Verdict.lua:Debug`, libs/LibKa0s/Verdict.lua:226. Should this be reported on LibKa0s: the verdict engine builds its debug text even when the addon's logging is off? (DC-16) Recommendation: Yes, as a low-severity issue. A yes files a public issue on LibKa0s; nothing changes in this addon. The engine's other lines are rare, so the cost is small.

Also:

- The version: 2.3.0 is proposed (03_VERSION.md). `/dev-copilot:wow-release` asks for it.
- Warnings to read: W1 (13 older smoke rows), W2 (bug #21 and 4 enhancements), W3 (screenshots older than the
  tooltips), W6 (10 Low deviations), W7 (10 debug rows). IS-38 in W1 decides deviation IS-28.

## A command

- `/dev-copilot:wow-pre-release SearchMaster` again, once the answers are saved. It runs the rest:
  - `/dev-copilot:wow-apply-fixes` for the accepted code rows, `IS-47` (B17) among them.
  - `/dev-copilot:wow-debug-coverage fix` for the accepted DC rows (B18).
  - `/dev-copilot:sync-docs` for B13: docs/ARCHITECTURE.md:278, :313-315, docs/forever-quirks.md:324-329,
    docs/performance.md:942, the comments and the unused names.
  - `/dev-copilot:wow-readme apply` for B16: README.md:61 and README.md:99.
  - `/dev-copilot:wow-automated-tests release=2.3.0 commit` for B4 and B15.
- `/dev-copilot:wow-screenshot-showcase` for W3, if the owner wants new screenshots.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready.

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply` (releasing-§4 step 6), then this checklist again with `after-bump`.
