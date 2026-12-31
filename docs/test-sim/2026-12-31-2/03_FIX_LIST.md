# Test and sim mode re-look, 2026-12-31 (second): fix list

Nothing to fix.

## Left for later (carried, not asked again)

| Row | Question id | Priority | Gap | Where it stands |
|---|---|---|---|---|
| D9 | `SIM:2026-12-09:TS-8` | P2 | No canned item is gear or a collectible, so the window's verdict never shows those parts in test mode, nor do comparison tooltips | The owner answered `leave` on 2026-12-28: not in this release. Nothing about it changed. |

## Side findings

None new. The skin picker that is not offered again after a profile is loaded in combat
(`core/SkinSetup.lua:258`) is already in `docs/debug-coverage/2026-12-31-2/`.

## Upstream items

None.
