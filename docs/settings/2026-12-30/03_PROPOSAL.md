# 03 Proposal: Ka0s Search Master settings (2026-12-30)

Nothing here is built. Each decision waits for the owner's ruling, saved as a question in `docs/pre-release-checklist/attempt.json` under the id beside it.

## Target panel

With every decision taken. (new), (moved) and (words) mark what changes; everything else stays where it is.

- **General** > Master controls, Window, Skin, Keybindings. No row moves: options-ui-§15, §20 and §24 fix the order. The reset question is reworded.
- **Items**
  - *Item tooltip*: the master switch; **Display**: Show on comparison tooltips (words), Maximum rows per section (words), Show the key hint, Only while holding Shift, Show the separator line (words), Show recipe skill levels (words); **Font size** (words): Search Master label, Section headings, Rows and reasons.
  - *Contents*: **Sections** list; **Section icons**; **Filters and data**: Hide completed quests (moved, words), Only professions you know, Hide the other faction's vendors, Record vendor prices.
  - *Badge*: **In the tooltip**: Show the verdict badge (words), Explain the badge; **Font** (new heading): Font size, Font flags; **Colors** (new heading): Use the skin's colors and the ten swatches.
  - *Search Master window*: **Opening and data**: 3; **Search finds** (moved): Items, Creatures, Quests; **Bars**: 3.
  - *Waypoints*: **Map pins**: Show waypoint pins (words), Waypoints; **Arrow look**: 5 and Arrow opacity (new); **Arrow text**: 12; **Arrow position**: 3 and the button.
- **Creatures**
  - *General*: the master switch; **Display**: Show the block (words), Show the spawn count (moved, words).
  - *Contents*: **Sections** list; **Drops**: Top drops order (moved), Hide gray drops (moved), Show world drops, Include world-drop recipes in Still need, Drops table starts sorted by (moved); **Quests**: Leave out quests you can't take (words), Group repeatable turn-ins into one row, Hide common turn-in quests, and the two lists.
  - The *Search Master window* tab is gone.
- **Keep or Sell** > Prices (words), Scoring, Weights, Unwanted types.
- **Profiles**: unchanged.

The decisions do not depend on each other. If D-8 is kept, *Drops table starts sorted by* stays on its tab. If D-7 is kept, D-19 still renames the spawn count where it is.

### Sketches

```
Items > Badge
In the tooltip
[x] Show the verdict badge          [x] Explain the badge
Font                                                          (new heading)
Font size [10]                      Font flags [None v]
Colors                                                        (new heading)
[x] Use the skin's colors
Keep text color [#]                 Keep background color [#]
  ... Hold, Auction, Vendor, Toss the same

Items > Contents, from the end of the icon choosers
Filters and data
[x] Hide completed quests (moved)   [x] Only professions you know
[x] Hide the other faction's vendors [x] Record vendor prices

Items > Search Master window
Opening and data
[x] Enable the Search Master window
Load ForeverDB (Full) [v]           [x] Keep the search indexes
Search finds                                                  (moved)
[x] Items       [x] Creatures
[x] Quests
Bars
Bar color [#]                       [ ] Use class color
[x] Use the skin's color

Items > Waypoints > Arrow look, last line
Arrow scale [1]                     Arrow opacity [100%]      (new)
   at 10%: a faint arrow and distance; at 100%: as today

Creatures > General
[x] Add Search Master to creature tooltips
Display
Show the block [Always v]           [x] Show the spawn count  (moved)

Creatures > Contents
Sections: the drag list, 8 rows
Drops
Top drops order [v] (moved)         [ ] Hide gray drops (moved)
[ ] Show world drops                [ ] Include world-drop recipes in Still need
Drops table starts sorted by [v]                              (moved)
Quests
[x] Leave out quests you can't take [x] Group repeatable turn-ins into one row
[x] Hide common turn-in quests
Always hide these quests ...        Never hide these quests ...
```

## Decisions

