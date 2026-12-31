# Debug — Ka0s Search Master

## The console

LibKa0s-DebugLog-1.0's console (`core/DebugLogSetup.lua`). `/sm debug` toggles the window;
`/sm debug on` and `/sm debug off` turn logging on and off. The flag is session-only
(`NS.State.debug`, off at every login and `/reload`, never saved) and independent of the window, so a
bug can be reproduced with the console closed and read afterwards. Lines are tag-first:
`[Set]` (the write seam; a color as its hex and alpha, a list joined, a long map as its count, DC-6), `[Init]` (the optional addons found, below), `[Test]` (test mode), `[SEARCH]` (ForeverDB's load and ForeverDB_Full's, the window's typed search step by step: typed, searched, the matches painted, once per change of the line,
the item facts' counts, the default key, the profession window's learner), `[TIP]` (the creature tooltip's icon room,
once per new font: `tip icon room: asked <W>, drawn <w>, now asking <W'> (font <face> <size>)`, FU-IS-GAP2: the
spacer escape asked W units drawn w units wide on the tooltip's probe, so W' is asked; see
`modules/ItemSearchTipIcons.lua`; and the hovers that wrote no block, below), `[Init]` (a dispatcher
handler that raised), `[Migrate]`, `[Bus]`, `[Skin]` (the first-run skin picker, below), the verdict engine's own lines (through `host.debug`),
plus the library's own `[Cmd]`, `[Cfg]`, `[Launcher]` and `[Lifecycle]` lines.

## Why nothing happened

`core/DebugTrace.lua` (`NS.Trace`, the debug coverage check of 2026-12-28) writes the lines that explain a flow
that ended in nothing. Each is gated on debug logging and written on change, so a held hover adds none.

- **A hover with no block:** `[TIP] item block not written: <why>` and `[TIP] creature block not written:
  <why>`, one line when the reason changes; a written block resets it. The reasons: the tooltip switched
  off, ForeverDB not loaded yet, not installed or failed, comparison tooltips off, Shift only on with no
  Shift held, creature blocks off, the chosen modifier not held. A comparison tooltip keeps a line of its
  own. A player, a pet or a tooltip with no item is no refusal.
- **A refusal chat alone carried:** `[SEARCH] <who> refused: <why>` for the two keys, the window's show and
  toggle, `/sm search`, `/sm npc` and a Wowhead link: the window switched off, the addon disabled, a
  performance capture running, or test data. The slash gate's own refusals are the library's `[Cmd]` lines.
- **What the window's right pane shows:** `[SEARCH] detail: item 990101, tab drops, 12 of 40 rows, filters
  narrowed`, or why it is empty: `detail: item 990102, nothing known (ForeverDB loaded)`, `detail: nothing
  picked (ForeverDB loading)`. `the creature indexes are building` ends a creature's line until they are in.
- **Work combat holds:** `[SEARCH] held for combat: <what>`, once a hold, and `[SEARCH] combat over: <what>
  goes on` at its end, for the ForeverDB load, the ForeverDB_Full load, the creature
  index and the default keys. A hold with no second line was dropped (the addon was disabled meanwhile).
- **Learned recipes removed:** `[SEARCH] learned recipes: 3 dropped, now in the shipped table`, at most once
  a session, held until logging is turned on. Nothing when none goes.
- **A merchant or profession window not read:** `[SEARCH] vendor prices: held for combat`, `combat over, the
  held visit runs`, `the held visit was dropped (the merchant closed in combat)`, `not read (recording is
  off)`, and the same for `profession window:`. On change only: an unchanged visit writes nothing.
- **An error the verdict engine raised:** `[SEARCH] verdict: the judge raised for item 990101: <error>`, once
  per distinct error; the item shows no badge.
- **A quest's objectives in your log:** `[SEARCH] quest 990204 objectives: 1 (GetQuestObjectives)`, how many
  and which client read answered. Once per quest, and again only when either changes (DC-17), so a creature
  tooltip held through quest log events adds none.
- **A waypoint click:** one line, `[SEARCH] waypoint: <place> at map 9901, shown by TomTom` (or `Search
  Master's arrow`, or `chat only`), or `waypoint not set: <why>`. A point TomTom refused says so.
- **A key press that finds nothing (DC-18):** the key's `[TIMING]` line ends with what was under the pointer,
  `act=close, nothing known under the pointer (frame EUI_CustomQuestTracker.Row3, EllesmereUI tracker shown)`,
  on both keys: the frame's debug name, `frame unnamed`, `a forbidden frame` or `no frame`, and whether
  EllesmereUI's quest tracker is on screen. A tracker's own frame here, over a quest, says that an update
  renamed the fields the quest is read from. No line of its own.
