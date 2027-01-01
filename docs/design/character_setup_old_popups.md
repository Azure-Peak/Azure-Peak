# Character setup: remaining old popups

Read on branch `character-setup` at 3af45c7283. Nothing was compiled or run, so everything here comes from reading code. Guesses are marked as guesses.

Method: every `act()` name sent by `PreferencesMenu/**` matched against every act handled in `character_setup/act/**`, then every dialog call those handlers reach, including `customizer/**`.

Short paths used below:

- `act/` is `code/modules/client/character_setup/act/`, and `cc/` is `act/character_creator/`
- `cust/` is `code/modules/client/customizer/`
- `pm/` is `tgui/packages/tgui/interfaces/PreferencesMenu/`

**Status 2026-12-31:** slices 1 and 2 are committed (8477ac069f). Slice 3 is dropped: the separate colour picker stays, and working TGUI windows don't need to move into the page. Bugs 1, 2, 3, 7 and 8 were already fixed in earlier commits. Bug 5 is fixed. Bug 4 is patched in the old capture window (Shift+F-keys, arrows, Enter, Tab, Delete, Backspace); Shift with punctuation and numpad operators are now fixed too, in the same window. The marking preset asks once, with the warning in the list prompt. The smaller bugs are fixed except the `random_character` call. Triumphs (item 12) is left alone because PR #10571 reworks it. The PQ window (item 11) is now a separate TGUI window in `reference_window.dm`, which also holds the Formatting Help window; the CURSES and Commends links are admin-only buttons, and the lists they open are still HTML. Also fixed: reordering favourite slots wasn't saved. The headshot prompts were replaced outright, with no fallback. Slices 4 to 6 should be reconsidered with that in mind.

## Counts

34 dialog calls can still be reached from the menu.

| Kind | Reachable | Unreachable from this UI |
|---|---|---|
| `tgui_color_picker` | 18 | 0 |
| `tgui_input_list` / `_text` / `_number` | 6 | 37 |
| `tgui_alert` | 4 | 0 |
| Native `alert()` | 2 | 0 |
| `tgalert()` (old HTML) | 1 | 0 |
| Raw HTML window | 3 (keybind capture, PQ, triumphs) | 2 (class help, triumph shop) |

The 37 are the "no `value` sent, open the old prompt" fallbacks kept by slice 2. Every current row sends `value`, so none of them open.

Loadout (`cc/identity.dm:264`) and Familiar preferences (`cc/identity.dm:191`) are planned separately and not counted.

## Inventory: migrate

| # | Item | Player clicks | What appears now | Shared? | Target | Effort | Risk |
|---|---|---|---|---|---|---|---|
| 1 | 18 colour pickers (list below) | Any colour row or swatch | Separate 700px `ColorPickerModal` window | Picker is game-wide. These calls are ours | Inline popover on the row | Medium | Medium |
| 2 | Keybind capture, `act/keybinds.dm:35` | Any key on Keybinds | Raw HTML window with a script | No | Capture inside the clicked key slot | Medium | Medium |
| 3 | Keybind reset, `act/keybinds.dm:27` | Reset to default | Old HTML `tgalert` | No | `Button.Confirm` | Small | Low |
| 4 | Clear gallery and Clear NSFW gallery, `cc/descriptors.dm:235`, `:282` | Clear | `tgui_alert` | No | `Button.Confirm` | Small | Low |
| 5 | Headshot link: normal `act/character_creator.dm:85`, lich `cc/villain.dm:5`, vampire `cc/villain.dm:61` | The headshot image | Text prompt, with the rules printed to chat | No | `PrefRow.Field` "Link" above Artist, rules in its tooltip. The image stops being a button | Small | Low |
| 6 | Marking preset, `cc/appearance.dm:143` | Presets | Native `alert()`, then a list prompt | No | In-menu modal listing presets, `Button.Confirm` on each | Small to medium | Low |
| 7 | Change marking, `cc/appearance.dm:199` | A marking's name | Name-only list prompt | No | Existing `MarkingSelect` modal with a "replacing" context | Small to medium | Low |
| 8 | Preview emote, `cc/identity.dm:235` | Face icon beside Pitch | List prompt that closes after each pick | No | Popover list. Each click plays and the list stays open | Small | Low |
| 9 | Export save, `code/modules/client/preferences_savefile.dm:273` | Export Save | Native `alert()` | Also the OOC verb | `Button.Confirm` in the footer. The verb keeps its alert | Small | Low |
| 10 | Overwrite and delete slot, `act/popup/character_select.dm:73`, `:105` | Paste, or the bin icon | `tgui_alert` on top of the modal. Delete already uses `Button.Confirm`, so it asks twice | No | Confirm in the modal, naming both characters | Small | Medium, it destroys saves |
| 11 | Player quality, `code/modules/admin/playerquality.dm:152` | PQ in the footer | HTML window | Yes: `admin.dm:325`, `playerquality.dm:150`, `topic.dm:1480` | Separate TGUI window, admin links for admins only | Medium | Medium |
| 12 | Triumph leaderboard, `triumphs/triumphs.dm:304` | Triumphs in the footer | Unstyled HTML window | Only this caller | Separate TGUI window | Small | Low |
| 13 | Lore Primer, `pm/popups/LorePrimer.tsx` and `new_player.dm:198` | Lore Primer in the footer, or the IC.Memory verb | A modal here, an HTML window from the verb | Same text, two displays | One separate TGUI window for both | Small | Low |

