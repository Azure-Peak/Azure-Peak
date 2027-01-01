# Loadout in place

Built and committed on 2026-12-31 (`d8db0dc04d`). The sections below are the original plan, and "now" in them means before that change.

**Decisions**
1. Picks apply at once. The header's Save writes to disk. No Confirm button.
2. Editor panel on the right.
3. Personal donator item names may be in `loadout.json`, with a "restricted" mark and no ckeys.
4. The button says "Revert". The "until you close this window" note is unchanged.
5. "Selected First" and "Compact" are gone.

**Different from the plan**
- Mass colour paints the whole outfit. The old window painted only the items in the open category or search.
- Clicking a category clears the search.
- Items that no longer fit the budget are dimmed.
- Deleting a saved loadout asks on the button, not in an alert window.

Paths: `PM/` is `tgui/packages/tgui/interfaces/PreferencesMenu/`, `CS/` is `code/modules/client/character_setup/`.

**[Read]** = seen in code. **[Measured]** = from your live profiles. **[Estimate]** = from a script that parsed the DM files. **[Guess]** = not confirmed.

Superseded in part by `character_preview_dressup.md`: if the dressed preview is approved, this page keeps a preview at the top of its right-hand panel.

## Recommendation

- Loadout becomes a sidebar page, full width, without the preview pane.
- Item data moves to its own JSON asset, `loadout.json`. Only the player's picks go through `ui_data`, and only while the page is open.
- `/datum/loadout_menu` stays as a helper behind preferences. It stops being a window.
- Picks apply to the character in memory at once, like every other page. The header's Save writes them to disk. The current deep copy becomes a snapshot, so a page button can still throw away only the loadout edits.
- Editing moves from rows that open inside the list to a fixed panel on the right, so nothing jumps when an item is picked.

## How it works now

**Opening** [Read]
- `PM/shell/Rail.tsx:49` sends `open_loadout`. `CS/act/character_creator/identity.dm:264` focuses an open Loadout window or makes a new `/datum/loadout_menu`.
- This is the only way in. Nothing else in the repo opens it.
- `New()` deep-copies `prefs.gear_list` and reads the saved library from the savefile (`loadout_menu.dm:34-40`).

**Data** [Read]
- Static data is the full item list, rebuilt for each open (`:62-102`). Donator-only items the player cannot use are filtered out here (`:114-119`).
- `ui_data` holds picks, totals, brush colour, undo flag and saved loadout names (`:242-297`).
- The budget is 10 points plus the donator bonus of 5 or 10. The Triumph discount is 3 or 6 (`roguetown.dm:586-589`).
- Every item costs at least 1 point, so 20 picks is the most anyone can have.

**Finishing** [Read]
- `confirm` puts the copy into `prefs.gear_list`, saves the whole character to disk and closes the window (`:448-454`). This also saves unsaved edits from other pages.
- Closing the window any other way drops the edits.
- The library saves to the savefile straight away. It is per account, 10 slots.

**Two existing bugs the move should fix** [Read]
- Header Undo (`CS/act/character_creator.dm:57`) reloads the character but does not close the Loadout window. A later Confirm puts the old picks back.
- `random_character()` calls `close_subwindows()` without a user (`preferences_randomization.dm:6`), and that proc returns early without one (`CS/helpers.dm:39`). An open Loadout window survives and can overwrite the new character.

## Where the lag comes from

**It is not the server** [Measured]

| Work | Cost | Source |
|---|---|---|
| Building the item list | 6 to 8 ms per open, about 470 items | Nov 20, 24 and 28 profiles |
| Everything server-side for an open | about 17 ms at most | Nov 28: 66 opens |
| `/datum/loadout_menu/ui_data` | 0.06 ms | Nov 28 |
| Mannequin render | 35 to 46 ms, **not run** by opening Loadout | same profiles |
| `save_character` on Confirm | about 8 ms | Nov 28 |

