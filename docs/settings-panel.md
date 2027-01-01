# Settings panel — Ka0s Search Master

The panel is LibKa0s-Options-1.0's, built from the schema (options-ui). Its category registers at
login; each page body builds on its first show.

| Page | Covers |
|---|---|
| Ka0s Search Master (landing) | The logo, the tagline and the slash command list |
| General | Master controls, the window fade and Tool window scale, the skin, the three key bindings |
| Items | The item tooltip's block, its sections, filters and their order, the badge, the Search Master window and what its search finds, the waypoints and the arrow |
| Creatures | NPC Search (ItemSearch#10): the creature tooltip's block, when it shows, its sections, drops and quests, and how a creature's drops start sorted |
| Keep or Sell | Every input that decides the badge's word: auction prices, then the verdict's six settings (scoring, every spec's stat weights, unwanted item types) |
| Profiles | AceDB profiles: switch, copy, reset, delete |

Items, Creatures and Keep or Sell each have a Defaults button that resets that page's rows; General's
is the global reset, and the landing and Profiles have none. On Items, Creatures and Keep or Sell it asks Yes or No first and names what you built by
hand and would lose (options-ui-§13); the press and the accept are refused in combat. The Items, Creatures and Keep or Sell pages are registered by `settings/Pages.lua`. The
layout is the settings reorg of 2026-11-29 (`docs/superpowers/plans/2026-11-29-settings-reorg.md`),
relabeled by the settings rework of 2026-12-09 (`docs/settings-rework/2026-12-09/`) so no heading
restates its tab's name or a stem of it (options-ui-§7): a tab is a row's `group` and a heading inside
it is its `subgroup`; schema paths never moved. The settings review of 2026-12-30
(`docs/settings/2026-12-30/`) regrouped the Badge, Contents and Creatures tabs.

Every row's tooltip says its default, "Default: <value>.", between its words and its "Needs ..." tail
(options-ui-§32). `settings/RowMakers.lua` stamps the words (`defaultAfter`) and takes the tail as the row's
`needs`; the library works the sentence out at the hover, so it follows a changed default. The section
lists' boxes, which this addon draws, take the default and their row's tail from `SL.TipOf`
(`settings/SectionList.lua`). Color and map rows carry none. The two quest
lists on Creatures show their map row's words: what the list does, how to add a quest, then the tail.

## Landing

Drawn by the library from `NS.LANDING` (`settings/General.lua`): logo `media/logos/searchmaster.logo.tga`,
the TOC's `## Notes`, and one row per `NS.COMMANDS` entry. No tab strip (options-ui-§13).

## General

### Master controls

Composed by `H.MasterControls` with General visibility omitted (the window is opened by the player)
and no Sim mode row (Search Master ships no simulator):

| Row | Schema path |
|---|---|
| Enable Ka0s Search Master | `enabled` |
| Master scale | `scale` |
| Master opacity | `alpha` |
| Lock frame | `locked` |
| Debug console | `state.debugConsole` (session) |
| Minimap button | `global.minimap.shown` (inverts onto `global.minimap.hide`) |
| Test mode | `state.testMode` (session) |
| Announce load-time indexing in chat | `announceLoad` (default on): one `Indexing done: ...` line in chat with each part's time when load-time indexing ends (no start line since LibKa0s v1.140.1, Stepper 3) (LN-AD-ItemSearch, `core/AnnounceSetup.lua`, LibKa0s-Stepper-1.0's Announce). The work shared by Ka0s addons (the ForeverDB load, the recipe index) is announced once, by one addon |
| Reset position | button: `NS.Window.ResetPosition` |
| Reset all settings | button: the confirmation, then the profile reset; in combat the press and the accept are refused through the library (`O.RefuseInCombat`, options-ui-§2) |

### Window

The library's rows (`H.FadeRows{ base = "general", toolScale = TOOL_SCALE }`, LibKa0s#98, #167 and #179), declared after the
Master controls so the tab sits between them and Skin:

| Row | Schema path | Default |
|---|---|---|
| Fade windows and displays | `general.fade` | on |
| Fade-in duration (s) | `general.fadeIn` | 0.2 (0 to 1, step 0.05; 0 = no fade) |
| Fade-out duration (s) | `general.fadeOut` | 0.2 (0 to 1, step 0.05; 0 = no fade) |
| Tool window scale | `general.toolScale` | 1 (0.5 to 2, step 0.05) |

Both fade sliders are disabled while the fade is off. LibKa0s-Widgets-1.0's fader reads the three keys at
every show and hide (`NS.RegisterFadeConfig`, `core/WidgetsSetup.lua`), so a write or a profile switch
takes at once. They drive the Search Master window and the library's own windows (the debug console, the
copy window, the perf panel, the waypoint arrow; the icon browser and the skin picker fade in only).

