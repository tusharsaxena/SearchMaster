local _, NS = ...
-- settings/CreatureRows.lua — the Creatures page's schema rows (NPC Search, ItemSearch#10; the run's spec,
-- Ka0sAddonsCommonTasks docs/2026-12-18-NPC_SEARCH/03_SPEC.md §6, mockup board NPCSettings). The
-- addon loads on WoW Forever alone, so no row carries a `clients` declaration (clients-§9).
--
-- The page (`creatures`, settings/Pages.lua) draws two schema tabs, in this order:
--   * General: Add Search Master to creature tooltips, unheaded (the creature block's switch, under the
--     item block's own, Items > Item tooltip's first row); Display (Show the block: always, or only while
--     Shift, Ctrl or Alt is held; Show the spawn count, a part of the label line).
--   * Contents: Sections (FU-IS-SECTLIST: one drag list, a row a section of the creature block with its
--     enabled checkbox, over creatures.sections.* and creatures.sectionOrder, settings/CreaturePage.lua);
--     Drops (Top drops order: chance, quality, value or quests first; Hide gray drops; Show world drops,
--     ItemSearch#13: the block's and the window's Drops tab's default, so it never dims with the block's
--     switch; Include world-drop recipes in Still need, ItemSearch#16, the block's alone; the order a
--     creature's Drops tab starts in); Quests (Leave out quests you can't take, Group repeatable turn-ins, Hide common
--     turn-in quests, and the Always hide and Never hide quest lists, ItemSearch#15: map rows drawn as two
--     id lists under the subsection, settings/CreaturePage.lua).
-- What the window's search box lists is on Items > Search Master window, with the window's other settings
-- (docs/settings/2026-12-30/, D-7 and D-8).
-- Maximum rows per section is the item block's (tooltip.rows, Items > Item tooltip > Display); the
-- creature block's tooltips say so rather than drawing it twice. The in-log highlight is the skin's
-- owner token is.inLog (core/SkinSetup.lua), beside the quest marks: a skin color, not a setting.
-- Every `default` references defaults/Profile.lua (savedvariables-§2). The makers and checks are
-- settings/RowMakers.lua's (NS.Settings.RowMakers).

local Settings = NS.Settings
local L        = NS.L
local M        = Settings.RowMakers
local D        = NS.defaults.profile

local PAGE = "creatures"
Settings.CREATURES_PAGE = PAGE

-- A dependent row's tail when its parent, Add Search Master to creature tooltips, is on another tab
-- (options-ui-§21, Dependent rows), and the item block's switch it sits under.
local NEEDS_BLOCK = L["Needs Add Search Master to creature tooltips (Creatures > General)."]
local NEEDS_ITEM_BLOCK = L["Needs Add Search Master to item tooltips (Items > Item tooltip)."]

