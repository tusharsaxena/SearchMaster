local _, NS = ...
-- core/DebugTrace.lua — the debug console's lines about why nothing happened (the debug coverage check of
-- 2026-12-28, docs/debug-coverage/2026-12-28/): a hover that wrote no block and the answer of one that did,
-- a window or a key refused, and what the window's right pane shows, and work combat holds.
--
-- Every function is gated on debug logging first: off, nothing is read, built or remembered
-- (debug-logging-§4). A line that a repeating path would repeat goes through the console's own gate
-- (NS.DebugChanged, debug-logging-§9). The words are plain English, never the locale table's.
--
-- Everything is read at call time, so the file loads right after core/DebugTiming.lua.

local Trace = {}
NS.Trace = Trace

local function on() return NS.State.debug == true end

-- LibKa0s-TooltipBlock-1.0's tooltip reads, or nil without the library (no block is ever written then).
local function tipBlock() return LibStub and LibStub("LibKa0s-TooltipBlock-1.0", true) end

-- ── a hover that wrote no block (DC-2) ──────────────────────────────────────────────────────

local LOAD_WORDS = {
    loading = "ForeverDB is not loaded yet",
    missing = "ForeverDB is not installed or not enabled",
    failed  = "ForeverDB did not load",
    off     = "Search Master is switched off",
}

-- What keeps both blocks from being written, or nil.
local function sharedReason()
    if NS.IsStoodDown() then return "the addon is stood down" end
    if NS.GetSetting("tooltip.enabled") ~= true then return "the tooltip is switched off (tooltip.enabled)" end
    return LOAD_WORDS[NS.ItemSearch.PeekState()]
end

-- A comparison tooltip keeps a line of its own, or it and the hovered tooltip beside it would take turns.
local function hoverKey(kind, tip)
    local TB = tipBlock()
    return kind .. (TB and TB.IsComparison(tip) and " block, comparison" or " block")
end

local function noBlock(kind, tip, reason)
    if reason then NS.DebugChanged(hoverKey(kind, tip), "TIP", "%s block not written: %s", kind, reason) end
end

--- An item hover ended with no block because a switch, the load or a key said so: one line when the
--- reason changes. Nothing for a tooltip that holds no item.
--- @param tip table
--- @param data table|nil
function Trace.ItemRefused(tip, data)
    if not on() then return end
    local TB = tipBlock()
    if not (TB and TB.Writable(tip) and TB.ItemID(data)) then return end
    local reason = sharedReason()
    local o = not reason and NS.ItemSearchTip.Options()
    if o and not o.comparison and TB.IsComparison(tip) then
        reason = "comparison tooltips are off (tooltip.comparison)"
    elseif o and o.shiftOnly and not NS.Compat.ShiftDown() then
        reason = "Shift only is on and Shift is not held (tooltip.shiftOnly)"
    end
    noBlock("item", tip, reason)
end

--- The same for a creature hover. Nothing for a player, a pet or a tooltip that shows no creature.
--- @param tip table
--- @param data table|nil
function Trace.CreatureRefused(tip, data)
    if not on() then return end
    local TB, NT = tipBlock(), NS.NPCSearchTip
    if not (TB and TB.Writable(tip) and NT.CreatureOf(tip, data)) then return end
    local o = NT.Options()
    local reason = not o.enabled and "creature blocks are off (creatures.enabled)" or sharedReason()
    if not reason and not NS.Compat.ModifierDown(o.modifier) then
        reason = ("the %s key is not held (creatures.modifier)"):format(o.modifier)
    end
    noBlock("creature", tip, reason)
end

-- ── the answer a hover gave (DC-10) ─────────────────────────────────────────────────────────

local WORDS = { keep = "Keep", hold = "Hold", toss = "Toss", auction = "Auction", vendor = "Vendor" }

