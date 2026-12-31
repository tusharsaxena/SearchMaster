# Search Master: debug coverage, results (2026-12-31, third check)

## Can the log explain the likeliest reports?

#21 is still the only bug on file, and it is closed. The CurseForge journal holds no comment on this addon.

| Report | Trace and report now | Gap |
|---|---|---|
| "Nothing shows in my tooltip" | One `[TIP]` line names the switch, the key or the load that stopped the block. | None |
| "The window is empty, or rows are missing" | `detail:` gives the subject, tab, rows shown of all and filters, or that nothing is known. | None |
| "The key does nothing, or closes the window, over a tracked quest" | The key's line names the frame under the pointer and says whether EllesmereUI's tracker is shown. | None (DC-18, built) |
| "The verdict or the worth per kill is wrong" (#21) | The hover line carries the verdict and its reason, the worth, and how much of it rests on thin drops. | None |
| "It indexes at every login" | The line counts the indexes read from the saved copy and those built. Why a copy was not used is still not said. | LibKa0s#186 |
| "The waypoint goes to the wrong trainer, or there is none" | The click's line names the trainer, the map and who shows it. The row's tooltip lists the other trainers. | None |
| "Defaults threw my lists away" | One `[Set] reset <page>: N rows` line, after the player said Yes. | None |
| "Sample data and a skin window appeared on their own" (after a profile reset or change) | `[Set] switched to profile`, `[Skin] picker shown: this profile has not closed it yet`, then `[Test] test mode on`. | None (DC-21, built) |
| "The skin picker never came" | `[Skin] picker not shown: in combat`, or `[Skin] picker waiting behind another addon's`. | None (DC-21, built) |

## Counts, Forever profile

Made headless with the script below, from fakes: invented ForeverDB data, a mocked clock and mocked tooltips.
They count lines, not time.

| | Second check today | Now |
|---|---|---|
| One normal session (steps 1 to 3) | 63 | 63 |
| Steady state, 4a to 4i | 1 | 1 |
| Diagnostics report, running | 53 | 53 of 1200 allowed |
| Diagnostics report, stood down | 52 | 52 |
| Logging off, every session | 0 | 0 |

The one line in the steady state is a creature's facts read again after a stand-up. Steps 5 and 6 of the script gave the
same counts as before too. A normal session loads a profile that has closed the picker, so DC-21 adds nothing to it.

| Test mode and a profile change | Before | Now |
|---|---|---|
| 7a Test mode on | 8 | 8 |
| 7b Its Mild Spices shown | 2 | 2 |
| 7c 100 repaints of it | 0 | 0 |
| 7d Test mode off | 1 | 1 |
| 7e A new profile picked: the skin picker opens over test mode | 9 | 10, the `[Skin]` line above `[Test] test mode on` |
| 7f The picker taken down | 1 | 1 |
| 7g A new profile picked in combat: no picker | 1 | 2, the second says why |
| 7h Combat left | 0 | 0; the picker still does not come |
| 7i A new profile picked behind another addon's picker | not played | 2, the second says it waits |
| 7j Back to a profile that has closed the picker | not played | 1, the profile's |
| 7k The picker asked for 100 times more on it | not played | 0 |
| 8a A new profile at login, then `/sm debug on` | not played | the `[Skin]` line, held from the login |

**With logging off** no line was written in any session. The picker's line is a held one: its text is built once when such
a profile is loaded and kept until logging is turned on, as debug-logging-§1 has it. For steps 7 and 8 only the console
lines were counted, not the strings.

**Not measured:** secret values in the client; the two trackers' real frames; ForeverDB_Full in the session (one suite
case plays its index line); a long frame; a real second addon's picker (step 7i marks
the library's queue as taken); TomTom, Auctionator and Pawn present; an index build over the real database.

## The measuring script

The script of the second check with steps 7i to 7k and 8a added. Run from the addon's root with
`KA0S_KIT_CLIENT=forever`, through the bounded runner.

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

