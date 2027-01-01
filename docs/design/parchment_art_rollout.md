# Parchment art rollout

Status: in progress. Section 0 has the current batches.
Goal: give every parchment window the character setup look, add more marginalia, and keep the art from slowing windows down.

Paths starting with `styles/`, `interfaces/` or `assets/` are under `tgui/packages/tgui/`.

Labels: **[read]** from the code or cached files. **[measured]** run on this machine. **[guess]** not checked.

## Short version

- The skin variables already reach every parchment window. `Skins.scss:48-165` sets them on the theme root. Only the rules that use them are limited to `.PreferencesMenu`.
- The shared TypeScript helpers are the cheapest lever. One edit to `inkButtonStyle` changes 57 files.
- Reopening a window normally does not reload the CSS. Inlined art is not a reopen cost today.
- Built: the art is in its own files (`assets/parchment/art_*.png`), sent by `/datum/asset/simple/parchment_art`. The bundle went from 660 KB to 355 KB. A new figure needs a line in that list. Changed art needs a new file name.
- The most visible gain is slice 1: frame, title bar, buttons and tabs on about 50 windows.

## 0. Batches by function

Replaces the order in section 5. One batch = one commit.

| Batch | Left to convert | Already done | Art ideas (public domain) |
|---|---|---|---|
| 1. Trade | None, committed | Goldface/Silverface, Brassface, ShipFulfillment, Navigator, Stockpile, Scrapper | Ship (Holmes fig. 36), merchants (Lacroix fig. 203), both in use |
| 2. Crown and treasury | None, built | StewardTrade, StewardTreasury, StewardLedger, NerveMaster, CityAssembly, DecreeSetter, TaxSetter, DucalLineage, MeisterPanel | Lacroix: mint (286) and seal of the trades of Ghent (204), both in use |
| 3. Crafting and commissions | None, committed | Crafting, Anvil, Encyclopedia, BillOfFare, Commissioner, Autosmither, TransCraft, Catalyzation | Lacroix: goldsmith (220), druggist (218), tailor (215), all in use |
| 4. Church and messages | None, committed | ChurchVendor, Zadcage, MasterOfMails, Talkstatue, Rosewall, ChurchAltar, Zadcote | Phoenix and cockatrice reused |
| 5. Character | Familiar, old popups (both parked) | LoadoutMenu (now a character setup page, committed), ClassPreview (committed), character setup, lobby panel, MigrantPanel, ItemPreview | Has its own plans |
| 6. Pastimes | None, committed | Calendar, ChessBoard | Lacroix: dice-maker (225) and ploughmen (18), both in use |
| 7. Staff | None, built | HealPanel, GameMaster, DungeonDebugPanel, DonatorManager | Frame only |

One header per window: the name goes in the title bar, in the decorative font. Drop the title inside the page unless it says something else, such as a motto. Subtitles stay.

Contracts are finished: Noticeboard, QuestScroll, MercContract, Bounty, RenegadeBoons, Chronicle.

Sources: Holmes, *Ancient and Modern Ships* (PG 33098). Lacroix, *Manners, Customs, and Dress During the Middle Ages* (PG 10940).

## 1. Inventory

### Windows on the parchment theme

`theme="parchment"` becomes one of four skins in `layouts/Layout.tsx:21-29`. Inline = count of `style={` in the main file plus its folder. "Seen" is my estimate from what the window is for. There is no usage data behind it.