- **How the search indexes came in (DC-19):** `[SEARCH] search indexes ready: 7 from the saved copy, 0 built
  (<n> steps this session)`, once a build, with `, 2 kept` after `built` when ForeverDB_Full came in and
  changed nothing in two of them.
- **The skin picker that opens on its own (DC-21):** when a profile that has not closed it is loaded, at login
  or after a profile change or reset, one line: `[Skin] picker shown: this profile has not closed it yet`,
  above the `[Test] test mode on` it starts, `[Skin] picker not shown: in combat`, or `[Skin] picker waiting
  behind another addon's`. A login's line is held until logging is turned on. Nothing for a profile that has
  closed the picker, and none for `/sm skin`, which the library's own lines cover.
- **The optional addons:** `[Init] optional addons: ForeverDB yes, ForeverDB_Full no, Auctionator yes, TomTom
  no, Pawn no`, once a session, when logging is first turned on.

## Timing lines

`core/DebugTiming.lua` (NS-DBG-1) writes `[TIMING]` lines while debug logging is on (`/sm debug on`),
and nothing at all while it is off:

- **A creature hover:** `creature hover <id>: <ms> ms (facts(cold|cached) …, lines …, paint …,
  badge Nx …, collect(Judge) Nx …) heap <+MB> drops=<n>`. The two counters are the per-drop verdict
  badges and the "do you still need it" checks inside the hover. A cold hover (the creature's facts
  built in it) adds `cold facts: item info N reads (M not loaded), K skipped` (FU-IS-FLOOD): N client
  item info reads the facts made (each a `GetItemInfo`), M of them on an item the client had not loaded
  (on WoW Forever each such read makes the client load the item and fire `GET_ITEM_INFO_RECEIVED`, which
  every addon listening handles: M should be 0), and K drops whose info was left unread because the
  client had not loaded them, or cannot say without loading (no `C_Item.IsItemDataCachedByID`), their
  worth priced from ForeverDB's `iprice` instead. The session's first block also adds `first block: item
  info N reads M asks, …`: the block's own lines' reads (its badges and Still need), not the facts'.
- **An item hover (FU-IS-STUT2):** `item hover <id>: <ms> ms (facts …, verdict …, lines …, paint …)
  heap <+MB> recipes ready before the hover yes|no, gear snapshot taken here yes|no, lines=<n>, first
  block on this tooltip yes|no`. `recipes ready … no` means the hover built (or finished) the recipe
  index in its frame, the library's sync fallback; `gear snapshot taken here yes` that the verdict's lazy
  gear read ran in it (the first gear item judged, LibKa0s#108); `first block on this tooltip yes` that
  the tooltip had never carried an item or creature block, so the client made its first lines' fonts.
- **The answer on the hover lines (DC-10):** the item line ends with the badge's verdict and why,
  `verdict=Auction (1200c after cut, vendor 300c)`, `verdict=Keep (<its reasons>)` or `verdict=none (the
  badge is off)`; the creature line carries `worth=192c per kill, 40 priced drops` after its drops,
  then `, rough: 89% on thin drops` when over half of it rests on drops seen on few corpses (`vendor worth
  rough` when that is the vendor's figure alone).
- **A held hover writes one line (DC-14):** the client refills a tooltip many times a second, so after a
  subject's first line on a tooltip a refill writes only when it took 16 ms or more, or when its answer
  (the lines written, the verdict, the drops, the worth) changed. Clearing the console lets the next
  refill write again.
- **The first blocks' next frames (FU-IS-STUT2):** after the session's first item block and first
  creature block, `first item block: the next frames <ms>, <ms> ms (Search Master work meanwhile: <what>,
  …; heap <+/-MB>)` and the same with `first creature block`, whatever the frames' length (the long-frame
  line below needs 100 ms). Two frames, since the watch may run in the hover's own frame first; the work
  is every timing line or note Search Master wrote meanwhile (`none` when it did nothing). A long frame
  with `none`, or with only small work, is the client's (its first layout of the block, a font size it
  rasterizes for the first time) or another addon's tooltip hook.
- **The collector step after a cold creature hover (FU-IS-STUT2):** `gc step after a cold creature
  hover: <ms> ms, heap <+/-MB>`, on the frame after the hover; a long frame after it names `gc step
  (<ms> ms)` as the last Search Master work.
