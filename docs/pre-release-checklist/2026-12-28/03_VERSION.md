# SearchMaster: version proposal, 2026-12-28

- Base: 2.2.0 (the TOC at 2.2.0-release)
- Level: minor
- Proposed: **2.3.0**. The owner confirms it.

| Commit | Level | Reason |
|---|---|---|
| b3924fd Ask about the frame-budget count in docs/performance.md: 83 written, 82 measured | none | touches only paths .pkgmeta ignores |
| d7e7aac Release battery trial for 2.3.0: one gate fails, a test file lizard cannot fully read | none | touches only paths .pkgmeta ignores |
| 874cc05 README check 2026-12-28: every rule passes, two unmentioned features asked | none | touches only paths .pkgmeta ignores |
| d4e7e32 Docs sync: the badge pass, the stepped item-name index and the panel as built | none | touches only paths .pkgmeta ignores |
| 810f97a TS4-1 + TS4-2 + TS4-3 + TS4-4 + TS4-5: test mode draws Worth per kill's three states, a losing auction price and the rares' spawns | patch | player files changed, nothing new named |
| 60da390 Debug coverage check 2026-12-28: 15 findings, 5 blocking, 1 for LibKa0s | none | touches only paths .pkgmeta ignores |
| dbdba2d Standards audit 2026-12-28 against v2.151.0: 11 root deviations, 1 Medium | none | touches only paths .pkgmeta ignores |
| 0bf6490 Link the README's License, Standard and Tests badges (LibKa0s#174) | patch | player files changed, nothing new named |
| d894669 Smoke: the owner's pass of 2026-12-28 for the tooltip gaps | none | touches only paths .pkgmeta ignores |
| d8ea6a7 Tooltip block: the small gap under the title and over the key hint, through LibKa0s v1.147.0 | patch | player files changed, nothing new named |
| ab56c85 Perf budget: /sm list prints one row more (Show section icons), reportList's ceiling follows | none | touches only paths .pkgmeta ignores |
| a742331 Creature tooltip: Worth per kill is a section with Vendor worth and Auction worth; section heading icons off by default | minor | adds default key(s) sectionIcons |
| 3c19604 Tooltip blocks: one header through LibKa0s v1.146.0's block:Header, the title in the title gold | patch | player files changed, nothing new named |
| e0df089 Re-vendor LibKa0s v1.145.0: no change in game | patch | reads as a fix, re-vendor or wording change |
| d2eb662 Re-vendor LibKa0s v1.144.0: WebP is binary, no change in game | none | touches only paths .pkgmeta ignores |
| 6f3f98a Showcase: publish to CurseForge | patch | player files changed, nothing new named |
| 2d065ec Showcase: render the deck | none | touches only paths .pkgmeta ignores |
| 188a353 Re-vendor LibKa0s v1.143.0: no visible change | patch | reads as a fix, re-vendor or wording change |

a742331 sets the level: it adds the Show section icons setting (`sectionIcons`) and the two Worth per kill rows. The
diffs agree, and no level was raised or lowered. `proposal.flags` is empty: no default setting was removed, the saved-data
schema is still 6, and no slash verb was removed or renamed.

## Release notes

Drafted by the version step of this chain, which ran the de-AI pass on them; checked here against a742331, 3c19604 and
d8ea6a7. They cover what is committed now, so an accepted fix that players notice may need a line.

- Split Worth per kill in the creature tooltip into two rows, Vendor worth and Auction worth, so you can see what selling at the auction house would add. Auction worth shows a dash when none of the drops has an auction price<br>- Turned off the icons in front of section headings, in the tooltips and the window. To get them back, tick Show section icons on Settings > Items > Contents > Section icons; any icons you picked are kept<br>- Changed the Search Master title in tooltips to the same gold as the section headings, and added a small gap above the key hint

No perf sentence: the addon has a perf suite, and it ran in the trial.