-- == added on 2026-12-30: the flows that are new since the third check ===========================
-- One small session: quests under the pointer, a quest nobody knows, a thin drop, the saved indexes.
local function added(on, saved)
    local tdp
    local NS, _, m = load{ mock = function(mm)
        local data = FDB.fixture()
        data.drop[IDS.tonic] = { IDS.stalker, 10000 }          -- one corpse, one tonic: a thin drop
        data.seen["c" .. IDS.stalker] = { [IDS.tonic] = { 1, 1 } }
        data.seenq = {}
        FDB.install(mm, { preset = "present", data = data })
        tdp = TDP.install(mm, { fonts = true })
        mm.GetCoinTextureString = function(c) return ("%dc"):format(c) end
    end }
    _G.SearchMasterIndexDB = saved
    print = function() end
    NS.addon:OnInitialize(); NS.db.profile.skin.pickerSeen = true; NS.addon:OnEnable()
    local buf, last, steps = NS.DebugLog.buffer, 0, {}
    local function step(name) steps[#steps + 1] = { name = name, n = #buf - last, from = last + 1, to = #buf }; last = #buf end
    local function frames(n) for _ = 1, n or 3 do m.advance(0.02) end end
    if on then NS.Slash:OnSlash("debug on") else built = {} end
    m.fireEvent("PLAYER_ENTERING_WORLD", true, false); frames(); last = #buf
    local tip, W, IK = tdp.tooltip("GameTooltip"), NS.ItemSearchWindow, NS.ItemSearchKey
    tdp.show(tip, IDS.blade); frames(40); step("5a ForeverDB loads; the indexes " .. (saved and "from the saved copy" or "built"))
    local how = {}
    for name, st in pairs(NS.ForeverDB.IndexStatus()) do how[#how + 1] = name .. "=" .. real.tostring(st.how) end
    table.sort(how)
    tdp.showUnit(tip, GUID:format(IDS.stalker)); frames(); step("5b hover of a creature with a thin drop")
    tdp.hide(tip); m.UnitGUID = function() return nil end
    local tracker = m.CreateFrame("Frame", nil, m.UIParent)
    m.EUI_CustomQuestTracker = tracker
    local row = m.CreateFrame("Button", nil, tracker)
    rawset(row, "kind", "quest"); rawset(row, "id", IDS.fangs)
    m.GetMouseFoci = function() return { row } end
    IK.Press(); frames(); step("5c Search Master key over a tracked quest")
    IK.Press(); frames(); step("5d the same key again (nothing to paint)")
    rawset(row, "id", 990999); IK.Press(); frames(); step("5e key over a tracked quest ForeverDB does not know")
    rawset(row, "kind", "renamed"); IK.Press(); frames(); step("5f key over a tracker row that reads as no quest (window open)")
    IK.Press(); frames(); step("5g the same (window closed)")
    NS.Wowhead.Press(); step("5h Wowhead key over that row")
    NS.SetByPath("global.keepIndexes", false); step("5i Keep the search indexes switched off")
    local report = NS.DebugLog:BuildDiagnostics()
    local eager = built; built = nil; print = realPrint
    return steps, buf, eager, report, real.concat(how, " ")
end
local function show(title, s2, b2)
    realPrint("== " .. title)
    for _, s in ipairs(s2) do
        realPrint(real.format("%5d  %s", s.n, s.name))
        if VERBOSE then for i = s.from, s.to do realPrint("         " .. b2[i]) end end
    end
end
-- the first session's copy, taken before 5i empties it
local copyOf
copyOf = function(t) if type(t) ~= "table" then return t end local o = {} for k, v in pairs(t) do o[k] = copyOf(v) end return o end
local kept
do
    local NS2, _, m2 = load{ mock = function(mm)
        local data = FDB.fixture()
        data.drop[IDS.tonic] = { IDS.stalker, 10000 }
        data.seen["c" .. IDS.stalker] = { [IDS.tonic] = { 1, 1 } }
        data.seenq = {}
        FDB.install(mm, { preset = "present", data = data }); TDP.install(mm, { fonts = true })
    end }
    print = function() end
    NS2.addon:OnInitialize(); NS2.addon:OnEnable(); m2.fireEvent("PLAYER_ENTERING_WORLD", true, false)
    NS2.ForeverDB.Available(); for _ = 1, 200 do m2.advance(0.02); if NS2.ForeverDB.PrepareIndexesStep(50) then break end end
    print = realPrint
    kept = copyOf(_G.SearchMasterIndexDB)
end
local s1, b1, _, r1, h1 = added(true, nil); show("added flows, no saved copy: " .. h1, s1, b1)
local s2, b2, _, _, h2 = added(true, kept and copyOf(kept)); show("added flows, a saved copy (5a only): " .. h2, { s2[1] }, b2)
local bad = copyOf(kept or {}); if bad.key then bad.key.version = "older" end
local s3, b3, _, _, h3 = added(true, bad); show("added flows, a copy of another ForeverDB version (5a only): " .. h3, { s3[1] }, b3)
if VERBOSE then for _, l in ipairs(r1.lines) do local t = type(l) == "table" and (l.msg or l[2] or l[1]) or l
    if tostring(t):find("index") then realPrint("   " .. t) end end end
local _, b4, e4 = added(false, nil)
realPrint("== added flows, logging off: console lines " .. #b4)
for k, n in pairs(e4) do if k:find("DebugT") or k:find("Diagnostics") or k:find("ItemSearchKey") or k:find("Wowhead") or k:find("NPCSearch.lua") then
    realPrint(real.format("%6d  %s", n, k)) end end

-- == added on 2026-12-31: a recipe's trainer, a page's Defaults, the arrow's opacity, the bars' texture ==
local function newest(on)
    local fake
    local NS, _, m = load{ mock = function(mm)
        fake = FDB.install(mm, { preset = "present" }); TDP.install(mm, { fonts = true })
        mm.GetCoinTextureString = function(c) return ("%dc"):format(c) end
        mm.UnitFactionGroup = function() return "Alliance", "Alliance" end
        mm.C_SkillInfo = { GetNumSkillLines = function() return 1 end,
            GetSkillLineInfo = function() return { name = "First Aid", rank = 40, skillID = 129 } end }
    end }
    print = function() end
    NS.addon:OnInitialize(); NS.db.profile.skin.pickerSeen = true; NS.addon:OnEnable()
    local buf, last, steps = NS.DebugLog.buffer, 0, {}
    local function step(name) steps[#steps + 1] = { name = name, n = #buf - last, from = last + 1, to = #buf }; last = #buf end
    local function frames(n) for _ = 1, n or 3 do m.advance(0.02) end end
    if on then NS.Slash:OnSlash("debug on") else built = {} end
    m.fireEvent("PLAYER_ENTERING_WORLD", true, false)
    NS.ItemSearch.Ask(); frames(60); last = #buf
    local W, LINEN = NS.ItemSearchWindow, 2589
    for _, r in ipairs(NS.ItemSearch.Get(LINEN).crafting) do
        if r.name == "Linen Bandage" then fake.data.recipe[r.spell] = { s = 129, l = 1, t = { IDS.gnoll, IDS.vendor } } end
    end
    fake.data.nfac[IDS.gnoll] = "A"
    W.ShowItem(LINEN); frames(5); step("6a an item shown on its Crafting tab, a trainer named")
    local row
    for _, r in ipairs(W.TableRows()) do if r._tip.title == "Linen Bandage" then row = r end end
    row.pin:__fire("OnClick", "LeftButton"); step("6b the trainer's pin clicked")
    for _ = 1, 100 do W.Refresh() end; step("6c 100 repaints of that tab")
    NS.SetByPath("tooltip.rows", 7); NS.SetByPath("arrow.alpha", 0.5); step("6d two settings changed, the arrow's opacity one of them")
    local press = NS.Helpers.__panelFor("itemSearch").panel.defaultsOnClick
    press(); step("6e the Items page's Defaults pressed: the question")
    m.StaticPopupDialogs.SEARCHMASTER_DEFAULTS_ITEMSEARCH.OnAccept(); step("6f Yes")
    m.inCombat = true; m.fireEvent("PLAYER_REGEN_DISABLED"); press(); step("6g Defaults pressed in combat (refused)")
    m.inCombat = false; m.fireEvent("PLAYER_REGEN_ENABLED"); last = #buf
    NS.SetByPath("skin.texture", "No Such Texture"); frames(); step("6h a bar texture no media pack has")
    for _ = 1, 100 do W.Refresh() end; step("6i 100 repaints with it")
    local report = NS.DebugLog:BuildDiagnostics()
    local eager = built; built = nil; print = realPrint
    return steps, buf, eager, report
end
local n1, nb, _, nr = newest(true); show("the flows of 2026-12-31", n1, nb)
if VERBOSE then for _, l in ipairs(nr.lines) do local t = type(l) == "table" and (l.msg or l[2] or l[1]) or l
    if tostring(t):find("texture", 1, true) then realPrint("   " .. tostring(t)) end end end
local _, ob, oe = newest(false)
realPrint("== the same, logging off: console lines " .. #ob)
for k, n in pairs(oe) do if k:find("DebugT") or k:find("Diagnostics") or k:find("ItemSearchKey") or k:find("Wowhead")
    or k:find("NPCSearch.lua") or k:find("ItemSearchCells") or k:find("Pages.lua") then realPrint(real.format("%6d  %s", n, k)) end end

-- == added on 2026-12-31, second check: test mode's trainer recipes, and a profile change =========
local function sample(on)
    local NS, _, m = load{ mock = function(mm)
        FDB.install(mm, { preset = "present" }); TDP.install(mm, { fonts = true })
        mm.GetCoinTextureString = function(c) return ("%dc"):format(c) end
    end }
    print = function() end
    NS.addon:OnInitialize(); NS.db.profile.skin.pickerSeen = true; NS.addon:OnEnable()
    local buf, last, steps = NS.DebugLog.buffer, 0, {}
    local function step(name) steps[#steps + 1] = { name = name, n = #buf - last, from = last + 1, to = #buf }; last = #buf end
    local function frames(n) for _ = 1, n or 3 do m.advance(0.02) end end
    if on then NS.Slash:OnSlash("debug on") end
    m.fireEvent("PLAYER_ENTERING_WORLD", true, false)
    NS.ItemSearch.Ask(); frames(60); last = #buf
    local W, SPICES = NS.ItemSearchWindow, 2678
    NS.Slash:OnSlash("test"); frames(10); step("7a test mode on")
    W.ShowItem(SPICES); frames(5); step("7b its Mild Spices shown")
    local trainers = {}
    for _, r in ipairs(NS.ItemSearch.Get(SPICES).crafting) do trainers[#trainers + 1] = tostring(r.name) end
    for _ = 1, 100 do W.Refresh() end; step("7c 100 repaints of it")
    NS.Slash:OnSlash("test"); frames(10); step("7d test mode off")
    NS.db:SetProfile("Other"); frames(5); step("7e another profile picked: the skin picker opens, over test mode")
    NS.HideSkinPicker(); frames(5); step("7f the picker taken down")
    m.inCombat = true; m.fireEvent("PLAYER_REGEN_DISABLED"); last = #buf
    NS.db:SetProfile("Third"); frames(5); step("7g a new profile picked in combat: no picker")
    m.inCombat = false; m.fireEvent("PLAYER_REGEN_ENABLED"); frames(20); step("7h combat left: still none")
    local q = m.LibStub("LibKa0s-Options-1.0").__pickerQueue
    q.current = { owner = "AnotherAddon" }; last = #buf
    NS.db:SetProfile("Fourth"); frames(5); step("7i a new profile picked behind another addon's picker: it waits")
    NS.HideSkinPicker(); q.current = nil; NS.SetByPath("skin.pickerSeen", true); last = #buf
    NS.db:SetProfile("Default"); frames(5); step("7j back to a profile that has closed the picker")
    for _ = 1, 100 do NS.MaybeShowSkinPicker() end; step("7k asked 100 times more on it")
    print = realPrint
    return steps, buf, #trainers
end
local t1, tb, tn = sample(true); show("test mode and a profile change (" .. tn .. " recipes on the item)", t1, tb)
local _, tob = sample(false); realPrint("== the same, logging off: console lines " .. #tob)

-- == added on 2026-12-31, third check: a fresh profile at login, logging turned on afterwards =====
do
    local NS, _, m = load{ mock = function(mm) FDB.install(mm, { preset = "present" }); TDP.install(mm, { fonts = true }) end }
    print = function() end
    NS.addon:OnInitialize(); NS.addon:OnEnable(); m.fireEvent("PLAYER_ENTERING_WORLD", true, false)
    local before = #NS.DebugLog.buffer
    NS.Slash:OnSlash("debug on"); print = realPrint
    realPrint("== 8a a fresh profile at login: " .. before .. " lines before debug on, then")
    for i = before + 1, #NS.DebugLog.buffer do realPrint("         " .. NS.DebugLog.buffer[i]) end
end
```
