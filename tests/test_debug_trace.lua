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
        FDB.install(mm, { preset = o.preset or "present" })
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
        local text = lineOf(c[1], c[2])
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
    NS.ItemSearch.WarmNames()
    m.__fireTimers()
    c.mark()
    NS.SetByPath("enabled", false)
    m.inCombat = false
    m.fireEvent("PLAYER_REGEN_ENABLED")
    assertEqual(#c.said("goes on"), 0, "a stand-down drops the held work")
end)
