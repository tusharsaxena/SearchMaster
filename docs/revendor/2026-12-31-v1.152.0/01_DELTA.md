# Delta: LibKa0s v1.151.0 -> v1.152.0

2026-12-31. The tag is local, not on GitHub. `git -C ../LibKa0s rev-parse 'v1.152.0^{commit}'` prints
`91c9a84ebf0be5514cc4064ef49c265c5ed29db3`. Neither v1.151.0 nor v1.151.1 was published either.

## Base

`CLAUDE.md`'s Bundles line named v1.151.0, and so did it at the last commit that touched either payload (`156168d`).
`diff -rq` of the v1.152.0 tag against both payloads named the files below and nothing else but what this addon prunes, so
nothing had forked. No span bundle is owed.

## Per-file minors

| File | Old | New | Here |
|---|---|---|---|
| `LibKa0s/Options.lua` | 44 | 46 | Copied |
| `LibKa0s/OptionsWidgets.lua` | 50 | 52 | Copied |
| `LibKa0s/OptionsSaveBox.lua` | 1 | none | Deleted |
| `LibKa0s/WidgetsSaveBox.lua` | 1 | 3 | Copied |

`LibKa0s.xml` moved with them: it no longer loads `OptionsSaveBox.lua`. The test kit is the same, at revision 84. The bytes
come from the tag by `git archive`.

## Contract changes

From the library's `CHANGELOG.md`, block v1.152.0: `O.SaveBox`, `O.SaveBoxState`, `O.DropSaveDrafts`, `row.saveBox` and
`row.draftKey` are gone, and a text row is AceGUI's own box again. The owner ruled the save box off the settings pages on
2026-12-31; it stays in an addon's own windows (`W.SaveBox`).

## What this addon owed

- `reloadProfile` (`core/SearchMaster.lua`) no longer calls `O.DropSaveDrafts`, and the library-absent stand-in loses its three
  members.
- One case of `tests/test_item_search_settings.lua` is deleted.
- No setting of this addon is a text box, so no page changes.

## Declarations

- **Icons:** `all (icon browser).` is kept.
- **Forever:** `yes.` is kept.
- **Sounds:** no line, so no voice packs.
