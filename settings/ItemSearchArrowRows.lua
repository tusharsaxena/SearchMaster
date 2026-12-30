local _, NS = ...
-- settings/ItemSearchArrowRows.lua — Search Master's arrow's settings rows on the Items page's
-- Waypoints tab (Item Search feedback spec §6, §9; ISF-DW-07). WoW Forever's alone, as the page is.
--
-- The rows are LibKa0s-WaypointArrow-1.0's own (WaypointArrowSettings, docs/api/WaypointArrow/
-- version-3.3-docs.md), the same blocks Skill Master shows, composed by this addon's Options
-- instance (NS.Helpers), so this file loads after settings/OptionsSetup.lua: the look (Arrow
-- style, Use the skin's colors, Far color, Near color, Arrow scale, Arrow opacity) under Arrow look, the Text
-- block (the canonical Font block with its Use the skin's font, color and shadow companions, Text
-- position, Show the target's name, Distance units) under Arrow text, and the Position block (X
-- offset, Y offset, Lock the arrow, and the Reset position button, an afterSubgroup hook that
-- settings/Pages.lua hands to the page's render) under Arrow position. Each row is at
-- NS.ItemSearchWaypoint.PATHS (`arrow.*`), its default from defaults/Profile.lua's
-- `arrow` (the library's DEFAULTS), and takes settings/RowMakers.lua's checks here (the
-- library emits none). The rows' words are the library's own; only the three headings are this addon's.
--
-- SHOWN WHILE THE CHOICE CAN PICK THE ARROW (options-ui-§22; spec §9): every row carries
-- `shownWhen = { path = "waypoints", equals = { "auto", "arrow" } }`, so choosing TomTom hides the
-- arrow's blocks, Reset position included (a hidden block's afterSubgroup hook does not fire).
-- Automatic picks the arrow too, so its rows show there, drawn disabled while Automatic resolves to
-- TomTom (TomTom loaded): a group the selector picks whose feature is not in use, which §22 grays.
-- That dimming rides on top of the library's own (the swatches while the skin's colors are drawn,
-- the font picker while the skin's font is). The library's selector watch re-renders the page once
-- when Waypoints changes.
--
-- Without the library major there is no arrow and no row.

local Settings = NS.Settings
local L        = NS.L
local Check    = Settings.Checks
local WP       = NS.ItemSearchWaypoint

-- The choices whose rows these are: the ones that can resolve to Search Master's arrow.
local SHOWN_WHEN = { path = WP.SETTING, equals = { "auto", "arrow" } }

--- Whether Search Master's arrow is not the one a pin would use now (Waypoints resolves to TomTom).
--- @return boolean
local function tomtomDraws() return WP.Method() == "tomtom" end

-- The library's own dimming (a path or a predicate), with TomTom's on top.
local function dimmed(own)
    return function(row)
        if tomtomDraws() then return true end
        if type(own) == "string" then return NS.GetSetting(own) == true end
        if type(own) == "function" then return own(row) == true end
        return false
    end
end

-- A value one of the row's own choices: an ordered { value, text } list or a value -> label map.
local function inValues(values)
    return function(v)
        if v == nil or type(values) ~= "table" then return false end
        if values[v] ~= nil then return true end
        for _, e in ipairs(values) do
            if type(e) == "table" and e.value == v then return true end
        end
        return false
    end
end

--- The check a library row takes by its type.
--- @param row table
--- @return function
local function checkOf(row)
    if row.type == "bool" then return Check.isBool end
    if row.type == "number" then return Check.inRange(row.min or -math.huge, row.max or math.huge) end
    if row.type == "color" then return Check.isColor end
    -- The font picker's values are LibSharedMedia's, which another addon may not have registered
    -- yet at load: a face is any name, as Window › Layout's tables' font takes it.
    if row.key == "font" then return Check.nonEmptyString end
    if row.values then return inValues(row.values) end
    return Check.nonEmptyString
end

local rows, hooks = WP.SettingsRows({
    page = "itemSearch", group = Settings.ITEM_SEARCH_WAYPOINTS, subgroup = L["Arrow look"],
    textSubgroup = L["Arrow text"], positionSubgroup = L["Arrow position"],
    options = NS.Helpers,
    encodeColor = function(r, g, b, a) return { r = r, g = g, b = b, a = a or 1 } end,
})

local D = NS.defaults.profile.arrow
for _, row in ipairs(rows) do
    -- The default is defaults/Profile.lua's (savedvariables-§2), which holds the library's DEFAULTS.
    local tail = type(row.path) == "string" and row.path:match("([^%.]+)$") or nil
    if tail and D[tail] ~= nil then row.default = D[tail] end
    row.validate = row.validate or checkOf(row)
    row.tooltip = row.tooltip or row.desc
    row.disabledIf = dimmed(row.disabledIf)
    row.shownWhen = SHOWN_WHEN
end
NS.SchemaRuntime.AddRows(rows)

--- The Position block's Reset position button, keyed by its subgroup, for the page's render.
Settings.ITEM_SEARCH_ARROW_HOOKS = hooks or {}
