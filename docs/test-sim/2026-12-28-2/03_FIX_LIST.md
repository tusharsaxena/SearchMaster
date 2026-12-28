# Test and sim mode re-look, 2026-12-28 (second): fix list

Nothing to fix.

## Left for later (carried, not asked again)

| Row | Question id | Priority | Gap | Where it stands |
|---|---|---|---|---|
| D9 | `SIM:2026-12-09:TS-8` | P2 | No canned item is gear or a collectible, so the window's verdict never shows those parts in test mode, nor does Comparison tooltips too | The owner answered `leave` on 2026-12-28: not in this release. Nothing about it changed. |

## Side findings (reported, left alone)

- The Search Master window's creature line still says "1 spawns" (`modules/ItemSearchBrowse.lua:224`), so in test mode
  the window and the sample tooltip beside it disagree on 12 canned creatures. Already filed as
  `SIM:2026-12-28:TS-6:followup`, under the `fixes` step, with no answer in the attempt file yet.

## Upstream items

None.
