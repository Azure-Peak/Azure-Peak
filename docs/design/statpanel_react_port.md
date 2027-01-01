# Stat panel: move from raw JS to React

Checked against the code on 2027-01-01. Numbers come from a benchmark kept in `C:\tmp\statpanel-bench`.

## Verdict

Viable, and low risk if the message protocol stays the same.

- The stack is already there. tgui is React 19 on rspack and bun, and `tgui-panel` (chat) is a second React bundle loaded into a skin browser control in exactly the way the stat panel would be.
- A React panel is faster than the current one on every update path I measured, by 1.5x to 60x. It costs about 15 ms more to load, once per connect, and about 1.5 MB more JS heap.
- The server does not change. DM sends the same messages to either panel. A side-by-side switch was built and then dropped on 2027-01-01; the new panel is the only one.

## What exists today

The top right panel is a tg-style statbrowser, not the native BYOND stat panel. The native panel was replaced on 2026-04-26 (`61cde07958`) and redone in PR #7444 on 2026-06-07.

| Part | Where | Size |
|---|---|---|
| Panel script | `html/statbrowser.js`, inlined into the page by `stat_panel.initialize()` | 1029 lines, 29 KB |
| Panel style | `html/statbrowser.css` | 479 lines, 9 KB |
| Server side | `code/controllers/subsystem/statpanel.dm`, `code/__HELPERS/verbs.dm`, `client_procs.dm` (`init_verbs`, `on_stat_panel_message`) | 363 lines for the subsystem |
| Settings | Chat settings call `.output statbrowser:set_font_size` and `set_tabs_style` by function name | `tgui-panel/settings/helpers.ts` |

The script keeps its state in globals and redraws by emptying `#statcontent` and building every node again. That happens on every update of the open tab.

Update rates, from `SSstatpanels` (`wait = 4`): Round Info and Stats every 0.8 s, MC every 2 s, Tickets and the turf recheck every 4 s. Only the open tab is sent.

Messages DM sends: `init_verbs`, `add_verb_list`, `remove_verb_list`, `update_stat`, `update_stats`, `add_stats_tab`, `remove_stats_tab`, `update_mc`, `add_admin_tabs`, `remove_admin_tabs`, `update_tickets`, `update_sdql2`, `remove_sdql2`, `create_listedturf`, `update_listedturf`, `remove_listedturf`, `set_theme`, `update_split_admin_tabs`, `create_debug`.

Messages the panel sends: `Update-Verbs`, `Send-Tabs`, `Remove-Tabs`, `Reset-Tabs`, `Set-Tab`, `Stat-Help`.

## Measurements

Method: the current `statbrowser.js`, unmodified, against a React 19 prototype that handles the same messages and uses the same CSS classes and stylesheet. Both run in headless Edge, which is the engine BYOND's WebView2 uses. Each figure is script plus style plus layout for one update, median of three launches, six timed rounds per launch. Payloads are synthetic but sized from the repo: 462 verbs in 27 categories (an admin), 127 MC rows (118 subsystems), 250 turf rows with 25 icons.

| Scenario | Current | React | |
|---|---|---|---|
| Round Info update | 0.11 ms | 0.08 ms | 1.5x faster |
| Stats update | 0.10 ms | 0.04 ms | 2.3x faster |
| MC update, 127 rows, all changed | 2.07 ms | 1.30 ms | 1.6x faster |
| Update for a tab that is not open | 0.0003 ms | 0.001 ms | both nothing |
| `init_verbs`, 462 verbs | 0.61 ms | 0.06 ms | 11x faster |
| Switch tab | 0.65 ms | 0.71 ms | same |
| Verb added or removed on the open tab | 1.13 ms | 0.12 ms | 10x faster |
| Search keystroke | 0.20 ms | 0.23 ms | same |
| Turf list resent unchanged, 250 rows | 2.17 ms | 0.04 ms | 60x faster |
| Turf list, one item changed | 2.05 ms | 0.19 ms | 11x faster |