### D-1 (`SETTINGS:gap:settings/Pages.lua:page-defaults`)

Should the Defaults button ask first on the three pages where it clears something you built yourself?

- **Today:** One click, with no question, clears your stat weights and unwanted types on Keep or Sell, your Always hide and Never hide quest lists on Creatures, and your section order and chosen icons on Items.
- **After:** Each of the three asks Yes or No first and names what is lost. The button still resets the whole page.
- **Recommendation:** Yes: typed weights and quest lists cannot be brought back, and the standard asks for this question.
- **Findings:** SC-1
- **Evidence:** `settings/Pages.lua:105`
- **Options:** build, fixed or later

### D-2 (`SETTINGS:gap:settings/ItemSearchArrowRows.lua:arrow-opacity`)

Should the waypoint arrow get an opacity setting?

- **Today:** The arrow is always fully opaque. It has a size setting but no opacity one.
- **After:** An Arrow opacity slider beside Arrow scale on Items > Waypoints, 10% to 100%, starting at 100%.
- **Recommendation:** Yes: the arrow sits over play, and the library already has the slider.
- **Findings:** SC-2
- **Evidence:** `settings/ItemSearchArrowRows.lua:107`
- **Options:** build, fixed or later

### D-3 (`SETTINGS:gap:modules/ItemSearchGrid.lua:bar-texture`)

Should the drop chance bars use the bar texture you pick on the Skin tab?

- **Today:** Picking a Texture on General > Skin changes none of this addon's own bars. The drop chance bars are always a flat color.
- **After:** Once you pick a texture, the drop chance bars use it. Until then they look as they do now.
- **Recommendation:** Yes: today that setting does nothing you can see in Search Master.
- **Findings:** SC-3
- **Evidence:** `modules/ItemSearchGrid.lua:469`
- **Options:** build, fixed or later

### D-4 (`SETTINGS:gap:docs/settings-panel.md:fixed-by-design`)

Do you agree with the list of things that stay fixed on purpose, and should it go into the settings doc?

- **Today:** The Fixed by design table has one row, the thin drop rule. Other fixed sizes, limits and waits are not written down, so each review raises them again.
- **After:** The table gains 17 rows, such as the search showing 50 matches, the verdict panel always showing and the Wowhead window's size. The draft is in docs/settings/2026-12-30/03_PROPOSAL.md.
- **Recommendation:** Yes: documentation only.
- **Findings:** SC-4
- **Evidence:** `docs/settings-panel.md:1`
- **Options:** build, fixed or later

### D-5 (`SETTINGS:move:Items/Badge`)

Should the Look section of the Badge tab be split into Font and Colors?

- **Today:** Look holds 13 settings, one over the limit of 12: the font size, the outline and eleven color settings.
- **After:** Font holds the first two, Colors the other eleven. Nothing stored moves.
- **Recommendation:** Yes: headings only, and it fixes the one section that is over the limit.
- **Findings:** SL-1
- **Evidence:** `settings/ItemSearchRows.lua:219`
- **Options:** do it or keep

### D-6 (`SETTINGS:move:Items/Contents`)

Should Hide completed quests join Filters and data on the Items page?

- **Today:** It stands alone under its own heading, Details, on Items > Contents.
- **After:** It is the first setting under Filters and data, and the Details heading is gone.
- **Recommendation:** Yes: it is a filter, and a heading over one setting is not allowed.
- **Findings:** SL-2
- **Evidence:** `settings/ItemSearchRows.lua:277`
- **Options:** do it or keep

### D-7 (`SETTINGS:move:Creatures/Contents`)

Should the settings for Top drops sit together on the Creatures page?

- **Today:** Top drops order is on the General tab, Hide gray drops is under Details, and Show world drops is under Drops.
- **After:** All three are under Contents > Drops. The spawn count setting moves to General > Display, and the Details heading is gone.
- **Recommendation:** Yes: one place for everything that shapes the drops list. Same page, so its Defaults button covers what it did.
- **Findings:** SL-3
- **Evidence:** `settings/CreatureRows.lua:111`
- **Options:** do it or keep

