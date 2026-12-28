# Search Master: debug coverage, fix list (2026-12-28, third check)

One finding. It does not block a release. The numbers go on from the first check's DC-16, so that no number
means two things.

## DC-17: the quest objectives line repeats on every quest log event

- **Id:** `DEBUG:noise:modules/NPCSearch.lua:Objectives`
- **Kind:** noise. Does not block.
- **Flow:** a creature hover reads the objectives of each quest in the log that the creature serves,
  `modules/NPCSearch.lua:342`.
- **Rule:** debug-logging-§9 (quiet steady state), anti-patterns #91.
- **What happens:** the kept objectives are dropped at each new verdict generation
  (`modules/NPCSearch.lua:335-336`), and every `QUEST_LOG_UPDATE` moves that generation
  (`modules/ItemSearchVerdict.lua:1074-1095`), also when nothing changed. The next refill of a held tooltip
  reads them again, which is right, and writes the same line again, which is not.
- **Before:** `[SEARCH] quest 990204 objectives: 1 (GetQuestObjectives)`, 100 times in 100 unchanged events.
- **After:** the same line and text, once per quest, and again only when the count or the read that answered
  changes. It goes through `NS.DebugChanged` with a key per quest, the key built behind the debug check.
- **How often in play:** once per quest in the log for each quest log event while such a tooltip is held.
- **Counts:** step 4h goes from 100 to 0; a normal session does not change.
- **Test:** in `tests/test_debug_trace.lua`: 100 unchanged events with a refill after each add no line, a changed
  count adds one, and with logging off nothing is built. Smoke row NS-TIP-15 and probe P-Q1 read this line; its
  first writing stays, so both still work.
- **Clients:** Forever.
- **Audit row:** none.
- **Recommendation:** build it. It can also wait for a later release.

## For LibKa0s

DC-16 of the first check, `DEBUG:unsafe:LibKa0s/Verdict.lua:Debug`, stays filed as LibKa0s#175. Nothing new.

## Side findings

None.