| Seen | Window | Size (lines) | Inline | Notes |
|---|---|---|---|---|
| Most | NewPlayerPanel | 277 | 1 | Lobby. tgui-core `Button`s, not helpers |
| Most | MiaCraft (crafting) | 267 + RecipeBrowser 242 + RecipeRail 220 | 16 | Helpers. Left rail 180px wide |
| Most | RecipeBook (Encyclopedia) | 268 + sidebar 175 + entry 346 | 28 | Helpers, `Section`, and raw HTML from DM |
| Most | LoadoutMenu | 1199 | 56 | Has its own plan, `loadout_in_place.md` |
| Often | Noticeboard | 75 + 2567 | 245 | Helpers |
| Often | Stockpile | 544 | 39 | Helpers |
| Often | Goldface, Brassface | 181 + 3722, 263 + 523 | 294, 57 | Helpers |
| Often | MeisterPanel | 108 + 1565 | 208 | Helpers |
| Often | Chronicle | 50 + 1905 | 140 | Helpers, plus its own coloured frames (`Chronicle/shared.tsx:68-87`) |
| Often | Anvil, Autosmither | 161, 794 | 17 | Anvil shares RecipeBrowser with crafting |
| Often | QuestScroll | 577 + 1458 | 103 | Helpers |
| Often | ClassPreview, ItemPreview, FormattingHelp | 625, 55, 69 | 42 | FormattingHelp already has the full look |
| Role | StewardTrade, StewardTreasury, StewardLedger | 58 + 3718, 65 + 477, 29 + 963 | 391 | Helpers |
| Role | NerveMaster, Commissioner, MasterOfMails | 86 + 438, 122 + 1479, 142 | 191 | Helpers |
| Role | CityAssembly, DecreeSetter, TaxSetter, DucalLineage | 732, 304, 303, 160 | 122 | Helpers |
| Role | ChurchAltar, ChurchVendor, RenegadeBoons | 910, 188, 186 | 116 | Helpers |
| Role | BillOfFare, ShipFulfillment, Navigator, Scrapper | 870, 451, 271, 281 | 156 | Helpers |
| Role | Zadcote, Zadcage, Talkstatue, Rosewall | 990, 404, 486, 238 | 182 | Helpers |
| Role | MigrantPanel, MercContract, Bounty, HealPanel | 570, 192, 324, 509 | 138 | Helpers |
| Role | TransCraft, Catalyzation, Calendar, ChessBoard, ChoicesInputModal | 266, 235, 134 + 536, 1250, 188 | 145 | Helpers |
| Staff | GameMaster, DungeonDebugPanel, DonatorManager | 82 + 1518, 285, 225 | 33 | Take the frame. No figures |

### Named in the brief, but not on this theme

- **Hermes**: no theme set (`interfaces/Hermes.tsx:199,278`). It follows the player's general tgui theme.
- **ExaminePanel**: uses the viewed character's `examine_theme` (`ExaminePanel/index.tsx:47`, `examine_tgui.dm:207-220`). That is a player choice. Leave it alone.
- **ContractLedger** and **GrimoireAspectPicker**: `grimoire`, a separate look (`ContractLedger.tsx:348`, `GrimoireAspectPicker.tsx:146`).
- **Marquette**: its own black and red theme, but it uses the parchment helpers. It is the one window a helper change can break by accident.

### Old HTML still in use

- **Crafting and encyclopedia: no old windows are reachable.** Seven `show_menu` procs still call `browse()` (for example `recipes.dm:275`, `book_entry_base.dm:34`, `_anvil_recipe.dm:238`). A search finds no caller. The only live `.show_menu()` call is the triumph shop.
- **Their HTML is still live.** `generate_html` output is placed inside the encyclopedia page (`RecipeBookEntry.tsx`, `dangerouslySetInnerHTML`).
- **Waste found:** `generate_html` runs `user << browse_rsc('html/book.png')` (`book_entry_base.dm:12`, also in the crafting, brewing, alchemy, transmutation, anvil and ritual recipe files). That file is 472 KB. The encyclopedia never shows it. `ooc_wiki.dm` caches the HTML, so it happens for the first viewer of each entry, not every time.
- **Books and papers players hold:** `library/book.dm:108`, `books.dm:792`, `paper.dm:182-207`, `paperwork/rogue.dm:92` (ghosts only). Plain page over `book.png`.
- **Triumph shop:** `triumph_buy_menu.dm`.

## 2. Lifting the look into the shared theme

### Three ways a window gets its style

1. **Theme rules** in `styles/themes/_parchment_base.scss`. They style tgui-core parts: `.Button`, `.Section`, `.TitleBar`, `.Input`.
2. **Helpers** in `interfaces/common/parchment.tsx`. These are inline styles. A stylesheet cannot override them without `!important`, and they cannot have a hover state.
3. **Local inline styles.** Each window must be edited by hand. Leave most of them.

| Helper | Files | Uses |
|---|---|---|
| `inkButtonStyle` | 57 | 184 |
| `sectionHeaderStyle` | 47 | 96 |
| `cardStyle` | 48 | 93 |
| `pageStyle` | 43 | 50 |
| `tabStyle` | 17 | 50 |
| `rulerStyle` | 35 | 41 |
| `compactButtonStyle` | 17 | 39 |
| `titleStyle` | 35 | 37 |
| `subTabStyle` | 20 | 29 |
| `tocLinkStyle` | 5 | 6 |

