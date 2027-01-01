# SearchMaster: owed before the release, 2026-12-31

## The owner, in game

B8, five smoke rows to run or rule:

- WINDOW-27 (docs/smoke-tests.md:204), blank: new since the tag. Test mode's merged crates and unknown skill.
- IS-78 (docs/smoke-tests.md:689), blank: new since the tag. A chest's chance over all its kinds.
- NS-TM-10 (docs/smoke-tests.md:1295), blank: new since the tag. Test mode's other rough worths.
- PANEL-7 (docs/smoke-tests.md:1883), blank: new since the tag. Tool window scale names this addon's windows.
- DIAG-15 (docs/smoke-tests.md:1974), blank: new since the tag. A held creature hover writes its quest once.

B11, the capture, is waived for this release (the owner, 2026-12-28: "skip perf capture for now"), so it blocks nothing.
The tooltip code changed again after that waiver. It is still to be taken: one capture by performance-§7 with item and
creature hovers, recorded with `/dev-copilot:wow-perf-analysis`. The code it has to cover:

- modules/ItemSearchTip.lua: `onTooltip` (:1403) paints through `IST.Paint` (:1351) and `paintHead` (:1286). A thin drop now
  reads as a count.
- modules/NPCSearchTip.lua: `onUnit` (:730) paints the creature block; `worthLines` (:383) writes two rows, the "about"
  mark and the reason for it.
- modules/ItemSearchModel.lua, NPCSearchModel.lua, ItemSearchTipFonts.lua and the two tip caches: the figures, sizes and
  cached lines those fills use. modules/ItemSearchVerdict.lua: `IVD.PeekJudge` (:857), the verdict read behind the badge.
- libs/LibKa0s/TooltipBlockRoles.lua (vendored): `B:Header` (:520) and `B:Gap` (:499), called on each fill. The vendored
  Verdict files changed too, and the badge rests on them.

## The owner, a decision

30 open questions change files, and the verdict stays blocked until each is answered and its work done. "Leave" is an
answer too, for every one but `BLIND:tests/test_npc_test_mode.lua`.

Behind a blocking row (B4 and B15, B13, B16):

- `STD:docs/automated-tests/README.md:evaluated by bump-version`, docs/automated-tests/README.md:22. Should the automated-test README say which commands judge the release gate today, instead of saying bump-version does it? Recommendation: Yes. The standard changed this in v2.151.0. It is one sentence in a developer doc and players see nothing.
- `IS-56`, SearchMaster.toc:75. Should a load-order comment in the addon's file list be corrected, now that another step runs before the one it calls first? (Row P1 of docs/audits/2026-12-30/05_EXECUTION_PLAN.md, rule toc-file-§5, graded Low) Recommendation: Yes. It is a comment only and players see nothing.
- `DOCS:modules/ItemSearchTabs.lua:ForeverDB names no trainer for a recipe`, modules/ItemSearchTabs.lua:38. Should a code comment that says ForeverDB names no trainer for a recipe be corrected? Recommendation: Yes. Comment only. If you say yes to LIB:ForeverDB:RecipeTaught, that work rewrites this comment anyway.
- `DOCS:core/CompatSearch.lua:the tooltip hook and TomTom`, core/CompatSearch.lua:6. Should two file header comments stop naming the tooltip hook and TomTom, which those files no longer hold? Recommendation: Yes. Comments only, and docs/module-map.md already says the same.
- `README:Keep the search indexes`, README.md:176 (code: settings/ItemSearchRows.lua:335, core/IndexStore.lua:22). Should the README say that Search Master saves its search lists between logins, and how to turn that off? Recommendation: Yes. A player who finds the larger saved file can then see what it is, and it stays out of Usage's word budget.
- `BLIND:tests/test_npc_test_mode.lua`, tests/test_npc_test_mode.lua:398. Should the loop at line 398 of tests/test_npc_test_mode.lua be rewritten so the complexity check sees every function in the file? Recommendation: Yes. It is the only thing failing the release's test gate, and no addon code changes.

The settings review:

- `SETTINGS:gap:settings/Pages.lua:page-defaults`, settings/Pages.lua:105. Should the Defaults button ask first on the three pages where it clears something you built yourself? Recommendation: Yes: typed weights and quest lists cannot be brought back, and the standard asks for this question.
- `SETTINGS:gap:settings/ItemSearchArrowRows.lua:arrow-opacity`, settings/ItemSearchArrowRows.lua:107. Should the waypoint arrow get an opacity setting? Recommendation: Yes: the arrow sits over play, and the library already has the slider.
- `SETTINGS:gap:modules/ItemSearchGrid.lua:bar-texture`, modules/ItemSearchGrid.lua:469. Should the drop chance bars use the bar texture you pick on the Skin tab? Recommendation: Yes: today that setting does nothing you can see in Search Master.
- `SETTINGS:gap:docs/settings-panel.md:fixed-by-design`, docs/settings-panel.md:1. Do you agree with the list of things that stay fixed on purpose, and should it go into the settings doc? Recommendation: Yes: documentation only.
- `SETTINGS:move:Items/Badge`, settings/ItemSearchRows.lua:219. Should the Look section of the Badge tab be split into Font and Colors? Recommendation: Yes: headings only, and it fixes the one section that is over the limit.
- `SETTINGS:move:Items/Contents`, settings/ItemSearchRows.lua:277. Should Hide completed quests join Filters and data on the Items page? Recommendation: Yes: it is a filter, and a heading over one setting is not allowed.
- `SETTINGS:move:Creatures/Contents`, settings/CreatureRows.lua:111. Should the settings for Top drops sit together on the Creatures page? Recommendation: Yes: one place for everything that shapes the drops list. Same page, so its Defaults button covers what it did.
- `SETTINGS:move:Creatures/Search Master window`, settings/CreatureRows.lua:196. Should the search box settings move from the Creatures page to the Items page, beside the other window settings? Recommendation: Yes: the window's settings are in one place, and nothing stored moves.
- `SETTINGS:words:all/defaults`, settings/RowMakers.lua:1. Should every setting's tooltip say its default value? Recommendation: Yes: tooltip text only.
- `SETTINGS:words:General/Master controls`, settings/General.lua:28. Should the Reset all settings question warn that things you added are discarded too? Recommendation: Yes: it is the wording every Ka0s addon must use.
- `SETTINGS:words:all/page-defaults`, settings/Pages.lua:41. Should the tooltips of the pages' Defaults buttons follow the shared pattern? Recommendation: Yes: text only, the same form in every Ka0s addon.
- `SETTINGS:words:Items/Item tooltip`, settings/ItemSearchRows.lua:238. Rename four things on the Item tooltip tab, and say which settings change creature tooltips too? Recommendation: Yes: names and tooltip text, and one setting that dims when it does nothing.
- `SETTINGS:words:Items/Contents`, settings/ItemSearchRows.lua:277. Should Hide completed quests stay usable while the item tooltip's Quests section is off? Recommendation: Yes: today you have to turn Quests on to change what creature tooltips show.
- `SETTINGS:words:Items/Badge`, settings/ItemSearchRows.lua:211. Rename the badge switch to Show the verdict badge? Recommendation: Yes: name only.
- `SETTINGS:words:Items/Search Master window`, settings/ItemSearchRows.lua:316. Reword two tooltips on the Items page's Search Master window tab? Recommendation: Leave is fine too: text only, and few players would notice.
- `SETTINGS:words:Items/Waypoints`, settings/ItemSearchArrowRows.lua:33. Rename Waypoint pins, and let the arrow settings use the shared library's own words? Recommendation: Yes: names and tooltip text only.
- `SETTINGS:words:Keep or Sell/Prices`, settings/ItemSearchRows.lua:134. Should the three auction settings say they need Compare with Auctionator prices? Recommendation: Yes: it explains why they are dimmed.
- `SETTINGS:words:Creatures/General`, settings/CreatureRows.lua:105. Rename Show it on the Creatures page to Show the block? Recommendation: Yes: name only, and the label then says what is shown.
- `SETTINGS:words:Creatures/Contents`, settings/CreatureRows.lua:158. Correct four settings on the Creatures page that promise something else than they do? Recommendation: Yes: names, tooltip text and dimming. What the tooltips on creatures show does not change.

The rest:

