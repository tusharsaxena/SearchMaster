# Search Master: debug coverage, fix list (2026-12-28)

Fifteen findings: 5 block the release (1 unsafe, 4 missing) and 10 do not (8 missing, 2 noise).

Example values are invented.

## Blocking

### DC-1: Should nine debug sites stop building their text while debug logging is off?

- **Id:** `DEBUG:unsafe:modules/ItemSearchTip.lua:onTooltip`
- **Where:** `modules/ItemSearchTip.lua:1423`. **Rule:** debug-logging-§4, §9. **Blocks the release:** yes. **Client:** Forever.
- **Before:** Each item hover builds "item hover 990101" and each creature hover builds two strings, before the check that logging is on. The same happens at modules/NPCSearchTip.lua:734 and :693 (called at :753), modules/ItemSearchWindow.lua:1201, modules/ItemSearchKey.lua:126, modules/Wowhead.lua:352, modules/ItemSearch.lua:239, modules/NPCSearch.lua:336 and core/Bus.lua:51.
- **After:** The timer takes a format and its values and builds the text only when it is on; the other sites pass raw values. The lines read as they do now.
- **How often:** Every hover, window show and key press. No change to the line counts.
- **Test:** Logging off: 100 refills, a window show and both keys build no string at these lines.
- **Recommendation:** Yes. Small strings, but the rule allows none, and hovers are the busiest path the addon has.

### DC-2: Should a hover that writes no block say why?

- **Id:** `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip`
- **Where:** `modules/ItemSearchTip.lua:1417`. **Rule:** debug-logging-§8. **Blocks the release:** yes. **Client:** Forever.
- **Before:** Nothing is logged when a hover stops early: tooltip switched off, ForeverDB not loaded or missing, Shift or the chosen modifier not held, comparison tooltips off, creature blocks off (also :1387, :1422; modules/NPCSearchTip.lua:603, :721, :731).
- **After:** [TIP] item block not written: Shift only is on and Shift is not held -- one line when the reason changes, for items and for creatures; a block that is written resets it.
- **How often:** Once per change of reason. About +5 lines in the measured session, 0 in the steady state.
- **Test:** Play each refusal with logging on: one line with its reason; 100 refills with the same reason add none.
- **Recommendation:** Yes. "Nothing shows in my tooltip" is the likeliest report, and today the trace is silent. Put the helper outside modules/ItemSearchTip.lua, which has 3 lines left under the 1500 cap.

### DC-3: Should a window or key press that is refused leave a line in the log?

- **Id:** `DEBUG:missing:modules/Window.lua:Show`
- **Where:** `modules/Window.lua:42`. **Rule:** debug-logging-§8. **Blocks the release:** yes. **Client:** Forever.
- **Before:** The refusal goes to chat only: window switched off, addon disabled, or a performance capture running (also modules/Window.lua:46, :57; modules/ItemSearchWindow.lua:1369, :1381; modules/ItemSearchSubject.lua:237; modules/ItemSearchKey.lua:110, :117; modules/Wowhead.lua:343, and its test-data refusal at :230).
- **After:** [SEARCH] Search Master key refused: the window is switched off (window.enabled)
- **How often:** Once per refused press or command. +3 lines in the measured session.
- **Test:** Press each key and open the window switched off and stood down: one line each, naming the guard.
- **Recommendation:** Yes. A copied log does not carry chat. The library already logs the refusals of its own slash gate, so those are not repeated.

### DC-4: Should the window say in the log which tab it shows, how many rows it has, and why it is empty?

- **Id:** `DEBUG:missing:modules/ItemSearchWindow.lua:paintTab`
- **Where:** `modules/ItemSearchWindow.lua:1045`. **Rule:** debug-logging-§8. **Blocks the release:** yes. **Client:** Forever.
- **Before:** Opening an item with no facts logs only a timing line, the same as a full one. A tab click logs "matches list kept", which names no tab. The ForeverDB notice (:1065) and the creature and quest tabs (modules/NPCSearchPane.lua:178) are silent too.
- **After:** [SEARCH] detail: item 990101, tab drops, 12 of 40 rows, filters narrowed -- or: detail: item 990102, nothing known (ForeverDB loaded) -- on change only.
- **How often:** Once per subject, tab, filter or row-count change. About +6 lines in the measured session, 0 in the steady state.
- **Test:** Show an item with no facts, one with facts, then click a tab: three lines, the first naming why; 100 repaints add none.
- **Recommendation:** Yes. It answers "the window is empty" and "rows are missing".

### DC-5: Should the log say when saved learned recipes are deleted?

- **Id:** `DEBUG:missing:modules/ItemSearch.lua:Learned`
- **Where:** `modules/ItemSearch.lua:580`. **Rule:** debug-logging-§8. **Blocks the release:** yes. **Client:** Forever.
- **Before:** Once a session, recipes learned from the profession window that the shipped table now covers are removed from the saved data, and the count returned is thrown away.
- **After:** [SEARCH] learned recipes: 3 dropped, now in the shipped table -- nothing when none is dropped.
- **How often:** At most once a session, usually never.
- **Test:** A stored recipe the shipped table has: one line with the count; none stored: no line.
- **Recommendation:** Yes. The rule names pruning as a flow to trace, and this is the only deletion with no line.