- Opening Loadout never renders the mannequin. `open_loadout` returns `FALSE`, so `CS/act.dm` skips the preview.
- The 190 ms in the older notes was for a dressed mannequin, in code removed in February. It does not apply here.
- These profiles are from November. They predate the saved library and today's changes.

**What is left is the player's client**
1. **A second browser window.** [Read] Character setup already holds one TGUI window. Loadout takes another from the pool. If none is warm, BYOND creates a browser and loads the full interface: 1.6 MB of JS and 480 KB of CSS (`tgui.dm:98-108`). On Nov 28, 14% of all TGUI opens were cold. Loadout is often the player's second window, so it is probably cold more often. [Guess]
2. **The item list.** About 250 KB of encoded text, sent on every open. [Estimate]
3. **Item icons.** Each is a separate request to the BYOND client, up to three per item. Until today every icon in the loaded rows was requested at once. Commit `4db970260c` made them load only when visible, so player reports may predate that.

I could not tell which of the three players feel. Slice 1 includes a quick test.

**What moving in place changes**

| Better | Worse |
|---|---|
| No second window, so cause 1 goes away | Character setup's `ui_data` is bigger: about 1.8 ms per build against 0.06 ms |
| The item list is sent once per session, not per open | Character setup sends every update twice (below) |
| The native preview is unmounted while the page is open | About 200 KB more is sent the first time character setup opens |

Icon cost stays the same.

**The double update** [Read]: `CS/act.dm:11` calls `ShowChoices`, which sends an update. It then returns true, so `tgui.dm:404` sends another. Loadout is click-heavy, so its acts should be handled before `ShowChoices` and send one update. Fixing it for every page is a good separate change.

## State

### Where the logic lives

| Option | For | Against |
|---|---|---|
| **A. Keep `/datum/loadout_menu` behind preferences** | Budget, donator, colour, library and undo code stays unchanged. Small diff | One more object to keep in step with the character |
| B. Merge into preferences acts | One less object | Rewrites about 300 working lines for no player benefit |

**Pick A.** `prefs.loadout_menu` is made when the page is first used.
- It must hold `prefs`, not `client`. Preferences outlive a reconnect, so a stored client would go stale.
- Acts get a `loadout_` prefix. No names clash today, but `confirm`, `paint` and `set_color` are too general for the shared menu.

### Draft or apply at once

| Option | Result |
|---|---|
| **A. Apply at once, header Save writes to disk** | Same as every other page. Leaving the page loses nothing |
| B. Draft with a Confirm button | A player picks items, moves to Sheet, presses Save, and the picks are silently lost |
| C. Draft that header Save also confirms | Works, but closing without Save keeps other pages' edits and drops the loadout |

**Pick A.** The visible change: Confirm used to save to disk, and now the player must press Save. Without Save, picks still count for the current round, because spawning reads `prefs.gear_list` from memory (`special_traits.dm:51`).

### What each action does

| Action | Result |
|---|---|
| Leave the page | Picks stay |
| Header Save | Writes the character and takes a new snapshot |
| Header Undo | Reloads the character, including the loadout. New snapshot, mass colour undo cleared |
| Page "revert" button | Restores only the loadout from the snapshot |
| Change slot, randomise | New character's loadout, new snapshot, mass colour undo cleared |
| Close the window | Picks stay in memory, unsaved, like other pages |
| Load a saved loadout | Replaces the picks. Dropped items are listed in chat, as now |
| Save or delete a saved loadout | Writes at once, as now. Header Undo does not touch it |

## Where the data lives

| Data | Place | Size |
|---|---|---|
| All items: name, description, category, cost, channels, icon layers | New `/datum/asset/json/loadout` | 272 KB as sent today, about 204 KB with icon paths listed once [Estimate, 768 items] |
| Which restricted items this player may use | `ui_data`, page open only | Under 1 KB for most players |
| Picks, totals, budget, tier, brush, undo, library names | `ui_data`, page open only | 1 to 3 KB typical. About 40 KB if 20 items all have full-length descriptions |

