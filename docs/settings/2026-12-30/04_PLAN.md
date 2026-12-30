Status: awaiting rulings
Lenses: coverage, layout, words

# 04 Plan: Ka0s Search Master settings (2026-12-30)

## Rulings

| Decision | Question id | Ruling | Date |
|---|---|---|---|
| D-1 | `SETTINGS:gap:settings/Pages.lua:page-defaults` | pending | |
| D-2 | `SETTINGS:gap:settings/ItemSearchArrowRows.lua:arrow-opacity` | pending | |
| D-3 | `SETTINGS:gap:modules/ItemSearchGrid.lua:bar-texture` | pending | |
| D-4 | `SETTINGS:gap:docs/settings-panel.md:fixed-by-design` | pending | |
| D-5 | `SETTINGS:move:Items/Badge` | pending | |
| D-6 | `SETTINGS:move:Items/Contents` | pending | |
| D-7 | `SETTINGS:move:Creatures/Contents` | pending | |
| D-8 | `SETTINGS:move:Creatures/Search Master window` | pending | |
| D-9 | `SETTINGS:words:all/defaults` | pending | |
| D-10 | `SETTINGS:words:General/Master controls` | pending | |
| D-11 | `SETTINGS:words:all/page-defaults` | pending | |
| D-12 | `SETTINGS:words:Items/Item tooltip` | pending | |
| D-13 | `SETTINGS:words:Items/Contents` | pending | |
| D-14 | `SETTINGS:words:Items/Badge` | pending | |
| D-15 | `SETTINGS:words:Items/Search Master window` | pending | |
| D-16 | `SETTINGS:words:Items/Waypoints` | pending | |
| D-17 | `SETTINGS:words:Keep or Sell/Prices` | pending | |
| D-18 | `SETTINGS:words:Creatures/General` | pending | |
| D-19 | `SETTINGS:words:Creatures/Contents` | pending | |
| D-20 | `SETTINGS:words:LibKa0s/Sidegrade band` | pending | |

## Final layout

Written from the rulings, starting from the target panel in `03_PROPOSAL.md`.

## Claude's calls

Settled here because each follows a written rule and no player would choose differently:

- The default sentence is stamped with `defaultAfter`, so the library works it out and it follows a changed default.
- The arrow's opacity row is the library's, named through `WP.PATHS`, never typed here.
- The verdict panel and the Wowhead Link window get no settings of their own; both go on the fixed list.
- Color swatches carry no default sentence, which options-ui-§32 allows.

## Ledger

Items are cut when the rulings are in. One item is one commit, and each commit keeps the gate green.

| Item | From | What | State |
|---|---|---|---|
| SET-01 | D-1 | Defaults asks first on three pages | waiting |
| SET-02 | D-2 | Arrow opacity | waiting |
| SET-03 | D-3 | Skin texture on the drop chance bars | waiting |
| SET-04 | D-4 | Fixed by design rows | waiting |
| SET-05 | D-5 | Badge: Font and Colors | waiting |
| SET-06 | D-6 | Hide completed quests into Filters and data | waiting |
| SET-07 | D-7 | Drops settings together | waiting |
| SET-08 | D-8 | Search finds and the drops sort order | waiting |
| SET-09 | D-9 | Default sentences | waiting |
| SET-10 | D-10 | Reset question | waiting |
| SET-11 | D-11 | Page Defaults tooltips | waiting |
| SET-12 | D-12 | Words on Item tooltip | waiting |
| SET-13 | D-13 | Hide completed quests: dimming and words | waiting |
| SET-14 | D-14 | Badge label | waiting |
| SET-15 | D-15 | Words on Search Master window | waiting |
| SET-16 | D-16 | Words on Waypoints | waiting |
| SET-17 | D-17 | Needs lines on Prices | waiting |
| SET-18 | D-18 | Show the block | waiting |
| SET-19 | D-19 | Words and dimming on Creatures > Contents | waiting |
| SET-20 | D-20 | Reported on LibKa0s, no commit here | waiting |