The 18 colour calls:

- Body: taur, mutant 1, 2 and 3 (`cc/appearance.dm:54`, `:82`, `:89`, `:96`)
- Markings: `cc/appearance.dm:172`
- Identity: highlight and voice (`cc/identity.dm:90`, `:97`)
- Vampire: hair, eyes, skin, ears (`cc/villain.dm:117`, `:124`, `:131`, `:138`)
- Features: accessory (`cust/customizer_choice.dm:106`), hair, natural gradient, dye gradient (`cust/customizers/bodypart_feature/hair.dm:70`, `:96`, `:120`), eyes and second eye (`cust/customizers/organ/eyes.dm:59`, `:75`)
- Admin: ASAY (`act/game_settings.dm:145`)

## Inventory: leave as is

| Item | Where | Why |
|---|---|---|
| Class info | `cc/classes.dm:35`, `_job.dm:719` | Already a parchment TGUI window (`ClassPreview`) |
| Formatting Help | `formatting_help.dm` | Done. It is the pattern for reference windows |
| Preview Full Examine | `cc/descriptors.dm:76` | Already TGUI, and it must match the real examine panel |
| Custom hair editor | `hair.dm:226` | A drawing tool that needs its own window. It re-reads the current character by itself |
| TGUI Theme picker | `code/modules/client/theme_picker.dm` | Already TGUI. It shows each theme on itself, which a dropdown can't |
| Changelog | `interface/interface.dm:92` | Shared TGUI window |
| Faction wiki | `cc/politics.dm:23` | Opens the player's browser, which is right for a wiki |
| Ban reason ("Why?") | `act.dm:63` | Prints to chat, where it can be copied for an appeal. It runs a database query, so it should stay on click |
| Descriptor and rumour previews | `cc/descriptors.dm:72`, `:333` | Print to chat, which is where players see this text in game |
| Combat music preview | `act/popup/combat_music.dm:14` | Plays in the chat panel player |
| Verified | `act.dm:47` | Prints to chat. A tooltip would be nicer, low priority |
| Creator Logs | `pm/popups/VerboseLogs.tsx` | Short in-menu modal. Nobody types while reading it |
| Class preferences | `act/popup/class_preferences.dm` | Already an in-menu modal with no prompts |
| Preference verbs: attack sound, ASAY colour | `preferences_toggles.dm:270`, `:383` | Tab verbs, not opened from this menu |

## Lobby buttons

`new_player_panel.dm:30`. Character, Options and Keybinds open this menu. Migrants is already a parchment TGUI window. Late join is still an HTML window (`new_player.dm:402`, `:518`), and its "(!)" links open two more (`_job.dm:900`). Those are out of scope for this PR but are the most visible old window left near it. The Actors manifest was not traced.

## How to build the main ones