## Not blocking

### DC-6: Should a changed list or color setting show its value in the log?

- **Id:** `DEBUG:missing:settings/Schema.lua:SchemaRuntime:tooltip.order`
- **Where:** `settings/Schema.lua:187`. **Rule:** debug-logging-§10. **Blocks the release:** no. **Client:** Forever.
- **Before:** [Set] creatures.sectionOrder = table: 0x6154762654e0 -- the same for all 22 settings that hold a table: section orders, icons, colors, quest lists, weights, unwanted types.
- **After:** [Set] creatures.sectionOrder = quests, drops, inLog, ...; a color as its hex value; a long map as its number of entries.
- **How often:** One line per write, as now.
- **Test:** Write an order, a color and a map: the line holds the value and never "table:".
- **Recommendation:** Yes. The library already takes a format function for this; the addon passes none.

### DC-7: Should the vendor price and recipe recorders say when they hold or skip their work?

- **Id:** `DEBUG:missing:modules/ItemSearchPrices.lua:Visit`
- **Where:** `modules/ItemSearchPrices.lua:143`. **Rule:** debug-logging-§8. **Blocks the release:** no. **Client:** Forever.
- **Before:** Silent when recording is off, in combat, when no vendor can be read, or when the held visit runs later (also :146, and modules/ItemSearchLearn.lua:71).
- **After:** [SEARCH] vendor prices: held for combat -- [SEARCH] vendor prices: not read (recording is off) -- one line per change of reason, and one when held work runs.
- **How often:** On change. About +3 lines in the measured session.
- **Test:** Open a vendor in combat, then leave combat: a held line and a run line; 100 visits with nothing new add none.
- **Recommendation:** Yes. A side feature, so it does not block.

### DC-8: Should the log say when loading or indexing waits for combat to end?

- **Id:** `DEBUG:missing:modules/ItemSearch.lua:Ask`
- **Where:** `modules/ItemSearch.lua:539`. **Rule:** debug-logging-§8. **Blocks the release:** no. **Client:** Forever.
- **Before:** Silent when combat holds the ForeverDB load, the ForeverDB_Full load (:472), the item-name index (:326), the creature index (modules/NPCSearch.lua:139, :177, :191) or the default keys (modules/ItemSearchKey.lua:146, :203). Only the diagnostics report shows the waits.
- **After:** [SEARCH] held for combat: ForeverDB load -- and when it goes on: [SEARCH] combat over: creature index goes on.
- **How often:** One line per hold and one per release.
- **Test:** Ask for the load in combat: one held line; leave combat: one line saying it goes on.
- **Recommendation:** Yes. The report gives the state at one moment; the trace should show that it was held and then let go.

### DC-9: Should an error caught while judging an item reach the log?

- **Id:** `DEBUG:missing:modules/ItemSearchVerdict.lua:PeekJudge`
- **Where:** `modules/ItemSearchVerdict.lua:852`. **Rule:** debug-logging-§8. **Blocks the release:** no. **Client:** Forever.
- **Before:** Four guarded calls (:852, :858, :862, :885) drop the error; the badge then goes on as if the gear had no verdict.
- **After:** [SEARCH] verdict: the judge raised for item 990101: <error> -- once per distinct error.
- **How often:** Once per distinct error; normally never.
- **Test:** A judge that raises: one line with the message; 100 more raises of the same error add none.
- **Recommendation:** Yes. Without it, a broken scorer looks like a wrong badge.

### DC-10: Should the hover lines carry the answer the block gave: the verdict and its reason, and a creature's worth per kill?

- **Id:** `DEBUG:missing:modules/ItemSearchTip.lua:onTooltip:answer`
- **Where:** `modules/ItemSearchTip.lua:1440`. **Rule:** debug-logging-§8. **Blocks the release:** no. **Client:** Forever.
- **Before:** The item line holds times and the number of lines; the creature line (modules/NPCSearchTip.lua:753) holds times and the number of drops.
- **After:** The same line with "verdict=Auction (1200c after cut, vendor 300c)" or "worth=192c per kill, 40 priced drops" at its end.
- **How often:** Part of an existing line. +0 lines.
- **Test:** A hover with the badge on: the line names the verdict and its reason; a creature with drops: its worth.
- **Recommendation:** Yes. Open bug #21 is about a wrong worth per kill, and no log line today shows the figure. No line is added.

### DC-11: Should every waypoint click leave a line, not only the addon's own arrow?