- **Separate from `preferences.json`.** That file is fetched and parsed on every open of character setup (`PM/index.tsx:30`). `loadout.json` is fetched on the first visit to the page.
- It still has to be listed in `ui_assets`, so it is sent to everyone who opens character setup, once per session.
- **Personal donator items** would be in a file every client receives. The asset must not contain ckeys, only a "restricted" mark. The page hides anything not in the player's list, and the server still checks with `can_use_item`. The names are already public in the repo, but this is a change. See question 3.
- The `ui_data` part is gated by subtab, the same way Classes is (`CS/data/character_creator.dm:8`).
- Building the asset at boot also moves the one-off icon lookups for about 47 files from the first open to boot. Expected to be small. [Guess]
- `Fancy Coat` and `Gift - Brimmed Hat` are each defined twice. Lookup is by name, so only one of each has ever been available. Not part of this work. [Estimate from script]

## Layout

The window is 1000px. After padding and the 128px sidebar, 848px is left. The page goes in `FULL_WIDTH` (`PM/tabs/CharacterCreator.tsx:15`), which hides the preview pane. The preview does not show loadout items today, so nothing is lost.

```
+--------+-----------------------------------------------------------+
| Name   | Budget 7/10   Triumphs 2/14   Donator +5     [Revert]     |
|        +-----------+-----------------------------+-----------------+
| Sheet  | Saved     | [Search items...          ] | YOUR OUTFIT     |
| Virtues| All    7  +-----------------------------+  Cloak    [x]   |
|#Loadout| ---       | ico Name            1pt  v  | #Hat      [x]   |
| Famil. | #Hats  2  |     two lines of desc       |  Ring     [x]   |
|        | Cloaks 1  | ico Name            1pt     +-----------------+
| Appear.| Shirts    |     two lines of desc       | HAT             |
| Marking| Pants     | ico Name        1pt 3tri    | Color    [] x   |
|        | Shoes     |     two lines of desc       | Detail   [] x   |
| ...    | ...       |                             | Name     ...    |
|        |           |                             | Description     |
|        |           |                             | [            ]  |
|        |           |                             +-----------------+
|        |           |                             | MASS COLOR      |
+--------+-----------+-----------------------------+-----------------+
  128        ~128              ~470                      232
```

- **Right panel, 232px**, the same width as the preview pane it replaces. Top: picked items. Middle: editor for the chosen one. Bottom: mass colour.
- **Fixed row height.** Descriptions are cut at two lines, with the full text in a tooltip. The longest is 623 characters.
- **Nothing moves on a pick.** Today the editor opens inside the list and pushes rows down. The right panel keeps all three blocks at a fixed height and scrolls inside them.
- Clicking a list row still adds or removes the item. Clicking an outfit row opens its editor.
- "Selected First" and "Compact" are no longer needed once the outfit list exists. "Preview Text" stays, in the editor.
- Saved Loadouts replaces the item list when chosen, as now.

**Reuse**

| Need | Use |
|---|---|
| Categories | `NavButton variant="rail"` in a sunken list, like the estate list in `Politics.tsx`. 14 entries do not fit in one `NavStrip` |
| Colours, name | `PrefRow.Color`, `PrefRow.Field` |
| Description | A plain `TextArea`, saved on blur as now |
| Search | `useSearch`: name first, then description. Today it searches names only |
| Long lists and icons | `useIncrementalLimit` and `useSeen` |
| Clear all, delete saved | `Button.Confirm` instead of an alert window |

Look: rows are smooth and striped, grain only on headers and buttons, a picked row uses the pressed fill and accent bar. The colour picker stays a separate window, as on the other pages.

Two of the authors' notes need a decision, because they mention things that go away: "until you close this window", and the Confirm button.

## Risks