### Safe to share

- Mixins `face`, `raised`, `sunken`, `pressed`, `plate`, `groove` (`Mixins.scss:4-39`). Move them to `styles/themes/_parchment_art.scss`. Have the old `Mixins.scss` forward them, so no other file changes.
- Variables for texture, bevel, edge, panel, page, gilt, link, engraving and marginalia (`Skins.scss:3-46`, `:77-165`). Move them to `styles/themes/parchment_art.scss`.
- The window bezel and title bar plate (`Frame.scss:3-28`). Change the selector from `.Window:has(.PreferencesMenu)` to the four theme roots.
- Keep the `--pm-` prefix. Renaming touches every character setup file and shows nothing to players.

### Must stay in character setup

- `--pm-row-label`, `--pm-row-bleed`, `--pm-verified`, `--pm-class-*`, and the virtue, vice and faith colours.
- `Icons.scss`. It swaps FontAwesome icons for sprites by icon name. Shared, it would change every `book`, `gear` and `print` icon elsewhere.
- `Popup.scss`, `Row.scss`, and the red Charcoal headings (`Skins.scss:167-171`).
- `Controls.scss` as written. Its button rule has a long exclusion list that only suits character setup. The shared version needs its own list (below).

### Traps

1. **`!important` flattens coloured buttons.** `face` and `raised` use it. The shared `.Button` rule must skip `.Button--color-*`, transparent buttons and buttons with an inline `background-color`.
2. **Marquette would turn grey.** `:root` defaults are stone (`Skins.scss:3-46`). Helpers should read new variables with the old value as fallback, such as `var(--p-button-face, var(--p-button-bg))`. Set them only for the four skins.
3. **Tabs shift when picked.** `tabStyle`, `subTabStyle` and `tocLinkStyle` go bold when active (`parchment.tsx:90,110,129`). Bold text is wider. Use one weight, and show the choice with a pressed fill and accent bar.
4. **Bevels must not change size.** Use box shadows. Keep borders at 1px, as now.
5. **The title bar and section titles lose uppercase and letter spacing** in character setup (`Frame.scss:9-14`). Doing the same everywhere is a one-time change on other windows. It is not a skin shift, but show it in the preview.
6. **`rulerStyle` is 1px tall.** A rule with an ornament needs height. Keep the total at 23px (now 8 + 1 + 14) by taking it out of the margins.
7. **`pageStyle` has no background, and rows sit on it.** Keep it smooth. No texture there.
8. **Encyclopedia entry CSS** has a hardcoded white line (`rgba(255,255,255,0.15)` in `COOK_STYLES`, `RecipeBookEntry.tsx`). It barely shows on light skins.

## 3. Asset caching

### What the bundle holds [measured]

`tgui/public/tgui.bundle.css`, built 2026-12-31 11:32.

| Part | Bytes |
|---|---|
| Whole file | 479,847 |
| Our PNG art as base64 (15 images) | 135,678 (28%) |
| Same art as PNG files | 101,493 |
| Three textures as base64 | 59,914 |
| Four marginal figures as base64 | 69,272 |
| Knotwork frame as base64 | 2,638 |
| Seven small icons as base64 | 3,854 |
| CSS without any data URIs | 307,753 |

The rest of the inlined data is SVG that was there before. The JS bundle is 1,629,057 bytes.

### What happens when a window opens

**First use of a window slot [read].** `initialize()` sends a fresh page that links `tgui.bundle.css` and `.js` (`tgui_window.dm`, `Byond.loadCss`). The browser loads and parses both.

**Second open, normal case [read].** Nothing is loaded again.
- Closing slots 1 to 5 hides the window and keeps the page alive (`can_be_suspended`, `TGUI_WINDOW_SOFT_LIMIT` 5 in `__DEFINES/tgui.dm:11`).
- `request_pooled_window` hands back that slot. `open()` skips `initialize()` when the window is ready (`tgui.dm`, `open`).
- Only a ping, the asset name lists and the window's data go out.
- The slot is shared by all interfaces. Crafting can reuse the page the Stockpile opened.

**When a page does load again [read].**
- The first time each of slots 1 to 5 is needed.
- Every open in slots 6 to 9. Those are never kept.
- After a tgui crash, a refresh or a reconnect.