| Cost | Current | React |
|---|---|---|
| Script size | 29 KB (7 KB gzipped), inlined | 193 KB (61 KB gzipped), `react` and `react-dom` only |
| Script load, once per connect | about 1 ms | 14 to 22 ms |
| JS heap after garbage collection | 1.1 MB | 2.6 MB |
| Icon elements rebuilt per turf update | 26 of 26 | 0 of 26 |
| Topic calls to the server per `init_verbs` (18 tabs) | 46 | 18, or 1 with a batched message |

The bundle built from `tgui/packages/tgui-stat` was run through the same benchmark on 2027-01-01 and agrees with the prototype: 1.4x to 44x faster on updates, tab switch about 0.4 ms slower, 203 KB (64 KB gzipped), 7 ms to load. It was also compared with the old panel on eight scenes (Round Info, Stats, MC, verbs, search, turf, tickets on the light theme, classic tabs): visible text, links and content height are identical. One difference is deliberate: tabs that share a first letter are now in alphabetical order, where the old order depended on which was created first.

What this does not cover: paint time, the BYOND host around the WebView, real payloads, and icon loading over the BYOND resource channel. Ratios are more trustworthy than the absolute figures.

Why React wins: it changes only the nodes whose data changed, where the current script rebuilds the tab. The turf list shows it most. Today every update destroys and recreates each `<img>`; with keyed rows the image elements stay. The gain is smaller for mobs and items with many overlays, because DM issues a new appearance reference for those on every send.

The current script also produces about 45 KB of garbage per turf update. It is collected, so this is not a leak.

## The performance dispute

Three things can be said from the data.

1. Panel scripting is not a meaningful cost in either form. The worst case is about 2 ms, for an admin with MC open, every 2 s. That is a tenth of a percent of one core. A player on Round Info spends 0.1 ms every 0.8 s.
2. The choice between raw JS, React and Preact cannot produce a difference a player would feel. Preact would save most of the 15 ms load and roughly 180 KB of bundle (estimate, not built). It would not change per-update cost, and it would put a second framework in a repo where every other interface is React and `tgui-core` expects React.
3. The Preact panel is Twilight Axis PR #1164, "rewrite statbrowser to use Preact", merged 2026-06-25. It is not benchmarked here yet; see the next section.

### The Twilight Axis port

| | |
|---|---|
| PR | `Twilight-Fortress-SS13/Twilight-Axis#1164`, by SmthAwfl, opened 2026-06-12, merged 2026-06-25 |
| Upstream attempt | Azure Peak #7568, "[PORT] DOM-tree fix from Twilight Axis", opened and closed 2026-06-12. That was the first version: a hand-written node-reuse patch to `statbrowser.js` (+204/-68), not Preact |
| Why Preact | After the review comment on #7568 about reinventing React, the author announced the Preact rewrite on the TA PR on 2026-06-13 |
| Size | 13 files, +1460/-5. `ta_statpanel/ta_statpanel/index.jsx` is 783 lines, plus a 428 line stylesheet |
| Build | Its own bun project in `ta_statpanel/`, outside `tgui/`, with its own `build.ts` and a Juke target. Output is one HTML file passed to `stat_panel.initialize()` as `inline_html` |
| Protocol | Same messages as ours. `stat_tab` defaults to `"Round Info"` on the client datum |
| Also in the PR | `SSping` wait scaled from 3 s to 15 s by player count. Not related to the panel |
| Testing evidence given | "Smoke test passed, look at CD/CI" |
| Follow-ups | `b7376cb3b` "fix topic spam" (2026-06-14). #1250 fixed a double stat panel (2026-07-14). Emote panel with favourites added to it (2026-11-08) |
| Old files | `html/statbrowser.*` are still in their tree, unused |

Two points for this plan.

- Their port and this plan agree on the diagnosis (full redraw per update) and on keeping the protocol. They differ on where it lives: a separate project with a second framework and a second build, against a third entry in the existing tgui build.
- Their later ghost FPS fix, #1565 (2026-10-08, 20 to 60 FPS by their report), was `show_verb_panel = FALSE`: the engine was rebuilding the hidden native verb panel on every nearby object move. That is a cost of the native panel, not of any browser panel. We have had the same line since 2026-11-02 (`7c9c196f656`).

Ochre Valley `main` still has our `statbrowser.js` byte for byte (blob `671f4f04`).