- **The idle recipe build (FU-IS-STUT1):** `ItemSearch-recipes: <n> steps, <ms> ms of steps in all,
  largest step <ms> ms` when LibKa0s-Recipes-1.0's index finishes at the idle moment (the stepper's own
  line), and `ItemSearch-recipes step <n>: <ms> ms (over the 5 ms budget)` for a step past twice it.
  None prints when something else built the index first (a hover, or `/sm diagnostics`' recipe count).
- **The Wowhead key:** `wowhead key: <ms> ms (decide …) act=<item|npc|quest>=<id>`, or `act=none`
  over nothing, with what was there (DC-18, above). `decide` is the read of what is under the pointer (modules/Wowhead.lua, WH.Hovered).
- **The Search Master key:** `key press: <ms> ms (decide …) act=<show|quest|creature> <item|quest|creature>=<id>`,
  or `act=<close|open>` with nothing under the pointer and what was there (DC-18, above). The
  window's own line follows: `window show <kind> <id>` or `window open`, with its `ForeverDB_Full`,
  `ForeverDB` and `paint` parts. The `paint` part carries its own parts in brackets (NS-DBG-2), in
  the order they ran: `panel` (the title, the verdict panel and the back and forward buttons),
  `matches` (the left pane's lists), then for a creature or a quest `facts` (the creature's facts,
  `NP.CreatureFacts`, with the show's first badges in it, which the `badge Nx` counter also gives
  alone), `subject` (its name and line), `rows` (the shown tab's rows built: IS13-8 builds the other tabs' on their selection; the related groups are read on the next frame, kept per creature for the session), `header` (Worth per kill,
  Nearest spawn), `tabs`, `sort` (the tab's view sorted and filtered), `section` (its header) and
  `table` (`ISG.PaintTable`, the rows in view), or for an item `rows` (its facts and rows) and `table` (its header and table); then
  `footer`, and `rest` for what none of them covers. A creature's reopen without badge work places
  its time this way.
- **The loads:** `ForeverDB load: <ms> ms, heap <+MB>`; `ForeverDB_Full load: <ms> ms, heap <+MB>`;
  then `after Full: caches emptied + repaint <ms> ms`.
- **The window's creature badges (NS-FIX-8, NS-FIX-9):** the `window show npc <id>` line's `badge Nx`
  counts only the badges its own frame worked out (at most 20, and none past 5 ms of them). After the
  show only the rows on screen get theirs (the rows painted just off screen wait until they scroll on),
  and each pass over them ends with `badges in view: creature
  <id>: <n> badges in <f> frames, <ms> ms (facts …, read …, judge …, rest …), largest frame <ms> ms`.
  The parts say where a badge's time goes: `facts` is Search Master's facts for the item (its
  vendors from ForeverDB's `ItemVendors` since NS-FIX-14, its quests and crafting), `read` the verdict engine's client read (`ReadFacts`: the item info, the
  tooltip scan and Pawn's score), `judge` the engine's judge (`JudgeFacts`), and `rest` the item info
  and the verdict itself. While the Drops tab is sorted by Badge the rest are filled at about half the
  real time (NS-FIX-13), and the fill ends with `badge fill: creature <id>: <n> badges in <f> frames
  over <s> s, <ms> ms in all, <ms> ms a frame (facts …, read …, judge …, rest …), largest frame <ms>
  ms`: the seconds from its first frame to its end, then Search Master's own time. NS-FIX-8's `badge steps:`
  line is gone with its stepper. Both lines end with `<n> not loaded by the client` (NS-FIX-10): the
  drops on screen the client had no item data for, which read `...` and are asked for once a window
  show instead of being judged into a Hold. When those items come in, `badge items in: creature <id>:
  <n> pending on screen handed back to the badge pass` (one line a frame of arrivals) and a new
  `badges in view:` line follow. A `not loaded` count that never comes back as `badge items in`
  while the rows stay on screen means the client never answered the request. A creature tooltip's `collect(Judge) Nx` is at most 12 (Still need's
  bound) and 0 for a drop already judged since the verdict's last change.
- **The stepped index build:** any step clearly over the 5 ms budget, past twice it (LibKa0s-Stepper-1.0's
  OVER_FACTOR, FU-IS-STEPLOG): `index step <n>: <ms> ms (over the 5 ms budget)`; a step a hair over 5 ms
  is the budget met and writes nothing. On finishing
  `index build: <steps> steps, <ms> ms of steps in all, largest step <ms> ms` (`<steps>` counts every
  step this session). Once a build has finished, nothing steps again unless ForeverDB_Full comes in
  (NS-FIX-9), and the first step of any later run is always logged, however cheap: `index step <n>
  after the build: <ms> ms (a rebuild)` once when Full's rebuild starts, or `(nothing to build)` for a
  stray step that should not have run (NS-FIX-9 review; before it, a cheap step reached only a later
  long frame's "last Search Master work"). Before that fix every window show, and every recipe learned or vendor price recorded,
  took one empty step to learn there was nothing to build. That empty step is the "index step 335
  (0.0 ms)" the owner's 2026-12-19 log named some 45 s after a build of 331 steps: it was not a
  rebuild, and it cost nothing itself.
- **Long frames:** every frame over 100 ms reads `long frame: <ms> ms (last Search Master work: <what>,
  <ms> ms before the frame ended, heap <+/-MB>)`. The heap figure is the Lua heap's move from the frame
  before to this one, and a drop of 1 MB or more adds `: the collector ran`, so a garbage collection
  pause reads apart from the client's own layout or render (NS-FIX-9). A long frame whose Search Master
  work is small belongs to another addon, to the client, or to the collector. The watch runs only while
  debug logging is on and the addon is running: a disable or a performance capture stops it, and the
  stand-up starts it again (IS-47).

## The diagnostics report

Two forms and no third: `/sm diagnostics` and `/sm debug diagnostics`, plus the console title bar's
Diagnostics link. All three run `NS.DebugLog:RunDiagnostics()`.

- It runs while the addon is disabled.
- It turns debug logging on for the session first when it is off (the addon keeps the default; it
  never calls `SetEnabled` around the run).
- It **appends** to the console, after whatever trace is already there, and never clears it, so one
  Copy carries the trace and the report.
- It stays under the library's line cap and per-list caps; a capped report ends with a `truncated` line.

The library writes both markers (with the brand `Ka0s Search Master`), the identity header (client
build, locale, debug flag, combat reads, the LibKa0s minors, the `[Init]` summary) and a guard per
section. This addon writes the sections, in `modules/Diagnostics.lua`:

| Section | Lines |
|---|---|
| `identity` | stored and code schema version, the profile, `enabled` and stood-down, the latch's holds |
| `settings` | every setting that differs from its default, plus `enabled`, `skin.source`, `skin.skin` always |
| `state` | whether the window is shown, test mode is on, the window is locked and it is folded to its title bar (`window.minimized`); what it shows (DC-13): its subject, the tab, the search box's words and tab, and the filters in force; or "stood down: runtime state released" |
| `search` | ForeverDB's state for Search Master (never a load), its fail reason, a first-use ask waiting for the next frame and the combat wait; ForeverDB_Full's state, the policy and what its load cost; the recipe table's build; the price store's entries against its cap (`PRICE_CAP`) and the learned-recipe count, each read as stored (no store created or pruned); the Search Master key and the Wowhead key (as the hint writes them) and whether each one-time default was tried here |
| `creatures` | NPC Search (ItemSearch#10): whether an index build ended this session (`prepared`), how many creatures, related groups and quest views NPC Search keeps; the stepper (NS-FIX-3: `creature stepper: armed waitingForCombat steps runs pending`, `pending` the library's word that some index is not built for the tables read now); then one line per reverse index the library builds (`creature index <name>: built ms kb rows origin steps how`, from LibKa0s-ForeverDB-1.0's `IndexStatus`, which builds nothing; `how` is `built`, `kept` when ForeverDB_Full came in and changed nothing in it, or `saved` when it was read from the saved copy; above them `index store: keep entries`, whether Keep the search indexes is on and how many top-level keys the saved table holds; a stepped build's `ms` and `kb` are the sums of its steps), or one line saying the payload has no `IndexStatus` |
| `integrations` | the launcher; the verdict engine (LibKa0s-Verdict-1.0 or absent), the scorer configured and in use; Auctionator by presence and TomTom by its folder name (LibKa0s-WaypointArrow-1.0's `TomTomLoaded`) and Pawn by the global the engine reads |
| `skin` | the skin engine's minor, the stored and the applied choice |
| `rejected` | the events `SafeRegisterEvent` refused this session |

The report reads state only. It registers no event, takes no hold, starts no timer, calls no
protected function and is safe in combat. It does not read other addons' data or the chat log.