Tool window scale sizes the library's own windows (the debug console, the copy window, the perf panel, the
icon browser and the skin picker), each around its own center, open ones at once. It is separate from Master
scale, which sizes the Search Master window alone; the Wowhead link window takes neither. Its tooltip is the
library's, composed from the windows `settings/General.lua`'s `TOOL_SCALE` names: "Scales this addon's debug
console, copy, performance, icon and skin picker windows. Separate from Master scale."

### Skin

The library's Appearance tab over `skin.source`, `skin.skin`, `skin.ignorePanel`, `skin.ignoreFonts`,
`skin.font`, `skin.texture` and `skin.outline`, written through `NS.WriteSkinChoice`.
*Ignore settings panel* defaults to on (skinning-§3). A Texture picked here draws the drop chance bars too
(`NS.BarTexturePath`, `core/SkinSetup.lua`); with none picked they are flat, whatever the skin.

### Keybindings

The library's Keybindings tab over `NS.BINDINGS`: *Toggle Search Master window*
(`CLICK SearchMasterToggleWindow:LeftButton`), *Search Master* (`CLICK SearchMasterKey:LeftButton`) and
*Show Wowhead link* (`CLICK SearchMasterWowheadKey:LeftButton`).
Keys stay the client's and are never stored in a profile (options-ui-§20). The one host line under
the library's intro (`spec.intro`) says what the Search Master key does and that Ctrl-Alt-S is set
once (R11). This is the only place the keys are set. Bindings.xml carries no
default key (launcher-§6); the Search Master key is given Ctrl-Alt-S (stored `ALT-CTRL-S`) once per
character, only while that key runs nothing and the binding has none (owner ruling R11), and the Wowhead
key Ctrl-Alt-W (stored `ALT-CTRL-W`) by the same rules. Before either default, each login moves any key
still bound to a pre-rename `CLICK ItemSearch*` command to its Search Master command
(`IK.MoveOldBindings`, the 2026-12-25 rename).

The launcher's right-click menu lists Enabled, Locked, Test mode and Show window, then the library's
Open settings and Open skin selector; Show window shares its handler with `/sm toggle` and the key binding (launcher-§2, launcher-§6).

## Items

Rows from `settings/ItemSearchRows.lua` and `settings/ItemSearchArrowRows.lua`, on five schema tabs:
Item tooltip, Contents, Badge, Search Master window, Waypoints. The page has no Keybindings tab: the
Search Master key is General > Keybindings'.

### Item tooltip

