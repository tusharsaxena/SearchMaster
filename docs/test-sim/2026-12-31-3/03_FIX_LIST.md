# Test and sim mode re-look, 2026-12-31 (third): fix list

Nothing to fix.

## Left for later (carried, not asked again)

| Row | Question id | Priority | Gap | Where it stands |
|---|---|---|---|---|
| D9 | `SIM:2026-12-09:TS-8` | P2 | No canned item is gear or a collectible, so the window's verdict never shows those parts in test mode, nor do comparison tooltips | The owner answered `leave` on 2026-12-28: not in this release. Nothing about it changed. |

## Side findings

None new. A skin picker held back by combat is not offered again when combat ends (`core/SkinSetup.lua:260`); it is
already in the debug coverage records, and `/sm skin` opens it any time.

## Upstream items

None.
