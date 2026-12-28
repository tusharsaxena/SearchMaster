# 03 — Evidence: Ka0s Search Master (2026-12-28)

All paths are relative to the repo root at `64c78f8`. Every census starts from `git ls-files`.

## Checks run

| Check | Command | Result | Scope |
|---|---|---|---|
| Tests | `KA0S_KIT_CLIENT=forever ka0s-bounded lua tests/run.lua --jobs auto` | 988 passed, 0 failed, 1 skipped, 989 total | whole suite |
| Lint | `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 156 files | authored Lua and `tests/`; not `libs/`, `tests/_kit/`, frozen stores |
| Frame budgets | `lua tests/perf.lua` | 82 checks, 0 over | headless, nothing else running |
| Complexity | `bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` | **fail**: 1 blind file; 0 warnings, max CCN 15 over 5045 functions listed | the kit's sighted copy |
| Authored Lua | `git ls-files '*.lua' \| grep -vE '^(libs/\|tests/_kit/)' \| wc -l` | 156; 0 over 1500 lines, 8 in 1000-1500 | default scope |
| Line endings | AUDIT.md's byte count over `git ls-files -z` | 0 of 6680 files astray | every tracked file |
| LibKa0s, ship folder | `diff -r` against v1.147.0 | one `Only in` line, `media/sounds` pack `callout`, not declared | whole folder |
| LibKa0s, test kit | `diff -r` against v1.147.0 `testkit/` | empty | whole folder |
| Quirks block | diff of the vendored block against the standard's Forever catalog | identical | lines 11-317 |
| Issues | `gh issue list --state all --limit 200 --json ...` | no `state:will-not-do` issue | all issues |

## The two results checked twice

**A "missing" library feature.** None is reported. The console, options, slash, launcher, lifecycle and
perf surfaces are library instances built in `core/*Setup.lua` and `settings/Slash.lua`, each with a stub.

**A clean disabled state.** Not taken from the suite. A probe case ran in a scratch copy with the Search
Master and Wowhead windows shown, wrote `enabled = false`, and listed what was left:

    survivor PLAYER_ENTERING_WORLD  libs/LibKa0s/ForeverDBLoad.lua:360
    survivor PLAYER_ENTERING_WORLD  libs/LibKa0s/Stepper.lua:444
    timers left: 2, both next-frame callbacks made by the test mock (tests/wow_mock_search.lua:265)

Both registrations are the library's own shared frames (`tests/test_disabled.lua:55-70` says so too). No
addon registration survived and both windows were hidden. The `OnUpdate` in E-1 is the one thing that did.

## E-1 — IS-47, IS-47.1

- `core/DebugLogSetup.lua:112` — `if NS.Timing then NS.Timing.Watch(NS.State.debug) end`
- `core/DebugTiming.lua:198` — `watcher:SetScript("OnUpdate", enabled and onUpdate or nil)`
- `core/SearchMaster.lua:147-157`, `NS.StandDown`: runs the steps, closes the window and picker, drops
  events, timers and bus. It does not touch the watch, and no `STAND_DOWN` step does.
- Probe, debug logging on, then disabled:

      watcher armed enabled:        true
      watcher armed after disable:  true   debug true   stooddown true

- `tests/test_disabled.lua:113` — `assertEqual(#M.__timers(), 0, "timers left armed on a stood-down addon")`,
  the step's only kind of check.

## E-2 — IS-48, IS-23

- Runner output: `lizard blind in 1 file(s): tests/test_item_search_head_icons.lua (12 of 13 functions listed)`
- `tests/test_item_search_head_icons.lua:60-61` —
  `for _, l in ipairs(NS.NPCSearchTip.Lines({ drops = { ... } },` / `NS.ItemSearchTip.Options(), ..., nil, {})) do`
- With the call bound to a local first, in a scratch copy, 13 of 13 are listed.
- `automated-tests-§3`: "At the release it blocks the way a `skip` does".
- The newest record, `docs/automated-tests/20261226-134324/`, had 0 blind files; `a742331` brought the loop in.

## E-3 — IS-49

- `modules/Wowhead.lua:186` — `f:SetFrameStrata("FULLSCREEN")`
- `modules/Wowhead.lua:374` — `b:SetFrameLevel(p:GetFrameLevel() + 2)`
- `core/Constants.lua`, `C.LAYERS` — `STRATA = { WINDOW = "MEDIUM" }`, `LEVEL  = { CONTENT = 2, OVERLAY = 4, CHROME = 10 }`;
  its comment lists one window.
- Census: `grep -rnE 'SetFrame(Strata|Level)\(' --include='*.lua' core modules settings`. Every other call reads the table.

## E-4 — IS-50, IS-51

- `modules/Wowhead.lua:144` — `HeaderButtons(bar, { owner = addonName, frame = f, companion = true,`
- `modules/Wowhead.lua:26-28` — "the Wowhead key ... WH.Press reads what is under the pointer ... and shows its address"
- The standard's "Owned" test: "no launcher entry, keybind, login, event or lifecycle step opens it".
- `modules/Wowhead.lua:201` — `f.closeBottom = NS.Chrome.TextButton(f, WH.CLOSE_W, nil, L["Close"], function() WH.Hide() end)`
- `modules/Wowhead.lua:203` — `f.closeBottom:SetPoint("BOTTOM", f, "BOTTOM", 0, CLOSE_Y)`
- The standard: "A close button along a window's bottom edge, beside the header's or instead of it, is the shape this rules out".
- The three rows in `docs/ARCHITECTURE.md` `## Documented deviations` do not name this window.

## E-5 — IS-52

- `settings/ItemSearchRows.lua:292` — the tooltip ends "Pick each section's icon below."
- Added by `a742331` (2026-12-27); v2.138.0 is dated 2026-12-24. Older rows are not bound yet, so the
  other rows without a default sentence are not findings.

## E-6 — IS-53

- `docs/automated-tests/RESULTS.md:204` ItemSearchModel "Trigger fired ... The split ... is owed before the next feature lands in it"
- `:205` ItemSearchTip "Split owed next ... before anything else lands here"
- `:207` ItemSearchWindow "The split is owed before the next release" (written at 2.1.0)
- `:209` test_item_search_tip "owed a split or a tracked deviation ID (anti-pattern #53)"
- `:210` test_item_search_window "Split by concern ... before it gains more cases"
- `wc -l` now: ItemSearchTip 1497 (1452 at the record), ItemSearchWindow 1436, ItemSearchModel 1307,
  test_item_search_tip 1287, test_item_search_window 1455.

## E-7 — IS-54

- `tests/test_disabled.lua:40-42` — "Every addon surface that can be on screen while enabled: the Search Master window." / `NS.Window.Show()`
- `tests/test_disabled.lua:348` and `:360` — `for _, button in ipairs({ NS.Window.__toggleButton, NS.Window.__keyButton }) do`
- Covered elsewhere: `tests/test_wowhead.lua:198` (window closes, key refuses while disabled) and
  `tests/test_item_search_window.lua:999` (the arrow comes down).
- `grep -n perf tests/test_wowhead.lua` finds nothing.

## E-8 — IS-55

- `docs/ARCHITECTURE.md:278` — "(the auction deposit, the gathering nodes on a localized client)"
- `docs/forever-quirks.md:324-325` — "the auction deposit by length (P-AH1) and the gathering nodes on a localized client (P-LOC1)"
- `docs/forever-probes.md:29` — "**P-Q1. Which rung reads a quest's objectives**"
- `docs/forever-quirks.md:328` — "The load runs from a next-frame `C_Timer.NewTimer(0)` callback the first item hover schedules"
- `docs/data-flow.md:18` — "scheduler, which loads the base at its idle moment some 5 s after login"
- `docs/ARCHITECTURE.md:313` names `docs/investigations/`; `ls docs` has no such folder and does have
  `pre-release-checklist`, which the list at `:314-315` leaves out.

## E-9 — IS-28

- `core/Compat.lua:189-192` — `local util = ChatFrameUtil and ChatFrameUtil.OpenChat` ... `open(link)`
- `docs/smoke-tests.md:405-413`, smoke IS-38: the Result is blank.

## E-10 — Blank smoke results

`docs/smoke-tests.md`, 14 rows, by the line of the Result: `:83` WINDOW-5, `:287` IS-21, `:321` IS-25,
`:354` IS-29, `:365` IS-30, `:371` IS-31, `:377` IS-32, `:383` IS-33, `:387` IS-34, `:394` IS-35,
`:399` IS-36, `:404` IS-37, `:413` IS-38, `:904` NS-TIP-34.

## Limits

- Nothing here was seen in the game client.
- IS-28's harm is unmeasured, and IS-47 was shown with the test mock, not in game.
