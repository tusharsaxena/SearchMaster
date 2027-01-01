# Search Master: debug coverage, fix list (2026-12-30)

Two findings in the addon and one for the library. None blocks a release. The numbers go on from DC-17.

## DC-18: a key press that finds nothing does not say what was under the pointer

- **Id:** `DEBUG:missing:modules/ItemSearchKey.lua:Press`
- **Kind:** missing. Does not block: the line is there and says that nothing was recognized. What it lacks is a detail.
- **Flow:** the Search Master key and the Wowhead key, `modules/ItemSearchKey.lua:161` and `modules/Wowhead.lua:348`.
- **Rule:** debug-logging-§8 (a refusal or no-op with its reason).
- **What happens:** since SearchMaster#20 both keys read quests from the map log, the game's tracker and
  EllesmereUI's tracker. The last two are read by fields that belong to other code, and
  `core/CompatSearch.lua:515-518` says that a rename there ends in no quest and no error. The key then opens or
  closes the window, and the log looks the same as a press over empty ground.
- **Before:** `[TIMING] key press: 0.3 ms (decide 0.1) heap +0.0 MB act=close`
- **After:** `[TIMING] key press: 0.3 ms (decide 0.1) heap +0.0 MB act=close, nothing known under the pointer (frame
  EUI_CustomQuestTracker.Row3, EllesmereUI tracker shown)`, and the same tail on the Wowhead key's `act=none`. The frame's name is
  read in a guarded call, never from a forbidden frame, and reads `unnamed` when it has none. It is read only while logging is on.
- **How often in play:** once a key press that finds nothing. No line is added.
- **Counts:** unchanged.
- **Test:** in `tests/test_debug_trace.lua`: a press over a renamed tracker row names the frame, a press over a
  quest has no tail, a forbidden frame is not read, a secret name does not raise, and with logging off the name is not asked for.
- **Clients:** Forever. **Audit row:** none.
- **Recommendation:** build it. It can also wait for a later release.

## DC-19: the log says the indexes were built when they were read from the saved copy

- **Id:** `DEBUG:missing:modules/NPCSearch.lua:finish`
- **Kind:** missing (a line that does not give its values). Does not block: the diagnostics report has them.
- **Flow:** the search indexes come in after ForeverDB loads, `modules/NPCSearch.lua:123`.
- **Rule:** debug-logging-§8.
- **What happens:** since SearchMaster#19 a login can read the indexes from the last session's copy. The line still says
  "built" for both, in the measured session with all seven indexes read back.
- **Before:** `[SEARCH] creature indexes built (331 steps this session)`
- **After:** `[SEARCH] search indexes ready: 7 from the saved copy, 0 built (120 steps this session)`, with `, 3 kept`
  after ForeverDB_Full came in without changing them. The counts are taken from the library's IndexStatus, behind the debug check.
- **How often in play:** once a build, one or two a session. No line is added.
- **Counts:** unchanged.
- **Test:** in `tests/test_debug_trace.lua`: a first session says built, a second one with its copy says from the saved
  copy, and with logging off IndexStatus is not asked for the line. No smoke row or other test reads the old words.
- **Clients:** Forever. **Audit row:** none.
- **Recommendation:** build it.

## For LibKa0s

- **DC-20,** `DEBUG:missing:LibKa0s/ForeverDBStore.lua:check`. A saved copy that cannot be used is thrown away without a
  word: another ForeverDB version, another library version, a database with no hash
  (`libs/LibKa0s/ForeverDBStore.lua:97-113`), or a part that reads back wrong (`:315`). IndexStatus says only that the index
  was built. So "it indexes at every login" cannot be told from the first login after an update. The addon's own
  `index store: entries=` line cannot help: it counts the table's top-level keys, which are three as soon as a copy
  is begun. Proposed: IndexStatus's second value gains how many parts are saved and why the last copy or part was
  dropped, and hosts print it. Recommended as a low-severity issue. It does not block.
- **DC-16** (LibKa0s#175) is fixed and in use here.

## Side findings

None.
