# Search Master: debug coverage, fix list (2026-12-31)

Nothing to fix.

DC-18 and DC-19 of `docs/debug-coverage/2026-12-30/` are built (10486c6). The next new finding is DC-21.

## For LibKa0s

Nothing new. Three open issues cover what an addon's log still lacks or repeats:

- LibKa0s#184: text and counts prepared for a line while logging is off, in three places.
- LibKa0s#185: a line per step while a color is dragged in the picker.
- LibKa0s#186: a saved index copy that is dropped without a line (DC-20), and three other lines.

## Side findings

- **Defaults on Items runs the search three times.** The three Search finds switches each run it when they are reset
  (`settings/ItemSearchRows.lua:364`). With the box empty it costs next to nothing. A leftover, not a debug matter.
- **One perf ceiling can fail with no code change.** `npcWindowShowWorld` measures the bytes a show leaves behind, and
  that figure moved between 136,000 and 285,000 across this release's runs, over its 225,000 ceiling in three of them,
  while the bytes a show allocates stayed at 1,915,909. The timed checks `npcIndexStep` (10.0 ms against 10) and
  `itemShowColdMany` (33.2 ms against 32) each went over once, on a machine under heavy load. No ceiling was moved.
