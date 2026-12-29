-- tests/test_index_store.lua — the saved ForeverDB indexes (core/IndexStore.lua, SearchMaster#19): the table
-- SearchMasterIndexDB handed to LibKa0s-ForeverDB-1.0's UseIndexStore at login, the setting
-- `global.keepIndexes` that empties it, and a second session reading the first one's copy. The table's
-- shape is the library's, so no case here writes one.
local T = _G.IS_TEST
local test, assertEqual, assertTrue, assertFalse, assertNil =
    T.test, T.assertEqual, T.assertTrue, T.assertFalse, T.assertNil

local FDB = dofile("tests/_kit/mock_foreverdb.lua")
local PATH = "global.keepIndexes"

-- An addon loaded but not initialized, with UseIndexStore recorded: `given.n` calls, `given[i]` each
-- call's table (nil for none). `saved` is what the client read from the SavedVariables file.
local function loaded(saved)
    local fake
    local NS, _, m = T.newAddon{ mock = function(mm) fake = FDB.install(mm, { preset = "present" }) end }
    _G.SearchMasterIndexDB = saved
    local given = { n = 0 }
    NS.ForeverDB.UseIndexStore = function(store)
        given.n = given.n + 1
        given[given.n] = store
    end
    return NS, m, fake, given
end

test("index store: on by default, the saved table is handed over before any lookup", function()
    local NS, _, fake, given = loaded(nil)
    NS.addon:OnInitialize()
    assertEqual(NS.db.global.keepIndexes, true)
    -- red under: no Apply in OnInitialize, or a table made under another name
    assertEqual(given.n, 1, "handed over once")
    assertEqual(type(given[1]), "table")
    assertTrue(given[1] == _G.SearchMasterIndexDB, "the table the client saves")
    assertEqual(fake.loads, 0, "ForeverDB is not loaded for it")
    assertTrue(NS.IndexStore.State().on); assertEqual(NS.IndexStore.State().entries, 0)
end)

test("index store: a table saved earlier is handed over untouched", function()
    local saved = { any = { 1, 2 } }
    local NS, _, _, given = loaded(saved)
    NS.addon:OnInitialize()
    -- red under: a fresh table over the saved one, or a table this addon reads into
    assertTrue(given[1] == saved, "the same table")
    assertTrue(_G.SearchMasterIndexDB == saved)
    assertEqual(saved.any[2], 2)
    assertEqual(NS.IndexStore.State().entries, 1, "its top-level keys, counted")
end)

test("index store: switching off empties the table and takes the store away; on again hands over an empty one", function()
    local saved = { any = { 1, 2 }, more = true }
    local NS, _, _, given = loaded(saved)
    NS.addon:OnInitialize()
    assertTrue((NS.SchemaRuntime.Set(PATH, false)))
    -- red under: the copy left in the file, or the library still holding the table
    assertEqual(given.n, 2); assertNil(given[2])
    assertTrue(_G.SearchMasterIndexDB == saved, "emptied in place")
    assertNil(next(_G.SearchMasterIndexDB))
    assertFalse(NS.IndexStore.State().on); assertEqual(NS.IndexStore.State().entries, 0)
    assertTrue((NS.SchemaRuntime.Set(PATH, true)))
    assertEqual(given.n, 3)
    assertTrue(given[3] == _G.SearchMasterIndexDB); assertNil(next(given[3]))
end)

test("index store: off at login, a table left in the file is emptied and none is handed over", function()
    local NS, _, _, given = loaded({ any = { 1, 2 } })
    _G.SearchMasterDB = { global = { keepIndexes = false } }
    NS.addon:OnInitialize()
    assertEqual(given.n, 1); assertNil(given[1])
    assertNil(next(_G.SearchMasterIndexDB))
end)

test("index store: a reshaped saved value (a string) is replaced by a table", function()
    local NS, _, _, given = loaded("not a table")
    NS.addon:OnInitialize()
    assertEqual(type(_G.SearchMasterIndexDB), "table")
    assertTrue(given[1] == _G.SearchMasterIndexDB)
end)

test("index store: a library without UseIndexStore changes nothing and raises nothing", function()
    local NS = loaded(nil)
    NS.ForeverDB.UseIndexStore = nil
    NS.addon:OnInitialize()
    assertEqual(NS.IndexStore.Apply(), "off")
    assertNil(_G.SearchMasterIndexDB, "no table made for a library that would not fill it")
    assertEqual(NS.IndexStore.State().entries, 0)
end)

test("index store: Reset all settings leaves the account's choice alone, and does not count it", function()
    local NS = loaded(nil)
    NS.addon:OnInitialize()
    NS.SchemaRuntime.Set(PATH, false)
    local counted
    NS.ResetProfileCounted({ ResetProfile = function() counted = NS.SchemaRuntime.ConsumeResetCount() end })
    -- red under: a reset that says it moved a setting a profile reset cannot reach
    local before = counted
    NS.SchemaRuntime.Set(PATH, true)
    NS.ResetProfileCounted({ ResetProfile = function() counted = NS.SchemaRuntime.ConsumeResetCount() end })
    assertEqual(before, counted)
    NS.SchemaRuntime.Set(PATH, false)
    NS.Helpers.RestoreAllDefaults()
    assertEqual(NS.db.global.keepIndexes, false)
end)

-- One session over the saved table: a login and the stepped build to its end. Answers the indexes' status,
-- one creature's drops as text, and the saved table.
local function session(saved, keep)
    local NS, _, m = T.newAddon{ mock = function(mm) FDB.install(mm, { preset = "present" }) end }
    _G.SearchMasterIndexDB = saved
    if keep == false then _G.SearchMasterDB = { global = { keepIndexes = false } } end
    NS.addon:OnInitialize()
    NS.db.profile.skin.pickerSeen = true
    NS.addon:OnEnable()
    NS.ItemSearch.Ask()
    for _ = 1, 120 do m.__fireTimers() end
    assertTrue(NS.NPCSearch.Prepared(), "the steps ended")
    local drops = {}
    for i, r in ipairs((NS.ForeverDB.DropsOf(FDB.IDS.gnoll))) do drops[i] = r.id .. "=" .. tostring(r.chance) end
    return NS.ForeverDB.IndexStatus(), table.concat(drops, ","), _G.SearchMasterIndexDB
end

test("index store: the next session reads the copy and answers the same; off, it builds and keeps none", function()
    local first, drops, saved = session(nil)
    assertEqual(first.drops.how, "built")
    assertTrue(next(saved) ~= nil, "a copy to save")
    local second, again = session(saved)
    -- red under: a store handed over after the first step, or never
    for _, name in ipairs({ "drops", "skins", "vendors", "quests", "itemNames", "npcNames", "questTitles" }) do
        assertEqual(second[name].how, "saved", name)
    end
    assertTrue(drops ~= "", "precondition: the gnoll drops something")
    assertEqual(again, drops, "the same rows")
    local off, third, left = session(saved, false)
    assertEqual(off.drops.how, "built"); assertEqual(third, drops)
    assertNil(next(left), "nothing kept")
end)
