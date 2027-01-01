# Search Master: debug coverage, plan (2026-12-31, second check)

Status: closed (2026-12-31)

## Ledger

| Row | Id | Recommendation | Ruling | Test | Smoke row | Commit |
|---|---|---|---|---|---|---|
| DC-21 | `DEBUG:missing:core/SkinSetup.lua:MaybeShowSkinPicker` | Build | yes, as recommended (2026-12-31) | `tests/test_debug_trace.lua` | DIAG-17 | 08b5d4d |

Built as approved. The opening's line is written as the picker starts test mode, so it can stand above `[Test] test mode
on` and still be left out when the picker has to wait. When test mode is on already, it is written after the picker opens.

## Measured again

Headless, with the script of `docs/debug-coverage/2026-12-31-3/`.

| | Before | After |
|---|---|---|
| Lines in a normal session | 63 | 63 |
| Lines in a steady state of 100 passes | 1 | 1 |
| Lines in the diagnostics report | 53 | 53 |

Loading a profile that has not closed the picker adds one line. The log can now say that the skin picker opened and
started test mode, or that combat or another addon's picker kept it away.