**Is the file sent to the client again? [read]** Not within a connection. `client.sent_assets` skips files whose hash was already sent (`asset_transport.dm`, `send_assets`). `asset_data.json` restores that list on reconnect, except for `.js` and `.html` (`asset_cache_client.dm:14-24`).

**After restarting the game client.** BYOND keeps these files in `cache/tmpNNNN/`, and `asset_data.json` is in that same folder [read]. The web cache on this machine holds 127 requests for `asset_data.json`, each on a local port, and 404 replies [read]. So the list is probably lost with the folder and everything is sent again [guess]. BYOND may still take the files from its own `.rsc` cache [guess].

**Browser disk cache.** The local server uses a different port per session [read]. A cached copy from one session cannot match the next. I could not find the headers BYOND sends for local files, so I cannot say whether slot 2 reads the CSS from memory, disk or the local server. All three stay on the player's machine under the default transport.

### Does inlining cost anything in the page? [measured]

Headless Chrome 159, same CSS with art inlined and with art as files. Three runs each. The installed WebView2 is also version 159.

| Test | Inlined | Files |
|---|---|---|
| Parse the stylesheet, best of 15 | 2.5 to 2.7 ms | 2.1 ms |
| Style and lay out 200 textured tabs, median | 0.9 to 1.0 ms | 1.0 to 1.5 ms |
| Switch skin with 200 tabs, median | 0.5 to 0.6 ms | 0.5 to 0.7 ms |

No meaningful difference. This was not measured inside BYOND, and paint time was not measured.

### Do CSS masks load from separate files? [measured]

| Image location | Mask | Plain background |
|---|---|---|
| Same origin | Works | Works |
| Other origin, no CORS header | **Blank** | Works |
| Other origin, with CORS header | Works | Not tested |

Under the default transport everything is same origin. Cached addresses look like `http://127.0.0.1:PORT/asset.<hash>.png`, so files sit at the root [read]. `BillOfFare.tsx:243-249` already masks with a separate local image.

Fonts already work this way. The bundle asks for `/lora-regular.ttf`, and `roguefonts.dm` sends that file under its plain name.

**CDN transport is different [read].** With `ASSET_TRANSPORT webroot`, the CSS comes from the CDN, so `/lora-regular.ttf` points at the CDN root. The webroot code stores files in hash folders, not at the root. Our fonts would already fail there, and so would the art. The repo config does not turn this on. I could not see the production config.

### Options

| Option | For | Against |
|---|---|---|
| A. Keep inlining | Works now. No DM change. No late loading | Every figure adds a third more than its size to a file all windows load. Any style change sends all the art again |
| B. Separate files through the asset cache | Bundle drops to about 344 KB. New figures add nothing to it. A window only decodes what it shows | One DM asset list to keep in step. Texture can appear a moment late on the first open |
| C. CSS split per interface | Unused rules not loaded | Routes load every interface up front (`routes.tsx`, `require.context`). Parsing the whole file takes under 3 ms. Large change for no gain |

### Recommendation: B, before any new figures

The reason is growth, not reopen speed. Reopening is already cheap. Eight more figures at about 10 KB each would add over 100 KB to the file every window loads.

How:
1. New folder `assets/parchment/` for the three textures, the figures, the frame and the strips. Prefix every file `art_`.
2. In `rspack.config.ts`, add a first `oneOf` case: images in that folder are `asset/resource`. All others stay inlined.
3. New `/datum/asset/simple/parchment_art` next to `roguefonts.dm`, with `keep_local_name = TRUE`. Point it at the source files with single quotes, so a missing file fails the compile.
4. Send it in `/datum/tgui/proc/send_assets()` next to the fonts.

Notes:
- **Keep the seven small icons inlined.** They total 4 KB. `book.png` would also clash with the 472 KB `html/book.png`, which is sent under the same name.
- **Order is safe [read].** `send_assets()` finishes, including the queue flush, before the first `update` goes out. The page asks for an image only when something using it is drawn. Keep art out of rules that match an empty window.
- **Changed art needs a new file name.** The name has no hash, so a player who stays connected across an update may keep the old picture. Fonts have the same limit.
- **If production uses the CDN**, stop and use a namespaced asset with relative addresses instead (`asset_list.dm:200-245`). The CDN must send CORS headers or every figure is blank. The page already loads its CSS in CORS mode, so it probably does [guess].

### Check in game