- **Id:** `DEBUG:missing:modules/ItemSearchWaypoint.lua:Set`
- **Where:** `modules/ItemSearchWaypoint.lua:242`. **Rule:** debug-logging-§8. **Blocks the release:** no. **Client:** Forever.
- **Before:** Logged only when Search Master's arrow is used. TomTom, chat only, a failed TomTom hand-over, a place with no coordinates and a refused map are silent.
- **After:** [SEARCH] waypoint: Spot at map 9901, shown by TomTom -- or: waypoint not set: the place has no coordinates.
- **How often:** Once per click. +1 line in the measured session.
- **Test:** Set a waypoint each way and each refusal: one line, naming the method or the reason.
- **Recommendation:** Yes. One line per click, in place of the arrow's own line.

### DC-12: Should the log open with which optional addons were found?

- **Id:** `DEBUG:missing:core/SearchMaster.lua:OnEnable`
- **Where:** `core/SearchMaster.lua:218`. **Rule:** debug-logging-§8. **Blocks the release:** no. **Client:** Forever.
- **Before:** Only the diagnostics report names ForeverDB, Auctionator and TomTom, and neither output says whether Pawn is loaded.
- **After:** [Init] optional addons: ForeverDB yes, ForeverDB_Full no, Auctionator yes, TomTom no, Pawn no -- one line, held until logging is turned on; Pawn added to the report too.
- **How often:** Once a session. +1 line.
- **Test:** Enable, then turn logging on: one line with all five; a second enable adds none.
- **Recommendation:** Yes.

### DC-13: Should the diagnostics report say what the open window shows?

- **Id:** `DEBUG:missing:diagnostics:state`
- **Where:** `modules/Diagnostics.lua:23`. **Rule:** debug-logging-§14. **Blocks the release:** no. **Client:** Forever.
- **Before:** window shown=true testMode=false locked=false minimized=false -- not the item or creature, the tab, the search text or the filters.
- **After:** One more line: window subject=npc 990001 tab=drops search="blade" searchTab=items filters=worldDrops
- **How often:** +1 line in the report (50 to 51 with DC-12's Pawn field on an existing line).
- **Test:** Report with a creature open: the line names it and its tab; stood down: the line is not there.
- **Recommendation:** Yes. A report on one item or creature starts with which one it was.

### DC-14: Should holding the pointer still on one item or creature stop filling the log?

- **Id:** `DEBUG:noise:modules/ItemSearchTip.lua:onTooltip`
- **Where:** `modules/ItemSearchTip.lua:1440`. **Rule:** debug-logging-§9. **Blocks the release:** no. **Client:** Forever.
- **Before:** One timing line per refill: 100 refills of the same item gave 100 lines, and 100 of the same creature gave 100 (modules/NPCSearchTip.lua:753). The code's own note puts the game's refills at about five a second; nobody has measured it.
- **After:** The first hover writes its line. A refill of the same subject writes one only when it is slow (16 ms or more) or its answer changed.
- **How often:** Steady state 200 lines to 0.
- **Test:** 100 refills of one item: one line; a slow refill: one more.
- **Recommendation:** Yes. A minute on one item could push about 300 lines into a 3000-line log. Slow hovers, which these lines exist for, still show.

### DC-15: Should the search list's line appear only when the list changed?

- **Id:** `DEBUG:noise:modules/ItemSearchWindow.lua:paintLeft`
- **Where:** `modules/ItemSearchWindow.lua:918`. **Rule:** debug-logging-§9. **Blocks the release:** no. **Client:** Forever.
- **Before:** Each repaint writes "matches painted: ...", even when nothing changed (100 repaints, 100 lines), or "matches list kept" (:1128). Changing one color setting adds one as well.
- **After:** "matches painted: ..." once per change of its own text; "matches list kept" goes.
- **How often:** Steady state 100 lines to 0; about 4 fewer in the measured session.
- **Test:** 100 repaints of an unchanged window: no line; a new search: one.
- **Recommendation:** Yes.

## Listed by the audit already

- **IS-47** (`docs/audits/2026-12-28/02_DEVIATIONS.md`): with debug logging on, the long-frame watch keeps running and
  logging while the addon is disabled (`core/DebugTiming.lua:198`). Not asked again here.

## For LibKa0s

### DC-16: Should this be reported on LibKa0s: the verdict engine builds its debug text even when the addon's logging is off?

- **Id:** `DEBUG:unsafe:LibKa0s/Verdict.lua:Debug`
- **Where:** `libs/LibKa0s/Verdict.lua:226`
- **Before:** It formats the line whenever the addon passed a debug function, without asking whether logging is on. It runs on each changed gear snapshot, each full item cache and each finished score retry.
- **After:** The library asks the addon first, as its settings module already does with debugEnabled.
- **Recommendation:** Yes, as a low-severity issue. A yes files a public issue on LibKa0s; nothing changes in this addon. The engine's other lines are rare, so the cost is small.
- The addon counts lazy gear reads by matching this line's text (`core/VerdictSetup.lua:115`), so a fix in the
  library needs that count to come from somewhere else, or to matter only while logging is on.

## Side findings

None.