### D-8 (`SETTINGS:move:Creatures/Search Master window`)

Should the search box settings move from the Creatures page to the Items page, beside the other window settings?

- **Today:** Creatures has a second Search Master window tab: whether the search lists items, creatures and quests, and how a creature's drops start sorted.
- **After:** The three search settings go to Items > Search Master window. The sort order goes to Creatures > Contents > Drops. The second tab is gone. The Items page's Defaults button then resets the search settings.
- **Recommendation:** Yes: the window's settings are in one place, and nothing stored moves.
- **Findings:** SL-4
- **Evidence:** `settings/CreatureRows.lua:196`
- **Options:** do it or keep

### D-9 (`SETTINGS:words:all/defaults`)

Should every setting's tooltip say its default value?

- **Today:** 58 settings on Items, Creatures, Keep or Sell > Prices and General do not say it. The settings the shared library draws already do.
- **After:** All of them do, taken from the setting itself so it cannot go out of date.
- **Recommendation:** Yes: tooltip text only.
- **Findings:** SR-1
- **Evidence:** `settings/RowMakers.lua:1`
- **Options:** fix or keep

### D-10 (`SETTINGS:words:General/Master controls`)

Should the Reset all settings question warn that things you added are discarded too?

- **Today:** "Everything you have configured in it is discarded"
- **After:** "Everything you have configured or added in it is discarded", which covers your weights and quest lists.
- **Recommendation:** Yes: it is the wording every Ka0s addon must use.
- **Findings:** SR-2
- **Evidence:** `settings/General.lua:28`
- **Options:** fix or keep

### D-11 (`SETTINGS:words:all/page-defaults`)

Should the tooltips of the pages' Defaults buttons follow the shared pattern?

- **Today:** "Reset the Items page's settings (...) to their defaults."
- **After:** "Restore every Items setting on this profile to its default: ...", on Items, Creatures and Keep or Sell, naming first what you built yourself.
- **Recommendation:** Yes: text only, the same form in every Ka0s addon.
- **Findings:** SR-3
- **Evidence:** `settings/Pages.lua:41`
- **Options:** fix or keep

### D-12 (`SETTINGS:words:Items/Item tooltip`)

Rename four things on the Item tooltip tab, and say which settings change creature tooltips too?

- **Today:** Comparison tooltips too; Rows per section; Separator line; the heading Text size. Row count, text sizes and the key hint also change creature tooltips and do not say so. Show recipe skill levels stays lit while Crafting is off.
- **After:** Show on comparison tooltips; Maximum rows per section; Show the separator line; Font size. The tooltips name both. Show recipe skill levels dims while Crafting is off. The exact words are in docs/settings/2026-12-30/03_PROPOSAL.md.
- **Recommendation:** Yes: names and tooltip text, and one setting that dims when it does nothing.
- **Findings:** SR-4
- **Evidence:** `settings/ItemSearchRows.lua:238`
- **Options:** fix or keep

### D-13 (`SETTINGS:words:Items/Contents`)

Should Hide completed quests stay usable while the item tooltip's Quests section is off?

- **Today:** It dims then, though it still hides completed quests on creature tooltips. Its tooltip does not mention creatures.
- **After:** It stays lit, and says it covers item and creature tooltips.
- **Recommendation:** Yes: today you have to turn Quests on to change what creature tooltips show.
- **Findings:** SR-5
- **Evidence:** `settings/ItemSearchRows.lua:277`
- **Options:** fix or keep

### D-14 (`SETTINGS:words:Items/Badge`)

Rename the badge switch to Show the verdict badge?

- **Today:** Show the Keep / Hold / Auction / Vendor / Toss badge: 52 characters, where 40 is the limit.
- **After:** Show the verdict badge. The five words stay in its tooltip.
- **Recommendation:** Yes: name only.
- **Findings:** SR-6
- **Evidence:** `settings/ItemSearchRows.lua:211`
- **Options:** fix or keep

