# Automated test results

<!-- Regenerated whole by tests/_kit/run-automated-tests.sh on every run. -->
<!-- This file is OVERWRITTEN IN PLACE — the git history of this one path is the trend line. -->
<!-- Everything here is generated EXCEPT the watch list's Disposition column. -->

One row per run. The frozen evidence for each is in the dated folder beside this file;
the analysis of a given run is its `ANALYSIS.md`.

**`lint` and `tests` gate the run and gate the commit** (`testing-§4`).
**`perf` and `complexity` never fail a run and never block a commit** — they are recorded,
read and compared, not thresholded (`performance-§9`, `performance-§10`).

**The tag is gated on all four suites at `pass`, plus zero functions above CCN 15**
(`automated-tests-§3`, *The release gate*), evaluated by `/dev-copilot:bump-version` from the
`manifest.json` the release run writes — not by this script, whose exit code is unchanged.

A `skip` is a suite that did not run at all. It is never a pass, and at the release gate it is
**NOT EVALUATED** rather than passed: install the tool and re-run. A `—` is a suite that was
not selected, which is a different fact again.

The **Tests** cell reads `passed/skipped/total`.

**Commit** is the short sha the run measured and **Tree** is whether that tree was clean at the
time. Both are read from git by the runner; neither is ever typed. A **dirty** row measured bytes
that no sha can bring back, so it is kept as an experiment honestly labeled rather than dropped —
and a release record is refused outright on a dirty tree, so no release row can be one.

A row reading `unknown` in both cells was recorded before the runner emitted them. That is what
the record holds about those runs — it is not `clean`, and it is not reconstructed from git
archaeology, for the same reason a skip is never a pass (`automated-tests-§4`).

| Run | Commit | Tree | Version | Lint w/e | Files | Tests | Perf | NLOC | Funcs | Avg NLOC | Avg CCN | Max CCN | CCN warn | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [`20270101-041142`](20270101-041142/) | `0fa5c36` | clean | 2.2.0 → 2.3.0 | 0/0 | 160 | 1081/1/1082 | pass (budgets 82/82) | 41764 | 5414 | 7.2 | 2.7 | 15 | 0 | **green** |
| [`20261226-134324`](20261226-134324/) | `1dc579f` | clean | 3.0.0 → 2.2.0 | 0/0 | 156 | 982/1/983 | pass (budgets 82/82) | 38925 | 5029 | 7.2 | 2.7 | 15 | 0 | **green** |
| [`20261226-120630`](20261226-120630/) | `370eb26` | clean | 2.1.0 → 3.0.0 | 0/0 | 156 | 982/1/983 | pass (budgets 82/82) | 38925 | 5029 | 7.2 | 2.7 | 15 | 0 | **green** |
| [`20261217-221938`](20261217-221938/) | `cb5be58` | clean | 2.0.0 → 2.1.0 | 0/0 | 111 | 593/1/594 | pass | 22732 | 3067 | 6.8 | 2.6 | 15 | 0 | **green** |
| [`20261210-233442`](20261210-233442/) | `4257667` | clean | 0.1.0 → 2.0.0 | 0/0 | 105 | 552/1/553 | pass | 21411 | 2915 | 6.7 | 2.6 | 15 | 0 | **green** |
| [`20261210-023109`](20261210-023109/) | `27c0aac` | clean | 0.1.0 | 0/0 | 105 | 551/1/552 | pass | 21388 | 2911 | 6.7 | 2.6 | 15 | 0 | **green** |
| [`20261209-220459`](20261209-220459/) | `1c83666` | clean | 0.1.0 | 0/0 | 105 | 550/1/551 | pass | 21366 | 2909 | 6.7 | 2.6 | 15 | 0 | **green** |
| [`20261209-191216`](20261209-191216/) | `1efb0ef` | clean | 0.1.0 | 0/0 | 105 | 549/1/550 | pass | 21309 | 2895 | 6.7 | 2.6 | 21 | 1 | **green** |
| [`20261128-015157`](20261128-015157/) | `da73c74` | clean | 0.1.0 | 0/0 | 99 | 445/3/448 | pass | 19840 | 2588 | 7.0 | 2.6 | 15 | 0 | **green** |
| [`20261128-003221`](20261128-003221/) | `fba9863` | clean | 0.1.0 → 0.1.0 | 0/0 | 43 | 129/3/132 | pass | 2688 | 493 | 4.2 | 1.9 | 12 | 0 | **green** |

