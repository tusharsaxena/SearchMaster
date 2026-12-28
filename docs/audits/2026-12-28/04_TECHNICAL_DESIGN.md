# 04 — Technical design: Ka0s Search Master (2026-12-28)

Keyed to `02_DEVIATIONS.md`. Nothing here has been built.

## IS-47 and IS-47.1 — the hitch watch stands down

- **Before:** `T.Watch` runs only from the debug switch, so the watch outlives a disable.
- **After:** one helper decides from both facts: armed only while debug is on **and** the addon is not
  stood down. The debug switch, a `STAND_DOWN` step and a `STAND_UP` step all call it.
- The step also drops a trace in progress (`trace = nil`).
- `NS.IsStoodDown()` is set by the latch; confirm it already answers true when the `STAND_DOWN` steps run,
  or pass the state in. `core/DebugTiming.lua` must load after the step lists exist, or create them as
  `core/AnnounceSetup.lua` does.
- **Test:** step 4 of `tests/test_disabled.lua` turns debug on, asserts the watcher has an `OnUpdate`,
  disables, asserts it has none; then turns debug on while disabled and asserts none; then enables and
  asserts it is back. Carry a `-- red under:` comment.
- **Trade-off:** no "long frame" lines while the addon is off. That is what off means.

## IS-48 — the sighted complexity run

- **Before:** `for _, l in ipairs(NS.NPCSearchTip.Lines({ ... },` with the call wrapped onto a second line.
- **After:** `local lines = NS.NPCSearchTip.Lines(...)`, then `for _, l in ipairs(lines) do`. Assertions
  unchanged. Tried on a scratch copy: all 13 functions are listed.

## IS-49 — the layers table

- **Before:** `f:SetFrameStrata("FULLSCREEN")`; `p:GetFrameLevel() + 2`.
- **After:** `C.LAYERS.STRATA.CHILD = "FULLSCREEN"` and `C.LAYERS.LEVEL.CONTENT` (already 2), with the
  Wowhead Link window added to the stack comment. Nothing moves on screen.

## IS-50 and IS-51 — the Wowhead Link window's header

Two separate rulings about one window. Each can go either way.

- **IS-50 before:** a close mark alone, no gear, no register row.
  **After (recommended):** a register row recording the owner's waiver: a small copy box with no settings
  of its own. **Alternative:** drop `companion = true`, which draws the gear.
- **IS-51 before:** a header close and a bottom Close button, no register row.
  **After (recommended):** a register row for the bottom Close, as Ka0s WhatGroup has for its own.
  **Alternative:** remove the button and shorten the window.

The register rows are recommended because the owner asked for this layout. A yes is the ruling each row
needs; the row carries its date.

## IS-52 — the default sentence

- **Before:** "... Pick each section's icon below."
- **After:** "... Pick each section's icon below. Default: off."
- The locale key changes with the string.

## IS-53 — the watch list

- **Before:** five rows renewed at each release, three past their own trigger.
- **After:** each of the five Disposition cells names IS-53, its owner and the split it owes.
- **Splits, before the next feature in each file:** `ItemSearchTip.lua` (line paint to
  `ItemSearchTipPaint.lua`), `ItemSearchWindow.lua` (right pane), `ItemSearchModel.lua` (quest relations),
  and the two test files by concern. Not recommended just before a release: the first two are drawing code.
- The Disposition column is the one part of `RESULTS.md` that is written by hand.

## IS-54 — the conformance suite

- **Before:** one surface, two buttons.
- **After:** `showEverything` also shows the Wowhead Link window and sets the arrow (on an instance with
  the ForeverDB fake if the shared one cannot), and step 8 loops all three buttons under both holds.

## IS-55 — the docs

- **After:** P-Q1 joins both probe lists; the quirks entry says the library's scheduler loads ForeverDB at
  an idle moment after login and a first hover only brings it forward; `docs/investigations/` goes from the
  map; `docs/pre-release-checklist/` joins the "exist today" list.

## IS-28 — chat links

No design until smoke IS-38 has a result. If it shows a block, `Compat.LinkInChat` inserts only into an
open box and says so in chat otherwise.
