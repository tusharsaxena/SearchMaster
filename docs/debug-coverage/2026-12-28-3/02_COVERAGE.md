# Search Master: debug coverage, results (2026-12-28, third check)

## Can the log explain the five likeliest reports?

The same five as the first two checks, played again. #21 is still the only bug on file, and the CurseForge journal
holds no comment on this addon.

| Report | Trace and report now | Gap |
|---|---|---|
| "Nothing shows in my tooltip" | One `[TIP]` line names the switch, the key or the load that stopped the block. | None |
| "The window is empty, or rows are missing" | `detail:` gives the subject, tab, rows shown of all, filters, or that nothing is known. The report says what is on screen. | None |
| "The key does nothing" | `act=none` over nothing; a refusal names its guard. | None |
| "The verdict or the worth per kill is wrong" (#21) | The hover line carries the verdict with its reason or prices, and the worth with its priced drops. A raised error is written once. | None |
| "It stays on loading" | A held load says so and says when it goes on; the load's own line follows. | None |

## Counts, Forever profile

Made headless with the script below, from fakes: invented ForeverDB data, a mocked clock and mocked tooltips.
They count lines, not time.

| | Second check | Now |
|---|---|---|
| One normal session (steps 1 to 3) | 64 | 64 |
| Steady state, the paths played before (4a to 4f) | 1 | 1 |
| Steady state, new paths with a quest in the log (4g to 4i) | not played | 100 |
| Diagnostics report, running | 51 | 51 of 1200 allowed |
| Diagnostics report, stood down | 50 | 50 |
| Logging off, the same session | 0 | 0 |

The normal session's figure includes 7 `[Set]` lines from preparing later steps, which the script leaves out of
the per-step figures.

| Steady state, 100 passes each | Lines |
|---|---|
| 4a to 4f, as in the second check | 1 |
| 4g A creature wanted by a quest in the log, tooltip refilled | 0 |
| 4h The same, with an unchanged quest log event before each refill | 100 (DC-17) |
| 4i The window on that creature, unchanged quest log events | 0 |

The first two checks fired quest log events with no quest in the log and no creature shown, so they could not
see 4h.

**With logging off** no line was written and no string was built for the console, in this session and in
the suite's three cases that count them (`tests/test_debug_trace.lua`, `tests/test_npc_search_badges.lua`).

**Not measured:** the in-game refill rate of a held tooltip; a long frame; the skin picker; TomTom, Auctionator
and Pawn present; secret values in the client. A load held in combat is covered by the suite, not by this session.

## Read and found sound

- **Secret values.** Every new line passes raw values through the console's safe formatter; the new code compares
  only its own settings, ids the library already checked, and state words.
- **Personal data.** None is logged. The report's window line carries the words typed in the search box, as the
  typed line already did.
- **Repeats.** Each new line on a repeating path goes through a gate, and clearing the console re-arms them.
- **The typed line** is still one line per keystroke, kept for the reason the first check gives.

## The measuring script

Run from the addon's root with `KA0S_KIT_CLIENT=forever`, through the bounded runner.

```lua
-- measure.lua: one normal session of Search Master with debug logging on, then off (fakes throughout).
-- Run from the addon's root: KA0S_KIT_CLIENT=forever ka0s-bounded lua <this file> [verbose]
local VERBOSE = arg and arg[1] == "verbose"
dofile("tests/client_pin.lua")(dofile("tests/_kit/loader.lua"))
local FDB, TDP = dofile("tests/_kit/mock_foreverdb.lua"), dofile("tests/mock_tooltip_data.lua")
local IDS = FDB.IDS
local load = dofile("tests/loader.lua")(".", dofile("tests/wow_mock_search.lua"))
local GUID = "Creature-0-1234-0-12-%d-0000ABCDEF"
local realPrint = print

local real = { format = string.format, concat = table.concat, tostring = tostring }
local built                -- "file:line" -> calls, while counting
local function hook(tbl, name)
    tbl[name] = function(...)
        if built then
            for level = 2, 3 do
                local i = debug.getinfo(level, "Sl")
                local src = i and i.source or ""
                if src:find("/core/") or src:find("/modules/") or src:find("/settings/") then
                    local k = src:gsub("^@%./?", "") .. ":" .. i.currentline
                    built[k] = (built[k] or 0) + 1
                    break
                end
            end
        end
        return real[name](...)
    end
end

local function session(on)
    local tdp, now = nil, 0
    local NS, _, m = load{ mock = function(mm)
        FDB.install(mm, { preset = "present" })
        tdp = TDP.install(mm, { fonts = true })
        mm.GetCoinTextureString = function(c) return ("%dc"):format(c) end
        mm.UnitGUID = function(u) if u == "npc" then return GUID:format(IDS.vendor) end end
        mm.GetMerchantNumItems = function() return 1 end
        mm.GetMerchantItemID = function() return IDS.blade end
        mm.C_MerchantFrame = { GetItemInfo = function() return { price = 900, stackCount = 1 } end }
    end }
    print = function() end
    NS.addon:OnInitialize()
    NS.db.profile.skin.pickerSeen = true
    NS.addon:OnEnable()
    local D = NS.DebugLog
    local buf = D.buffer
    local steps, last = {}, 0
    local function step(name)
        steps[#steps + 1] = { name = name, n = #buf - last, from = last + 1, to = #buf }
        last = #buf
    end
    local function frames(n) for _ = 1, n or 3 do m.advance(0.02) end end
    if on then NS.Slash:OnSlash("debug on") end
    if not on then
        built = {}
    end
    m.fireEvent("PLAYER_ENTERING_WORLD", true, false); frames()
    step("1 login, enable, debug on")
    local tip = tdp.tooltip("GameTooltip")
    local W, IK = NS.ItemSearchWindow, NS.ItemSearchKey
    tdp.show(tip, IDS.blade); step("2a item hover, ForeverDB not loaded yet (no block)")
    frames(6); step("2b ForeverDB loads, indexes build")
    for _ = 1, 40 do frames(1) end; step("2c idle work after the load")
    tdp.show(tip, IDS.blade); step("2d item hover, block")
    tdp.show(tip, IDS.pebble); step("2e item hover, item with no source")
    NS.SetByPath("tooltip.shiftOnly", true); step("2f a setting changed (tooltip.shiftOnly)")
    tdp.show(tip, IDS.leather); step("2g item hover, Shift only and Shift not held (no block)")
    NS.SetByPath("tooltip.shiftOnly", false)
    NS.SetByPath("tooltip.enabled", false); last = #buf
    tdp.show(tip, IDS.leather); step("2h item hover, tooltip switched off (no block)")
    tdp.showUnit(tip, GUID:format(IDS.gnoll)); step("2i creature hover, tooltip switched off (no block)")
    NS.SetByPath("tooltip.enabled", true); last = #buf
    tdp.showUnit(tip, GUID:format(IDS.stalker)); frames(); step("2j creature hover, block")
    NS.SetByPath("creatures.modifier", "shift"); last = #buf
    tdp.showUnit(tip, GUID:format(IDS.gnoll)); step("2k creature hover, modifier not held (no block)")
    NS.SetByPath("creatures.modifier", "always"); last = #buf
    NS.Window.Show(); frames(); step("3a window opened")
    W.SetQuery("blade"); m.advance(1); frames(5); step("3b search with matches")
    W.SetQuery("zzqqxx"); m.advance(1); frames(5); step("3c search with no match")
    W.ShowItem(IDS.blade); frames(5); step("3d item shown")
    W.ShowCreature(IDS.gnoll); frames(10); step("3e creature shown")
    W.ShowQuest(IDS.errand); frames(5); step("3f quest shown")
    W.Close(); frames(); step("3g window closed")
    IK.HoveredItem = function() return IDS.blade end
    IK.Press(); frames(5); step("3h Search Master key over an item")
    W.Close(); frames()
    NS.SetByPath("window.enabled", false); last = #buf
    IK.Press(); step("3i key with the window switched off (refused)")
    NS.Window.Show(); step("3j /sm show with the window switched off (refused)")
    NS.SetByPath("window.enabled", true); last = #buf
    NS.Wowhead.Press(); step("3k Wowhead key over an item"); NS.Wowhead.Hide()
    IK.HoveredItem = function() return nil end
    IK.HoveredCreature = function() return nil end
    NS.Wowhead.Press(); step("3l Wowhead key over nothing")
    W.SetPin({ map = IDS.mapA, x = 0.5, y = 0.5 }, "Spot"); step("3m waypoint set")
    W.SetPin({ map = IDS.mapA }, "Spot"); step("3n waypoint with no coordinates (refused)")
    NS.ItemSearchWaypoint.Clear(); step("3o waypoint cleared")
    m.fireEvent("MERCHANT_SHOW"); step("3p vendor visited, a new price")
    m.fireEvent("MERCHANT_CLOSED"); m.fireEvent("MERCHANT_SHOW"); m.fireEvent("MERCHANT_CLOSED"); step("3q vendor visited again, nothing new")
    m.inCombat = true; m.fireEvent("PLAYER_REGEN_DISABLED"); step("3r combat entered")
    m.fireEvent("MERCHANT_SHOW"); step("3s vendor in combat (held)")
    m.fireEvent("TRADE_SKILL_SHOW"); m.advance(2); step("3t profession window in combat (held)")
    m.inCombat = false; m.fireEvent("PLAYER_REGEN_ENABLED"); frames(5); step("3u combat left (held work run)")
    NS.SetByPath("enabled", false); step("3v stand-down")
    IK.Press(); step("3w key while disabled (refused)")
    NS.SetByPath("enabled", true); frames(20); step("3x stand-up")
    local normal = #buf
    -- 4: steady state, 100 passes each
    tdp.show(tip, IDS.blade); frames(); last = #buf
    for _ = 1, 100 do m.advance(0.02); local w = NS.Timing.Watcher(); if w then w:__fire("OnUpdate", 0.02) end end; step("4a 100 quiet frames")
    for _ = 1, 100 do tdp.show(tip, IDS.blade) end; step("4b the same item refilled 100 times (one held hover)")
    for _ = 1, 100 do tdp.showUnit(tip, GUID:format(IDS.stalker)) end; step("4c the same creature refilled 100 times")
    W.ShowItem(IDS.blade); frames(5); last = #buf
    for _ = 1, 100 do W.Refresh() end; step("4d 100 repaints of an unchanged window")
    for _ = 1, 100 do m.fireEvent("QUEST_LOG_UPDATE"); m.fireEvent("GET_ITEM_INFO_RECEIVED", IDS.fang, true) end; frames(); step("4e 100 quest log and item events")
    for _ = 1, 100 do m.fireEvent("MERCHANT_SHOW"); m.fireEvent("MERCHANT_CLOSED") end; step("4f the same vendor 100 times")
    -- 4g to 4i: a quest in the log that the stalker's drop is for; 100 log events that change nothing
    m.C_QuestLog = {
        GetNumQuestLogEntries = function() return 1 end,
        GetInfo = function(i) return i == 1 and { questID = IDS.fangs } or nil end,
        IsQuestFlaggedCompleted = function() return false end,
        ReadyForTurnIn = function() return false end,
        GetQuestObjectives = function(id) return id == IDS.fangs and { { text = "Invented Fang: 3/10", type = "item",
            finished = false, numRequired = 10 } } or nil end,
    }
    m.fireEvent("QUEST_LOG_UPDATE"); tdp.showUnit(tip, GUID:format(IDS.stalker)); frames(); last = #buf
    for _ = 1, 100 do tdp.showUnit(tip, GUID:format(IDS.stalker)) end; step("4g a creature of a quest in the log, refilled 100 times")
    for _ = 1, 100 do m.fireEvent("QUEST_LOG_UPDATE"); tdp.showUnit(tip, GUID:format(IDS.stalker)) end; step("4h the same, an unchanged quest log event before each refill")
    W.ShowCreature(IDS.stalker); frames(10); last = #buf
    for _ = 1, 100 do m.fireEvent("QUEST_LOG_UPDATE"); frames(1) end; step("4i the window on that creature, 100 unchanged quest log events")
    W.Close()
    local eager = built; built = nil
    print = realPrint
    return NS, steps, buf, normal, eager
end

hook(string, "format"); hook(table, "concat"); hook(_G, "tostring")
local NS, steps, buf, normal = session(true)
realPrint("== logging on")
for _, s in ipairs(steps) do
    realPrint(real.format("%5d  %s", s.n, s.name))
    if VERBOSE and s.n > 0 then
        for i = s.from, math.min(s.to, s.from + 7) do realPrint("         " .. buf[i]) end
    end
end
realPrint("normal session: " .. normal)
local steady = 0
for _, s in ipairs(steps) do if s.name:sub(1, 1) == "4" then steady = steady + s.n end end
realPrint("steady state: " .. steady)
for _, down in ipairs({ false, true }) do
    if down then NS.SetByPath("enabled", false) end
    local r = NS.DebugLog:BuildDiagnostics()
    realPrint("== report" .. (down and ", stood down" or "") .. ": " .. #r.lines .. " lines, cap "
        .. "1200")
    if VERBOSE then for _, l in ipairs(r.lines) do realPrint("   " .. (type(l) == "table" and (l.msg or l[2] or l[1]) or l)) end end
end
local _, _, offBuf, _, eager = session(false)
realPrint("== logging off: console lines " .. #offBuf)
local keys = {}
for k in pairs(eager) do keys[#keys + 1] = k end
table.sort(keys)
for _, k in ipairs(keys) do
    local file, line = k:match("^(.-):(%d+)$")
    local n, text = 0, nil
    local f = io.open(file)
    if f then for l in f:lines() do n = n + 1; if n == tonumber(line) then text = l end end f:close() end
    if text and (text:find("Debug") or text:find("Timing") or text:find("local extra") or text:find("extra =") or text:find("tostring")) then
        realPrint(real.format("%6d  %s  %s", eager[k], k, (text:gsub("^%s+", ""))))
    end
end
```
