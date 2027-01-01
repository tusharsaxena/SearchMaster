# 02 Findings: Ka0s Search Master settings (2026-12-31)

Counts: no coverage, arrangement or wording finding. One wording question stays left out by the owner's ruling. Nothing here stops a release and nothing waits for an answer.

This review starts from `docs/settings/2026-12-30/` and re-reads what changed since: the panel its rulings built, the trainers the window's Crafting tab names, and LibKa0s v1.151.0.

## Coverage now

All on WoW Forever, the only client. Every element line of `01_INVENTORY.md` has a row, a skin token, a library control or a Fixed by design row; the same holds for the knob lines. The two looks that had no control have one: *Arrow opacity*, and *Texture* on the Skin tab for the drop chance bars.

The one new element is the trainer of a recipe, on the window's Crafting tab:

- Its map pin follows *Show waypoint pins*, as every row's pin does.
- The cell names a trainer of the player's side only, and the row's tooltip marks the other side's. There is nothing to hide, so *Hide the other faction's vendors* does not need to reach it.
- The tooltip lists at most 6, the limit already in the Fixed by design table.
- *Only professions you know* starts the Crafting tab's filter as before.

## Missing (SC)

None.

## Misplaced (SL)

None.

## Badly worded (SR)

None new. SR-7 of the review before stands; see Carried forward.

## Upstream items

None new. UP-1 of the review before (a unit in *Sidegrade band*'s label) is reported on LibKa0s; the row reads as it did until the library changes.

## Side findings

- None.

## Taste notes

- *Drops table starts sorted by* is a window setting on the Creatures page, by the owner's ruling (D-7, D-8). It names the window's switch in its tooltip.
- The *Hide ...* rows that filter a list still have no entry of their own in the glossary. For the next standard release.

## For another part

- Nothing. Seeds, sample data and debug lines: nothing found. The trainers have sample data (`modules/TestMode.lua`).

## Carried forward

- D-15 of `docs/settings/2026-12-30/`, `SETTINGS:words:Items/Search Master window` (SR-7): the words of *Enable the Search Master window* and *Bar color*. The owner answered *leave* on 2026-12-31. The two tooltips have only gained their default sentence and are otherwise unchanged, so it is not asked again.
- The badge's own colors beside its size-only font rows are a recorded deviation (options-ui-§16), not reopened.
- The Wowhead Link window's missing settings mark and its Close button are recorded deviations, not reopened.
