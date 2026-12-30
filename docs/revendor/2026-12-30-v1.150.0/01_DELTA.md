Delta: LibKa0s v1.149.0 -> v1.150.0

The `libka0s` step of `/dev-copilot:wow-pre-release`, 2026-12-30. The payload comes from the tag, through
`git -C ../LibKa0s archive v1.150.0 LibKa0s testkit tools`.

## Base

- `grep -n 'Bundles \[' CLAUDE.md` named v1.149.0, and so did it at the last commit that touched either payload
  (`git log -1 -- libs/LibKa0s tests/_kit`: `8a2c663`). Both agree, so the base is v1.149.0.
- The newest bundle, `docs/revendor/2026-12-29-v1.149.0/`, states v1.148.0 as its base and v1.149.0 as its tag, which the
  history confirms. No correction is owed.
- Every tag this addon vendored since 2026-11-28 has its bundle, so no span bundle is owed.

`git -C ../LibKa0s log --oneline v1.149.0..v1.150.0` lists three commits beside the merge: `9f8a9d9c` (LK-01, the feature),
`a2a180c8` and `a3048753` (the release record).

## Payload before the copy

`diff -rq --strip-trailing-cr` of the v1.149.0 tag against `libs/LibKa0s/` and `tests/_kit/`: only
`media/sounds/callout` is missing here, the voice packs this addon does not declare. Nothing had forked.

After the copy, and before the prune, both diffs against the v1.150.0 tag were empty, in content and in bytes.

## Per-file minors

`git -C ../LibKa0s diff v1.149.0 v1.150.0 -- LibKa0s testkit` changes one library file. Every other file is at the same
minor in both.

| File | Old | New |
|---|---|---|
| `ForeverDBCreatures.lua` | 5 | 6 |

## Test kit

`grep -n 'Kit.VERSION' testkit/framework.lua`: revision 83 to 84. `assertDegradation` now holds a ForeverDB stand-in's
`RecipeTaught` to nil. Both payloads move in the same commit, as the pairing rule asks.

## Contract changes under the majors this addon looks up

ForeverDB is the one major that moved, from `12.5.3.1.1.2` to `12.6.3.1.1.2`. Its two API documents and the source diff show
one new member, `RecipeTaught`, and no changed sentence under a surface that was already there.

One effect needs no code. The saved indexes (`core/IndexStore.lua`, `UseIndexStore`) carry this file's minor in their key,
so each player's saved copy is thrown away and built again once after the update.

## Blockers

None. The library-absent stand-in owed `RecipeTaught`, answering nil. It is added in this commit
(`core/ForeverDBSetup.lua`).

## Declarations

- **Icons:** `all (icon browser).` kept, so no icon is pruned.
- **Sounds:** no line, which means none. The prune removed the 362 voice pack files the copy brought.
- **Forever:** `yes.` kept. `NS.ForeverDB` and `NS.Recipes` read Forever-only members (`core/ForeverDBSetup.lua`,
  `core/RecipesSetup.lua`), and `SearchMaster.toc:31` names `LibKa0sForever.xml` right after `LibKa0s.xml`.

## Suites that pin what moves

None by number.