1. **Text saved to the wrong character.** The name and description boxes keep local text from when they were first drawn (`LoadoutMenu.tsx:420`). In place, Undo or a slot change can happen while they are on screen, and the next blur would write old text to the new character. Key them by slot, item and a revision number.
2. **Removed-item memory crosses characters.** `useRemovedMemory` (`:811`) treats a slot change as "everything was removed" and would offer one character's colours to another. Key it by slot too.
3. **Colour picker left open.** The act waits for the picker. If the slot changes meanwhile, the result must be dropped. Check the slot and item again after the wait.
4. **Players forget Save.** They are used to Confirm saving. See question 1.
5. **Slow typing in search.** `searchItems` cleans up every description on each key press. This list is around 470 items or more. Memoise it, and measure.
6. **Over-budget loadouts.** A former donator can keep more points than allowed. Neither the menu nor spawning rechecks it. This stays as it is.
7. **Subtab string.** The DM define must match the TSX value exactly, quotes included, like `PREFERENCE_SUBTAB_CLASS`. Otherwise the page gets no data.

## Slices

One PR, one commit each. The old window keeps working until slice 5.

| # | Slice | Files | Test in game |
|---|---|---|---|
| 0 | Rendered preview in all four skins, for approval | None in the repo | You approve the layout |
| 1 | DM data: `loadout.json`, helper on preferences, gated `ui_data` | `loadout_menu.dm`, `CS/constant_data.dm` or a new file beside it, `CS/ui_interaction.dm`, `CS/data/character_creator.dm`, `__DEFINES/preferences.dm` | Old window unchanged. **Lag test:** open Loadout, close it, open it again. If only the first open hitches, the cold window is the cause |
| 2 | DM acts: `loadout_` prefix, single update, snapshot, reset on save, load, slot change and randomise | `loadout_menu.dm`, `CS/act.dm`, `CS/helpers.dm`, `preferences_savefile.dm`, `preferences_randomization.dm` | Old window still picks, colours, confirms and loads |
| 3 | Page: categories, search, list, budget, outfit list. Temporary second sidebar row | New `PM/tabs/CharacterCreator/subtabs/Loadout.tsx`, `CharacterCreator.tsx`, `Rail.tsx`, `data.ts`, new `Loadout.scss` and its index line | Pick to the limit, search a word found only in a description, check nothing shifts on any skin |
| 4 | Editor, mass colour and undo, saved loadouts | Same page, split into `subtabs/Loadout/` | Colour, name and describe an item. Change slot while typing. Undo while typing. Leave the colour picker open and change slot |
| 5 | Remove the old window: `LoadoutMenu.tsx`, `open_loadout`, the `ui_*` procs, the check in `close_subwindows`, the temporary row | Those files, `CS/_README.md` | Spawn with coloured, renamed and Triumph items. Test as non-donator, tier 1, tier 2 and admin |

Review 2 hardest. It decides when picks are kept or lost.

## Questions

1. Apply picks at once and rely on the header's Save, or keep a Confirm button that also saves to disk? Recommended: apply at once.
2. Is the right-hand editor panel fine in place of rows that open inside the list?
3. Personal donator items: may their names sit in a file every client receives, with no ckeys and hidden on the page? If not, those items go in `ui_data` for their owners only.
4. What should the revert button say, and how should the "until you close this window" note read?
5. Drop "Selected First" and "Compact"?

## Left out on purpose

- **Showing the loadout on the mannequin.** Every change would cost at least the 35 to 46 ms render, plus dressing. The older warning still holds: `SSwardrobe.load_outfits()` registers outfit item types for reuse, so dyed preview items must be deleted, not recycled.
- The double update on other pages.
- Turning the colour picker into something in place.

## Not verified

- Nothing was run in game, and client-side cost was not measured.
- Which client cause players notice.
- Item counts and sizes come from a script, not from the server. The live count, about 470 per player, is from November.
- Whether `loadout.json` noticeably slows the first open of character setup on a slow connection.
