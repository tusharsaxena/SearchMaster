# SearchMaster: release checklist, 2027-01-01

- Moment: check
- Standard: v2.154.0
- HEAD: 76642eb on feat/2026-12-30-pre-release
- Last tag: 2.2.0-release (2026-12-26), 123 commits since without merges

Verdict: blocked by B8 (20 smoke rows with a blank Result), by B13, and by the one open question behind it, `DOCS:comments:diagnostics-readers`.

Proposed version: 2.3.0 (minor; the owner confirms it)

Next: the owner answers `DOCS:comments:diagnostics-readers` and runs or rules the 20 new smoke rows in 02_OWED.md, then `/dev-copilot:wow-pre-release SearchMaster` again (releasing-§4 step 2)

Blockers: 11 passed / 2 blocking / 1 waived by the owner (B11) / 2 owed / 2 n/a / 0 not evaluated.
Warnings raised: 4 (W1, W2, W3, W6).