## Test suite

**1082 cases** — 1081 passed, 0 failed, 1 skipped. The generated inventory
[`20270101-041142/test-cases.md`](20270101-041142/test-cases.md) is the authority on which cases existed at this run;
`docs/test-cases.md` is that same list at HEAD.

Moved **983 → 1082** since the previous run.

**1 case(s) reported a `skip`.** A skip is counted in the total and never in `passed`, and at
the release gate it is NOT EVALUATED rather than passed (`automated-tests-§3`).

## Lint

**0 warnings / 0 errors over 160 files** (`luacheck .`).

Read that figure with its scope attached: `.luacheckrc` excludes 6 path(s) from it — `libs/`, `docs/audits/`, `docs/reviews/`, `docs/revendor/`, `_dev/`, `tests/_kit/` —
so nothing under them is in the count above. A `0/0` that never moves is partly a statement about
what was never looked at, which is why the exclusions are NAMED here on every run rather than left
to whoever thinks to open `.luacheckrc`.

## Perf

**17 scenarios** from `tests/perf.lua`; the measurements are in
[`20270101-041142/perf.json`](20270101-041142/perf.json).

| `scenario` | `iters` | `ms/iter` | `api/iter` | `bytes/iter` |
|---|---|---|---|---|
| `windowRenderOff` | 1000 | 0.03110 | 8.0 | 2552.6 |
| `windowRenderOn` | 1000 | 0.02942 | 10.0 | 2552.9 |
| `settingsRead` | 10000 | 0.00055 | 0.0 | 0.0 |
| `itemSearchTipCold` | 1000 | 0.40409 | 0.0 | 32161.7 |
| `itemSearchTipWarm` | 1000 | 0.26460 | 0.0 | 11016.7 |
| `tooltipFillOnly` | 1000 | 0.00432 | 0.0 | 544.7 |
| `npcIndexBuild` | 200 | 0.08500 | 0.0 | 38142.9 |
| `npcIndexStep` | 200 | 0.12170 | 0.0 | 39547.6 |
| `npcTipCold` | 1000 | 0.48860 | 0.0 | 12520.3 |
| `npcTipWarm` | 1000 | 0.27783 | 0.0 | 9504.7 |
| `npcTipFillOnly` | 1000 | 0.01285 | 0.0 | 544.6 |
| `npcWindowShowMany` | 50 | 20.59010 | 0.0 | 582481.9 |
| `npcWindowShowWorld` | 50 | 9.82088 | 0.0 | 392839.9 |
| `npcWindowShowWorldAll` | 50 | 16.56152 | 0.0 | 950884.0 |
| `npcWindowShowRelated` | 50 | 0.56728 | 0.0 | 70738.9 |
| `npcWindowShowRelatedFew` | 50 | 0.59714 | 0.0 | 70763.8 |
| `itemSearchTipAsk` | 1000 | 0.02045 | 0.0 | 0.6 |

**Frame budgets: 82 of 82 checks within budget** (`performance-§13`; the kit's
`perf_budget.lua`: ms against the budget times the machine factor, the other figures against
their ceilings).