-- The creature block's sections, in the order it writes them by default (NS.NPCSearchTip.ORDER, the
-- default of creatures.sectionOrder), then the label line's Show the spawn count, each with its
-- switch's label and tooltip.
local SECTIONS = {
    -- ItemSearch#17 (IS17-1): the quests in your log in a section of their own, first
    { key = "inLog", label = L["In your log"],
      tip = L["The creature's quests in your log, ready to turn in too: each title, then your progress on every objective this creature answers, a drop with its chance here (3/10 Okra (48%)). Red not started, yellow under way, green done; turn in in blue."] },
    { key = "quests", label = L["Quests"],
      tip = L["The creature's other quests, each with its level: the ones you can pick up, the ones you are too low for, and the ones you completed while Hide completed quests is off. You kill it, it drops an objective, it gives the quest or takes it in."] },
    { key = "drops", label = L["Top drops"],
      tip = L["Its drops in the Top drops order; a drop a quest in your log needs is orange, with the quest under it."] },
    -- ItemSearch#16 (IS-REV, TDS-01): recipes, pets and mounts, toys too (IS-TOY-2); world-drop recipes behind their switch
    { key = "stillNeed", label = L["Still need (recipes and collectibles)"],
      tip = L["The drops you would collect: a recipe for one of your professions you do not know, a companion pet, mount or toy you lack; world-drop recipes only while Include world-drop recipes in Still need is on."] },
    { key = "worth", label = L["Worth per kill"],
      tip = L["What a kill brings on average, the money it drops included. Vendor worth: each drop's chance times its vendor price. Auction worth: the same, with every drop the Keep or Sell comparison says to auction at its auction price after the cut and deposit; a dash when no drop has an auction price. A drop seen on only a few corpses shows its count, such as 1 of 1, and counts for less until more kills are recorded."] },
    { key = "vendor", label = L["Vendor stock"],
      tip = L["What a vendor sells, the best for you first, up to Maximum rows per section (a recipe you lack, a reagent your recipes use, food, drink and ammunition for your level), with the price and limited stock marked."] },
    { key = "trainer", label = L["Trainer spells"],
      tip = L["What a trainer teaches: how many you can learn now and the next one."] },
    { key = "skins", label = L["Skinned into"],
      tip = L["What the creature skins into, with the Skinning skill it needs and yours."] },
    { key = "rare", label = L["Show the spawn count"],
      tip = L["Say on the block's Search Master line how many spawn points ForeverDB knows. The creature's level and rank always show."] },
}
Settings.CREATURE_SECTIONS = SECTIONS
local RARE = SECTIONS[#SECTIONS]

-- A creature setting moved: the creature block's lines are kept per tooltip and keyed on every option
-- they read (modules/NPCSearchTipCache.lua), so the next hover draws the new ones with no reaction here.
-- A setting the window reads too moved: an open window repaints.
local function repaintSearchWindow()
    local W = NS.ItemSearchWindow
    if W and W.ApplySettings then W.ApplySettings() end
end

-- Show world drops moved: the Drops tab's World drops filter takes it and an open window repaints
-- (the block's lines key on it, modules/NPCSearchTipCache.lua).
local function worldDefault()
    local NP = NS.NPCSearchPane
    if NP and NP.WorldDefault then NP.WorldDefault() else repaintSearchWindow() end
end

-- The Drops tab's start order moved: its kept view state is dropped, so the next paint starts in the
-- new order (NP.RestartDrops, which a profile switch runs too).
local function restartDrops()
    local NP = NS.NPCSearchPane
    if NP and NP.RestartDrops then NP.RestartDrops() else repaintSearchWindow() end
end

local function off() return NS.GetSetting("tooltip.enabled") ~= true or NS.GetSetting("creatures.enabled") ~= true end

-- Dimmed as `off`, and while section `key` of the block is off too.
local function unlessSection(key)
    return function() return off() or NS.GetSetting("creatures.sections." .. key) ~= true end
end

-- ── General ─────────────────────────────────────────────────────────────────────────────────

local function general()
    local C = D.creatures
    local at = { page = PAGE, group = L["General"] }
    M.bool("creatures.enabled", C.enabled, L["Add Search Master to creature tooltips"],
        L["Under every creature's tooltip, say which of its quests are in your log, what it drops for you, what a kill is worth, what it sells or trains and what it skins into. Needs the ForeverDB addon, as the item tooltip does."],
        M.with(at, { solo = true, needs = NEEDS_ITEM_BLOCK, disabledIf = M.unless("tooltip.enabled", true) }))
    local sub = M.with(at, { subgroup = L["Display"], disabledIf = off,
        needs = L["Needs Add Search Master to creature tooltips."] })
    M.pick("creatures.modifier", C.modifier, M.choices({
        "always", L["Always"], "shift", L["While holding Shift"], "ctrl", L["While holding Ctrl"],
        "alt", L["While holding Alt"],
    }), L["Show the block"],
        L["Add the block on every creature hover, or only while you hold Shift, Ctrl or Alt as the tooltip opens. Each section shows at most Maximum rows per section rows (Items > Item tooltip > Display)."], sub)
    -- A part of the label line, not a section, so not orderable.
    M.bool("creatures.sections.rare", C.sections.rare, RARE.label, RARE.tip, sub)
end

-- ── Contents ────────────────────────────────────────────────────────────────────────────────

-- The order's check: the eight orderable sections (not `rare`, a part of the label line), once each.
local ORDER_KEYS = {}
for _, s in ipairs(SECTIONS) do
    if s.key ~= "rare" then ORDER_KEYS[#ORDER_KEYS + 1] = s.key end
end
Settings.CREATURE_SECTIONS_HEADING = L["Sections"]
Settings.CREATURE_QUESTS_HEADING = L["Quests"]

-- A quest id list's check (creatures.questHide, creatures.questShow): a plain list of whole positive
-- numbers, none twice, empty allowed.
local function questIds(v)
    if type(v) ~= "table" then return false end
    local seen, n = {}, 0
    for _, id in pairs(v) do
        n = n + 1
        if type(id) ~= "number" or id < 1 or id ~= math.floor(id) or seen[id] then return false end
        seen[id] = true
    end
    return n == #v
end

-- Drops: what shapes the Top drops list, the block's world drops, then the window's Drops tab's start order.
local function drops(at)
    local C = D.creatures
    local orders = M.choices({
        "chance", L["Chance"], "quality", L["Quality"], "value", L["Value"], "quests", L["Quests first"],
    })
    -- The two that shape Top drops alone need that section too (docs/settings/2026-12-30/, D-19).
    local top = M.with(at, { needs = NEEDS_BLOCK .. " " .. L["Needs Top drops."], disabledIf = unlessSection("drops") })
    M.pick("creatures.order", C.order, orders, L["Top drops order"],
        L["The order the Top drops section lists the creature's drops in: likeliest first, best quality first, most worth per kill first, or the quest drops first. A drop a quest in your log needs always leads."], top)
    M.bool("creatures.hideGray", C.hideGray, L["Hide gray drops"],
        L["Leave the gray (poor) drops no quest wants out of the Top drops section."], top)
    local floor = NS.ItemSearch.Percent(NS.Constants.ITEM_SEARCH.DROP_FLOOR)
    local wide = NS.Constants.ITEM_SEARCH.WORLD_DROPPERS
    M.bool("creatures.worldDrops", C.worldDrops, L["Show world drops"],
        L["List a creature's world drops: the ones ForeverDB gives every creature of its level band, with no chance or one under %s. Off, the creature tooltip's Top drops and the Search Master window's Drops tab list its own drops: a chance of %s or more, or a quest drop whatever its chance. The Drops tab's filter shows them while you look. Either way Worth per kill counts every drop, and Still need judges the world drops' recipes, pets, mounts and toys you lack, leaving out the recipes %d or more creatures drop unless Include world-drop recipes in Still need is on."]:format(floor, floor, wide),
        { page = at.page, group = at.group, subgroup = at.subgroup, onChange = worldDefault })
    -- ItemSearch#16 (IS16-2): Still need's world-drop recipes (NS.NPCSearch.WorldRecipe), the tooltip's alone
    M.bool("creatures.stillNeedWorld", C.stillNeedWorld, L["Include world-drop recipes in Still need"],
        L["Let Still need list the recipes you lack that are world drops %d or more creatures drop (no chance, or one under %s), such as the patterns every creature of a level band drops at 0.02%%. Off, Still need lists the creature's own finds: its recipes, companion pets, mounts and toys, and the world drops' pets, mounts and toys."]:format(wide, floor),
        M.with(at, { needs = NEEDS_BLOCK .. " " .. L["Needs Still need (recipes and collectibles)."],
            disabledIf = unlessSection("stillNeed") }))
    M.pick("window.dropsSort", D.window.dropsSort, orders, L["Drops table starts sorted by"],
        L["The order a creature's Drops tab starts in each session; a column's title or the Sort mark changes it while you look, and Reset puts this one back."],
        M.with(at, { needs = L["Needs Enable the Search Master window (Items > Search Master window)."],
            disabledIf = M.unless("window.enabled", true), onChange = restartDrops }))
end

local function contents()
    local C = D.creatures
    -- Sections (FU-IS-SECTLIST): each orderable section's switch and the order, kept in the schema
    -- (Defaults, `/sm set`, `/sm list`) and drawn as the one drag list, a row a section with its enabled
    -- checkbox (skipRender; settings/CreaturePage.lua over settings/SectionList.lua).
    local listed = { page = PAGE, group = L["Contents"], subgroup = Settings.CREATURE_SECTIONS_HEADING,
        disabledIf = off, skipRender = true }
    for _, s in ipairs(SECTIONS) do
        if s ~= RARE then M.bool("creatures.sections." .. s.key, C.sections[s.key], s.label, s.tip, M.with(listed, { needs = NEEDS_BLOCK })) end
    end
    M.map("creatures.sectionOrder", C.sectionOrder, M.orderOf(ORDER_KEYS), L["Creature section order"],
        L["The order the creature tooltip writes its sections in. Drag a section by its handle to move it."], listed)
    local at = { page = PAGE, group = L["Contents"], disabledIf = off, needs = NEEDS_BLOCK }
    drops(M.with(at, { subgroup = L["Drops"] }))
    local quests = M.with(at, { subgroup = Settings.CREATURE_QUESTS_HEADING })
    M.bool("creatures.hideOther", C.hideOther, L["Leave out quests you can't take"],
        L["Leave out the quests your faction, race or class cannot take, and the ones ForeverDB marks unobtainable or gone. The Search Master window's Quests tab lists them behind its filter."], quests)
    M.bool("creatures.groupRepeat", C.groupRepeat, L["Group repeatable turn-ins into one row"],
        L["Draw a repeatable quest offered under one title in many places (a cloth donation in every capital) as one row, after the others."], quests)
    -- ItemSearch#15 (IS15-2): the common turn-in rule's switch and the two lists (precedence: in your log,
    -- Never hide, Always hide, the rule). An open window repaints: its Quests tab's filter reads them.
    -- A list's tooltip says what it does, then how to add a quest, then what it needs; settings/CreaturePage.lua
    -- draws the list and hands it these words.
    local lists = M.with(quests, { onChange = repaintSearchWindow })
    local howToAdd = " " .. L["Type a quest id, or shift-click a quest link into the box."]
    M.bool("creatures.hideCommon", C.hideCommon, L["Hide common turn-in quests"],
        L["Leave out of Quests the quests that reach a creature only through a trade good %d or more creatures drop, such as a cloth donation's Runecloth. A quest in your log always shows. The Search Master window's Quests tab lists them behind its filter, and Top drops and Worth per kill still count them."]:format(NS.Constants.ITEM_SEARCH.COMMON_DROPPERS), lists)
    M.map("creatures.questHide", C.questHide, questIds, L["Always hide these quests"],
        L["Quests the creature tooltip never lists, whatever the rule, unless they are in your log."] .. howToAdd, lists)
    M.map("creatures.questShow", C.questShow, questIds, L["Never hide these quests"],
        L["Quests the creature tooltip always lists, even when they are common turn-ins or on Always hide."] .. howToAdd, lists)
end

NS.SchemaRuntime.AddRows(M.Collect(function()
    general()
    contents()
end))
