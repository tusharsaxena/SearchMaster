# 04 — Technical design: Ka0s Search Master (2026-12-31)

No setting, stored value or slash command changes in any of these.

## IS-58 — the section boxes' tooltips

- **Before:** "... Default: on." and a grayed box with no reason.
- **After:** "... Default: on. Needs Add Search Master to item tooltips (Items > Item tooltip)." On the Creatures page the
  same with "creature tooltips (Creatures > General)".
- **How:** give each page's list spec (`ISP.SPEC`, `CP.SPEC`) the sentence its schema rows already use (`NEEDS_BLOCK` in
  `settings/ItemSearchRows.lua:54` and `settings/CreatureRows.lua:36`), and let `SL.TipOf` append it after the default.
  Keep one source for the words, so a renamed row cannot leave the list behind.
- **Test:** extend the `SL.TipOf` check at `tests/test_item_search_settings.lua:270` to both pages. It must fail
  without the change.
- **Risk:** none. Text only, and both sentences are already in the locale table.

## IS-59 — the world-drops check in `tests/perf.lua`

- **Before:** the limit on `npcWindowShowWorld` judges memory left over after 50 shows, which moves by hundreds of
  thousands of bytes from run to run.
- **After:** the limit judges one fresh show's bytes with the collector stopped (`hiddenFresh`, from `grossOf`, already
  measured in the same block): 1,915,909 plus about 2%, so 1,955,000. The net figure stays in the printed table for
  orientation and leaves `CEILINGS`. The two ratio checks beside it stay.
- **The same weakness in the two neighbors:** `npcWindowShowMany` read 582,000 to 591,000 against a limit of 1,150,000,
  so it can no longer catch a real rise, and `npcWindowShowRelated` is a net figure too. Move both to `grossOf` in
  the same change.
- **Not a raised limit:** the quantity changes, not the allowance. `docs/performance.md` says so with the figures.
- **Risk:** none for players; a test change only.

## IS-53 — the six large files

As designed in `docs/audits/2026-12-30/04_TECHNICAL_DESIGN.md`. Start with `tests/test_item_search_window.lua`, now the
closest to the cap. Not for this release, by the owner's answer.

## IS-28 — chat links

No design until smoke IS-38 has a result. If it shows a block, `Compat.LinkInChat` inserts only into an
open box and says so in chat otherwise.

## IS-23 — the test record

Nothing to design. The release run writes a new record.