| Check | Kind | Result | Figures |
|---|---|---|---|
| `isFirstOpen` | open | ok | `ms=5.883/100 bytes=3861077/3948000 api=651/671 rows=0/0 fdbLoads=0/0 frames=110/112` |
| `isLoadFrame1` | frame | ok | `ms=0.178/32 bytes=12864/17900 api=22/24 rows=0/0 fdbLoads=1/1 frames=1/1` |
| `isLandedFrame` | frame | ok | `ms=0.127/32 bytes=8270/9300 api=45/47 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `isFullLoadFrame` | frame | ok | `ms=0.031/32 bytes=4104/5000 api=17/20 rows=0/0 fdbLoads=1/1 frames=0/0` |
| `isRepaint` | repaint | ok | `ms=1.023/32 bytes=82182/95900 api=70/70 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `isClose` | frame | ok | `ms=0.016/32 bytes=736/800 api=0/0 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `isReopen` | frame | ok | `ms=1.072/32 bytes=82221/96000 api=70/70 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `isApplySettings` | repaint | ok | `ms=0.665/32 bytes=82781/96600 api=70/70 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `searchTwoLetters` | repaint | ok | `ms=11.856/32 bytes=4419950/4894900 api=930/1037 rows=55/57 fdbLoads=0/0 frames=50/60` |
| `matchSort` | repaint | ok | `ms=1.212/32 bytes=143759/151500 api=170/176 rows=55/57 fdbLoads=0/0 frames=0/0` |
| `searchTabSwitch` | transition | ok | `ms=0.901/32 bytes=173375/180300 api=96/97 rows=6/6 fdbLoads=0/0 frames=2/2` |
| `searchKeystroke` | frame | ok | `ms=6.859/32 bytes=712518/715600 api=180/181 rows=55/55 fdbLoads=0/0 frames=0/0` |
| `searchTabLater` | frame | ok | `ms=0.340/32 bytes=26496/27100 api=13/14 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `searchClearMark` | frame | ok | `ms=0.867/32 bytes=83323/93000 api=79/79 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `foldDown` | transition | ok | `ms=0.106/32 bytes=2402/2500 api=2/3 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `unfoldPendingSearch` | transition | ok | `ms=0.089/32 bytes=4116/4200 api=4/4 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `unfoldSearchFrame` | frame | ok | `ms=6.132/32 bytes=712492/735000 api=180/181 rows=55/57 fdbLoads=0/0 frames=0/0` |
| `itemShowCold` | transition | ok | `ms=0.922/32 bytes=107608/119900 api=83/84 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemShowWarm` | transition | ok | `ms=0.822/32 bytes=92929/107100 api=77/78 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemTab_drops` | transition | ok | `ms=0.569/32 bytes=57325/57900 api=65/66 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemTab_gathered` | transition | ok | `ms=0.560/32 bytes=57325/57900 api=65/66 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemTab_vendors` | transition | ok | `ms=0.586/32 bytes=87482/89800 api=60/60 rows=2/2 fdbLoads=0/0 frames=1/1` |
| `itemTab_quests` | transition | ok | `ms=0.652/32 bytes=71058/73000 api=56/61 rows=1/1 fdbLoads=0/0 frames=1/1` |
| `itemTab_crafting` | transition | ok | `ms=0.551/32 bytes=57339/57900 api=65/66 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemTab_skinned` | transition | ok | `ms=0.549/32 bytes=57325/57900 api=65/66 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemSort` | repaint | ok | `ms=0.550/32 bytes=66859/68000 api=65/66 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemFilter` | repaint | ok | `ms=0.505/32 bytes=56873/57500 api=65/66 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `itemReset` | repaint | ok | `ms=0.551/32 bytes=59370/60000 api=65/66 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `npcShowCold` | transition | ok | `ms=7.200/32 bytes=1408711/1658800 api=881/907 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `npcShowWarm` | transition | ok | `ms=4.297/32 bytes=883327/1009600 api=371/382 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `npcTab_npcDrops` | transition | ok | `ms=1.574/32 bytes=143561/147600 api=185/189 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `npcTab_npcQuests` | transition | ok | `ms=0.959/32 bytes=120730/126900 api=75/76 rows=2/2 fdbLoads=0/0 frames=1/1` |
| `npcTab_npcWhere` | transition | ok | `ms=0.685/32 bytes=77043/83400 api=58/59 rows=1/1 fdbLoads=0/0 frames=1/1` |
| `npcTab_npcRelated` | transition | ok | `ms=0.956/32 bytes=91920/98700 api=62/63 rows=2/2 fdbLoads=0/0 frames=1/1` |
| `npcTab_npcSells` | transition | ok | `ms=0.720/32 bytes=76318/77200 api=67/67 rows=2/2 fdbLoads=0/0 frames=1/1` |
| `npcTab_npcTrains` | transition | ok | `ms=0.520/32 bytes=60098/61700 api=52/54 rows=2/2 fdbLoads=0/0 frames=1/1` |
| `npcTab_npcSkins` | transition | ok | `ms=0.788/32 bytes=78696/85200 api=68/70 rows=1/1 fdbLoads=0/0 frames=1/1` |
| `npcRelatedRead` | frame | ok | `ms=0.625/32 bytes=54156/60300 api=27/31 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `npcSort` | repaint | ok | `ms=1.492/32 bytes=142087/149700 api=186/190 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `npcFilter` | repaint | ok | `ms=1.633/32 bytes=141507/149100 api=187/191 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `npcWorldFlip` | transition | ok | `ms=3.548/32 bytes=812197/920400 api=213/218 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `questShow` | transition | ok | `ms=0.918/32 bytes=89722/90800 api=59/60 rows=3/3 fdbLoads=0/0 frames=1/1` |
| `questTab_questPeople` | transition | ok | `ms=0.558/32 bytes=42094/43500 api=50/50 rows=3/3 fdbLoads=0/0 frames=0/0` |
| `questTab_questObjectives` | transition | ok | `ms=0.620/32 bytes=67708/73800 api=60/60 rows=2/2 fdbLoads=0/0 frames=1/1` |
| `questTab_questRewards` | transition | ok | `ms=0.839/32 bytes=54947/56000 api=56/57 rows=5/5 fdbLoads=0/0 frames=0/0` |
| `historyBack` | transition | ok | `ms=3.983/32 bytes=817742/924500 api=214/219 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `historyForward` | transition | ok | `ms=3.527/32 bytes=811639/921300 api=214/222 rows=28/28 fdbLoads=0/0 frames=0/0` |
| `wowheadFirstOpen` | open | ok | `ms=0.579/100 bytes=123660/131900 api=33/34 rows=0/0 fdbLoads=0/0 frames=10/11` |
| `reportDiagnostics` | frame | ok | `ms=1.669/32 bytes=330429/336700 api=138/138 frames=18/18 lines=53/53` |
| `reportList` | frame | ok | `ms=0.557/32 bytes=79011/80600 api=0/0 frames=0/0 lines=128/128` |
| `testModeStart` | frame | ok | `ms=5.577/32 bytes=1308536/3897900 api=550/1007 rows=72/73 fdbLoads=0/0 frames=4/43` |
| `testModeEnd` | frame | ok | `ms=0.042/32 bytes=1480/2600 api=0/2 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `settingsItemSearchFirst` | open | ok | `ms=0.915/100 bytes=407097/415300 api=10/11 frames=7/7 widgets=30/30` |
| `settingsContentsTab` | transition | ok | `ms=1.781/32 bytes=1117557/1447100 api=38/38 frames=21/21 widgets=85/94` |
| `settingsSectionOrderRepaint` | repaint | ok | `ms=1.464/32 bytes=810395/953400 api=1/1 binds=6/6 built=0/0 frames=0/0 widgets=79/94` |
| `settingsWaypointsTab` | transition | ok | `ms=1.515/32 bytes=652390/708200 api=31/32 frames=0/0 widgets=64/64` |
| `settingsCreaturesFirst` | open | ok | `ms=0.463/100 bytes=234326/239100 api=5/7 frames=3/4 widgets=12/12` |
| `settingsCreaturesTab` | transition | ok | `ms=1.966/32 bytes=811160/823700 api=46/46 frames=26/26 widgets=48/48` |
| `settingsCreatureSectionsRepaint` | repaint | ok | `ms=0.846/32 bytes=397257/404400 api=1/1 binds=8/8 built=0/0 frames=0/0 widgets=40/40` |
| `npcIndexStep` | step | ok | `ms=5.285/10 bytes=3483869/3635400 api=5000/5185 rows=0/0 steps=48/48 fdbLoads=0/0 frames=0/0` |
| `npcBadgesInView` | step | ok | `ms=1.380/10 bytes=178500/230600 api=343/496 rows=9/12 steps=1/2 fdbLoads=0/0 frames=0/0` |
| `npcBadgeFill` | step | ok | `ms=1.405/10 bytes=2826180/2970600 api=7030/7694 rows=32/32 steps=199/234 fdbLoads=0/0 frames=0/0` |
| `tipHoverLoadFrame` | frame | ok | `ms=0.707/32 bytes=11888/16900 api=18/20 rows=0/0 fdbLoads=1/1 frames=1/1` |
| `npcHoverCold` | frame | ok | `ms=3.682/32 bytes=750122/862757 api=470/480 rows=0/0 fdbLoads=0/0 frames=3/3` |
| `npcHoverWarm` | frame | ok | `ms=0.292/32 bytes=5279/5920 api=2/2 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `npcHoverCommonCold` | frame | ok | `ms=1.001/32 bytes=176382/178700 api=33/34 rows=0/0 fdbLoads=0/0 frames=1/1` |
| `npcHoverCommonWarm` | frame | ok | `ms=0.231/32 bytes=3871/4100 api=2/2 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `npcHoverNeedCold` | frame | ok | `ms=5.519/32 bytes=850456/867200 api=742/758 rows=0/0 fdbLoads=0/0 frames=3/3` |
| `npcHoverNeedWarm` | frame | ok | `ms=0.277/32 bytes=5279/5500 api=2/2 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `npcHoverToysCold` | frame | ok | `ms=6.362/32 bytes=850456/867200 api=742/758 rows=0/0 fdbLoads=0/0 frames=3/3` |
| `npcHoverToysWarm` | frame | ok | `ms=0.292/32 bytes=5279/5500 api=2/2 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `npcHoverColdAuction` | frame | ok | `ms=4.836/32 bytes=763463/875700 api=472/485 rows=0/0 fdbLoads=0/0 frames=3/3` |
| `npcHoverIconsFirst` | frame | ok | `ms=9.684/32 bytes=3933732/4096700 api=301/302 rows=0/0 fdbLoads=0/0 frames=7/7` |
| `npcHoverIconsCold` | frame | ok | `ms=3.688/32 bytes=632770/753100 api=270/277 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `npcHoverIconsWarm` | frame | ok | `ms=0.459/32 bytes=8255/9526 api=2/2 rows=0/0 fdbLoads=0/0 frames=0/0` |
| `itemHoverFirst` | frame | ok | `ms=7.767/32 bytes=3313655/3363600 api=38/38 rows=0/0 fdbLoads=0/0 frames=2/2` |
| `recipeIndexStep` | step | ok | `ms=5.069/10 bytes=3138609/3187800 api=8 steps=2 frames=1/1` |
| `itemHoverFirstIdle` | frame | ok | `ms=0.899/32 bytes=178293/181400 api=31/32 rows=0/0 fdbLoads=0/0 frames=1/1` |
| `npcHoverIconsFirstIdle` | frame | ok | `ms=3.918/32 bytes=796660/930700 api=294/301 rows=0/0 fdbLoads=0/0 frames=6/6` |
| `itemShowColdMany` | transition | ok | `ms=13.684/32 bytes=6700226/6796100 api=1378/1405 rows=28/28 fdbLoads=0/0 frames=85/86` |
| `itemShowColdMixed` | transition | ok | `ms=6.240/32 bytes=1032162/1051300 api=280/286 rows=28/28 fdbLoads=0/0 frames=1/1` |
| `itemTabFirstBuild` | transition | ok | `ms=3.587/32 bytes=561399/573000 api=53/55 rows=28/28 fdbLoads=0/0 frames=1/1` |

`perf` never fails a run and never blocks a commit — it is recorded, read and compared, not
thresholded (`performance-§9`). It does gate the **tag** (`automated-tests-§3`).

## Complexity watch list

Current as of [`20270101-041142`](20270101-041142/) — **this run's measurement, not its diff.** Max CCN **15** across 5414
functions, **0** of them warned on; 13 file(s) in the 1000–1500 band and 0 over the 1500 cap
(`layout-§1`).

Every row below is generated from this run's own `lizard` output. **The `Disposition` column is
the one authored cell in this file** (`automated-tests-§4`, *the one boundary*): it is carried
forward verbatim while its entry is unchanged, and left **blank** when the entry is new — a blank
cell is this file saying something crossed and nobody has ruled on it yet.

### Functions `lizard` warned on

| Function | CCN | Location | Disposition |
|---|---|---|---|

None.

### Files by `layout-§1` band

| Band | File | LOC | Disposition |
|---|---|---|---|
| 1000–1500 (on notice) | `core/CompatSearch.lua` | 1077 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 980 → 1077, the one quest resolver for the map log and both trackers (SM-20A, SM-20B) and the trace of a key press that found nothing (DC-18). Many short guarded client reads, not tangle. No peel now; if it reaches 1250, peel the quest-under-the-pointer reads (`climb`, `blockQuest`, `ellesmereQuest`, `Compat.QuestOfFrame`) into a file of their own |
| 1000–1500 (on notice) | `locales/enUS.lua` | 1006 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 987 → 1006, the wording of this release's new and regrouped settings (SET-04 and its group) and the chance text (SM-21B). Accepted: a flat table of strings with no logic; it grows with the text a player reads |
| 1000–1500 (on notice) | `modules/ItemSearchCells.lua` | 1041 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 981 → 1041, the trainer's row for a recipe (2b37ece) and drops shown as counts (SM-21B). One builder per list, not tangle. No peel now; if it reaches 1250, peel the drop and gathering rows into a file of their own |
| 1000–1500 (on notice) | `modules/ItemSearchModel.lua` | 1236 | accepted — the pure model as it moved from Drop Watcher; split by concern if it reaches 1250. Carried forward at the 2.1.0 release run (`20261217-221938`): 1117 → 1198 (IS-9's quest relations), under its trigger; second release run in the band (2.0.0, 2.1.0). **Trigger fired at the 3.0.0 release run (`20261226-120630`)**: 1198 → 1307 (NPC search's quest and source reads, IS15/IS16), past the 1250 that was to split it by concern; third release run in the band (2.0.0, 2.1.0, 3.0.0). The split (the quest relations out of the source reads) is owed before the next feature lands in it, or a tracked deviation ID (anti-pattern #53) **1307 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. **Tracked as IS-53** (`docs/audits/2026-12-28`; owner: tusharsaxena, ruled 2026-12-28): no split before the release after 2.2.0; owed before the next feature in this file: the quest relations out of the model, into a file of their own. At the 2.3.0 release run (`20270101-041142`): 1307 → 1236, down because the source rows and gathering kinds moved to LibKa0s (SM-144), and back under its 1250. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `modules/ItemSearchTip.lua` | 1482 | peeled — the badge pill moved to `modules/ItemSearchTipBadge.lua`; 1281 → 1291 from PF-IS-01's bracket note; split by concern if it reaches 1400. Carried forward at the 2.1.0 release run (`20261217-221938`): 1291 → 1305 (IS-7 heading icons, IS-9 quest lines), under its trigger; second release run in the band (2.0.0, 2.1.0). **Trigger fired at the 3.0.0 release run (`20261226-120630`)**: 1305 → 1452 (the library line roles IR-IS-T5, the heading gaps FU-IS-HEADGAP*, the icon rooms FU-IS-GAP*), past its 1400, 48 under the cap; third release run in the band. Split owed next: peel the line paint (`paintLine`, `addLine`, `sizeLine` and the claim helpers) into `modules/ItemSearchTipPaint.lua` before anything else lands here **1452 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. **Tracked as IS-53** (`docs/audits/2026-12-28`; owner: tusharsaxena, ruled 2026-12-28): no split before the release after 2.2.0; owed before the next feature in this file: the line paint (`paintLine`, `addLine`, `sizeLine` and the claim helpers) into `modules/ItemSearchTipPaint.lua`, the first of the five; it stood at 1497 lines on 2026-12-28. At the 2.3.0 release run (`20270101-041142`): 1452 → 1482, the shared block header (3c19604) and the small gap (d8ea6a7); 18 under the cap. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `modules/ItemSearchVerdict.lua` | 1090 | Newly crossed at the 3.0.0 release run (`20261226-120630`) (959 at 2.1.0-release): the verdict engine gained the recipe, pet, mount and toy judgments for Still need (IS16-1, IS-TOY-2) and the worth-per-kill match (FU-IS-WORTH); rules, not tangle. No peel now; if it reaches 1250, peel the collectible judgments into `modules/ItemSearchVerdictCollect.lua` **1087 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. At the 2.3.0 release run (`20270101-041142`): 1087 → 1090, under its trigger |
| 1000–1500 (on notice) | `modules/ItemSearchWindow.lua` | 1434 | **trigger fired at the 2.1.0 release run (`20261217-221938`)**: 1156 → 1357 (the fold MIN-IS +160, the fade FF-2, the folded marker FF-3, the grip lock R8B-GRIP), past the 1250 that was to split the right pane. The split is owed before the next release; second release run in the band (2.0.0, 2.1.0). Still owed at the 3.0.0 release run (`20261226-120630`): 1357 → 1436 (the search tabs IR-IS-W2, the browser subjects NS-IS-03), 64 under the cap, the right-pane split not done; third release run in the band. It must land before the next feature in this file **1436 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. **Tracked as IS-53** (`docs/audits/2026-12-28`; owner: tusharsaxena, ruled 2026-12-28): no split before the release after 2.2.0; owed before the next feature in this file: the right pane into a file of its own. At the 2.3.0 release run (`20270101-041142`): 1436 → 1434; 66 under the cap. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `modules/NPCSearchModel.lua` | 1267 | New at the 3.0.0 release run (`20261226-120630`) (the file is new since 2.1.0, NS-IS-01): the pure creature model, quests, drops, worth, vendor, trainer and related groups; the 3.0.0 complexity fix (370eb26) split its long functions into helpers. On notice; if it reaches 1400, peel the related groups and the quest statics into `modules/NPCSearchModelRelated.lua` **1217 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. At the 2.3.0 release run (`20270101-041142`): 1217 → 1267, thin drops counted closer to a typical rate (SM-21A) and the two worths (a742331); under its trigger |
| 1000–1500 (on notice) | `tests/test_item_search.lua` | 1031 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 997 → 1031, the thin-drop cases (SM-21A) less what moved to the library (SM-144). Case count, not tangle. Split by its own section headings (client reads, load, learner) if it reaches 1250 |
| 1000–1500 (on notice) | `tests/test_item_search_tip.lua` | 1311 | accepted — case count, not tangle; split by concern (badge, block, ask) if it reaches 1400. Carried forward at the 2.1.0 release run (`20261217-221938`): 1194 → 1271 (IS-9's quest-line cases), under its trigger; in the band since the 2.0.0 release run, so not newly crossed; second release run in the band (2.0.0, 2.1.0). Carried forward at the 3.0.0 release run (`20261226-120630`): 1271 → 1286, under its trigger; third release run in the band: owed a split or a tracked deviation ID (anti-pattern #53) **1286 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. **Tracked as IS-53** (`docs/audits/2026-12-28`; owner: tusharsaxena, ruled 2026-12-28): no split before the release after 2.2.0; owed before the next feature in this file: the cases by concern (badge, block, ask). At the 2.3.0 release run (`20270101-041142`): 1286 → 1311. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `tests/test_item_search_verdict.lua` | 1001 | Newly crossed at the 2.3.0 release run (`20270101-041142`): 971 → 1001, one case that no verdict debug line is built while logging is off (8a2c663). Case count, not tangle. Split the breakdown and event cases out if it reaches 1250 |
| 1000–1500 (on notice) | `tests/test_item_search_window.lua` | 1485 | accepted — case count, not tangle. Carried forward at the 2.1.0 release run (`20261217-221938`): 1249 → 1250; second release run in the band (2.0.0, 2.1.0). Still no split trigger of its own. Carried forward at the 3.0.0 release run (`20261226-120630`): 1250 → 1455 (the search tabs, the subjects and the lazy tabs), 45 under the cap; third release run in the band. Split by concern (search tabs, subjects, layout) before it gains more cases **1455 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. **Tracked as IS-53** (`docs/audits/2026-12-28`; owner: tusharsaxena, ruled 2026-12-28): no split before the release after 2.2.0; owed before the next feature in this file: the cases by concern (search tabs, subjects, layout). At the 2.3.0 release run (`20270101-041142`): 1455 → 1485; 15 under the cap, the closest of all. The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |
| 1000–1500 (on notice) | `tests/test_npc_search_tip.lua` | 1433 | New at the 3.0.0 release run (`20261226-120630`) (the file is new since 2.1.0, NS-IS-02): the creature tooltip's cases; case count, not tangle. Split by section (drops, quests, In your log, Still need) if it reaches 1400 **1288 unchanged at the 2.2.0 release run `20261226-134324`**: the 3.0.0 release re-versioned to 2.2.0 on the owner's ruling, with no code change since `20261226-120630`, so this disposition and any count it carries stand as written above. At the 2.3.0 release run (`20270101-041142`): 1288 → 1433, the worth section, the counts and the header's cases; **its trigger of 1400 fired**. The sixth file of **IS-53** since the audit of 2026-12-30 (`docs/audits/2026-12-30`; owner: tusharsaxena). The owner answered `leave` to IS-53 for this release on 2026-12-31: the split comes after 2.3.0, before the next feature |

`lizard` counts every `and`/`or` short-circuit as a decision, so in Lua a run of
`t.k = rec.k or D.k` defaulting lines scores high with no visible branching at all: a large CCN
here usually means *this function defaults or guards a lot of fields* rather than *this function
is tangled*, and the two want different fixes (`performance-§10`).