### Colours

**TSX.** `PrefRow.Color` and `ColorButton` open a `Floating` popover, the way `SearchPicker` does. Not a modal: `PreviewPane` hides the character while a modal is open, so the player couldn't see what they are colouring.

- Reuse `SaturationValue` and `Hue` from `ColorPickerModal/Color.tsx`, and `HexColorInput` from `TextSetter.tsx`.
- `ColorSelector` can't be reused as is. It reads the modal's own backend data and its buttons send the modal's `submit`.
- Send on Apply, not while dragging. Most colour acts redraw the character.
- The popover floats, so rows don't move. The hex text needs a fixed width.
- It must not open over the preview map, which draws above HTML. Rows sit left of the preview, but check the right-hand column.

**DM.** Add one helper beside `get_submitted_text` that returns a clean hex or null, using `sanitize_hexcolor(..., force_use_default = TRUE)`. Without that flag, bad input turns into black.

- Keep each act's stored format. Mutant and marking colours have no `#`, the rest do.
- Keep the "too dark" check on voice colour and `sanitize_ooccolor` on ASAY.
- The picker itself stays, since other systems use it.

### Keybind capture

`keybindings_set` already exists as an act and takes the same fields the HTML window sends. The UI never calls it, so most of the work is TSX.

- The clicked slot shows "Press a key" in its fixed 82px column. Esc clears, as now. Clicking elsewhere cancels.
- The old window also shows the keybind's description. Add `kb.description` to `ui_data_keybinds` and use it as the row tooltip.
- Listen in the capture phase and stop the event completely. Otherwise tgui passes letters on to the game, and Ctrl+R reloads the window.
- Turn browser key names into BYOND names (see bug 4). `browser_keycode_to_byond` (`unsorted.dm:1438`) has most of the table.
- In `KeybindingSet`, check the name against `GLOB.keybindings_by_name`, enforce `MAX_KEYS_PER_KEYBIND`, and ignore a key already bound to that action.

### Markings

- **Change:** pass `{ zone, replacing }` to `MarkingSelect`. `change_marking` accepts `value` and checks it against the candidates it already builds.
- **Preset:** send the names from `marking_sets_for_species` in the popup data. `marking_use_preset` accepts `value` and must check it against that same list. Reuse the current warning text.

### PQ, triumphs, lore

Copy `formatting_help.dm`: one datum, focus if already open, delete on close, parchment theme.

- PQ: `check_pq_menu` keeps its name, so the admin callers don't change. Send the CURSES and Commends links only to admins.
- Lore: `lore_primer` is already in the preferences JSON asset. The new window needs it in its own static data, and then it can leave the asset.

### Confirms

`SaveUndo.tsx` already uses `Button.Confirm`. The confirm text is longer than the label, so give each button a fixed width or it will shift its neighbours.

## Slices (one PR)

| # | Slice | Contents |
|---|---|---|
| 1 | Bug fixes | Bugs 1 to 3 and 6 to 8 below. DM only |
| 2 | Confirms and links | Items 3, 4, 5, 9, 10 |
| 3 | Colours | Item 1: helper and `value` support first, then the popover |
| 4 | Keybind capture | Item 2, with bugs 4 and 5 |
| 5 | Markings and emote | Items 6, 7, 8 |
| 6 | Reference windows | Items 11, 12, 13 |
| 7 | Dead code | List below |

Slice 1 stands alone and is worth taking even if the rest waits. Slices 2 to 6 don't depend on each other. If the PR has to shrink, drop slice 6 first.

## Bugs found

Confirmed by reading the code, not reproduced in game.

1. **Closing the "clear gallery" question clears the gallery.** `cc/descriptors.dm:236`, `:283`. The code only stops on "Nae", and closing the window returns null.
2. **Closing the "reset keybindings" question resets them.** `act/keybinds.dm:29`. Same cause. It also happens if the question sits for 10 minutes.
3. **Reset keybindings isn't saved.** `act/keybinds.dm:31`. The page says "Auto-Saves on Change" and has no Save button, but this path never calls `save_preferences()`. It is only kept if something else saves later.
4. **Some keys bind under the wrong name.** `act/keybinds.dm:49-54`, `:90`.
   - Shift with a non-letter key uses the raw key code as a character, so Shift+F1 is stored as `ShiftP`.
   - Arrow keys, Enter, Tab and Delete are probably also wrong. Modern browsers report `ArrowUp`, but the table (`_globalvars/lists/client.dm:8`) expects `UP`. This part relies on how BYOND 516's browser reports keys and needs a test in game.