1. Open Crafting, close it, open it again. The second open should show no texture flash.
2. Open six windows at once, close and reopen the sixth. This is the worst case.
3. In dev tools, the network list should show each `art_` file with status 200.
4. Restart the round without closing the game, then open a window again.

## 4. More marginalia

All from books already collected and already credited in `ATTRIBUTIONS.md`. Page numbers are the book's own. No nudity in anything listed. I viewed each one.

Sources: **W** = Wright, *A History of Caricature and Grotesque* (PG 44566). **V** = Vinycomb, *Fictitious & Symbolic Creatures* (PG 40825). **A** = Allen, *Celtic Art* (PG 76733).

### Figures

| Window | Figure | File | Page | Work needed |
|---|---|---|---|---|
| Crafting rail | Carpenter at his bench | W `cut093.jpg` | 141 | Boxed scene. Cut away the frame and hatching |
| Crafting, second choice | Shoemaker | W `cut094.jpg` | 141 | Same |
| Anvil, Autosmither | Salamander in flames | V `img092.jpg` | 209 | Clean |
| Encyclopedia, no entry picked | Griffin statant | V `img058.jpg` | 148 | Clean. Best large figure in the set |
| Encyclopedia library page | Fox in the pulpit | W `cut045.jpg` | 76 | Remove the wall line |
| Encyclopedia, cooking books | Baker at the oven | W `cut086.jpg` | 134 | Boxed scene |
| Bill of Fare | Ale-drawer | W `cut090.jpg` | 139 | Clean |
| Stockpile | Wine dealer with barrow | W `cut088.jpg` | 139 | Boxed scene |
| Steward windows | Gascon at his vine | W `cut116.jpg` | 179 | Clean |
| Noticeboard | Welshman with his spear | W `cut115.jpg` | 179 | Clean. Pairs with the archer in use |
| Noticeboard, second choice | Fox turned piper | W `cut005.jpg` | 6 | Clean. Egyptian source, reads less medieval |
| Chronicle | Phoenix | V `img071.jpg` | 171 | Clean |
| Chronicle, Blood Toll | Knight in the Dance of Death | W `cut132.jpg` | 217 | Fine lines. Test at 150px. Skeletons, no nudity |
| Goldface, harbour | Sea-horse | V `img118.jpg` | 270 | Clean |
| Navigator | Sea-lion | V `img121.jpg` | 275 | Clean |
| Quest scroll | Heraldic tigre | V `img083.jpg` | 190 | Clean |
| Loadout | Pegasus | V `img053.jpg` | 139 | Clean |
| Lobby panel | None | | | Too small. Frame only |
| Spare | Basilisk, opinicus, heraldic antelope | V `img041`, `img067`, `img094` | 107, 162, 213 | Clean |

