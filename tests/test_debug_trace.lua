-- tests/test_debug_trace.lua — the console's refusal and answer lines (core/DebugTrace.lua and the lines the
-- debug coverage check of 2026-12-28 added, docs/debug-coverage/2026-12-28/): each flow that ends in nothing
-- says why, a repeating path stays quiet, and with debug logging off nothing is written or built.
-- Read from the real console's buffer. ForeverDB values are the kit fake's invented data.

local T = _G.IS_TEST
local test, assertEqual, assertTrue = T.test, T.assertEqual, T.assertTrue

local FDB = dofile("tests/_kit/mock_foreverdb.lua")
local TDP = dofile("tests/mock_tooltip_data.lua")
local IDS = FDB.IDS

local function guid(id) return ("Creature-0-1234-0-12-%d-0000ABCDEF"):format(id) end

-- A fresh addon with ForeverDB (loaded and indexed unless `cold`); debug logging on unless `off`.
local function up(o)
    o = o or {}
    local tdp
    local NS, _, m = T.enableAddon{ mock = function(mm)
        FDB.install(mm, { preset = o.preset or "present", full = o.full })
        tdp = TDP.install(mm, { fonts = true })
        mm.GetCoinTextureString = function(copper) return ("%dc"):format(copper) end
        if o.mock then o.mock(mm) end
    end }
    m.fireEvent("PLAYER_ENTERING_WORLD", true, false)
    if not o.cold then
        NS.ForeverDB.Available()
        NS.NPCSearch.Prepare()
    end
    if not o.off then NS.DebugLog:SetEnabled(true) end
    local buf = NS.DebugLog.buffer
    local ctx = { NS = NS, m = m, tdp = tdp, buf = buf, tip = tdp.tooltip("GameTooltip"), from = #buf }
    -- the lines since the last mark that hold `needle`
    function ctx.said(needle)
        local out = {}
        for i = ctx.from + 1, #buf do
            if tostring(buf[i]):find(needle, 1, true) then out[#out + 1] = tostring(buf[i]) end
        end
        return out
    end
    function ctx.mark() ctx.from = #buf end
    function ctx.one(needle, why)
        local got = ctx.said(needle)
        local all = {}
        for i = ctx.from + 1, #buf do all[#all + 1] = tostring(buf[i]) end
        assertEqual(#got, 1, (why or "one line") .. ": " .. needle .. "\n" .. table.concat(all, "\n"))
        return got[1]
    end
    return ctx
end

-- The text built for the console while `fn` runs, as "file:line" of each string.format, table.concat
-- or tostring call made by the timing and trace files or on a line that writes to the console.
local function builtFor(fn)
    local real = { format = string.format, concat = table.concat, tostring = tostring }
    local found, source = {}, {}
    local function lineOf(file, n)
        if not source[file] then
            source[file] = {}
            for l in io.lines(file) do source[file][#source[file] + 1] = l end
        end
        return source[file][n] or ""
    end
    local calls = {}
    local function note()
        local i = debug.getinfo(3, "Sl")
        local src = i and i.source or ""
        if src:find("/core/", 1, true) or src:find("/modules/", 1, true) or src:find("/settings/", 1, true) then
            calls[#calls + 1] = { src:gsub("^@", ""), i.currentline }
        end
    end
    -- luacheck: push ignore 122
    string.format = function(...) note() return real.format(...) end
    table.concat = function(...) note() return real.concat(...) end
    _G.tostring = function(...) note() return real.tostring(...) end
    local ok, err = pcall(fn)
    string.format, table.concat, _G.tostring = real.format, real.concat, real.tostring
    -- luacheck: pop
    if not ok then error(err, 0) end
    for _, c in ipairs(calls) do
        local text = lineOf(c[1], c[2] - 2) .. lineOf(c[1], c[2] - 1) .. lineOf(c[1], c[2])
        if c[1]:find("core/Debug", 1, true) or text:find("Debug", 1, true) or text:find("Timing", 1, true)
            or text:find("Trace", 1, true) then
            found[#found + 1] = c[1] .. ":" .. c[2]
        end
    end
    return found, #calls
end

local function player(m) m.UnitGUID = function() return nil end end

test("debug trace: with logging off, hovers, a window show, a search and both keys build no text (DC-1)", function()
    local c = up{ off = true }
    local NS = c.NS
    local found, calls = builtFor(function()
        for _ = 1, 100 do
            c.tdp.show(c.tip, IDS.blade)
            c.tdp.showUnit(c.tip, guid(IDS.stalker))
        end
        NS.SetByPath("tooltip.shiftOnly", true)
        c.tdp.show(c.tip, IDS.pebble)
        NS.SetByPath("tooltip.shiftOnly", false)
        NS.ItemSearchWindow.ShowItem(IDS.blade)
        NS.ItemSearchWindow.ShowCreature(IDS.gnoll)
        NS.ItemSearchWindow.SetQuery("blade")
        NS.ItemSearchWindow.SearchNow()
        NS.ItemSearchKey.HoveredItem = function() return IDS.blade end
        NS.ItemSearchKey.Press()
        NS.Wowhead.Press()
        NS.NPCSearch.Objectives(IDS.errand)
    end)
    assertTrue(calls > 0, "the count sees the addon's own calls")
    -- red under: a label or a note formatted before NS.Timing.Start or Done asks whether logging is on
    assertEqual(table.concat(found, ", "), "", "built for the console with logging off")
    assertEqual(#c.buf, 0, "console lines")
end)

test("debug trace: an item hover that writes no block says why, once per reason (DC-2)", function()
    local c = up()
    local NS, tip = c.NS, c.tip
    NS.SetByPath("tooltip.shiftOnly", true)
    c.mark()
    -- red under: a hover that returns early with no line ("nothing shows in my tooltip")
    for _ = 1, 100 do c.tdp.show(tip, IDS.blade) end
    c.one("item block not written: Shift only is on and Shift is not held")
    NS.SetByPath("tooltip.shiftOnly", false)
    c.tdp.show(tip, IDS.blade)
    NS.SetByPath("tooltip.shiftOnly", true)
    c.mark()
    c.tdp.show(tip, IDS.pebble)
    c.one("Shift is not held", "a written block resets the reason")
    NS.SetByPath("tooltip.shiftOnly", false)
    NS.SetByPath("tooltip.enabled", false)
    c.tdp.show(tip, IDS.pebble)
    c.one("item block not written: the tooltip is switched off (tooltip.enabled)")
    NS.SetByPath("tooltip.enabled", true)
    NS.SetByPath("tooltip.comparison", false)
    c.mark()
    -- red under: one key for both tooltips, so the hovered block re-arms the comparison's refusal each time
    for _ = 1, 100 do
        c.tdp.show(tip, IDS.blade)
        c.tdp.show(c.tdp.tooltip("ShoppingTooltip1"), IDS.pebble)
    end
    c.one("item block not written: comparison tooltips are off")
end)

test("debug trace: a hover before ForeverDB loads, or without it, says so (DC-2)", function()
    local c = up{ cold = true }
    c.tdp.show(c.tip, IDS.blade)
    c.one("item block not written: ForeverDB is not loaded yet")
    c.tdp.showUnit(c.tip, guid(IDS.gnoll))
    c.one("creature block not written: ForeverDB is not loaded yet")
    local gone = up{ cold = true, preset = "missing" }
    gone.tdp.show(gone.tip, IDS.blade)
    gone.one("item block not written: ForeverDB is not installed or not enabled")
end)

test("debug trace: a creature hover that writes no block says why; a player's says nothing (DC-2)", function()
    local c = up()
    local NS, tip = c.NS, c.tip
    NS.SetByPath("creatures.modifier", "shift")
    c.mark()
    for _ = 1, 100 do c.tdp.showUnit(tip, guid(IDS.gnoll)) end
    c.one("creature block not written: the shift key is not held (creatures.modifier)")
    NS.SetByPath("creatures.enabled", false)
    c.tdp.showUnit(tip, guid(IDS.gnoll))
    c.one("creature block not written: creature blocks are off (creatures.enabled)")
    NS.SetByPath("creatures.enabled", true)
    NS.SetByPath("tooltip.enabled", false)
    c.mark()
    player(c.m)
    c.tdp.showUnit(tip, "Player-1234-0000ABCD")
    assertEqual(#c.said("not written"), 0, "a player's tooltip is no refusal")
end)

test("debug trace: the hover lines carry the verdict and the worth per kill (DC-10)", function()
    local c = up()
    local NS, tip = c.NS, c.tip
    c.tdp.show(tip, IDS.blade)
    -- red under: a hover line of times alone (ItemSearch#21: a wrong figure with nothing to read)
    assertTrue(c.one("item hover " .. IDS.blade):find("verdict=%u%l+ %(.+%)") ~= nil, c.said("item hover")[1])
    local IVD, real = NS.ItemSearchVerdict, NS.ItemSearchVerdict.For
    IVD.For = function()
        return { verdict = "sell", sellVia = "auction", auctionNet = 1200, auctionPrice = 1300, reasons = {}, score = 80 }
    end
    NS.Compat.LoadedItemInfo = function() return { sellPrice = 300 } end
    c.mark()
    c.tdp.show(tip, IDS.leather)
    IVD.For = real
    c.one("verdict=Auction (1200c after cut, vendor 300c)")
    NS.SetByPath("tooltip.badge", false)
    c.mark()
    c.tdp.show(tip, IDS.blade)
    c.one("verdict=none (the badge is off)")
    local static = NS.NPCSearch.Static(IDS.stalker)
    local priced = 0
    for _, d in ipairs(static.drops) do if d.perKill then priced = priced + 1 end end
    c.mark()
    c.tdp.showUnit(tip, guid(IDS.stalker))
    c.one(("worth=%dc per kill, %d priced drops"):format(static.worth.total, priced))
    -- red under: a rough worth the console shows as any other (SearchMaster#21)
    static.worth.rough = 0.895
    c.mark()
    c.tdp.showUnit(tip, guid(IDS.stalker))
    c.one("priced drops, rough: 90% on thin drops")
    static.worth.rough, static.worth.roughVendor = nil, 0.6
    c.mark()
    c.tdp.showUnit(tip, guid(IDS.stalker))
    c.one("priced drops, vendor worth rough: 60% on thin drops")
end)

test("debug trace: a held hover writes one line, a slow refill or a new answer one more (DC-14)", function()
    local c = up()
    local NS, tip = c.NS, c.tip
    c.mark()
    -- red under: a line per refill (a minute on one item filled a tenth of the console)
    for _ = 1, 100 do c.tdp.show(tip, IDS.blade) end
    c.one("item hover " .. IDS.blade)
    for _ = 1, 100 do c.tdp.showUnit(tip, guid(IDS.stalker)) end
    c.one("creature hover " .. IDS.stalker)
    c.mark()
    -- a slow refill: the clock moves 20 ms over the hover
    local now, realClock = 0, c.m.debugprofilestop
    c.m.debugprofilestop = function() now = now + 20 return now end
    c.tdp.showUnit(tip, guid(IDS.stalker))
    c.m.debugprofilestop = realClock
    c.one("creature hover " .. IDS.stalker, "a slow refill")
    c.mark()
    c.tdp.show(tip, IDS.blade)
    NS.SetByPath("tooltip.badge", not NS.GetSetting("tooltip.badge"))
    c.tdp.show(tip, IDS.blade)
    assertEqual(#c.said("item hover " .. IDS.blade), 2, "another answer")
    -- the console cleared: the next refill writes again over the empty console
    NS.DebugLog:Clear()
    c.mark()
    c.tdp.show(tip, IDS.blade)
    c.one("item hover " .. IDS.blade, "after a clear")
end)

test("debug trace: a refused window, key or link names the guard, once a press (DC-3)", function()
    local c = up()
    local NS = c.NS
    NS.SetByPath("window.enabled", false)
    c.mark()
    -- red under: a refusal that only chat carries
    NS.ItemSearchKey.Press()
    c.one("Search Master key refused: the window is switched off (window.enabled)")
    NS.Window.Show()
    c.one("window show refused: the window is switched off (window.enabled)")
    NS.Window.Toggle()
    c.one("window toggle refused: the window is switched off (window.enabled)")
    NS.ItemSearchWindow.SlashSearch("blade")
    c.one("/sm search refused: the window is switched off")
    NS.ItemSearchSubject.SlashNPC("gnoll")
    c.one("/sm npc refused: the window is switched off")
    NS.SetByPath("window.enabled", true)
    NS.SetByPath("enabled", false)
    c.mark()
    NS.ItemSearchKey.Press()
    c.one("Search Master key refused: the addon is disabled")
    NS.Wowhead.Press()
    c.one("Wowhead key refused: the addon is disabled")
    NS.Window.Show()
    c.one("window show refused: the addon is disabled")
    NS.Window.Toggle()
    c.one("window toggle refused: the addon is disabled")
    NS.SetByPath("enabled", true)
    NS.Lifecycle:Hold(NS.HOLD_PERF)
    c.mark()
    NS.ItemSearchKey.Press()
    c.one("Search Master key refused: a performance capture is running")
    NS.Lifecycle:Release(NS.HOLD_PERF)
    NS.ToggleTestMode()
    local canned = NS.TestMode.Reader.SearchNPCs("", 1)[1]
    c.mark()
    NS.Wowhead.Show("npc", canned.id)
    c.one("wowhead link refused: the subject is test data")
end)

test("debug trace: the window's right pane says its subject, tab, rows and filters, or why it is empty (DC-4)", function()
    local c = up()
    local W = c.NS.ItemSearchWindow
    W.ShowItem(IDS.blade)
    -- red under: an empty window that logs the same timing line as a full one
    local line = c.one(("detail: item %d, tab "):format(IDS.blade))
    assertTrue(line:find("tab %S+, %d+ of %d+ rows, filters %l+") ~= nil, line)
    W.ShowItem(987654)
    c.one("detail: item 987654, nothing known (ForeverDB loaded)")
    W.ShowItem(IDS.blade)
    c.mark()
    for _ = 1, 100 do W.Refresh() end
    assertEqual(#c.said("detail:"), 0, "an unchanged pane adds no line")
    local tab
    for _, key in ipairs(c.NS.ItemSearchTabs.ORDER) do
        if key ~= W.ShownTab() then
            local n = #c.buf
            W.SelectTab(key)
            if W.ShownTab() == key then tab = key; assertTrue(#c.buf > n, "a tab click writes a line") break end
        end
    end
    assertTrue(tab ~= nil, "precondition: the blade has two tabs")
    c.one("tab " .. tab .. ", ")
    W.ShowCreature(IDS.gnoll)
    c.one(("detail: npc %d, tab "):format(IDS.gnoll))
    W.ShowQuest(IDS.errand)
    c.one(("detail: quest %d, tab "):format(IDS.errand))
    local cold = up{ cold = true }
    cold.NS.ItemSearchWindow.Open()
    cold.one("detail: nothing picked (ForeverDB loading)")
    cold.NS.ItemSearchWindow.ShowItem(IDS.blade)
    cold.one(("detail: item %d, nothing known (ForeverDB loading)"):format(IDS.blade))
end)

test("debug trace: the search list's line comes once per change of its own text (DC-15)", function()
    local c = up()
    local W = c.NS.ItemSearchWindow
    W.ShowItem(IDS.blade)
    c.one("matches painted:")
    c.mark()
    -- red under: a line per repaint, and "matches list kept" for each one that painted nothing
    for _ = 1, 100 do W.Refresh() end
    W.SortBy(W.ShownTab(), "best")
    assertEqual(#c.said("matches"), 0, "unchanged")
    W.SetQuery("blade")
    W.SearchNow()
    c.one("matches painted:", "a new search")
end)

test("debug trace: learned recipes the shipped table now covers are counted when they go (DC-5)", function()
    local c = up{ cold = true, off = true }
    local NS = c.NS
    local spell
    for id = 1, 60000 do if NS.Recipes.Get(id) then spell = id break end end
    local store = NS.db.global
    assertTrue(spell ~= nil, "precondition: a shipped recipe")
    store.learnedRecipes = { [spell] = {}, [99999999] = {} }
    NS.ItemSearch.Learned()
    assertEqual(#c.buf, 0, "nothing written while logging is off")
    NS.DebugLog:SetEnabled(true)
    -- red under: the one deletion of saved data with no line, or one written before anybody could read it
    c.one("learned recipes: 1 dropped, now in the shipped table")
    local none = up{ cold = true, off = true }
    none.NS.db.global.learnedRecipes = { [99999999] = {} }
    none.NS.ItemSearch.Learned()
    none.NS.DebugLog:SetEnabled(true)
    assertEqual(#none.said("learned recipes"), 0, "none dropped, no line")
end)

test("debug trace: work combat holds says so once, and says when it goes on (DC-8)", function()
    local c = up{ cold = true }
    local NS, m = c.NS, c.m
    m.inCombat = true
    m.fireEvent("PLAYER_REGEN_DISABLED")
    for _ = 1, 5 do NS.ItemSearch.Ask(); NS.NPCSearch.PrepareSoon(); m.__fireTimers() end
    NS.db.char = NS.db.char or {}
    NS.db.char.keyDefaulted = nil
    NS.ItemSearchKey.OnWorld()
    -- red under: a wait only the diagnostics report shows
    c.one("held for combat: ForeverDB load")
    c.one("held for combat: creature index")
    c.one("held for combat: default keys")
    c.mark()
    m.inCombat = false
    m.fireEvent("PLAYER_REGEN_ENABLED")
    c.one("combat over: ForeverDB load goes on")
    c.one("combat over: creature index goes on")
    c.one("combat over: default keys goes on")
    m.fireEvent("PLAYER_REGEN_ENABLED")
    assertEqual(#c.said("combat over"), 3, "once a hold")
    m.inCombat = true
    c.mark()
    NS.db.char.keyDefaulted = nil
    NS.ItemSearchKey.OnWorld()
    c.one("held for combat: default keys")
    c.mark()
    NS.SetByPath("enabled", false)
    m.inCombat = false
    m.fireEvent("PLAYER_REGEN_ENABLED")
    assertEqual(#c.said("goes on"), 0, "a stand-down drops the held work")
end)

test("debug trace: a [Set] line carries a table's contents, never its address (DC-6)", function()
    local c = up()
    local NS = c.NS
    NS.SetByPath("tooltip.order", { "vendors", "drops", "gathered", "quests", "crafting", "skinned" })
    -- red under: "tooltip.order = table: 0x..."
    c.one("tooltip.order = vendors, drops, gathered, quests, crafting, skinned")
    NS.SetByPath("arrow.fontColor", { r = 1, g = 0.5, b = 0, a = 0.5 })
    c.one("arrow.fontColor = #ff8000 alpha 0.50")
    assertEqual(#c.said("table: "), 0, "no address")
    local V = NS.Trace.Setting
    assertEqual(V({}), "empty")
    assertEqual(V({ b = 2, a = true }), "a=true, b=2", "a small map, sorted")
    assertEqual(V({ a = 1, b = 1, c = 1, d = 1, e = 1, f = 1, g = 1 }), "7 entries", "a long map")
    local long = {}
    for i = 1, 20 do long[i] = i end
    assertTrue(V(long):find("... 20 in all", 1, true) ~= nil, "a long list")
    assertEqual(V("x"), nil, "any other value is the library's")
    assertEqual(V(false), nil)
end)

-- A merchant window that sells the blade; `ctx.m.inCombat` holds a visit.
local function merchant()
    return up{ mock = function(mm)
        mm.UnitGUID = function(unit) return unit == "npc" and guid(IDS.vendor) or nil end
        mm.GetMerchantNumItems = function() return 1 end
        mm.GetMerchantItemID = function() return IDS.blade end
        mm.C_MerchantFrame = { GetItemInfo = function() return { price = 900, stackCount = 1 } end }
    end }
end

test("debug trace: a merchant visit that records nothing says why; an unchanged visit says nothing (DC-7)", function()
    local c = merchant()
    local NS, m = c.NS, c.m
    m.fireEvent("MERCHANT_SHOW")
    c.one("1 price(s) recorded")
    c.mark()
    for _ = 1, 100 do m.fireEvent("MERCHANT_SHOW") end
    assertEqual(#c.said("SEARCH"), 0, "nothing changed, no line")
    m.inCombat = true
    -- red under: a visit combat held that nothing shows
    for _ = 1, 5 do m.fireEvent("MERCHANT_SHOW") end
    c.one("vendor prices: held for combat")
    m.inCombat = false
    m.fireEvent("PLAYER_REGEN_ENABLED")
    c.one("vendor prices: combat over, the held visit runs")
    m.inCombat = true
    m.fireEvent("MERCHANT_SHOW")
    m.fireEvent("MERCHANT_CLOSED")
    c.one("vendor prices: the held visit was dropped")
    m.inCombat = false
    NS.SetByPath("recordPrices", false)
    c.mark()
    for _ = 1, 5 do m.fireEvent("MERCHANT_SHOW") end
    c.one("vendor prices: not read (recording is off)")
    NS.SetByPath("recordPrices", true)
    m.UnitGUID = function() return nil end
    m.fireEvent("MERCHANT_SHOW")
    c.one("vendor prices: not read (the vendor has no id)")
end)

test("debug trace: a quest's objectives are written once, and again only when the count or the read changes (DC-17)", function()
    local c = up()
    local m = c.m
    local reads, list = 0, { { text = "Invented Fang: 1/8", type = "item", finished = false } }
    m.C_QuestLog = {
        GetNumQuestLogEntries = function() return 1 end,
        GetInfo = function(i) return i == 1 and { questID = IDS.fangs } or nil end,
        IsQuestFlaggedCompleted = function() return false end,
        GetQuestObjectives = function(id) reads = reads + 1; return id == IDS.fangs and list or nil end,
    }
    -- a quest log event, then the refill of the creature tooltip the pointer is on
    local function event()
        m.fireEvent("QUEST_LOG_UPDATE")
        c.tdp.showUnit(c.tip, guid(IDS.stalker))
    end
    event()
    local line = ("quest %d objectives: "):format(IDS.fangs)
    assertTrue(c.one(line):find("1 (GetQuestObjectives)", 1, true) ~= nil, "the first read is written, count and rung")
    c.mark()
    local before = reads
    for _ = 1, 100 do event() end
    assertTrue(reads >= before + 100, "precondition: every event reads the objectives again")
    -- red under: the line written on every read (100 lines for 100 unchanged events)
    assertEqual(#c.said(line), 0, "nothing changed, no line")
    list = { list[1], { text = "Invented Hide: 0/2", type = "item", finished = false } }
    for _ = 1, 5 do event() end
    assertTrue(c.one(line):find("2 (GetQuestObjectives)", 1, true) ~= nil, "a changed count is written once")
    c.mark()
    -- the same count from the next rung down
    m.C_QuestLog.GetQuestObjectives, m.C_QuestLog.GetNumQuestObjectives = nil, function() return 2 end
    m.GetQuestObjectiveInfo = function(_, i) return ("Invented Fang %d: 1/8"):format(i), "item", false end
    for _ = 1, 5 do event() end
    assertTrue(c.one(line):find("2 (GetQuestObjectiveInfo)", 1, true) ~= nil, "another read answering is written once")
end)

test("debug trace: a profession window not read says why, and says when the held read runs (DC-7)", function()
    local c = up()
    local NS, m = c.NS, c.m
    m.inCombat = true
    NS.ItemSearch.Learn.Scan()
    NS.ItemSearch.Learn.Scan()
    c.one("profession window: held for combat")
    m.inCombat = false
    m.fireEvent("PLAYER_REGEN_ENABLED")
    c.one("profession window: combat over, the held read runs")
    NS.SetByPath("tooltip.enabled", false)
    NS.SetByPath("window.enabled", false)
    for _ = 1, 5 do m.fireEvent("TRADE_SKILL_LIST_UPDATE") end
    c.one("profession window: not read (the tooltip and the window are off)")
end)

test("debug trace: an error the verdict engine raises is written once, with the item (DC-9)", function()
    local c = up()
    local NS = c.NS
    local V = NS.VerdictEngine
    local link = "|cffffffff|Hitem:990101::::::::60:::::|h[Blade]|h|r"
    V.ReadFacts = function() error("boom") end
    c.mark()
    -- red under: a badge that is simply missing
    for _ = 1, 100 do NS.ItemSearchVerdict.PeekJudge(link) end
    local line = c.one("verdict: the judge raised for item 990101: ")
    assertTrue(line:find("boom", 1, true) ~= nil, line)
    V.ReadFacts = function() return {} end
    V.JudgeFacts = function() error("bang") end
    NS.ItemSearchVerdict.PeekJudge(link)
    assertTrue(c.said("the judge raised")[2]:find("bang", 1, true) ~= nil, "another error, another line")
    V.JudgeFacts, V.Judge = false, function() error("crash") end
    NS.ItemSearchVerdict.PeekJudge(link)
    assertEqual(#c.said("the judge raised"), 3, "the engine without the two reads")
end)

test("debug trace: a waypoint click writes one line, where it went or why nowhere (DC-11)", function()
    local c = up()
    local NS = c.NS
    local WP = NS.ItemSearchWaypoint
    local spot = { map = IDS.mapA, x = 0.5, y = 0.5 }
    local function click(s)
        c.mark()
        NS.ItemSearchWindow.SetPin(s, "Spot")
        assertEqual(#c.said("waypoint"), 1, "one line a click")
        return c.said("waypoint")[1]
    end
    local function ends(line, want) assertTrue(line:find(want, 1, true) ~= nil, line .. " wants " .. want) end
    local real = WP.Method
    WP.Method = function() return "chat" end
    -- red under: a chat or TomTom waypoint, or a refusal, with no line
    ends(click(spot), ("waypoint: Spot at map %d, shown by chat only"):format(IDS.mapA))
    WP.Method = function() return "arrow" end
    local arrow = WP.Instance()
    assertTrue(arrow ~= nil, "precondition: the arrow")
    arrow.SetTarget = function() return true end
    ends(click(spot), "shown by Search Master's arrow")
    arrow.SetTarget = function() return false end
    ends(click(spot), "waypoint not set: the arrow takes no such map")
    WP.Method = function() return nil end
    ends(click(spot), "waypoint not set: no arrow available")
    ends(click({ map = IDS.mapA }), "waypoint not set: the place has no coordinates")
    ends(click({}), "waypoint not set: the place has no coordinates")
    local Arrow = c.m.LibStub("LibKa0s-WaypointArrow-1.0")
    local add = Arrow.AddTomTomWaypoint
    WP.Method = function() return "tomtom" end
    Arrow.AddTomTomWaypoint = function() return true end
    ends(click(spot), "shown by TomTom")
    arrow.SetTarget = function() return true end
    Arrow.AddTomTomWaypoint = function() return nil end
    ends(click(spot), "shown by Search Master's arrow (TomTom took no such point)")
    Arrow.AddTomTomWaypoint, WP.Method = add, real
end)

test("debug trace: turning logging on names the optional addons found, once (DC-12)", function()
    local c = up()
    c.from = 0
    -- red under: a log that cannot tell "Auctionator is absent" from "Auctionator has no price"
    c.one("optional addons: ForeverDB yes, ForeverDB_Full no, Auctionator no, TomTom no, Pawn no")
    c.NS.DebugLog:SetEnabled(false)
    c.NS.DebugLog:SetEnabled(true)
    c.one("optional addons:")
    local pawn = up{ preset = "missing", cold = true, mock = function(mm) mm.PawnGetItemData = function() end end }
    pawn.from = 0
    pawn.one("optional addons: ForeverDB no, ForeverDB_Full no, Auctionator no, TomTom no, Pawn yes")
end)

test("diagnostics: the state section says what the window shows, and Pawn is an optional addon (DC-13)", function()
    local c = up()
    local NS = c.NS
    local function report()
        local out = {}
        for i, l in ipairs(NS.DebugLog:BuildDiagnostics().lines) do out[i] = tostring(l[1]) .. " " .. tostring(l[2]) end
        return table.concat(out, "\n")
    end
    local function has(want) local r = report() assertTrue(r:find(want, 1, true) ~= nil, want .. "\n" .. r) end
    -- red under: a report that cannot say which subject was on screen
    has('window subject=none tab=none search="" searchTab=items filters=')
    has("optional: Auctionator=false TomTom=false Pawn=false")
    local W = NS.ItemSearchWindow
    W.ShowItem(IDS.blade)
    W.SetQuery("blade")
    has(("window subject=item %d tab=%s search=\"blade\" searchTab=items filters="):format(IDS.blade, W.ShownTab()))
    W.ShowCreature(IDS.stalker)
    has(("window subject=npc %d tab=%s "):format(IDS.stalker, NS.NPCSearchPane.ShownTab()))
    NS.SetByPath("enabled", false)
    assertTrue(not report():find("window subject=", 1, true), "a stood-down addon shows no window")
end)

test("debug trace: with logging off, the prewarm and Full's load build no text (DC-1)", function()
    local c = up{ off = true, full = "present", mock = function(mm)
        mm.UnitGUID = function(unit) return unit == "target" and guid(IDS.stalker) or nil end
    end }
    local NS, m = c.NS, c.m
    local found, calls = builtFor(function()
        assertTrue(NS.NPCSearch.Prewarm(), "precondition: the prewarm ran")
        NS.ItemSearchWindow.ShowCreature(IDS.stalker)
        for _ = 1, 40 do m.advance(0.05) end
    end)
    assertTrue(calls > 0, "the count sees the addon's own calls")
    assertEqual(NS.ForeverDB.FullStatus(), "loaded", "precondition: Full loaded")
    -- red under: a note or a cost formatted for a line nobody asked for
    assertEqual(table.concat(found, ", "), "", "built for the console with logging off")
end)

test("debug trace: a press of either key that finds nothing names the frame under the pointer (DC-18)", function()
    local c = up()
    local NS, m = c.NS, c.m
    NS.ItemSearchKey.HoveredItem = function() return nil end
    NS.ItemSearchKey.HoveredCreature = function() return nil end
    local asked, focus = 0, nil
    m.GetMouseFoci = function() return { focus } end
    local function frame(fields)
        local f = m.CreateFrame("Button", nil, m.UIParent)
        for k, v in pairs(fields) do rawset(f, k, v) end
        return f
    end
    local function named(name) return function() asked = asked + 1; return name end end
    -- both keys' lines over `f` end with `tail`; the Search Master key opens and closes the window in turn
    local function both(f, tail, why)
        focus = f
        c.mark()
        local act = NS.ItemSearchKey.Press()
        NS.Wowhead.Press()
        for key, did in pairs({ ["key press: "] = act, ["wowhead key: "] = "none" }) do
            local line = c.one(key, why)
            local want = ("act=%s%s"):format(did, tail)
            assertEqual(line:sub(-#want), want, why)
        end
    end
    local tracker = frame({ IsShown = function() return true end })
    m.EUI_CustomQuestTracker = tracker
    -- red under: a tracker row whose fields an update renamed, logged as a press over empty ground
    both(frame({ kind = "renamed", id = IDS.errand, GetDebugName = named("EUI_CustomQuestTracker.Row3") }),
        ", nothing known under the pointer (frame EUI_CustomQuestTracker.Row3, EllesmereUI tracker shown)", "a renamed row")
    rawset(tracker, "IsShown", function() return false end)
    both(frame({ GetDebugName = named("WorldFrame") }), ", nothing known under the pointer (frame WorldFrame)", "tracker hidden")
    both(frame({ GetDebugName = false, GetName = named("PlainName") }),
        ", nothing known under the pointer (frame PlainName)", "the plain name when there is no debug name")
    both(frame({ GetDebugName = named(T.secret("Hidden")) }), ", nothing known under the pointer (frame unnamed)", "a secret name")
    local function boom() error("attempt to access forbidden object") end
    both(frame({ GetDebugName = boom, GetName = boom }), ", nothing known under the pointer (frame unnamed)", "a raising name")
    both(nil, ", nothing known under the pointer (no frame)", "no frame")
    local before = asked
    both(frame({ IsForbidden = function() return true end, GetDebugName = named("Secret"), GetName = named("Secret") }),
        ", nothing known under the pointer (a forbidden frame)", "a forbidden frame")
    assertEqual(asked, before, "a forbidden frame's name is not asked for")
    -- a quest is found: no tail
    focus = frame({ questID = IDS.errand })
    c.mark()
    NS.ItemSearchKey.Press()
    assertEqual(#c.said("nothing known under the pointer"), 0, "over a quest")
    -- logging off: the name is not read and nothing is built
    NS.DebugLog:SetEnabled(false)
    focus = frame({ GetDebugName = named("WorldFrame") })
    before = asked
    c.mark()
    local found = builtFor(function() NS.ItemSearchKey.Press(); NS.Wowhead.Press() end)
    assertEqual(asked, before, "the name is not asked for with logging off")
    assertEqual(table.concat(found, ", "), "", "built for the console with logging off")
    assertEqual(#c.said("key"), 0, "no line")
end)

test("debug trace: the search indexes' line says how many came from the saved copy, were built or were kept (DC-19)", function()
    -- one login to the end of its index build over the `saved` table; answers the lines and the IndexStatus calls
    local function login(saved, off, full)
        -- Full holds the base's own skin and vendor rows, as the installed databases do
        local base, fullData = FDB.fixture(), FDB.fullFixture()
        fullData.skin, fullData.vend = base.skin, base.vend
        local NS, _, m = T.newAddon{ mock = function(mm)
            FDB.install(mm, { preset = "present", full = full, fullData = fullData })
        end }
        _G.SearchMasterIndexDB = saved
        NS.addon:OnInitialize()
        NS.db.profile.skin.pickerSeen = true
        NS.addon:OnEnable()
        if not off then NS.DebugLog:SetEnabled(true) end
        local asked, real = 0, NS.ForeverDB.IndexStatus
        NS.ForeverDB.IndexStatus = function(...) asked = asked + 1; return real(...) end
        NS.ItemSearch.Ask()
        for _ = 1, 200 do m.__fireTimers() end
        -- the window brings Full in over the base's finished indexes
        if full then
            NS.ItemSearchWindow.ShowCreature(IDS.kobold)
            for _ = 1, 200 do m.__fireTimers() end
        end
        NS.ForeverDB.IndexStatus = real
        assertTrue(NS.NPCSearch.Prepared(), "precondition: the steps ended")
        local out = {}
        for _, l in ipairs(NS.DebugLog.buffer) do
            if tostring(l):find("indexes ready: ", 1, true) then out[#out + 1] = tostring(l) end
        end
        return out, asked, _G.SearchMasterIndexDB, NS
    end
    local first, asked, saved = login(nil)
    assertEqual(#first, 1, "one line a build")
    assertTrue(first[1]:find("search indexes ready: 0 from the saved copy, 7 built (", 1, true) ~= nil, first[1])
    local again = login(saved)
    assertEqual(#again, 1, "one line")
    -- red under: "built" for indexes read back from the last session's copy
    assertTrue(again[1]:find("search indexes ready: 7 from the saved copy, 0 built %(%d+ steps this session%)") ~= nil, again[1])
    local none, askedOff = login(nil, true)
    assertEqual(#none, 0, "nothing written with logging off")
    assertEqual(askedOff, asked - 1, "with logging off the status is not asked for the line")
    -- ForeverDB_Full in: what it did not change is kept
    local withFull, _, _, NS = login(nil, false, "present")
    assertEqual(NS.ForeverDB.FullStatus(), "loaded", "precondition: Full loaded")
    assertEqual(#withFull, 2, "one line a build")
    local last = withFull[2]
    local n = { saved = 0, built = 0, kept = 0 }
    for _, st in pairs((NS.ForeverDB.IndexStatus())) do n[st.how] = n[st.how] + 1 end
    assertTrue(n.kept > 0, "precondition: some are kept")
    assertTrue(last:find(("%d from the saved copy, %d built, %d kept ("):format(n.saved, n.built, n.kept), 1, true) ~= nil, last)
end)

test("debug trace: the skin picker that opens on its own, waits or stays away in combat says so (DC-21)", function()
    local SHOWN = "[Skin] picker shown: this profile has not closed it yet"
    local COMBAT = "[Skin] picker not shown: in combat"
    local WAITING = "[Skin] picker waiting behind another addon's"
    local c = up()
    -- where the one line holding `needle` stands in the buffer
    local function at(needle)
        c.one(needle)
        for i = c.from + 1, #c.buf do if tostring(c.buf[i]):find(needle, 1, true) then return i end end
    end
    -- a new profile out of combat: the picker opens, its line above the test mode it starts
    c.mark()
    c.NS.db:SetProfile("Fresh")
    -- red under: MaybeShowSkinPicker without its line, or with it written after O.SkinPicker
    assertTrue(at(SHOWN) < at("[Test] test mode on"), "the picker's line stands above test mode's")
    assertEqual(#c.said("[Skin]"), 1, "one line")
    c.NS.HideSkinPicker()
    -- with test mode on already the picker starts nothing, and still says it opened
    c.NS.ToggleTestMode()
    c.mark()
    c.NS.db:SetProfile("Fresh with test mode on")
    c.one(SHOWN)
    assertEqual(#c.said("[Skin]"), 1, "one line")
    c.NS.HideSkinPicker()
    c.NS.ToggleTestMode()
    -- behind another addon's picker: waiting, and no word that it opened
    local queue = c.m.LibStub("LibKa0s-Options-1.0").__pickerQueue
    queue.current = { owner = "AnotherAddon" }
    c.mark()
    c.NS.db:SetProfile("Behind")
    c.one(WAITING)
    assertEqual(#c.said("[Skin]"), 1, "one line")
    c.NS.HideSkinPicker()
    queue.current = nil
    -- in combat: it stays away
    c.m.inCombat = true
    c.mark()
    c.NS.db:SetProfile("In combat")
    c.one(COMBAT)
    assertEqual(#c.said("[Skin]"), 1, "one line")
    c.m.inCombat = false
    -- a profile that has closed it says nothing
    c.NS.SetByPath("skin.pickerSeen", true)
    c.mark()
    for _ = 1, 100 do c.NS.MaybeShowSkinPicker() end
    assertEqual(#c.buf, c.from, "a profile that closed the picker writes nothing")
    -- logging off: nothing written; the line is held until logging is on, as a login's is
    c.NS.DebugLog:SetEnabled(false)
    c.mark()
    c.NS.db:SetProfile("Off")
    assertEqual(#c.said("[Skin]"), 0, "nothing written with logging off")
    c.NS.HideSkinPicker()
    c.NS.DebugLog:SetEnabled(true)
    c.one(SHOWN, "the held line")
end)
