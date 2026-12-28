local _, NS = ...
-- core/IndexStore.lua — the saved ForeverDB indexes (SearchMaster#19): the account-wide table
-- SearchMasterIndexDB (savedvariables-§4), handed to LibKa0s-ForeverDB-1.0's UseIndexStore, so a login
-- reads the indexes the last session built instead of building them again.
--
-- The table is the library's: its shape, the key it is checked by (ForeverDB's version and hash, the
-- library's file minors) and when a copy is thrown away (docs/api/ForeverDB in LibKa0s, *Saved indexes*).
-- Nothing here reads inside it. The client writes it to disk at logout and /reload.
--
-- The setting is `global.keepIndexes`, not a profile's: every character shares the one table, so a
-- profile's switch would let one character empty another's copy.

NS.IndexStore = {}
local Store = NS.IndexStore

local function wanted() return NS.GetSetting("global.keepIndexes") == true end

--- Read the setting and hand the saved table to the library, or take it away and empty it. Called once
--- at login before the first index step (core/SearchMaster.lua's OnInitialize), and by the setting's row.
--- Loads and builds nothing: switched on, the next stepped build writes the copy, a later login's as a
--- rule. A library with no UseIndexStore leaves the saved value as it is.
--- @return string "on" | "off"
function Store.Apply()
    local F = NS.ForeverDB
    if type(F.UseIndexStore) ~= "function" then return "off" end
    if type(SearchMasterIndexDB) ~= "table" then SearchMasterIndexDB = {} end
    if wanted() then
        F.UseIndexStore(SearchMasterIndexDB)
        return "on"
    end
    F.UseIndexStore(nil)   -- first, so the library writes nothing into a table being emptied
    for k in pairs(SearchMasterIndexDB) do SearchMasterIndexDB[k] = nil end
    return "off"
end

--- Whether the indexes are kept, and how many top-level keys the saved table holds (the diagnostics
--- report's line): 0 when off or before the first copy.
--- @return table `{ on = boolean, entries = number }`
function Store.State()
    local n = 0
    if type(SearchMasterIndexDB) == "table" then for _ in pairs(SearchMasterIndexDB) do n = n + 1 end end
    return { on = wanted(), entries = n }
end
