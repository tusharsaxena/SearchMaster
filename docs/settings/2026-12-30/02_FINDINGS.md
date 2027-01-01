# 02 Findings: Ka0s Search Master settings (2026-12-30)

Counts: 4 coverage findings, 4 arrangement findings, 11 groups of wording, 1 for the library. Nothing here stops a release.

## Coverage now

All on WoW Forever, the only client. Of the 17 element lines in `01_INVENTORY.md`, every surface has a switch or takes its look from the skin. Two looks a player meets have no control: the arrow's opacity and the drop chance bars' texture. The other `—` marks are window and tooltip geometry, data rules and waits, all proposed for the register. Of the 15 knob lines, 1 is registered (F), 1 is on rows, 1 is the library's and 12 go to the register.

## Missing (SC)

- **SC-1 (P2), Defaults does not ask first.** One press on the header button (`settings/Pages.lua:105`) clears stat weights and unwanted types (Keep or Sell), the Always hide and Never hide lists and the section order (Creatures), and the section order and icons (Items). options-ui-§13 requires a question when a page's Defaults reaches a collection the player built. D-1.
- **SC-2 (P2), arrow opacity.** The library composes *Arrow opacity* when the host names a path for `alpha` (`libs/LibKa0s/WaypointArrowSettings.lua:184`). `WP.PATHS` (`modules/ItemSearchWaypoint.lua:50`) names none. options-ui-§25. D-2.
- **SC-3 (P2), bar texture.** `modules/ItemSearchGrid.lua:469` fills the bars with a flat color, so *Texture* on the Skin tab reaches none of this addon's own bars. options-ui-§25, §35. D-3.
- **SC-4 (P3), the register.** `docs/settings-panel.md` has its Fixed by design table, with one row whose trigger has not fired. 17 more elements and knobs belong there. options-ui-§27. D-4.

No open issue asks for a setting, and there is no comment record for this addon in the CurseForge journal.

## Misplaced (SL)

- **SL-1, Items > Badge > Look** holds 13 rows, over the ceiling of 12 (options-ui-§34). D-5.
- **SL-2, Items > Contents > Details** is a heading over one row, *Hide completed quests* (options-ui-§7). It is a filter, and *Filters and data* is on the same tab. D-6.
- **SL-3, the drops list's settings are in three places on Creatures:** *Top drops order* (General > Display), *Hide gray drops* (Contents > Details) and *Show world drops* (Contents > Drops). options-ui-§31. D-7.
- **SL-4, Creatures > Search Master window.** *Search finds* decides what the window's search box lists, items included, so it is a window setting on the creature page. *Drops table* is a heading over one row. options-ui-§31, §7. D-8.

## Badly worded (SR)

- **SR-1, everywhere: the default is not stated** on 58 host rows (color swatches and maps left out). options-ui-§32. D-9.
- **SR-2, General > Master controls.** The reset question leaves out "or added" (`settings/General.lua:28`), which options-ui-§12 fixes word for word. D-10.
- **SR-3, page Defaults tooltips.** The three in `settings/Pages.lua:41`, `:58` and `:95` do not follow the glossary's pattern (options-ui-§33). D-11.
- **SR-4, Items > Item tooltip.** *Rows per section* is a *Maximum ...*; the heading *Text size* is on the glossary's Not list; *Comparison tooltips too* and *Separator line* are switches with no verb (options-ui-§33). `tooltip.rows`, the three text sizes and `tooltip.hint` also shape the creature block and do not say so (options-ui-§32). `tooltip.craftSkill` does nothing with Crafting off, and neither dims nor says so (options-ui-§21). D-12.
- **SR-5, Items > Contents.** `tooltip.hideCompleted` dims with the item block's Quests section, yet `modules/NPCSearchTip.lua:235` reads it for creatures. options-ui-§21. D-13.
- **SR-6, Items > Badge.** *Show the Keep / Hold / Auction / Vendor / Toss badge* is 52 characters (options-ui-§35). *Explain the badge* quotes it. D-14.
- **SR-7, Items > Search Master window.** The switch's tooltip is not in the *Enable* pattern (options-ui-§33); *Bar color* writes the tab's name in capitals, which the window does not. D-15.
- **SR-8, Items > Waypoints.** *Waypoint pins* has no verb (options-ui-§33). `settings/ItemSearchArrowRows.lua:33` rewords library rows, which options-ui-§21 leaves in the library's words. D-16.
- **SR-9, Keep or Sell > Prices.** Three rows dim with *Compare with Auctionator prices* and do not name it (options-ui-§21). D-17.
- **SR-10, Creatures > General.** *Show it* does not name its thing (options-ui-§33). D-18.
- **SR-11, Creatures > Contents.** Four texts do not match the code: `creatures.sections.rare` promises to hide the rank, which `modules/NPCSearchTip.lua:463` always writes; `creatures.sections.drops` promises a badge a drop line does not draw (`NT.BadgeGlyph` is used by the window alone, `modules/NPCSearchPane.lua:378`); `creatures.sections.vendor` says "the best three" where the count is `tooltip.rows` (`modules/NPCSearchTip.lua:406`); *Leave out other factions', races' and classes' quests* is 53 characters (options-ui-§35). `creatures.order` and `creatures.hideGray` need Top drops, and `creatures.stillNeedWorld` needs Still need, without dimming or saying so (options-ui-§21). D-19.

## Upstream items

- **UP-1.** `LibKa0s-Verdict-1.0`'s *Sidegrade band* row (`libs/LibKa0s/VerdictSettings.lua:191`) has no unit in its label. Proposed: *Sidegrade band (item levels)* (options-ui-§21). D-20.

## Side findings

- `docs/smoke-tests.md` NS-SET-3 says the label line "drops the rank and spawns" when *Rare and spawn count* is off, and it was reported passed on 2026-12-25. The code and `tests/test_npc_search_tip.lua:395` keep the rank. The step's words are corrected with D-19.
- `NT.BadgeGlyph` lives with the tooltip code but only the window uses it. Nothing to fix here.

## Taste notes

- The four *Hide ...* rows (completed quests, the other faction's vendors, gray drops, common turn-in quests) filter rows of a list. The glossary has *Hide* only for a whole display and no entry for a list filter. For the next standard release.
- *Search Master label*, *Section headings* and *Rows and reasons* are short because their heading says they are font sizes.
- *Automatic*, *Chat only* and the addon names in the Waypoints dropdown read well as they are.

## For another part

- `tests/test_recipe_idle.lua` checks real time and can fail on a busy machine. That is IS-57 in `docs/audits/2026-12-30/02_DEVIATIONS.md`, already asked by the audit.
- Seeds, sample data and debug lines: nothing found.

## Carried forward

- Nothing. Every item of `docs/settings-rework/2026-12-09/` is done.
- The badge's own colors beside its size-only font rows are a recorded deviation (options-ui-§16), not reopened.
- The Wowhead Link window's missing settings mark and its Close button are recorded deviations, not reopened.
