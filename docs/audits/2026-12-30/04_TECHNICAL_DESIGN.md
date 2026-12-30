# 04 — Technical design: Ka0s Search Master (2026-12-30)

No behavior changes in any of these. No setting, stored value or slash command is touched.

## IS-56 — the TOC comment

- **Before:** `SearchMaster.toc:74-75` says the announce step is the first in `NS.STAND_UP`.
- **After:** it says the step comes before any step that queues an idle job, and that only
  `core\DebugTiming.lua`'s step, which queues none, is earlier. This matches `core/AnnounceSetup.lua:16-18`.
- **Risk:** none. A comment only; no line moves.

## IS-57 — the timing checks in the suite

- **Before:** the case "every step keeps to the step budget" checks real milliseconds and fails at random under load.
- **After:** the case keeps its deterministic checks (the stepper is given the 5 ms budget, and the build takes
  more than one step) and loses `:100` and `:101`. `tests/perf.lua`'s `recipeIndexStep` budget keeps the time limit.
- **Risk:** none for players; a test change only. If one behavior check on slicing is wanted, use the fake clock of
  `tests/test_npc_search_step.lua:33`, which moves 1 ms a read.

## IS-53 — the six large files

- **Before:** five files tracked under this ID, three of which took a feature before their split, and a sixth
  past its own trigger.
- **After:** each file is split by concern:
  1. `tests/test_npc_search_tip.lua`: by section (drops, quests, In your log, Still need).
  2. `modules/ItemSearchTip.lua`: the line paint (`paintLine`, `addLine`, `sizeLine` and the claim helpers)
     into `modules/ItemSearchTipPaint.lua`.
  3. `modules/ItemSearchWindow.lua`: the right pane into its own file.
  4. `modules/ItemSearchModel.lua`: the quest relations into their own file.
  5. `tests/test_item_search_tip.lua` (badge, block, ask) and `tests/test_item_search_window.lua` (search tabs,
     subjects, layout).
- **Order:** tests first, because they are safe. New `modules/` files need a TOC line, a `docs/module-map.md`
  row and, for the two drawing files, an in-game look.
- **Not recommended just before a release.** At this release the run records the sixth file's row under
  IS-53 with its owner, in the hand-written Disposition column of `RESULTS.md`.

## IS-28 — chat links

No design until smoke IS-38 has a result. If it shows a block, `Compat.LinkInChat` inserts only into an
open box and says so in chat otherwise.

## IS-23 — the test record

Nothing to design. The release run writes a new record.
