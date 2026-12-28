# SearchMaster: release checklist, 2026-12-28

- Moment: check
- Standard: v2.151.0
- HEAD: 3199a48 on feat/2026-12-28-pre-release
- Last tag: 2.2.0-release (2026-12-26), 55 commits since without merges

Verdict: blocked by B4, B8, B13, B15, and by 3 open questions that change files: `DEBUG:noise:modules/NPCSearch.lua:Objectives`, `DEAD:modules/ItemSearchTip.lua:IST.ProfessionTone`, `DEAD:modules/NPCSearchModel.lua:out.services`

Proposed version: 2.3.0 (minor; the owner confirms it)

Next: the owner answers the three questions and clears the smoke rows in 02_OWED.md, then `/dev-copilot:wow-pre-release SearchMaster` again (releasing-§4 step 2)

Blockers: 9 passed / 4 blocking / 1 waived by the owner (B11) / 2 owed / 2 n/a / 0 not evaluated.
Warnings raised: 5 (W1, W2, W3, W6, W7).