- `IS-53`, docs/automated-tests/RESULTS.md:205. Should the six largest files be split now, before this release? (Row P2 of docs/audits/2026-12-30/05_EXECUTION_PLAN.md, rule performance-§10, graded Low) Recommendation: Leave it for after this release, then split before the next feature. Two of the files draw the window and the tooltip, and moving that code now would need another in-game check.
- `LIB:ForeverDB:RecipeTaught`, modules/ItemSearchCells.lua:785. Should the Crafting tab name the trainers who teach a recipe, with their zone and a waypoint pin, now that the library can look them up? ("not now" and "never" are filed as a public GitHub issue; "leave" files nothing) Recommendation: Yes, but it need not hold this release: it is a new feature and fixes no defect. It only adds to rows that say "Trainer" today. It touches modules/ItemSearchCells.lua, ItemSearchTabs.lua, ItemSearch.lua, TestMode.lua, locales/enUS.lua, their tests and docs, needs no new icon, and adds one in-game check.
- `IS-57`, tests/test_recipe_idle.lua:100. Should two checks that measure real milliseconds be taken out of the test suite, since they can fail at random on a busy machine? (Row P5 of docs/audits/2026-12-30/05_EXECUTION_PLAN.md, rule testing-§7, graded Low) Recommendation: Yes, before the release's test run. It is a test change only and players see nothing.
- `DEBUG:missing:modules/ItemSearchKey.lua:Press`, modules/ItemSearchKey.lua:161. When a press of the Search Master or Wowhead key finds nothing, should the log name what was under the pointer? (DC-18) Recommendation: Yes. Both keys now read EllesmereUI's tracker through its private fields, so an update there would break the key silently. No line is added, and it can also wait.
- `DEBUG:missing:modules/NPCSearch.lua:finish`, modules/NPCSearch.lua:123. Should the log say whether the search indexes were built or read from the saved copy? (DC-19) Recommendation: Yes. The line is wrong since the indexes are saved between sessions; today only the diagnostics report tells them apart. No line is added.

These 2 change nothing in this repo and hold nothing back:

- `SETTINGS:words:LibKa0s/Sidegrade band`, libs/LibKa0s/VerdictSettings.lua:191. Should LibKa0s be asked to add a unit to the Sidegrade band label? Recommendation: Yes: a small report on LibKa0s; it does not hold this release.
- `DEBUG:missing:LibKa0s/ForeverDBStore.lua:check`, libs/LibKa0s/ForeverDBStore.lua:112. Should this be reported on LibKa0s: a saved index copy that cannot be used is thrown away without saying why? (DC-20) Recommendation: Yes, as a low-severity issue. A yes files a public issue on LibKa0s; nothing changes in this addon.

Also:

- The version: 2.3.0 is proposed (03_VERSION.md). `/dev-copilot:wow-release` asks for it.
- Warnings to read: W1 (14 older smoke rows, listed in 01_CHECKLIST.md), W2 (one enhancement, #1), W3 (screenshots older
  than the tooltips), W6 (IS-28, which smoke IS-38 at docs/smoke-tests.md:425 decides; IS-56 and IS-57 are asked above),
  W7 (DC-18 to DC-20, asked above).

Left out of this release by the owner on 2026-12-28: `SIM:2026-12-09:TS-8`.

## A command

- `/dev-copilot:wow-pre-release SearchMaster` again, once the answers are saved. It runs the rest:
  - `/dev-copilot:wow-apply-fixes` for `BLIND:tests/test_npc_test_mode.lua`, `IS-56`, `IS-57` and `IS-53`, where the answer is yes.
  - `/dev-copilot:wow-settings` for the settings answers and `/dev-copilot:wow-debug-coverage fix` for DC-18 and DC-19.
  - `/dev-copilot:sync-docs` for B13: modules/ItemSearchTabs.lua:38, core/CompatSearch.lua:6, core/Compat.lua:5.
  - `/dev-copilot:wow-revendor-standards` for docs/automated-tests/README.md:22 (B13).
  - `/dev-copilot:wow-readme apply` for README.md:176 (B16).
  - `/dev-copilot:wow-automated-tests release=2.3.0 commit` for B4 and B15.
- `/dev-copilot:wow-screenshot-showcase` for W3, if the owner wants new screenshots.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready.

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply` (releasing-§4 step 6), then this checklist again with `after-bump`.