5. **The same key can be added twice to one action.** `act/keybinds.dm:108`.
6. **A dialog left open while switching character writes to the wrong character.** `close_subwindows` (`helpers.dm:38`) doesn't close tgui prompts. Pick a mutant colour, load another slot, press OK, and the new character gets it. For features the change is lost instead. Moving pickers inline removes most of this. For anything still using a dialog, compare `loaded_slot` before and after.
7. **The server's duplicate quirk check never fires.** `act/popup/quirk.dm:23`. `Q.name in already_taken && !istype(...)` is read as `Q.name in (already_taken && ...)`. The virtue version has the brackets. The UI blocks it, so only a hand-made request gets through. The same act doesn't check that a greater quirk goes in the greater slot, though loading the character does.
8. **Copying a slot skips the savefile lock.** `act/popup/character_select.dm:78` calls `do_copy_slot` directly. `copy_slot` (`:118`), which takes the lock, is never called.

Smaller ones:

- `custom_descriptor_prefix` and `_content` don't check `index` (`cc/descriptors.dm:39`, `:58`). A bad request causes a runtime error.
- `random_character` calls `close_subwindows()` with no user (`preferences_randomization.dm:6`), so it does nothing.
- `select_origin` errors on a type that isn't in `GLOB.virtues` (`act/popup/origin.dm:12`).
- `bancheck` has no cooldown on its database query. For an admin whose bans don't apply to admins, it prints an empty ban message (`act.dm:69-78`).
- `playerquality` doesn't check `should_hide_pq_for`. This only matters for downstreams that hide PQ.
- In the PQ window, players see CURSES and Commends links that do nothing for them (`playerquality.dm:159-161`).
- `topic.dm:1480` passes `key` instead of `ckey`, so the lookup probably fails for names with capitals or spaces.

## Dead code to delete

| What | Where | Note |
|---|---|---|
| `show_explain` and the `explainjob` link | `_job.dm:731-898`, `:901-902` | Nothing links to it. `ClassPreview` replaced it. Its two `get_preview_string` procs go too |
| `classhelp` close | `helpers.dm:45` | Goes with it |
| `process_virtue_text` | `cc/identity.dm:364-413` | No callers |
| 37 prompt fallbacks | `act/**`, `cust/**` | After the slices land. Ask first, see question 3 |
| `cycle_parchment_skin`, `cycle_statbrowser_theme` | `act/game_settings.dm:89-107` | Same condition |
| `CaptureKeybinding`, `process_link`, the `prefs` case | `act/keybinds.dm:35`, `preferences.dm:292`, `client_procs.dm:157` | After slice 4. `new_player.dm:180` also calls `process_link`, and its `else` reopens the lobby panel, so edit with care |
| Triumph shop menu | `triumph_buy_menu.dm`, `triumphs.dm:140` | `startup_triumphs_menu` has no callers and `triumph_buys_enabled` is off. This may be parked on purpose, so leave it out of this PR |

## Questions for the user

1. The PQ log shows players the admin's name on each change, and admin notes ("NOTE from ..."). Keep that in the new window, or hide either one? **Answered 2026-12-31: keep both, as now.**
2. Should Lore Primer leave the modal for its own window? It fits the reference rule, but it means one more window.
3. Can the 37 prompt fallbacks go, or does Ochre Valley still call those acts without a value?
4. Is the triumph shop coming back?
5. Late join is the biggest old window left in the lobby. Separate PR?

## Not verified

- Anything in game, on any skin.
- Whether dragging inside a `Floating` popover works. `SearchPicker` only proves clicking and typing.
- What the Ochre Valley code calls.
- Whether every species has marking presets. If one has none, the Presets button does nothing after the warning.
