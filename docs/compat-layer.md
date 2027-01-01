# Compat layer — Ka0s Search Master

Every client call this addon makes outside LibKa0s's majors goes through `NS.Compat` (compat). The
verdict engine's reads are LibKa0s-Verdict-1.0's (`VerdictReads.lua`; a host may override the members
it names through `host.reads`, and Search Master names none, LibKa0s#111), ForeverDB's are LibKa0s-ForeverDB-1.0's, the tooltip placers LibKa0s-Tooltip-1.0's, and the
item tooltip's post-call hook and reads (the item a post call names, a writable or comparison tooltip,
the shown item, a line's font strings) LibKa0s-TooltipBlock-1.0's since TB-IS: none of those is
repeated here.

## The rules

- Globals are read bare at call time, never cached at file load.
- A value that may be a 12.0 secret meets nothing but `Compat.IsSecret` first (the library's
  answer, else one `issecretvalue` rung: "the library is absent" is not "the client has no secrets").
- A missing API answers its documented absent value and never raises.
- WoW Forever only (clients-§9): nothing branches on the client. A read the kit's Forever API set
  does not list keeps a second rung where one exists, and `docs/forever-quirks.md` marks it assumed
  until probed.

## The two files

| File | Members |
|---|---|
| `core/Compat.lua` | `IsSecret`, `InCombatLockdown`, `UnitClass`, `UnitGUID`, `UnitLevel`, `CreatureIDFromGUID` (a `Creature-` or `Vehicle-` GUID's id, the secret checked before any string work; NPC Search), `TooltipUnitGUID` (a unit tooltip's GUID: the post call's `data.guid`, else `GetUnit` through `UnitGUID`), `ItemIcon`, `InventoryItemID`, `ItemCount` (bags and bank, the worn copy taken out), `TooltipHyperlink`, `RefreshTooltip` (a shown tooltip refilled from its own data, its `RefreshData`; the creature tooltip once Still need's uncached candidates came in, ItemSearch#16), `InsertChatLink`, `LinkInChat`, `SpellKnown` (IsPlayerSpell, then C_SpellBook.IsSpellKnown, then IsSpellKnown), `SpellIcon` (a spell's icon, `C_Spell.GetSpellTexture` under pcall, the secret checked; a recipe's and a trainer's spell name in the window's tables, IR-IS-W5), `ProfessionRanks` |
| `core/CompatSearch.lua` | Search Master's own, moved from Ka0s Drop Watcher: `PlayerRaceClassIDs`, `RaceBit` and `MaskHasBit` (a race's bit in a quest's race mask, id - 1 but Skyborne's 95 to 32 and 96 to 33, a Forever quirk, and the exact bit test past 2^32: both quest filters, FU-IS-RACEBIT), `PlayerFactionLetter`, `ContinentOf`, `PlayerZone`, `QuestInLog`, `QuestTitle` (the client's title of a quest ForeverDB does not know, `C_QuestLog.GetTitleForQuestID` in pcall), `QuestDone`, `QuestReady`, `QuestLogIDs` (the log's quest ids as a set, `C_QuestLog` else the 1.12-style log, headers and secrets skipped; NPC Search), `QuestObjectives` (a quest's log objectives, `{ text, name, type, finished, have, need }`: `C_QuestLog.GetQuestObjectives`, then `GetQuestObjectiveInfo`, then the leader board's "Name: a/b" text, each guarded, and the rung that answered; the creature tooltip's quest progress, IR-IS-T2), `SkillLineRanks` (C_SkillInfo, then `ProfessionRanks`), `ItemInfoByID`, `ItemLoaded` and `LoadedItemInfo` (whether the client has loaded an item, and its info only then, through `C_Item.IsItemDataCachedByID`, guarded, never making the client load it: the creature facts' per-drop reads, FU-IS-FLOOD), `ItemCached`, `ClientBuild`, `TradeSkillRecipes`, `ChordText` and `BindingKeyText` (the bound key in Ctrl, Alt, Shift order, owner ruling R11), `ShiftDown`, `ModifierDown` (Shift, Ctrl or Alt, for the creature block's Show the block), `CoinText`, `DateText`, `MapName`, `RequestItem`, `ItemClassNames`, `QualityName`, `BindingAction`, `HasBinding`, `BindKey` (SetBinding then SaveBindings, out of combat), `BindingKeys`, `SetKey` and `SaveBindingSet` (a command's keys, a bind with no save, and the one save after them: the pre-rename keys' move, `IK.MoveOldBindings`), `MerchantNpcID`, `MerchantItems`, `AuctionatorLoaded`, `AuctionPrice` (Auctionator's public API v1 under pcall), `PlainLink` (a tooltip post call's `data.hyperlink`, plain and non-secret: the variant the badge judges and prices, IS-39), `MouseFocus` (`GetMouseFoci`'s topmost frame), `TooltipQuestID` (a shown tooltip's own data when its type is `Enum.TooltipDataType.Quest`, resolved by name), `QuestOfFrame` (the quest of the frame under the mouse, the first of four rules: a `questID` on the frame or its own parent, the map's quest list; Blizzard's quest tracker, a block's `id` where its `parentModule` is one of the four quest modules, or the block a line names in `parentBlock`; EllesmereUI's quest tracker, a row of `kind` "quest" on screen under `EUI_CustomQuestTracker`, or the row an objective line or the click overlay names; the 1.12-style `QuestLogTitle<n>` button's quest through `GetQuestLogTitle`. The tracker rules climb at most 6 frames and stop at a forbidden one; fields are read raw and never written, methods called in pcall) and `IsForbiddenFrame` (a frame whose `IsForbidden` answers true, every other method of which raises), with `FrameName` (a frame's debug name, else its name, in pcall, never a forbidden frame's) and `EllesmereTrackerShown` for the console's line of a press that finds nothing (DC-18): what both keys read under the pointer (`IK.Hovered`) |

## The optional addons

Each is read only through its one member, and each is presence-guarded there: ForeverDB and
ForeverDB_Full through LibKa0s-ForeverDB-1.0 (`core/ForeverDBSetup.lua`), Auctionator through
`AuctionatorLoaded` / `AuctionPrice`, EllesmereUI's quest tracker through `QuestOfFrame` (its look is LibKa0s-Skin-1.0's), TomTom through LibKa0s-WaypointArrow-1.0's `TomTomLoaded` (by its folder name) and `AddTomTomWaypoint` since IR-IS-ADOPT (LibKa0s#141; Compat's own pair is gone), Pawn through
LibKa0s-Verdict-1.0's Pawn reads. The debug console and the diagnostics report say whether Pawn is
there from the global that engine reads (`NS.Trace.PawnLoaded`, `core/DebugTrace.lua`). None is a `## Dependencies` line; all six are `## OptionalDeps`.
