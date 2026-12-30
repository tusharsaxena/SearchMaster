# Candidates: LibKa0s v1.149.0 -> v1.150.0

Read from the library's `CHANGELOG.md` block v1.150.0 and `docs/api/ForeverDB/version-12.6.3.1.1.2-docs.md`.

## Delivered by the copy alone

Nothing the player sees. The saved indexes are built again once.

## Candidate

### `LIB:ForeverDB:RecipeTaught`: name the trainers of a recipe

- **What it is:** `RecipeTaught(spellID)` answers `{ skillLine, skill, trainers, items }`: who teaches a recipe, with each
  trainer's name, title and faction, and the items that teach it.
- **Library evidence:** `docs/api/ForeverDB/version-12.6.3.1.1.2-docs.md:339` and its section *Who teaches a recipe*
  (`:1222`).
- **Here:** a recipe with no teaching item says only "Trainer", and its hover "from a profession trainer"
  (`modules/ItemSearchCells.lua:785`). The Crafting tab has no pin because "ForeverDB names no trainer for a recipe"
  (`modules/ItemSearchTabs.lua:38`). That is no longer true of the library.
- **Files it would touch:** `modules/ItemSearchCells.lua`, `modules/ItemSearchTabs.lua`, `modules/ItemSearch.lua`,
  `modules/TestMode.lua` (sample trainers), `locales/enUS.lua`, their suites and docs, and one smoke row with a blank Result.
- **Blast radius:** additive. Only rows that say "Trainer" today change. "Trainer" stays where ForeverDB has no answer.
- **Icons:** none new; the pin already ships.
- **Recommendation:** adopt, but it need not hold this release. It is a new feature and fixes no defect.
