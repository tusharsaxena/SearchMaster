local _, NS = ...
-- core/DebugTrace.lua — the debug console's lines about why nothing happened (the debug coverage check of
-- 2026-12-28, docs/debug-coverage/2026-12-28/): a hover that wrote no block and the answer of one that did,
-- a window or a key refused, a key press that found nothing, how the search indexes came in, what the
-- window's right pane shows, work combat holds, a visit not read, an error caught, where a waypoint went, a
-- setting's table value and the optional addons found.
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

-- "worth=192c per kill, 40 priced drops", and ", rough: 89% on thin drops" when over half of it (or of the
-- vendor's figure alone) rests on them (SearchMaster#21).
local function worthText(static)
    if static.partial then return "worth not known yet (the creature indexes are building)" end
    local w, priced = static.worth or {}, 0
    for _, d in ipairs(static.drops or {}) do
        if d.perKill then priced = priced + 1 end
    end
    local text = ("worth=%dc per kill, %d priced drops"):format(w.total or 0, priced)
    local share = w.rough or w.roughVendor
    if not share then return text end
    return ("%s, %s: %d%% on thin drops"):format(text, w.rough and "rough" or "vendor worth rough", math.floor(share * 100 + 0.5))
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

-- ── a key press that finds nothing (DC-18) ──────────────────────────────────────────────────

--- The end of a key's timing line when nothing known is under the pointer: what is there, and whether
--- EllesmereUI's quest tracker is shown, whose rows are read by fields an update may rename. Empty while
--- debug logging is off, with nothing read.
--- @param focus table|nil NS.Compat.MouseFocus's frame
--- @return string
function Trace.Pointer(focus)
    if not on() then return "" end
    local Compat, what = NS.Compat, "no frame"
    if focus then
        what = Compat.IsForbiddenFrame(focus) and "a forbidden frame" or "frame " .. (Compat.FrameName(focus) or "unnamed")
    end
    return (", nothing known under the pointer (%s%s)"):format(what,
        Compat.EllesmereTrackerShown() and ", EllesmereUI tracker shown" or "")
end

-- ── the search indexes are in (DC-19) ───────────────────────────────────────────────────────

--- An index build ended after `steps` steps this session: how many indexes came from the last session's
--- saved copy, how many were built, and how many ForeverDB_Full left as they were.
--- @param steps number
function Trace.IndexesReady(steps)
    if not on() then return end
    local n = { saved = 0, built = 0, kept = 0 }
    for _, st in pairs((NS.ForeverDB.IndexStatus())) do
        if st.built and n[st.how] then n[st.how] = n[st.how] + 1 end
    end
    NS.Debug("SEARCH", "search indexes ready: %d from the saved copy, %d built%s (%d steps this session)", n.saved,
        n.built, n.kept > 0 and (", %d kept"):format(n.kept) or "", steps)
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

-- ── a merchant or profession window not read (DC-7) ─────────────────────────────────────────

--- The state of the vendor prices' or the profession window's read, on change; `what` nil: it ran, so the
--- next reason writes again.
--- @param who string "vendor prices" | "profession window"
--- @param what string|nil
function Trace.Read(who, what)
    if not on() then return end
    if not what then return NS.DebugLog.DebugForget(who) end
    NS.DebugChanged(who, "SEARCH", "%s: %s", who, what)
end

-- ── an error caught (DC-9) ──────────────────────────────────────────────────────────────────

--- The verdict engine raised for `link`'s item, which then shows no badge: once per distinct error.
--- @param link string
--- @param err any
function Trace.JudgeRaised(link, err)
    if not on() then return end
    local text = NS.SafeToString(err)
    local id = type(link) == "string" and link:match("item:(%d+)") or link
    NS.DebugOnce("verdict raised " .. text, "SEARCH", "verdict: the judge raised for item %s: %s", id, text)
end

-- ── a waypoint click (DC-11) ────────────────────────────────────────────────────────────────

local SHOWN_BY = { tomtom = "TomTom", arrow = "Search Master's arrow", chat = "chat only" }

--- Where a waypoint went, one line a click: `how` as NS.ItemSearchWaypoint.Set answers, or nil and `why`.
--- @param how string|nil
--- @param why string|nil
--- @param spot table|nil
--- @param title any
--- @param refused boolean|nil TomTom was asked first and took no such point
function Trace.Waypoint(how, why, spot, title, refused)
    if not on() then return end
    local tail = refused and " (TomTom took no such point)" or ""
    if not how then return NS.Debug("SEARCH", "waypoint not set: %s%s", why, tail) end
    NS.Debug("SEARCH", "waypoint: %s at map %s, shown by %s%s", title, spot.map, SHOWN_BY[how] or how, tail)
end

-- ── a setting's table value (DC-6) ──────────────────────────────────────────────────────────

local MAX_LIST, MAX_MAP = 12, 6   -- entries named before a count takes over

local function byte(v) return math.floor((tonumber(v) or 0) * 255 + 0.5) end

local function sortedKeys(value)
    local keys = {}
    for k in pairs(value) do keys[#keys + 1] = k end
    table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
    return keys
end

local function joined(list, n, max)
    local out = {}
    for i = 1, math.min(n, max) do out[i] = tostring(list[i]) end
    if n > max then out[#out + 1] = ("... %d in all"):format(n) end
    return table.concat(out, ", ")
end

--- A table value for the `[Set]` line (LibKa0s-Schema-1.0's `format`, asked only while logging is on): a
--- color as "#rrggbb" and its alpha, a list joined, a small map as key=value, a long one as its count.
--- Nil for any other value, which the library writes itself.
--- @param value any
--- @return string|nil
function Trace.Setting(value)
    if type(value) ~= "table" then return nil end
    if type(value.r) == "number" and type(value.g) == "number" and type(value.b) == "number" then
        return ("#%02x%02x%02x alpha %.2f"):format(byte(value.r), byte(value.g), byte(value.b), tonumber(value.a) or 1)
    end
    local keys = sortedKeys(value)
    if #keys == 0 then return "empty" end
    if #value == #keys then return joined(value, #value, MAX_LIST) end
    if #keys > MAX_MAP then return ("%d entries"):format(#keys) end
    local pairsOut = {}
    for i, k in ipairs(keys) do pairsOut[i] = ("%s=%s"):format(tostring(k), tostring(value[k])) end
    return table.concat(pairsOut, ", ")
end

-- ── the optional addons (DC-12) ─────────────────────────────────────────────────────────────

local function read(fn)
    if type(fn) ~= "function" then return false end
    local ok, v = pcall(fn)
    return ok and v or false
end

--- Pawn's presence, told by the global the verdict engine reads.
--- @return boolean
function Trace.PawnLoaded() return type(_G.PawnGetItemData) == "function" end

local function present() return NS.ForeverDB.Status().present == true end
local function fullPresent() return NS.ForeverDB.FullStatus() ~= "missing" end

local named = false

--- One line naming each optional addon as found, held until logging is on (DebugAtEnable); once a session.
function Trace.OptionalAddons()
    if named then return end
    named = true
    NS.DebugAtEnable("Init", "optional addons: ForeverDB %s, ForeverDB_Full %s, Auctionator %s, TomTom %s, Pawn %s",
        yes(read(present)), yes(read(fullPresent)), yes(read(NS.Compat.AuctionatorLoaded)),
        yes(read(NS.ItemSearchWaypoint.TomTomLoaded)), yes(Trace.PawnLoaded()))
end
