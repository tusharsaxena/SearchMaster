# Candidates: LibKa0s v1.150.0 -> v1.151.0

Read from the library's `CHANGELOG.md` block v1.151.0 and the Options and Widgets API documents at this tag.

## Delivered by the copy alone

Nothing the player sees. No setting of this addon is a text box.

## Candidates

None. The release adds one thing, the save box (`W.SaveBox`, `O.SaveBox`), for a one-line box whose text is stored. This addon
has two edit boxes and neither stores its text:

- `modules/ItemSearchWindow.lua:445`, the search box, which the library's `docs/adoption-prompt.md` rules out by name
  ("Not for a search box");
- `modules/Wowhead.lua:156`, a box to copy a link from.

`LIB:ForeverDB:RecipeTaught`, accepted by the owner on 2026-12-31, is a candidate of the v1.150.0 bundle and is recorded there.
