# Search Master: debug coverage, fix list (2026-12-31, third check)

Nothing to fix.

DC-21 is built. The next new finding is DC-22.

## For LibKa0s

Nothing new. LibKa0s#184, #185 and #186 are still open.

## Side findings

Both were noted before, and neither is a debug matter.

- **The skin picker is not offered again after combat.** When a profile that has not seen it is loaded in combat, the
  picker stays away until the next login, `/reload` or profile change (step 7h). `/sm skin` opens it any time.
- **Defaults on Items still runs the empty search three times** (`settings/ItemSearchRows.lua:364`).
