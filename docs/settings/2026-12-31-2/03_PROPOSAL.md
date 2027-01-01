# 03 Proposal: Ka0s Search Master settings (2026-12-31, second run)

The panel stays as `docs/settings/2026-12-30/04_PLAN.md`'s Final layout has it. No row is added or moved. Two decisions; neither depends on the other. Each is saved as a question in `docs/pre-release-checklist/attempt.json` under the id beside it.

## Decisions

### D-1 (`SETTINGS:words:Creatures/Contents:quest lists`)

Let the two quest lists say what they do when you hover them?

- **Today:** both say only *Type a quest id, or shift-click a quest link into the box.*
- **After**, on *Always hide these quests*: *Quests the creature tooltip never lists, whatever the rule, unless they are in your log. Type a quest id, or shift-click a quest link into the box. Needs Add Search Master to creature tooltips (Creatures > General).*
- **After**, on *Never hide these quests*: *Quests the creature tooltip always lists, even when they are common turn-ins or on Always hide. Type a quest id, or shift-click a quest link into the box. Needs Add Search Master to creature tooltips (Creatures > General).*
- **Consequences:** hover text only. No stored value moves, and the texts are in the locale file already.
- **Test:** a case reads the text each list is given; it goes red while both get the same one.
- **Smoke:** hover the box of each list on Creatures > Contents and read its own text.
- **Recommendation:** fix.
- **Findings:** SR-1
- **Options:** fix or keep

### D-2 (`SETTINGS:words:LibKa0s/Icon chooser`)

Report on LibKa0s that its icon chooser cannot be grayed?

- **Today:** you can pick a section's icon while *Show section icons* is off. The pick is kept and shows once the switch is on.
- **After:** LibKa0s has the request. Nothing changes here until the library ships it and this addon takes it.
- **Recommendation:** leave. The page says twice that the icons need the switch, and picking first and switching on after does no harm.
- **Findings:** UP-1
- **Options:** report or leave

## Standards check

- options-ui-§7, §31, §34: no heading stands over one row, no section passes 12 rows and no tab passes 6 sections.
- options-ui-§13, §15, §20, §24: the fixed tabs are in their places, and Defaults asks first on the three pages that hold what the player built.
- options-ui-§21, §32, §33, §35: met by every schema row; no label passes 40 characters. D-1, D-2 and the audit's IS-58 are what is left, all in controls the flow engine does not draw.
- options-ui-§25 to §30: every element has a control or a Fixed by design row.
- options-ui-§36 (new): no settings row here is a text box and no save box is built. The quest lists' box is the library's own.
- No deviation is needed.

## Trade-offs

- D-1 makes the hover longer. The typing hint stays, because the box is where a player needs it.

## Fixed by design, draft

No new row.
