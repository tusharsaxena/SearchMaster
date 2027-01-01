# 04 — Technical design: Ka0s Search Master (2026-12-31, second run)

No setting, stored value or slash command changes in any of these.

## IS-60 — step 6 of `tests/test_disabled.lua`

- **Before:** the step fires all 27 events at a disabled addon and asserts that nothing was written, printed or shown. In
  the fixture no handler would do any of those, so the step passes even with every event still registered.
- **After:** the same step also asserts that each fire reached no handler, and its comment names a change that does turn
  it red.
- **How:** in the first loop (`:231`), `assertEqual(M.__fire(event), 0, event .. " reached a handler while disabled")`.
  The mock already answers that count. Reword the comment at `:225-226`: dropping `addon:UnregisterAllEvents()` leaves a
  handler reached. Tried in a scratch copy: green on the addon as it is, red under that change (E-2).
- **Risk:** none for players; a test change only.

## IS-58 — the section boxes' tooltips

- **Before:** "... Default: on." and a grayed box with no reason.
- **After:** "... Default: on. Needs Add Search Master to item tooltips (Items > Item tooltip)." On the Creatures page the
  same with "creature tooltips (Creatures > General)".
- **How:** give each page's list spec (`ISP.SPEC`, `CP.SPEC`) the sentence its schema rows already use (`NEEDS_BLOCK` in
  `settings/ItemSearchRows.lua:54` and `settings/CreatureRows.lua:36`), and let `SL.TipOf` append it after the default.
  Keep one source for the words, so a renamed row cannot leave the list behind.
- **Test:** extend the `SL.TipOf` check at `tests/test_item_search_settings.lua:270` to both pages. It must fail without
  the change.
- **Risk:** none. Text only, and both sentences are already in the locale table.

## IS-53 — the six large files

As designed in `docs/audits/2026-12-30/04_TECHNICAL_DESIGN.md`. Not for this release, by the owner's answer.

## IS-28 — chat links

No design until smoke IS-38 has a result. If it shows a block, `Compat.LinkInChat` inserts only into an open box and says
so in chat otherwise.

## IS-23 — the test record

Nothing to design. The release run writes a new record.