What the data cannot say: whether leaving the native panel cost performance overall. If it did, the cost is in things a framework does not touch: one more WebView renderer per client, `SSstatpanels` and `output()` on the server, and Topic calls coming back. Tests 6 and 8 below measure those.

## Design

**Package.** New workspace package `tgui/packages/tgui-stat`, third entry in `rspack.config.ts`, output `tgui-stat.bundle.js` and `.css`. Not a route in the main `tgui` bundle, which is 2 MB and would be parsed on every connect. Not merged into `tgui-panel`, which is a different browser control.

**Dependencies.** `react`, `react-dom`, and the shared theme SCSS. Keep `tgui-core` components out of the lists (tabs, verb grid, turf rows, MC table). Plain elements keep the bundle near 200 KB; `tgui-panel` with `tgui-core`, jotai, zod and dompurify is 444 KB.

**State.** One small store with a subscription per slice (tabs, status, stats, MC, verbs, turf, tickets, SDQL2), read through `useSyncExternalStore`. An update to one slice renders only the tab that shows it. Rows are memoised and take plain strings as props. The prototype in `C:\tmp\statpanel-bench\app.jsx` is built this way and is the starting point.

**Protocol.** Unchanged for the first slice. The message handlers are the only thing that knows the wire format.

**Loading.** `/datum/asset/simple/tgui_stat` beside `tgui_panel` (both the `TGS` and the local branch in `assets/tgui.dm`), passed as `assets` to `stat_panel.initialize()`. Add the two files to the outputs in `tools/build/build.ts`.

**No switch.** Decided on 2027-01-01: the new panel replaces the old one outright, with no preference and no live swap. `html/statbrowser.js` and `html/statbrowser.html` are deleted, and the stylesheet moved to `tgui-stat/styles/statbrowser.css`. Going back means reverting the change. `/client/proc/initialize_stat_panel()` is the one place the panel is loaded, for connect and for the reload link, and it clears `statbrowser_stats_shown` and `statbrowser_admin_tabs_shown` so the tabs are announced again.

**Things the bundle must keep doing.**

| Behaviour | Why it matters |
|---|---|
| `window.set_font_size` and `window.set_tabs_style` as global functions | Chat settings call them by name through `.output` |
| Return focus to the map on mouseup and keyup, except inside the search box; run verbs on the next tick | Without it hotkeys die after a click in the panel. `tgui-panel/panelFocus.ts` does the same for chat |
| Turf rows: left, middle and right on mousedown, with shift, ctrl and alt; no context menu, no middle-click scroll | Fixed on 2026-11-28 (`2e5b633718`); easy to break again |
| Icon retry on load error, 500 ms apart, capped | Icons can arrive after the row |
| `byond://` anchors and `window.location.href` navigation | Calendar link, VV links, tickets, turf clicks |
| Ctrl and wheel does not zoom | |
| `Fix-Stat-Panel`, the 30 s load check and the reload link | Recovery path |

## Slices

One branch, one PR. The panel works after every slice.

Decided on 2027-01-01: go ahead, and keep most of the text and buttons plain and readable. Slice 5 follows that: the panel takes the skin's colours and fonts, not its ornament.

| # | Slice | What is in it | Check |
|---|---|---|---|
| 0 | Baseline (partly done) | Bench and parity harness exist in `C:\tmp\statpanel-bench`, with synthetic payloads. Still to do: a recorder for a real admin session | Replay of the recording matches a live round |
| 1 | Port (built, not yet checked in game) | `tgui/packages/tgui-stat`, bundle, asset. All tabs, same class names, the old stylesheet moved in unchanged so the look does not change. Old script and HTML deleted | Manual checklist below |
| 2 | Tests (built) | 25 handler and render tests under `bun test`. The parity replay runs in Edge from the bench folder, not in CI | CI green |
| 3 | Trial | Testmerge. Timing report in the Debug Stat Panel tab (hidden verb `Debug Stat Panel`) | Reports from at least one full round at high pop |
| 4 | Protocol | One `Set-Tabs` message instead of one Topic call per tab. Panel tells DM when it has loaded and DM resets its per-client flags. Stats sent as label and value instead of `"STR: 10"` strings. Drop `build_topbar` | Topic count in the profiler drops; reload keeps every tab |
| 5 | Look | Onto the four skins with the rest of the overhaul. Rendered preview first; fixed slots so switching skin moves nothing | Preview approved, then all skins |
| 6 | Removal (done with slice 1) | Old files deleted | Nothing references the old files |