### D-15 (`SETTINGS:words:Items/Search Master window`)

Reword two tooltips on the Items page's Search Master window tab?

- **Today:** The window switch's tooltip ends "Off, it does not open, ...", and Bar color speaks of "DROPS FROM", which no longer matches the tab's name on screen.
- **After:** "Turn the Search Master window on. While it is off, ...", and "the Drops from tab".
- **Recommendation:** Leave is fine too: text only, and few players would notice.
- **Findings:** SR-7
- **Evidence:** `settings/ItemSearchRows.lua:316`
- **Options:** fix or keep

### D-16 (`SETTINGS:words:Items/Waypoints`)

Rename Waypoint pins, and let the arrow settings use the shared library's own words?

- **Today:** Waypoint pins. The arrow settings carry this addon's own copies of eight texts, some of them older than the library's; the unit choice reads only Compact.
- **After:** Show waypoint pins. The copies go, so the texts match other Ka0s addons, and the choice reads Compact (4.2k yd).
- **Recommendation:** Yes: names and tooltip text only.
- **Findings:** SR-8
- **Evidence:** `settings/ItemSearchArrowRows.lua:33`
- **Options:** fix or keep

### D-17 (`SETTINGS:words:Keep or Sell/Prices`)

Should the three auction settings say they need Compare with Auctionator prices?

- **Today:** Auction duration, Auction house cut and Auction must beat vendor by dim while that switch is off, but their tooltips name only the Auctionator addon.
- **After:** Their tooltips also end "Needs Compare with Auctionator prices."
- **Recommendation:** Yes: it explains why they are dimmed.
- **Findings:** SR-9
- **Evidence:** `settings/ItemSearchRows.lua:134`
- **Options:** fix or keep

### D-18 (`SETTINGS:words:Creatures/General`)

Rename Show it on the Creatures page to Show the block?

- **Today:** Show it, a dropdown that starts on Always and offers Shift, Ctrl or Alt.
- **After:** Show the block, with the same choices.
- **Recommendation:** Yes: name only, and the label then says what is shown.
- **Findings:** SR-10
- **Evidence:** `settings/CreatureRows.lua:105`
- **Options:** fix or keep

### D-19 (`SETTINGS:words:Creatures/Contents`)

Correct four settings on the Creatures page that promise something else than they do?

- **Today:** Rare and spawn count says it hides the rank, but only the spawn count goes. Top drops promises a badge on each drop, and there is none. Vendor stock says the best three, but the count is Rows per section. The switch for quests you cannot take is 53 characters long.
- **After:** Show the spawn count; Top drops without the badge; Vendor stock names the right setting; Leave out quests you can't take. The settings that need Top drops or Still need say so and dim with them. The exact words are in docs/settings/2026-12-30/03_PROPOSAL.md.
- **Recommendation:** Yes: names, tooltip text and dimming. What the tooltips on creatures show does not change.
- **Findings:** SR-11
- **Evidence:** `settings/CreatureRows.lua:158`
- **Options:** fix or keep

### D-20 (`SETTINGS:words:LibKa0s/Sidegrade band`)

Should LibKa0s be asked to add a unit to the Sidegrade band label?

- **Today:** Keep or Sell > Scoring shows Sidegrade band with a plain 0 to 20. The shared library writes that label.
- **After:** Sidegrade band (item levels), in every addon that draws it. Nothing changes in Search Master until the library does.
- **Recommendation:** Yes: a small report on LibKa0s; it does not hold this release.
- **Findings:** UP-1
- **Evidence:** `libs/LibKa0s/VerdictSettings.lua:191`
- **Options:** report it or leave it

## New controls in full