*Add Search Master to item tooltips* (`tooltip.enabled`, solo) leads the tab with no heading
(options-ui-§7's master switch); every other row here dims while it is off. Its tooltip says when
ForeverDB loads (FU-IS-STALETEXT): a few seconds after login at the library scheduler's idle moment
(LibKa0s#150, `IS.Schedule`), or sooner on an item hover or the window's open, never in combat, and
never while this switch and the window's are both off.

| Subsection | Rows (schema paths) |
|---|---|
| Display | Show on comparison tooltips (`tooltip.comparison`), Maximum rows per section (`tooltip.rows`, 1 to 20; the creature block's too), Show the key hint (`tooltip.hint`), Only while holding Shift (`tooltip.shiftOnly`), Show the separator line (`tooltip.header`, the line above the block on item and creature tooltips; no rule between the creature block's sections since FU-IS-HEADGAP3), Show recipe skill levels (`tooltip.craftSkill`, which dims with the Crafting section off too) |
| Font size | Search Master label (`tooltip.labelSize`, 14), Section headings (`tooltip.headingSize`, 12), Rows and reasons (`tooltip.bodySize`, 11): sliders, 8 to 20 points, repainted at once |

### Contents

What Search Master shows, in the tooltip and the window alike.

| Subsection | Rows |
|---|---|
| Sections | one drag list, a row a section (FU-IS-SECTLIST, the owner 2026-12-23: Sections shown and Section order merged): each row the drag handle, then an enabled checkbox carrying the section's label and its tooltip (Drops from, Gathered from, Sold by, Quests, Crafting, Skinned from; Quests lists every quest the item ties to, each line labeled with its relation, IS-9). Dragging a row reorders the sections, written whole to `tooltip.order` (a map row); a row's box writes that section's switch, the same keys as before (`tooltip.sections.drops`, `.gathered`, `.vendors`, `.quests`, `.crafting`, `.skinned`). Every one of those rows stays in the schema, skipRender, so the page's Defaults, `/sm set` and `/sm list` reach them. The boxes dim with the tooltip block off (options-ui-§21); a box and a drop are refused in combat (`O.RefuseInCombat`, options-ui-§2), the box going back to the stored value. The list is `settings/SectionList.lua` over LibKa0s-Widgets-1.0's pooled ReorderPool (LibKa0s#161: built once with its host, bound again on every render, `IsDragging` the drag's read), an AceGUI CheckBox made once a pooled row; drawn by the subsection's afterSubgroup hook (`settings/ItemSearchPage.lua`, `ISP.Sections`); its one-line help keeps the row gap above the list (`O.TextRow`'s `gapBelow`, LibKa0s#127) |
| Section icons | Show section icons (`tooltip.sectionIcons`, a plain checkbox, off by default, the owner 2026-12-27: until it is on, the headings of both tooltip blocks and the window are words alone; the picks are kept and stay editable), then one LibKa0s `O.IconChooser` per section (IS-7, ItemSearch#7: preview, Choose icon..., Reset icon, Icon color) over `tooltip.icons` and `tooltip.iconColors` (map rows, skipRender, written whole through `NS.ItemSearchHeadIcons`), drawn by the subsection's afterSubgroup hook (`settings/ItemSearchPage.lua` `ISP.SectionIcons`). The browser is the Options instance's own lease (Game icons, Markers, Glyphs, search), built on the first click; a color is kept only for a glyph; Reset icon puts the shipped icon back (`C.ITEM_SEARCH.HEAD_ICONS`), and so does the page's Defaults. Not dimmed with the tooltip block: the window's section header draws the same icon. The addon's stand-down closes the browser (`O.IconChooserStandDown`) |
| Filters and data | Hide completed quests (`tooltip.hideCompleted`, the item and creature tooltips' alone; it stays lit with the item block's Quests off, since creature tooltips read it), Only professions you know (`myProfessionsOnly`), Hide the other faction's vendors (`hideOtherFaction`), Record vendor prices (`recordPrices`): these three shape the tooltip and the Search Master window alike |

### Badge

| Subsection | Rows |
|---|---|
| In the tooltip | Show the verdict badge (`tooltip.badge`), Explain the badge (`tooltip.reasons`, dims with the badge off); both dim with the tooltip block off, which their tooltips name with its location |
| Font | Font size (`tooltip.badgeSize`, 10, 8 to 16 points), Font flags (`tooltip.badgeFlags`: None (the default), Outline, Thick outline) |
| Colors | Use the skin's colors (`tooltip.badgeColorsFromSkin`, on), then per verdict (Keep, Hold, Auction, Vendor, Toss) a text color and a background color on one line (`tooltip.badgeColors.<look>.text`, `.background`; Ka0s Default's colors), dimmed while Use the skin's colors is on (the narrow reading of options-ui-§17). Read, like Font, by the tooltip's badge and the window's verdict panel; none dims with the tooltip block off |

### Search Master window

| Subsection | Rows |
|---|---|
| Opening and data | Enable the Search Master window (`window.enabled`, solo), Load ForeverDB (Full) (`fullDB`: When the Search Master window opens, Never; dims while ForeverDB_Full is not installed), Keep the search indexes (`global.keepIndexes`, on; account-wide, SearchMaster#19: the saved ForeverDB indexes, emptied when it goes off; dims while neither the tooltip block nor the window is on) |
| Search finds | Items (`window.searchItems`), Creatures (`window.searchNPCs`), Quests (`window.searchQuests`), all on: what the window's search box lists; a change searches again at once. They dim with the window off |
| Bars | Bar color (`window.barColor`, `classColorSource = "player"`) beside Use class color (`window.barClassColor`, off by default), then Use the skin's color (`window.barFromSkin`) on the next line. The bars draw the player's class color while Use class color is on and it resolves, else the skin's accent while Use the skin's color is on, else the swatch, its opacity kept under every mode (`modules/ItemSearchWindow.lua` through the library's `FollowColor`; options-ui-§17, IS-18). No Bars row dims (anti-pattern #74) |

### Waypoints

Map pins: Show waypoint pins (`window.pins`), then Waypoints (`waypoints`: LibKa0s-WaypointArrow-1.0's
shared list, LibKa0s#141: Automatic, TomTom, Search Master's arrow, Chat only; the library's
`ProviderValues` in this addon's words). Chat only draws no arrow: a pin's click writes the one chat
line alone. Only a pin's click sets a waypoint, so the pins lead and each tooltip names the row
it needs: Show waypoint pins ends "Needs Enable the Search Master window (Items > Search Master window).",
Waypoints "Needs Show waypoint pins." (options-ui-§21, *Dependent rows*). Then the arrow's own blocks,
LibKa0s-WaypointArrow-1.0's WaypointArrowSettings at `arrow.*` (Arrow look, Arrow text, Arrow
position with its Reset position button); the look block ends with Arrow scale and Arrow opacity (`arrow.alpha`, 10% to 100% by 5%, 100% as
shipped), every word is the library's, and the look block's heading is this addon's `subgroup`
argument, so Character Ledger may name the same block differently. The arrow's blocks show while
Waypoints is Automatic or Search Master's arrow, the choices that can pick the arrow, and are hidden
while it is TomTom or Chat only, Reset position with them (`shownWhen`, options-ui-§22). Under Automatic they
are dimmed while TomTom is loaded, since TomTom then draws the way. Waypoints' tooltip is a function
(LibKa0s#133, Options 40), read on each hover: after its fixed sentence it names who draws now,
"Now: TomTom.", "Now: Search Master's arrow." or "Now: Chat only." (`WP.Method`, `WP.MethodLabel`), then
its dependent-row tail.

Kept bodies (LibKa0s#160, R17): the Items and Creatures pages render with `keep`, so a tab click,
a skin change and a profile switch re-show a tab's body and run its refreshers. Map pins' afterSubgroup
hook draws nothing and takes the body's probe on the Waypoints choice (`ISP.WaypointsProbe`): a profile
with another choice builds the Waypoints tab anew, since the arrow's rows' `shownWhen` is a shape no
refresher redraws. The Keep or Sell page is not kept (LibKa0s-Verdict-1.0's host tabs vouch for no
faithful re-show).

## Creatures

NPC Search's page (ItemSearch#10, schema v3), rows from `settings/CreatureRows.lua` on two schema
tabs: General, Contents. Maximum rows per section is the item block's (`tooltip.rows`,
Items > Item tooltip > Display), so it is not drawn twice; the tooltips of Show the block and
Vendor stock say so. The in-log highlight is the skin's owner token `is.inLog` beside the quest marks, a
skin color rather than a row.

### General

*Add Search Master to creature tooltips* (`creatures.enabled`, solo, on) leads the tab with no heading.
It dims while Add Search Master to item tooltips (`tooltip.enabled`) is off, and its tooltip ends with
that row's name and location (options-ui-§21). Every other row dims while either switch is off, but Show
world drops and Drops table starts sorted by, which the window reads.

| Subsection | Rows (schema paths) |
|---|---|
| Display | Show the block (`creatures.modifier`: Always (the default), While holding Shift, While holding Ctrl, While holding Alt), Show the spawn count (`creatures.sections.rare`, on: how many spawn points ForeverDB knows, on the label line; the level and rank always show; not a section, so it has no place in the order) |

### Contents

| Subsection | Rows |
|---|---|
| Sections | one drag list, a row a section of the creature block (FU-IS-SECTLIST), the same list as the Items page's (`settings/CreaturePage.lua` over `settings/SectionList.lua`): each row the drag handle and an enabled checkbox with the section's label and tooltip. In your log (`creatures.sections.inLog`, ItemSearch#17: the quests in your log, ready to turn in too, each title with its progress on every objective this creature answers; first), Quests (`creatures.sections.quests`, every other quest), Top drops (`.drops`), Still need (recipes and collectibles) (`.stillNeed`), Worth per kill (`.worth`), Vendor stock (`.vendor`), Trainer spells (`.trainer`), Skinned into (`.skins`), all on. Dragging writes the order the block writes its sections in, whole, to `creatures.sectionOrder` (a map row, new with this list; default `inLog, quests, drops, stillNeed, worth, vendor, trainer, skins`; schema v6 writes `inLog` just before `quests` in an order stored before ItemSearch#17); the block reads it at paint (`NT.Options().sectionOrder`) and the lines cache keys on it, so a move refills the next hover. The order alone has a schema step, the 5 → 6 one in docs/schema.md (`insertInLog` in `core/Database.lua`); the switches need none, an older profile reading their defaults through AceDB. The switches and the order stay schema rows, skipRender (Defaults, `/sm set`, `/sm list`). The boxes dim with either block switch off; a box and a drop are refused in combat |
| Drops | Top drops order (`creatures.order`: Chance (the default), Quality, Value, Quests first; a drop a quest in your log needs always leads), Hide gray drops (`creatures.hideGray`, off), both dimmed with the Top drops section off too, Show world drops (`creatures.worldDrops`, off, ItemSearch#13): a creature's drops with no chance or one under 0.1% that no quest wants, left out of the block's Top drops and, to start with, out of the window's Drops tab, whose World drops filter shows them while you look; never dimmed, since it is the window's default too. Then Include world-drop recipes in Still need (`creatures.stillNeedWorld`, off, ItemSearch#16): Still need judges the recipes that are world drops 20 or more creatures drop too, after the creature's own finds; off, it lists the creature's own recipes, pets, mounts and toys and the world drops' pets, mounts and toys (IS-TOY-2). It dims with either block switch off, and with the Still need section off. Last, Drops table starts sorted by (`window.dropsSort`: Chance (the default), Quality, Value, Quests first; the start of the window's Drops tab each session and what its Reset goes back to), which dims with the window off and names that row and its location. The Auction column's switch went with the column (IR-IS-W4: one Value column, per kill at the vendor price or the auction net the Keep or Sell verdict picks, FU-IS-WORTH) |
| Quests | Leave out quests you can't take (`creatures.hideOther`, on; also the ones ForeverDB marks unobtainable or gone, which the window's Quests tab lists behind its filter), Group repeatable turn-ins into one row (`creatures.groupRepeat`, on), Hide common turn-in quests (`creatures.hideCommon`, on, ItemSearch#15: a quest that reaches the creature only through drops 100 or more creatures drop, none a quest item, left out of the block's Quests; the window's Quests tab lists it behind its Common turn-ins filter), then two quest id lists, LibKa0s IdLists over map rows (skipRender, so Defaults, `/sm set` and `/sm list` reach them): Always hide these quests (`creatures.questHide`) and Never hide these quests (`creatures.questShow`), both empty. An entry is a quest id or a shift-clicked quest link, named from ForeverDB once it is loaded; a quest is on one list only (the writers, `CP.AddQuest` and `CP.RemoveQuest` in `settings/CreaturePage.lua`, refuse it on the other with a sentence, and store a new list each write). Precedence, highest first: a quest in your log always shows, then Never hide, then Always hide, then the rule while its switch is on. The lists dim with either block switch off |

What the window's search box finds is on Items > Search Master window with the window's other rows, so the
Items page's Defaults resets it (docs/settings/2026-12-30/, D-8). The page's Defaults resets these rows alone.

## Keep or Sell

Every input that decides the badge's word, on one page (the page key stays `comparison`):

| Tab | Rows |
|---|---|
| Prices | Compare with Auctionator prices (`auction.enabled`), Auction duration (`auction.duration`: 2, 8 or 24 hours), Auction house cut (%) (`auction.cut`), Auction must beat vendor by (%) (`auction.margin`); every row dims while Auctionator is not loaded, the last three while the comparison is off too. This addon's rows (`settings/ItemSearchRows.lua`); one subject, so no heading |
| Scoring | LibKa0s-Verdict-1.0's: Score with (`comparison.scorer`: Automatic, Pawn, My weights, None), Sidegrade band (`comparison.sidegradeBand`), Compare against items in my bags (`comparison.compareOwned`), Protect heirlooms (`comparison.heirloomProtect`) |
| Weights | the library's editor: a spec strip of your class's talent trees, one slider per stat, the Pawn scale import box (`comparison.weights`, a map) |
| Unwanted types | the library's editor: the same strip, one checkbox per item type your class's loot comes in (`comparison.undesired`, a map) |

Scoring, Weights and Unwanted types are LibKa0s-Verdict-1.0's drop-in section (owner ruling R10,
`NS.Verdict.Settings`), every value at `comparison.*`, defaulted from `defaults/Profile.lua` (the
library's DEFAULTS, so a fresh install judges as Ka0s Drop Watcher does out of the box). Without the
library major the page draws the Prices tab alone. Every write goes through `NS.SetByPath`; a change
makes every kept badge verdict stale and repaints an open window. The page's Defaults resets all four
tabs, the weights included (options-ui-§13: a page's Defaults is page-wide), which is why the badge's
look stays on the Items page.

## Profiles

AceDBOptions drawn by AceConfigDialog into the page ([profiles.md](profiles.md)).

## Fixed by design

What Search Master decides that a player cannot change, on purpose (options-ui-§27).

| Element | Where | Fixed value | Why | Re-open when | Ruled |
|---|---|---|---|---|---|
| When a drop is thin, and the rate it counts at toward Worth per kill | `core/Constants.lua`, `C.ITEM_SEARCH.THIN_CORPSES` and `THIN_RATE` | fewer than 20 corpses; pulled toward 2% for weapons and armor, 5% for the rest | They follow the data's quality, not a player's taste. | ForeverDB's samples or typical rates change enough that the figures mislead | Owner, 2026-12-28 (SearchMaster#21) |
| Verdict panel always shown | `modules/ItemSearchVerdictPanel.lua` | under Matches for every item | It is part of the window's layout, and without it the window has no place for the verdict | A player asks for the window without it | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Badge icon and score | `core/Constants.lua`, `C.ITEM_SEARCH.BADGE` | both always drawn | The score says how sure the word is; without it the badge misleads | The score leaves the design | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Verdict bars, weights and the 2 reasons shown | `core/Constants.lua`, `C.ITEM_SEARCH.VERDICT` | the verdict table | They are one model tuned together; moving one breaks the scores of the others | The verdict model is redone | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Auction deposit rates and least deposit | `core/Constants.lua`, `C.ITEM_SEARCH.AUCTION`, `DEPOSIT` and `MIN_DEPOSIT` | 5%, 20% and 60%; 1 silver | The game's own rule | The game changes it, or a measured deposit differs | Owner, 2026-12-31 (`settings/2026-12-30`) |
| World drop line | `core/Constants.lua`, `C.ITEM_SEARCH.DROP_FLOOR` | 0.1% | It follows the data; *Show world drops* is the player's control | ForeverDB's chances change enough that the line misleads | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Common turn-in and world recipe counts | `core/Constants.lua`, `C.ITEM_SEARCH.COMMON_DROPPERS` and `WORLD_DROPPERS` | 100 and 20 creatures | They follow the data; each rule has its own switch | A quest or recipe lands on the wrong side | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Creatures counted as near your level | `modules/ItemSearchModel.lua`, `IS.LEVEL_BAND` | 5 below to 3 above | It only orders the list; every creature is still in it | Players report the wrong creature first | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Limits on lists | `core/Constants.lua`, `WINDOW.MATCHES` and `STILL_NEED_SCAN`; `modules/ItemSearchHistory.lua`, `H.LIMIT`; `modules/ItemSearchCells.lua`, `ISC.SOURCE_ROWS` | 50 matches a group, 12 Still need candidates, 50 steps back, 6 sources or trainers in a row's tooltip | They bound memory and time per hover; a longer name narrows the search | A player reaches one in play | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Recorded prices kept | `core/Constants.lua`, `C.ITEM_SEARCH.PRICE_CAP` | 5000 | It bounds the saved file; the oldest go first | A player loses a price they needed | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Waits, retries and work per frame | `core/Constants.lua`, `DEBOUNCE`, `LEARN_DELAY`, `PANEL`, `VERDICT.RETRY`, `PRICE_DEBOUNCE` and `BADGE_STEP`; `core/ForeverDBSetup.lua`, `LOAD_DELAY` | 0.25 to 5 seconds, and the budgets beside them | They keep the game smooth and mean nothing to a player | The performance budgets change | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Window text and row height | `modules/ItemSearchGrid.lua` | the skin font's own size | Master scale sizes the window as one; its two size rows were taken out at the owner's request (ISF-DW-05) | A player cannot read it at a scale that fits | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Least and opening window size | `core/Constants.lua`, `WINDOW`, `MIN_W`, `MIN_H`, `WIDTH` and `HEIGHT` | 900 by 520, opens at 1180 by 680 | Below it the columns do not fit; the grip and drag are the player's control and are kept | A column leaves for good | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Pane widths, split, columns and row geometry | `core/Constants.lua`, `WINDOW.LEFT_W` and `PANEL.SPLIT` | 260 wide, 40% to the verdict | Geometry of a many-pane window | The panes change | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Row, pin and dim wash strengths | `modules/ItemSearchGrid.lua`, `ISG.SEL_ALPHA` and `PIN_ALPHA`; `modules/ItemSearchGroups.lua`, `GR.DIM_ALPHA`; `modules/ItemSearchSubject.lua`, `SP.DIM_ALPHA` | 0.26, 0.5, 0.45, 0.35 | The hue is the skin's; the strength keeps the text on it readable | A skin makes a row hard to read | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Tooltip icon, quest mark, badge padding and rule inset | `core/Constants.lua`, `GLYPH_SIZE`, `MARK_SIZE`, `BADGE.PAD` and `RULE_INSET` | 14 px marks, 5 px pad, 8 px inset | Tooltip geometry that follows the text sizes | The text sizes gain a wider range | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Creature line's level and rank | `modules/NPCSearchTip.lua`, `NT.Facts` | always written | The block's name line, one line long | A player asks for a shorter line | Owner, 2026-12-31 (`settings/2026-12-30`) |
| Wowhead Link window | `modules/Wowhead.lua`, `WH.WIDTH` and `WH.HEIGHT` | 400 by 150, opens over the window or centered | A copy box open for a few seconds | The address stops fitting, or a player cannot read it | Owner, 2026-12-31 (`settings/2026-12-30`) |

The skill-up, Type, profession and quest mark hues are in `Kit.skinValues` (`tests/run.lua`) and are not repeated.
