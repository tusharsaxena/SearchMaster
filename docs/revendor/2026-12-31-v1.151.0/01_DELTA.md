Delta: LibKa0s v1.150.0 -> v1.151.0

The `libka0s` step of `/dev-copilot:wow-pre-release`, 2026-12-31. The payload comes from the tag, through
`git -C ../LibKa0s archive v1.151.0 LibKa0s testkit tools`. The tag is local: it was not pushed yet when this copy was made
(`v1.151.0^{commit}` is `ac03634a`).

## Base

- `grep -n 'Bundles \[' CLAUDE.md` named v1.150.0, and so did it at the last commit that touched either payload
  (`git log -1 -- libs/LibKa0s tests/_kit`: `d042ba1`). Both agree, so the base is v1.150.0.
- The newest bundle, `docs/revendor/2026-12-30-v1.150.0/`, states v1.149.0 as its base and v1.150.0 as its tag, which the
  history confirms. No correction is owed.
- Every tag this addon vendored since 2026-11-28 has its bundle, so no span bundle is owed.

`git -C ../LibKa0s log --oneline v1.150.0..v1.151.0` lists four commits: `0c3626c3`, `7249b227`, `11489f1b` and `ac03634a`
(SB-LK-01 to SB-LK-04, the save box).

## Payload before the copy

`diff -rq` of the v1.150.0 tag against `libs/LibKa0s/` and `tests/_kit/`: only `media/sounds/callout` is missing here, the
voice packs this addon does not declare. Nothing had forked.

After the copy, and before the prune, `diff -r` of both payloads against the v1.151.0 tag was empty, in content and in bytes.

## Per-file minors

`diff -rq` of the two tags. Every file not named is at the same minor in both.

| File | Old | New |
|---|---|---|
| `Options.lua` | 43 | 44 |
| `OptionsWidgets.lua` | 49 | 50 |
| `OptionsSaveBox.lua` | (new) | 1 |
| `WidgetsSaveBox.lua` | (new) | 1 |

`LibKa0s.xml` loads the two new files.

## Test kit

Unchanged: revision 84 in both tags, and `diff -rq` of the two `testkit/` folders is empty.

## Contract changes under the majors this addon looks up

`Options` and `Widgets` moved, and this addon looks up both (`settings/OptionsSetup.lua`, `core/WidgetsSetup.lua`).

- **Every `dialogControl = "EditBox"` row is now a save box** (`docs/api/Options/version-44.5.50...-docs.md:20`, against the
  v1.150.0 document, where a refresh wiped unsaved text). This addon has no such row: `grep -rn 'dialogControl\|"input"'` over
  `settings core modules defaults` finds nothing. Its two edit boxes are no save boxes: the window's search box stores
  nothing, and the Wowhead window's box is there to copy from.
- **A host now owes `O.DropSaveDrafts()`, with no argument, when its profile is changed, copied or reset** (the same document,
  `:41` and `:53`). It is added in this commit.
- `Widgets` only gains members.

## Blockers

One, with one right fix, made in this commit: `reloadProfile` (`core/SearchMaster.lua`), the one path of all three profile
callbacks, calls `O.DropSaveDrafts()` before it refreshes the panels. The library-absent stand-in gains `SaveBox`,
`SaveBoxState` and `DropSaveDrafts` (`settings/OptionsSetup.lua`). The owner approved the save box and this call on 2026-12-31.

## Declarations

- **Icons:** `all (icon browser).` kept, so no icon is pruned. The save box draws `confirm`, which ships.
- **Sounds:** no line, which means none. The prune removed the 362 voice pack files the copy brought.
- **Forever:** `yes.` kept. `NS.ForeverDB` and `NS.Recipes` read Forever-only members (`core/ForeverDBSetup.lua`,
  `core/RecipesSetup.lua`), and `SearchMaster.toc:31` names `LibKa0sForever.xml` right after `LibKa0s.xml`.

## Suites that pin what moves

None by number.