| Field | Page Defaults question (D-1) | Arrow opacity (D-2) | Bar texture (D-3) |
|---|---|---|---|
| Element | header Defaults on Items, Creatures and Keep or Sell, `settings/Pages.lua:105` | the waypoint arrow and its distance, `modules/ItemSearchWaypoint.lua:50` | the drop chance bars on Drops from and Drops, `modules/ItemSearchGrid.lua:469` |
| Kind | behavior, no stored value | row, composed by the library | token (`bar.texture`), through the existing Skin tab override |
| Control | a Yes / No question | slider, percent readout | the Skin tab's own Texture picker; no new row |
| Label and tooltip | see below | Arrow opacity. "Opacity of the arrow and its distance. Default: 100%." The library's words. | Texture, the library's words, unchanged |
| Default | n/a | 1, today's value | no texture picked: the flat color drawn today |
| Range and units | n/a | 0.1 to 1 by 0.05, percent | the media list |
| Scope | n/a | profile | profile, as stored now (`skin.texture`) |
| Placement | the header | Items > Waypoints > Arrow look, right of Arrow scale | General > Skin, as now |
| Hot path | no | no: the library sets it when it changes | hot, painted a row at a time: the texture path is resolved once and dropped on a skin change |
| Apply | live | live | live |
| Stored key | none | new: `arrow.alpha` | none |
| Test | the press opens the question and resets nothing; Yes resets; both refuse in combat | the default reproduces today; `/sm set arrow.alpha` keeps the bounds; the arrow gets the value | no texture picked paints the flat color; a picked one reaches the bar; the bar keeps its color |
| Smoke | one new row a page | one new row | one new row |
| Clients | WoW Forever | WoW Forever | WoW Forever |
| Follow-ups | settings doc | schema doc, settings doc, README's arrow line | none; perf scenario `itemShowColdMany` covers the paint |

The three questions, each with Yes and No, refused in combat on the press and on the accept:

> Reset the Items page to its defaults? Your section order and section icons are discarded, with every other setting on the page.

> Reset the Creatures page to its defaults? Your Always hide and Never hide quest lists and your section order are discarded, with every other setting on the page.

> Reset the Keep or Sell page to its defaults? Every spec's stat weights and unwanted types are discarded, with the scoring and price settings.

## Words, today and proposed

Each host row also gains "Default: <value>." before its Needs tail, worked out by the library (D-9).