Slices 1 to 3 change no DM message. Slice 4 changes both sides together.

## Tests

Every test produces something a person can check: a number, a diff, a screenshot or a report.

| # | Test | How | Pass |
|---|---|---|---|
| 1 | Handlers | `bun test` with happy-dom, which the workspace already preloads. Feed messages, assert tabs, open tab, and the messages sent back | All green |
| 2 | Parity | Replay one message script into the old script and the new panel. Compare tab list, visible text per tab, and outgoing messages | No diff apart from a listed set of fixed bugs |
| 3 | Recorder | Dev-only listener in the panel that saves type, payload and time for a session. Replaces the synthetic payloads in tests 2 and 4 | File replays without error |
| 4 | Benchmark | `C:\tmp\statpanel-bench`: `./build.sh`, then `./run.sh old.html a 8801` and `./run.sh react.html b 8802`. Results land in `results/` | New is at or below old on every update row. Load under 50 ms. Heap under 5 MB |
| 5 | In client, per player | Perf report in the Debug Stat Panel tab: messages handled, total and worst handling time, long tasks. Copy button | Worst update under 5 ms on a low-end machine |
| 6 | Server | BYOND profiler, old against new on a test server, normalised by RunQueue calls: `SSstatpanels` fire, `/client/Topic`, `on_stat_panel_message`, `init_verbs` | Slices 1 to 3: no change. Slice 4: fewer Topic calls |
| 7 | Manual checklist | Below | Every line, on both panels |
| 8 | Soak | Memory of the `msedgewebview2` processes at the start of a round and two hours in, old against new | Growth no worse than old |

Manual checklist for test 7:

- Click a tab, then use movement and hotkeys without clicking the map.
- Run a verb whose name has spaces. Type in the search box, then press a hotkey after leaving it.
- Turf tab: left, middle and right click an item, each with shift, ctrl and alt. Icons show for items and for mobs. Walk away and the tab closes.
- Ghost and respawn: Stats tab goes and comes back.
- Deadmin and readmin: MC and Tickets go and come back. Open an SDQL2 query.
- Gain and lose a verb while its tab is open (a spell or a RoleUnique verb).
- Change font size and tab style in chat settings. Change the panel theme.
- Use the reload link and refresh the panel; every tab returns.
- Reconnect.

## Risks

| Risk | Handling |
|---|---|
| Focus not returning to the map | Port the focus code unchanged before anything else; first line of the checklist |
| Middle and right click on turf rows | Same handlers on mousedown and contextmenu; checklist covers all nine combinations |
| A render error blanks the panel | Error boundary around each tab that shows the reload link. Keep `strict_mode` off so the tgui crash screen does not take over the panel |
| Bundle not delivered | Same asset path as the chat bundle, which is larger and already loads at connect. The 30 s check stays |
| Old WebView | Chat already needs React 19, so the panel needs nothing new |
| New bundle missed by the build or deploy | `tools/build/build.ts` outputs and both branches of `assets/tgui.dm` are the two places to add it |

## Found while reading

These are in the current panel. The port removes the first three by construction; the last two are DM and belong to slice 4.

- `init_verbs` makes about two Topic calls per tab, because every tab is announced when created and then all are announced again. It runs on login, ghosting, death, and admin and deadmin. Stat panel Topic calls are already exempt from the per-second limit (`client_procs.dm`, the `window_id != "statbrowser"` check).
- `findVerbindex` returns index 0 for the first verb, which is read as not found, so the first verb can be added twice.
- `tab_change` writes to `textContext`, so the "Loading..." fallback never shows.
- After the reload link or a refresh, a living player's Stats tab does not come back until they change mob, because `statbrowser_stats_shown` is never reset. From reading the code, not reproduced.
- `build_topbar` is sent on every initialise and nothing listens for it.

## Open decisions

1. Settled: no switch.
2. Whether slice 5 belongs in this PR or with the per-window material work.
3. Whether to keep the prototype's plain store or use jotai as `tgui-panel` does. Plain is recommended; jotai adds weight for no gain at this size.