Skip: W `cut072` (muddy at small size), V `img078` (a real person's bookplate), V `img114` (has lettering), W `cut104` and `cut124` (bare figures).

The fiddler in `rast/centaur.png` is only 90 x 166. It is too small to use as a large figure.

### Borders and strips

Cleaned masks are in `ornaments/rast/`.

| Use | File | Source |
|---|---|---|
| Portrait and icon frames | `plait_frame.png`, already shipped | A pp. 264, 274 |
| Headpiece under a main title | `serlio.png`, 481 x 56, 9 KB | Serlio 1551, Wikimedia Commons |
| Tailpiece, end of a page | `serlio_tail.png`, 121 x 120, 3 KB | Same |
| Divider in long pages | `spiral.png`, 437 x 251, 8 KB | A p. 288 |
| Tall side border, library page | `border107.png`, 160 x 425, 10 KB | W p. 154 |
| Alternate plaits for role windows | A `image267.jpg` | A p. 267 |
| Key pattern for smithing | A `image280b.jpg` | A p. 280 |

The Serlio pieces are not in `ATTRIBUTIONS.md` yet. Check the licence on each Commons page first. I did not.

### Placement rules

- One figure per window. Put it in a rail, a margin or an empty state. Never behind rows of text.
- It takes only spare space, as in `Navigation.scss:17-27` (`flex: 0 1 150px`). When the list is long, it shrinks away. Nothing moves.
- Colour comes from the skin. The figure is the same on all four skins in these windows. Character setup keeps one figure per skin.
- 4-bit mask, 350px on the long side at most, aim for under 12 KB.
- No text on or near the figure.

## 5. Slices

One bundled PR. Each slice is one commit that can be reviewed alone.

**Slice 1 gives the most visible gain first.** It uses art that already ships.

### Slice 0. Preview, no code

Render Crafting, Encyclopedia, Stockpile and Chronicle on all four skins: now, with the frame, with a figure. Get approval before slice 1.

### Slice 1. Shared frame, buttons and tabs

- **Files:** new `styles/themes/_parchment_art.scss` and `parchment_art.scss`, `main.scss`, `Mixins.scss`, `Skins.scss`, `Frame.scss`, `interfaces/common/parchment.tsx`.
- **What:** bezel and title bar plate on every parchment window. Raised buttons and tabs. Pressed fill and accent bar when selected. One font weight on tabs.
- **Check:** Goldface, Stockpile, HealPanel, lobby panel and Marquette on four skins. Coloured buttons keep their colour. Character setup looks the same as before.
- **Risk:** medium. It touches about 50 windows at once. Traps 1 to 5.

### Slice 2. Art as separate files

- **Files:** `rspack.config.ts`, `assets/parchment/*`, `ATTRIBUTIONS.md`, `parchment_art.scss`, `PreviewPane.scss`, new `asset_cache/assets/parchment_art.dm`, the `.dme`, `tgui.dm` (one entry in `send_assets`).
- **Check:** the four in-game checks in section 3. Bundle near 344 KB.
- **Risk:** medium. A mistake shows as missing texture, not as an error. Confirm the production transport first.

### Slice 3. Crafting and Anvil

- **Files:** new `common/Marginalia.tsx`, `common/RecipeRail.tsx`, `parchment_art.scss`, two new masks, `ATTRIBUTIONS.md`.
- **What:** sunken rail, plate group headers, one figure at the foot of the rail.
- **Check:** all categories open, search, pinned view, "Craftable only". Scrolling a long list stays smooth.
- **Risk:** low. Two windows share the file.

### Slice 4. Encyclopedia

- **Files:** `RecipeBook.tsx`, `RecipeBookSidebar.tsx`, `RecipeBookEntry.tsx`, `parchment_art.scss`, masks. DM: drop the unused `book.png` sends from the recipe `generate_html` procs.
- **What:** headpiece on the library page, griffin while no entry is picked, sunken sidebar, fixed white line in entries. All text stays as written.
- **Check:** a food entry, a stew, an anvil recipe, a guide with tables, links between entries. Physical recipe books open the same window.
- **Risk:** low to medium. Entry HTML comes from many DM files. `transmutation_recipe_base.dm` has two sends, so check each before removing it.

### Slice 5. Section headers, rules and cards

- **Files:** `common/parchment.tsx`, `parchment_art.scss`.
- **What:** engraved section headers, ornament on `rulerStyle`, soft inset on `cardStyle`. Same heights as now.
- **Check:** Noticeboard, MeisterPanel, StewardTrade. These use the most cards.
- **Risk:** medium. Wide reach. It can get busy, so preview it alone.

### Slice 6. Noticeboard, Stockpile, Chronicle

- **Files:** those three windows, masks.
- **What:** one figure each. Chronicle keeps its coloured frames.
- **Check:** each tab at default size and at a small size.
- **Risk:** low.

### Slice 7. Role windows

- **Files:** Goldface, Navigator, BillOfFare, Steward windows, QuestScroll.
- **What:** one figure each, only where there is spare space.
- **Risk:** low. Drop any that look crowded.

### Slice 8. Old HTML, optional

- Delete the seven uncalled `show_menu` procs.
- Books and papers to a parchment window. Player-written text and languages make this a feature of its own. Plan it separately.

Loadout, Familiar preferences and the old character setup popups have their own plans in this folder. They should start after slice 1, so they use the shared parts.

## Open questions

1. Does production use the CDN transport (`ASSET_TRANSPORT webroot`)? This decides how slice 2 is built.
2. Same figure on all four skins in game windows, or one per skin as in character setup? This plan assumes the same one.
3. Should Hermes move to the parchment theme? Players with another tgui theme would see it change.
4. Is the Dance of Death acceptable on the Blood Toll tab, or too grim?
5. Do staff windows get the frame? This plan says yes, because leaving them out needs extra rules.

## Not verified

- Nothing was run in game. No BYOND timing was measured.
- How BYOND's local server sets cache headers.
- Whether BYOND avoids sending files again after a client restart.
- Which windows players open most.
- Licence pages for the Serlio ornaments.