-- The vendor price the verdict read (the canned item's in test mode), with no client load asked.
local function vendorPrice(itemID)
    local info = NS.TestMode.ClientFacts(itemID) or NS.Compat.LoadedItemInfo(itemID)
    return info and info.sellPrice or nil
end

-- "verdict=Auction (1200c after cut, vendor 300c)", "verdict=Keep (<its reasons>)", or why there is none.
local function verdictText(itemID, v)
    if not v then return "verdict=none (the badge is off)" end
    local look = NS.ItemSearchAuction.Look(v)
    local why
    if v.verdict == "sell" then
        local vendor = ("vendor %sc"):format(tostring(vendorPrice(itemID) or "?"))
        why = v.auctionNet and ("%dc after cut, %s"):format(v.auctionNet, vendor) or vendor
    else
        why = table.concat(v.reasons or {}, "; ")
        if why == "" then why = v.hint or "no reason given" end
    end
    return ("verdict=%s (%s)"):format(WORDS[look] or look, why)
end

-- "worth=192c per kill, 40 priced drops".
local function worthText(static)
    if static.partial then return "worth not known yet (the creature indexes are building)" end
    local w, priced = static.worth or {}, 0
    for _, d in ipairs(static.drops or {}) do
        if d.perKill then priced = priced + 1 end
    end
    return ("worth=%dc per kill, %d priced drops"):format(w.total or 0, priced)
end

local function yes(b) return b and "yes" or "no" end

--- An item block was written: the hover's timing line (NS.Timing.DoneHover) with what the hover found ready
--- and the verdict it showed.
--- @param t table|nil NS.Timing.Start's timer; nil while debug logging is off
--- @param tip table
--- @param itemID number
--- @param ready boolean the recipe index was built before the hover
--- @param gear boolean the hover took the lazy gear snapshot
--- @param first boolean the tooltip's first block
--- @param lines table the block's lines
--- @param v table|nil the verdict's answer
function Trace.ItemBlock(t, tip, itemID, ready, gear, first, lines, v)
    if not t then return end
    NS.DebugLog.DebugForget(hoverKey("item", tip))
    -- how many tooltip lines the block wrote: the header's spacer is no line of the list
    local n, verdict = #lines + (lines[1].rule and 2 or 1), verdictText(itemID, v)
    NS.Timing.DoneHover(t, tip, ("%d, %s"):format(n, verdict), "recipes ready before the hover %s,"
        .. " gear snapshot taken here %s, lines=%d, first block on this tooltip %s, %s", yes(ready), yes(gear), n,
        yes(first), verdict)
end

--- A creature block was written: its timing line, the drops, the worth per kill, a cold read's item
--- reads (`cold`) and the session's first block's own reads and paint (`reads`, from `paintAt`).
--- @param t table|nil
--- @param tip table
--- @param static table NS.NPCSearch.Static's facts
--- @param cold table|nil
--- @param reads table|nil
--- @param paintAt number|nil
function Trace.CreatureBlock(t, tip, static, cold, reads, paintAt)
    if not t then return end
    NS.DebugLog.DebugForget(hoverKey("creature", tip))
    local answer = ("drops=%d %s"):format(#(static.drops or {}), worthText(static))
    local note = answer
    if cold then
        note = note .. (" cold facts: item info %d reads (%d not loaded), %d skipped"):format(cold.info,
            cold.unloaded, cold.skipped)
    end
    if reads then
        note = note .. (" first block: item info %d reads %d asks, Show and layout %.1f ms"):format(reads.info,
            reads.ask, (NS.Timing.Clock() or paintAt) - paintAt)
    end
    NS.Timing.DoneHover(t, tip, answer, "%s", note)
end

-- ── the window (DC-3, DC-4) ─────────────────────────────────────────────────────────────────

--- A window, a key or a verb was refused, which chat says and a copied log would not: `who` was, because
--- of `why`, or of what stands the addon down when `why` is nil.
--- @param who string
--- @param why string|nil
function Trace.Refused(who, why)
    if not on() then return end
    if not why then
        why = NS.Lifecycle:IsHeld(NS.HOLD_DISABLED) and "the addon is disabled (enabled)" or "a performance capture is running"
    end
    NS.Debug("SEARCH", "%s refused: %s", who, why)
end

--- `who` was refused because the window is switched off.
--- @param who string
function Trace.WindowOff(who) Trace.Refused(who, "the window is switched off (window.enabled)") end

--- The window's right pane was painted: its subject, the tab, its rows shown of all, and whether filters
--- narrow them; with no tab, that nothing is known and where ForeverDB stands. One line when it changes.
--- @param s table|nil `{ kind, id }`
--- @param tab string|nil
--- @param shown number|nil
--- @param total number|nil
--- @param narrowed boolean|nil
--- @param partial boolean|nil a creature's facts while its indexes build
function Trace.Detail(s, tab, shown, total, narrowed, partial)
    if not on() then return end
    if not s then
        return NS.DebugChanged("detail", "SEARCH", "detail: nothing picked (ForeverDB %s)", NS.ItemSearch.PeekState())
    end
    if not tab then
        return NS.DebugChanged("detail", "SEARCH", "detail: %s %d, nothing known (ForeverDB %s%s)", s.kind, s.id,
            NS.ItemSearch.PeekState(), partial and ", the creature indexes are building" or "")
    end
    NS.DebugChanged("detail", "SEARCH", "detail: %s %d, tab %s, %d of %d rows, filters %s%s", s.kind, s.id, tab, shown,
        total, narrowed and "narrowed" or "open", partial and ", the creature indexes are building" or "")
end

-- ── work combat holds (DC-8) ────────────────────────────────────────────────────────────────

local held = {}   -- what a "held" line was written for, in order, until combat ends or a stand-down

--- `what` waits for combat's end: one line a hold.
--- @param what string
function Trace.Held(what)
    if not on() then return end
    for _, w in ipairs(held) do if w == what then return end end
    held[#held + 1] = what
    NS.Debug("SEARCH", "held for combat: %s", what)
end

--- Combat ended: one line for each hold, before the work goes on.
function Trace.CombatOver()
    if #held == 0 then return end
    for _, what in ipairs(held) do NS.Debug("SEARCH", "combat over: %s goes on", what) end
    held = {}
end

-- A stand-down drops the held work: a hold line with nothing after it says so (debug-logging-§8).
NS.STAND_DOWN = NS.STAND_DOWN or {}
NS.STAND_DOWN[#NS.STAND_DOWN + 1] = function() held = {} end