| Decision | Where | Today | Proposed |
|---|---|---|---|
| D-10 | the reset question | Everything you have configured in it is discarded | Everything you have configured or added in it is discarded |
| D-11 | Items Defaults | Reset the Items page's settings (...) to their defaults. | Restore every Items setting on this profile to its default: your section order and section icons, the item tooltip, the badge, the Search Master window and the waypoint arrow. |
| D-11 | Creatures Defaults | Reset the Creatures page's settings (...) to their defaults. | Restore every Creatures setting on this profile to its default: your Always hide and Never hide lists, your section order, and what the creature tooltip shows. |
| D-11 | Keep or Sell Defaults | Reset the Keep or Sell page's settings (...) to their defaults. | Restore every Keep or Sell setting on this profile to its default: every spec's stat weights and unwanted types, the scoring and the auction prices. |
| D-12 | label | Comparison tooltips too | Show on comparison tooltips |
| D-12 | label | Rows per section | Maximum rows per section |
| D-12 | its tooltip | How many rows each section of the tooltip shows, 1 to 20 | The most rows each section of the item and creature tooltips shows, 1 to 20 |
| D-12 | label | Separator line | Show the separator line |
| D-12 | heading | Text size | Font size |
| D-12 | the three sizes and the key hint | the block's | the block's, on item and creature tooltips |
| D-12 | Show recipe skill levels, tail | Needs Add Search Master to item tooltips. | the same, then: Needs Crafting (Items > Contents > Sections). It dims with Crafting off. |
| D-13 | Hide completed quests | Leave the quests you have completed out of the tooltip. ... Needs Quests. | Leave the quests you have completed out of the item and creature tooltips. ... Needs Add Search Master to item tooltips (Items > Item tooltip). |
| D-14 | label, and the tail that quotes it | Show the Keep / Hold / Auction / Vendor / Toss badge | Show the verdict badge |
| D-15 | Enable the Search Master window | Off, it does not open, and with the tooltip block off too ForeverDB is never loaded. | Turn the Search Master window on: search an item, creature or quest and see all that ForeverDB knows of it. While it is off, it does not open, and with the item tooltip off too ForeverDB is never loaded. |
| D-15 | Bar color | the drop chance bars in DROPS FROM | the drop chance bars on the Drops from tab |
| D-16 | label | Waypoint pins | Show waypoint pins |
| D-16 | the arrow rows | this addon's copies | the library's words; only the heading Arrow position stays the host's |
| D-17 | the three auction rows, tail | Needs the Auctionator addon: ... | the same, then: Needs Compare with Auctionator prices. |
| D-18 | label | Show it | Show the block |
| D-12 | its tooltip, which quotes the row count | Each section shows Rows per section rows (...) | Each section shows at most Maximum rows per section rows (...) |
| D-19 | label | Rare and spawn count | Show the spawn count |
| D-19 | its tooltip | the creature's rank (...) and how many spawn points ForeverDB knows | Say on the block's Search Master line how many spawn points ForeverDB knows. The creature's level and rank always show. |
| D-19 | Top drops | Its likeliest drops in the Top drops order, each with its badge; ... | Its drops in the Top drops order; ... |
| D-19 | Vendor stock | the best three for you first | the best for you first, up to Maximum rows per section |
| D-19 | label | Leave out other factions', races' and classes' quests | Leave out quests you can't take |
| D-19 | Top drops order, Hide gray drops, tail | Needs Add Search Master to creature tooltips. | the same, then: Needs Top drops. They dim with it off. |
| D-19 | Include world-drop recipes in Still need, tail | Needs Add Search Master to creature tooltips. | the same, then: Needs Still need (recipes and collectibles). It dims with it off. |

If D-12 is kept, D-19's Vendor stock text says *Rows per section*.

## Fixed by design, draft (D-4)

| Element | Where | Fixed value | Why | Re-open when | Ruled |
|---|---|---|---|---|---|
| Verdict panel always shown | `modules/ItemSearchVerdictPanel.lua:122` | under Matches for every item | It is part of the window's layout, and without it the window has no place for the verdict | A player asks for the window without it | pending |
| Badge icon and score | `core/Constants.lua:191` | both always drawn | The score says how sure the word is; without it the badge misleads | The score leaves the design | pending |
| Verdict bars, weights and the 2 reasons shown | `core/Constants.lua:207` | the verdict table | They are one model tuned together; moving one breaks the scores of the others | The verdict model is redone | pending |
| Auction deposit rates and least deposit | `core/Constants.lua:231` | 5%, 20% and 60%; 1 silver | The game's own rule | The game changes it, or a measured deposit differs | pending |
| World drop line | `core/Constants.lua:289` | 0.1% | It follows the data; Show world drops is the player's control | ForeverDB's chances change enough that the line misleads | pending |
| Common turn-in and world recipe counts | `core/Constants.lua:302`, `:308` | 100 and 20 creatures | They follow the data; each rule has its own switch | A quest or recipe lands on the wrong side | pending |
| Creatures counted as near your level | `modules/ItemSearchModel.lua:840` | 5 below to 3 above | It only orders the list; every creature is still in it | Players report the wrong creature first | pending |
| Limits on lists | `core/Constants.lua:311`, `modules/ItemSearchHistory.lua:17`, `modules/ItemSearchCells.lua:699`, `core/Constants.lua:279` | 50 matches a group, 50 steps back, 6 sources in a row tooltip, 12 Still need candidates | They bound memory and time per hover; a longer name narrows the search | A player reaches one in play | pending |
| Recorded prices kept | `core/Constants.lua:241` | 5000 | It bounds the saved file; the oldest go first | A player loses a price they needed | pending |
| Waits, retries and work per frame | `core/Constants.lua:145`, `:202`, `:216`, `:242`, `core/ForeverDBSetup.lua:75` | 0.25 to 5 seconds, and the budgets beside them | They keep the game smooth and mean nothing to a player | The performance budgets change | pending |
| Window text and row height | `modules/ItemSearchGrid.lua` | the skin font's own size | Master scale sizes the window as one; its two size rows were taken out at the owner's request (ISF-DW-05) | A player cannot read it at a scale that fits | pending |
| Least and opening window size | `core/Constants.lua:310` | 900 by 520, opens at 1180 by 680 | Below it the columns do not fit; the grip and drag are the player's control and are kept | A column leaves for good | pending |
| Pane widths, split, columns and row geometry | `core/Constants.lua:202`, `:311` | 260 wide, 40% to the verdict | Geometry of a many-pane window | The panes change | pending |
| Row, pin and dim wash strengths | `modules/ItemSearchGrid.lua:64`, `:292`, `modules/ItemSearchGroups.lua:33`, `modules/ItemSearchSubject.lua:36` | 0.26, 0.5, 0.45, 0.35 | The hue is the skin's; the strength keeps the text on it readable | A skin makes a row hard to read | pending |
| Tooltip icon, quest mark, badge padding and rule inset | `core/Constants.lua:150`, `:158`, `:191` | 14 px marks, 5 px pad, 8 px inset | Tooltip geometry that follows the text sizes | The text sizes gain a wider range | pending |
| Creature line's level and rank | `modules/NPCSearchTip.lua:455` | always written | The block's name line, one line long | A player asks for a shorter line | pending |
| Wowhead Link window | `modules/Wowhead.lua:63` | 400 by 150, opens over the window or centered | A copy box open for a few seconds | The address stops fitting, or a player cannot read it | pending |

