# 02 Findings: Ka0s Search Master settings (2026-12-31, second run)

Counts: no coverage or arrangement finding, one wording finding, one gap in a library control. Nothing here stops a release.

This review starts from `docs/settings/2026-12-31/`. It was run again because LibKa0s changed to v1.152.0 and the standard to v2.154.0, whose options-ui-§36 is new.

## Coverage now

All on WoW Forever, the only client. Every element line and every knob line of `01_INVENTORY.md` has a row, a skin token, a library control or a Fixed by design row. No Fixed by design trigger was seen to have fired. The one open issue (#1, Retail) asks for no setting, and the CurseForge journal holds no comment for this addon.

## Missing (SC)

None.

## Misplaced (SL)

None.

## Badly worded (SR)

- **SR-1, Creatures > Contents > Quests.** *Always hide these quests* (`creatures.questHide`) and *Never hide these quests* (`creatures.questShow`) both show *Type a quest id, or shift-click a quest link into the box.* on hover (`settings/CreaturePage.lua:154`, `:158`). The words that say what each list does, and what it needs, are on the schema rows (`settings/CreatureRows.lua:190`), which are not drawn. So a player is not told that a quest in their log shows even when it is on *Always hide*. options-ui-§32. D-1.

## Upstream items

- **UP-1, the icon chooser** (`libs/LibKa0s/OptionsIconChooser.lua`) has no field to gray it. The six Section icons choosers (`settings/ItemSearchPage.lua:115`) stay live while *Show section icons* is off, against options-ui-§32. Proposed: a `disabled` field, as the id list has. The tooltip and the line above them already say what they need. D-2.

## Side findings

- None.

## Taste notes

- *Drops table starts sorted by* is a window setting on the Creatures page, by the owner's ruling.
- The *Hide ...* rows that filter a list still have no entry of their own in the glossary. For the next standard release.

## For another part

- Nothing.

## Carried forward

- IS-58 in `docs/audits/2026-12-31-2/02_DEVIATIONS.md`: the section boxes on Items > Contents and Creatures > Contents do not say what they need. The audit has asked it, so it is not asked here.
- `SETTINGS:words:Items/Search Master window`: the words of *Enable the Search Master window* and *Bar color*. The owner answered *leave* on 2026-12-31, and the texts are unchanged.
- *Sidegrade band*'s unit is reported on LibKa0s. The row reads the same in v1.152.0.
- The badge's own colors, the Wowhead Link window's missing settings mark and its Close button are recorded deviations, not reopened.
