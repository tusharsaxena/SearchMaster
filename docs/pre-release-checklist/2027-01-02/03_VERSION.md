# SearchMaster: version, 2027-01-02

- Base: 2.2.0
- Released as: **2.3.0** (minor), in e43fdf7b. The owner confirmed it on 2027-01-02.
- Set by:
  - 96392d0 SET-02 + SET-16: Add Arrow opacity and take the library's words for the arrow
  - 2b37ece Name the trainer who teaches a recipe
  - 9e3a13b SM-19B: save the base indexes between sessions, on by default
  - 8dbbe70 SM-20B: Ctrl-Alt-S opens the quest under the pointer
  - e98030a RV-SM: re-vendor LibKa0s v1.148.0 and add Tool window scale
  - a742331 Creature tooltip: Worth per kill is a section with Vendor worth and Auction worth; section heading icons off by default

The whole proposal is in the ready record: `git show e43fdf7b^:docs/pre-release-checklist/2027-01-02/03_VERSION.md`.

## Release notes, as they stand in the README

- The window's Crafting tab now names a trainer who teaches a recipe you can still learn, one of your faction with their zone and a map pin. It used to say only "Trainer"
- Split a creature's Worth per kill into Vendor worth and Auction worth. Drops seen on fewer than 20 corpses now read as a count, such as 1 of 1, and count for less; a worth that rests mostly on them says "about"
- Ctrl-Alt-S now opens the quest under your pointer, in the map's quest list or the quest tracker, as it already did for items and creatures
- Turned off the icons in front of section headings by default. To get them back, tick Show section icons on Settings > Items > Contents > Section icons; any icons you picked are kept
- The search lists built from ForeverDB are now saved for your next login instead of being built again each time. They take about 3.5 MB on disk; to turn this off, untick Keep the search indexes on Settings > Items > Search Master window
