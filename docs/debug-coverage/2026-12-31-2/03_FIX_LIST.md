# Search Master: debug coverage, fix list (2026-12-31, second check)

One finding, which does not block the release.

## DC-21: nothing says why the skin picker opened, or why it did not

- **Id:** `DEBUG:missing:core/SkinSetup.lua:MaybeShowSkinPicker`
- **Kind, flow:** `missing`, minor. The first-run skin picker opens on its own at login and after a profile change or
  reset, and turns test mode on behind it.
- **Where:** `core/SkinSetup.lua:251` to `:260`; the combat refusal at `:258`, the opening at `:259`. Called from
  `core/SearchMaster.lua:193` and `core/SearchMaster.lua:233`.
- **Rule:** debug-logging-§8 (refusals and no-ops with the reason; test mode started by the addon itself).
- **Blocks a release:** no. The picker is a side flow.
- **Before:** `[Set] switched to profile 'Other'`, then `[Test] test mode on`. In combat, only the first of them. The
  library writes a line for `/sm skin` refused in combat, but none for this path.
- **After:** one of
  - `[Skin] picker shown: this profile has not closed it yet`
  - `[Skin] picker not shown: in combat`
  - `[Skin] picker waiting behind another addon's`
- **How:** `NS.DebugAtEnable`, so that a line from login is held until logging is turned on, as Ka0s TradeCraft does.
  The opening's line is written before the picker is asked for, so that it stands above `[Test] test mode on`.
- **How often:** one line when a profile that has not closed the picker is loaded. Nothing in an ordinary session, so the
  counts of `02_COVERAGE.md` do not move.
- **Test:** a new profile picked out of combat and in combat, with logging on and off; a profile that has closed the
  picker writes nothing.
- **Clients:** WoW Forever. **Audit row:** none.

The next new finding is DC-22.

## For LibKa0s

Nothing new. LibKa0s#184, #185 and #186 are still open.

## Side findings

- **The skin picker is not offered again after combat.** When a profile that has not seen it is loaded in combat, the
  picker stays away until the next login, `/reload` or profile change (`core/SkinSetup.lua:258`; step 7h). `/sm skin`
  opens it any time. Not a debug matter.
- **Defaults on Items still runs the empty search three times** (`settings/ItemSearchRows.lua:364`), as noted before.
