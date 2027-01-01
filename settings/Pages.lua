local addonName, NS = ...
-- settings/Pages.lua — the Items, Creatures and Keep or Sell pages (options-ui-§1, §13), between
-- General (settings/General.lua, registered first) and Profiles (settings/Profiles.lua, last). Their
-- layout is the settings reorg of 2026-11-29 (docs/superpowers/plans/2026-11-29-settings-reorg.md).
--
--   Items         the rows of settings/ItemSearchRows.lua and settings/ItemSearchArrowRows.lua on
--                 five schema tabs (Item tooltip, Contents, Badge, Search Master window, Waypoints),
--                 the sections' drag list under its Sections heading (settings/ItemSearchPage.lua)
--                 and the arrow's Reset position after its Position block. The Search Master key is
--                 General > Keybindings' alone.
--   Creatures     the rows of settings/CreatureRows.lua (NPC Search, ItemSearch#10) on two schema tabs
--                 (General, Contents), the sections' drag list under its Sections
--                 heading (settings/CreaturePage.lua).
--   Keep or Sell  every input that decides the badge's word: the Prices tab (the Auctionator
--                 comparison, settings/ItemSearchRows.lua), then the verdict's six settings,
--                 LibKa0s-Verdict-1.0's drop-in section (owner ruling R10, `NS.Verdict.Settings`):
--                 its four scalar rows on the Scoring tab and its two editors (Weights, Unwanted
--                 types) as host tabs, every value stored at this addon's `comparison.*`
--                 (defaults/Profile.lua), so a fresh install judges as Ka0s Drop Watcher does out of
--                 the box. The page key stays "comparison". Without the library major the page
--                 draws the Prices tab alone.
--
-- Each page's Defaults button resets that page's rows; the global reset is General's.
--
-- KEPT BODIES (LibKa0s#160, the owner's R17): the Items and Creatures pages render with
-- `keep`, so a tab click, a skin change and a profile switch (core/SearchMaster.lua's reloadProfile,
-- under O.ViewSwitch) re-show a tab's body and run its refreshers instead of building it again. Every
-- value they show has a refresher: the schema rows the library's, each Sections list its Refresh
-- (settings/ItemSearchPage.lua), the icon choosers their own; the one shape no refresher redraws, the
-- arrow's rows that the Waypoints choice shows or hides, is a probe (the Map pins hook below). The
-- Keep or Sell page is not kept: its Weights and Unwanted types tabs are LibKa0s-Verdict-1.0's host
-- tabs, which vouch for no faithful re-show (they set no `keep` and take no probe).

local H   = NS.Helpers
local L   = NS.L
local ISP = NS.Settings.ItemSearchPage
local CP  = NS.Settings.CreaturePage

local PAGES = {
    { key = "itemSearch", title = L["Items"],
      tip = L["Restore every Items setting on this profile to its default: your section order and section icons, the item tooltip, the badge, the Search Master window and the waypoint arrow."],
    ask = L["Reset the Items page to its defaults? Your section order and section icons are discarded, with every other setting on the page."],
      keep = true,
      -- The Contents tab's drag list under Sections (FU-IS-SECTLIST), its icon choosers under Section
      -- icons (IS-7), the Waypoints tab's probe on its choice, and the arrow Position block's Reset
      -- position (settings/ItemSearchArrowRows.lua). The pooled list parks itself when its placeholder
      -- is released (settings/SectionList.lua's OnRelease), so the page needs no beforeClear.
      afterSubgroup = (function()
          local hooks = { [NS.Settings.ITEM_SEARCH_SECTIONS_HEADING] = function(ctx) ISP.Sections(ctx) end,
              [NS.Settings.ITEM_SEARCH_SECTION_ICONS] = function(ctx) ISP.SectionIcons(ctx) end,
              [NS.Settings.ITEM_SEARCH_MAP_PINS] = function(ctx) ISP.WaypointsProbe(ctx) end }
          for name, fn in pairs(NS.Settings.ITEM_SEARCH_ARROW_HOOKS or {}) do hooks[name] = fn end
          return hooks
      end)() },
    -- NPC Search (ItemSearch#10): the creature block's rows (settings/CreatureRows.lua).
    -- The Contents tab's drag list under Sections (FU-IS-SECTLIST, settings/CreaturePage.lua), and the
    -- quest lists under Quests (ItemSearch#15).
    { key = NS.Settings.CREATURES_PAGE, title = L["Creatures"], keep = true,
      tip = L["Restore every Creatures setting on this profile to its default: your Always hide and Never hide lists, your section order, and what the creature tooltip shows."],
    ask = L["Reset the Creatures page to its defaults? Your Always hide and Never hide quest lists and your section order are discarded, with every other setting on the page."],
      afterSubgroup = { [NS.Settings.CREATURE_SECTIONS_HEADING] = function(ctx) CP.Sections(ctx) end,
          -- the Always hide and Never hide quest lists under Quests (ItemSearch#15, IS15-2)
          [NS.Settings.CREATURE_QUESTS_HEADING] = function(ctx) CP.QuestLists(ctx) end } },
}

-- ── the Keep or Sell page: Prices, then the verdict's section (owner ruling R10) ─────────────

local VS = NS.Verdict and NS.Verdict.Settings

--- The section's spec: the six values at `comparison.*`, read and written through this addon's
--- schema seam, the class list WoW Forever's.
NS.COMPARISON_SPEC = {
    root = "comparison", L = NS.L, client = "forever", page = NS.Settings.KEEP_OR_SELL_PAGE,
    get = function(path) return NS.GetSetting(path) end,
    set = function(path, value) return NS.SetByPath(path, value) end,
    print = function(line) NS.Print(line) end,
}

if VS then
    local D = NS.defaults.profile.comparison
    local rows = VS.Rows(NS.COMPARISON_SPEC)
    for _, row in ipairs(rows) do
        -- The default is defaults/Profile.lua's (savedvariables-§2), which holds the library's DEFAULTS.
        if D[row.key] ~= nil then row.default = D[row.key] end
        -- A comparison change makes every kept badge verdict stale, and the panel repaints.
        row.onChange = function()
            local IVD = NS.ItemSearchVerdict
            if IVD and IVD.Bump then IVD.Bump() end
            local W = NS.ItemSearchWindow
            if W and W.Refresh then W.Refresh() end
        end
    end
    NS.RegisterSchemaRows(rows)
end
-- The page draws without the library too: its Prices tab is this addon's own.
PAGES[#PAGES + 1] = { key = NS.Settings.KEEP_OR_SELL_PAGE, title = L["Keep or Sell"],
    tip = L["Restore every Keep or Sell setting on this profile to its default: every spec's stat weights and unwanted types, the scoring and the auction prices."],
    ask = L["Reset the Keep or Sell page to its defaults? Every spec's stat weights and unwanted types are discarded, with the scoring and price settings."],
    tabs = VS and VS.Tabs(H, NS.COMPARISON_SPEC) or nil }

-- ── the builder ─────────────────────────────────────────────────────────────────────────────

-- A page's Defaults asks first (options-ui-§13): each of these pages holds what the player built by hand
-- (stat weights, quest lists, a section order), which no undo brings back. The popup sits above the page's
-- combat cover, so the press and the accept are both refused in combat (options-ui-§2): the press here, the
-- accept by O.RestoreDefaults itself, each with the library's one notice.
local function askFirst(page, restore)
    local which = "SEARCHMASTER_DEFAULTS_" .. page.key:upper()
    StaticPopupDialogs[which] = {
        text = page.ask, button1 = YES, button2 = NO,
        timeout = 0, whileDead = true, hideOnEscape = true,
        OnAccept = restore,
    }
    return function()
        if H.RefuseInCombat and H.RefuseInCombat("defaults", page.key) then return end
        StaticPopup_Show(which)
    end
end

local function builder(page)
    return function(parentCategory)
        local ctx = H.CreatePanel(addonName .. page.key .. "Panel", page.title, {
            pageKey = page.key, defaultsButton = true, defaultsTooltip = page.tip,
        })
        ctx.panel.defaultsOnClick = askFirst(page, function() H.RestoreDefaults(page.key, ctx) end)
        local opts = { tabs = page.tabs, afterSubgroup = page.afterSubgroup, keep = page.keep }
        local function render(c)
            if page.beforeClear then page.beforeClear(c) end
            H.ClearScroll(c)
            H.RenderTabbedSchema(c, page.key, nil, nil, opts)
        end
        -- A tab click renders the same way, its park included (`rerender`).
        if page.beforeClear then opts.rerender = render end
        H.SetRenderer(ctx, render)
        return Settings.RegisterCanvasLayoutSubcategory(parentCategory, ctx.panel, page.title)
    end
end

for _, page in ipairs(PAGES) do
    NS.RegisterOptionsPage(page.key, page.title, builder(page))
end