The skill-up, Type, profession and quest mark hues are in `Kit.skinValues` (`tests/run.lua:178`) and are not repeated.

## Standards check

- Landing page, Profiles, and the General page's tab order: untouched (options-ui-§15, §20, §24).
- options-ui-§7 and §13: no heading or tab over one row is left; the master switches stay unheaded.
- options-ui-§12 and §13: the reset wording, and the question before a Defaults that reaches player-built data.
- options-ui-§21, §32 and §33: labels, units, tails and default sentences. The longest label is 40 characters (options-ui-§35).
- options-ui-§25 to §30: D-2 starts at today's value in the profile; D-3 changes nothing until a texture is picked.
- options-ui-§34 after the change: Items > Badge 2, 2, 11; Items > Contents 6, 1, 4; Items > Search Master window 3, 3, 3; Items > Waypoints 2, 6, 12, 3; Creatures > General 1, 2; Creatures > Contents 8, 5, 3. No section passes 12 and no tab passes 4 sections.
- The strip counts: Items 5 tabs, Creatures 2, Keep or Sell 4, General 4. The page count does not change.
- savedvariables-§1: no stored path moves, so there is no migration. `arrow.alpha` is an added key.
- No deviation is needed.

## Trade-offs

- **What Defaults resets.** After D-8 the search settings go with the Items page's Defaults, not the Creatures page's. The tooltips in D-11 say so.
- **D-8 across pages.** A player who thinks of creatures first may look for *Creatures* in the search on the Creatures page. The window's own page is where the other window settings are, so one move settles it.
- **D-3 as a token.** One texture for the skin beats a second picker here. The cost is a cached lookup on a painted row.
- **Arrow text is at 12 rows,** the ceiling. The next arrow text setting needs a new heading.
- **Test and docs churn.** Tests that pin tabs and labels, the README's settings names, `docs/settings-panel.md`, `docs/schema.md` and the smoke rows PANEL-1, IS-9, NS-SET-1 to NS-SET-6 follow the moves and names.
- Leaving everything but D-1, D-10 and D-19 costs clarity only. D-1 and D-10 are about losing data without a warning, and D-19 about a text that is wrong.
