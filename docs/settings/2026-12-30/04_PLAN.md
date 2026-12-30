Status: closed
Lenses: coverage, layout, words

# 04 Plan: Ka0s Search Master settings (2026-12-30)

## Rulings

| Decision | Question id | Ruling | Date |
|---|---|---|---|
| D-1 | `SETTINGS:gap:settings/Pages.lua:page-defaults` | yes, as recommended | 2026-12-31 |
| D-2 | `SETTINGS:gap:settings/ItemSearchArrowRows.lua:arrow-opacity` | yes, as recommended | 2026-12-31 |
| D-3 | `SETTINGS:gap:modules/ItemSearchGrid.lua:bar-texture` | yes, as recommended | 2026-12-31 |
| D-4 | `SETTINGS:gap:docs/settings-panel.md:fixed-by-design` | yes, as recommended | 2026-12-31 |
| D-5 | `SETTINGS:move:Items/Badge` | yes, as recommended | 2026-12-31 |
| D-6 | `SETTINGS:move:Items/Contents` | yes, as recommended | 2026-12-31 |
| D-7 | `SETTINGS:move:Creatures/Contents` | yes, as recommended | 2026-12-31 |
| D-8 | `SETTINGS:move:Creatures/Search Master window` | yes, as recommended | 2026-12-31 |
| D-9 | `SETTINGS:words:all/defaults` | yes, as recommended | 2026-12-31 |
| D-10 | `SETTINGS:words:General/Master controls` | yes, as recommended | 2026-12-31 |
| D-11 | `SETTINGS:words:all/page-defaults` | yes, as recommended | 2026-12-31 |
| D-12 | `SETTINGS:words:Items/Item tooltip` | yes, as recommended | 2026-12-31 |
| D-13 | `SETTINGS:words:Items/Contents` | yes, as recommended | 2026-12-31 |
| D-14 | `SETTINGS:words:Items/Badge` | yes, as recommended | 2026-12-31 |
| D-15 | `SETTINGS:words:Items/Search Master window` | leave (not in this release) | 2026-12-31 |
| D-16 | `SETTINGS:words:Items/Waypoints` | yes, as recommended | 2026-12-31 |
| D-17 | `SETTINGS:words:Keep or Sell/Prices` | yes, as recommended | 2026-12-31 |
| D-18 | `SETTINGS:words:Creatures/General` | yes, as recommended | 2026-12-31 |
| D-19 | `SETTINGS:words:Creatures/Contents` | yes, as recommended | 2026-12-31 |
| D-20 | `SETTINGS:words:LibKa0s/Sidegrade band` | yes, as recommended (reported on LibKa0s by the main session) | 2026-12-31 |

## Final layout

The target panel in `03_PROPOSAL.md` as written, with one difference: D-15 is not taken, so the tooltips of Enable the Search Master window and Bar color keep today's words. Every other decision is a yes.

- **General** > Master controls, Window, Skin, Keybindings: no row moves.
- **Items** > Item tooltip (master switch; Display 6; Font size 3), Contents (Sections; Section icons; Filters and data 4), Badge (In the tooltip 2; Font 2; Colors 11), Search Master window (Opening and data 3; Search finds 3; Bars 3), Waypoints (Map pins 2; Arrow look 6; Arrow text 12; Arrow position 3 and its button).
- **Creatures** > General (master switch; Display 2), Contents (Sections 8 and the order; Drops 5; Quests 3 and the two lists).
- **Keep or Sell** > Prices, Scoring, Weights, Unwanted types: no row moves.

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
| SET-01 | D-1 | Defaults asks first on three pages | built 2026-12-31, `fe295ae` |
| SET-02 | D-2 | Arrow opacity | built 2026-12-31, `96392d0` |
| SET-03 | D-3 | Skin texture on the drop chance bars | built 2026-12-31, `589a730` |
| SET-04 | D-4 | Fixed by design rows | built 2026-12-31, `15b061b` |
| SET-05 | D-5 | Badge: Font and Colors | built 2026-12-31, `d8a6e48` |
| SET-06 | D-6 | Hide completed quests into Filters and data | built 2026-12-31, `d8a6e48` |
| SET-07 | D-7 | Drops settings together | built 2026-12-31, `d8a6e48` |
| SET-08 | D-8 | Search finds and the drops sort order | built 2026-12-31, `d8a6e48` |
| SET-09 | D-9 | Default sentences | built 2026-12-31, `15b061b` |
| SET-10 | D-10 | Reset question | built 2026-12-31, `fe295ae` |
| SET-11 | D-11 | Page Defaults tooltips | built 2026-12-31, `d8a6e48` |
| SET-12 | D-12 | Words on Item tooltip | built 2026-12-31, `15b061b` |
| SET-13 | D-13 | Hide completed quests: dimming and words | built 2026-12-31, `15b061b` |
| SET-14 | D-14 | Badge label | built 2026-12-31, `15b061b` |
| SET-15 | D-15 | Words on Search Master window | not taken (leave) |
| SET-16 | D-16 | Words on Waypoints | built 2026-12-31, `96392d0` |
| SET-17 | D-17 | Needs lines on Prices | built 2026-12-31, `15b061b` |
| SET-18 | D-18 | Show the block | built 2026-12-31, `15b061b` |
| SET-19 | D-19 | Words and dimming on Creatures > Contents | built 2026-12-31, `15b061b` |
| SET-20 | D-20 | Reported on LibKa0s, no commit here | done by the main session |
