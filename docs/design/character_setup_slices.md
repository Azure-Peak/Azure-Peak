# Character setup rework: slice plan

Replaces the "Slices" section of `character_setup_rework.md`. Goal and layout stay there.
Checked against the code on 2026-12-30.

## Decided

- Rail groups and page names are final, as in the preview.
- Charcoal is the default for new players only. Existing players keep their skin.
- Four facing preview and the unsaved marker wait until after the rework.

## Rules for a slice

1. One slice is one commit and covers one area of the menu.
2. The menu works after every slice. Old and new rows can sit side by side.
3. DM lands before the TSX that needs it, and still accepts the old call.
4. Code moved to a new file is moved unchanged, so the reviewer can skip it.
5. Switching skin must not move anything. Labels, buttons and footer items get fixed widths, never widths taken from their text.

## Slices

| # | Slice | What is in it | Check |
|---|---|---|---|
| 1 | Theme (committed) | Leatherbound commit `69022e6e4132`. Charcoal onto the `parchment-skin` mixin, with contrast lifts. Skin rules for Tabs, Slider, Modal, ImageButton, Tooltip. Hardcoded colours in the menu become variables. Charcoal default for new players | Goldface on all four skins. Character setup looks the same as before |
| 2 | DM support (committed) | Acts accept a value: age, voice type, clothing, dominance, the three names, headshot artist and link. Option lists sent to the UI. Skin, PQ, Triumphs and Verified available on all three tabs | Every old button and prompt still works |
| 3 | Shell (committed) | Left rail, header with Save and Undo, footer, right pane with preview and headshot. Page contents untouched | Every page opens, Classes has data, preview survives popups and tab changes |
| 4 | Skin switch (committed) | Window uses `theme="parchment"`. Virtue, vice and faith colours for the four skins. Fix colours and overflow in the 14 popups | Every page and popup on four skins |
| 5 | Row kit (committed) | `PrefRow`, with Voice, Vocal Bark, Toggles and the two artist rows converted as the example. Fixed widths for the header and footer items | Switching skin moves nothing in the header, footer or converted rows |
| 6 | Sheet: basics (committed) | Identity and Gameplay. Adds `PrefRow.Pick`. Pronouns, language, race title and race bonus accept a value | Bad name is refused, Patron keeps runes and faith colour |
| 7 | Sheet: traits (committed) | Virtues and Quirks in one card, Vices. Bonuses and vice options open a multi-select window with a TRI total; Loathed Group is a dropdown | Fullest character you can build |
| 8 | Classes (committed) | Four wax seals per class with the level written beside them, three columns, lock reasons, "If no class is free" row | High moves the old High to Medium, banned class keeps "Why?" |
| 9 | Appearance and Markings (committed) | Body rows, feature editors, Markings as its own page | Drag to reorder still saves |
| 10 | Descriptors and Flavor Text (committed) | Rows, galleries, Flavor Text as its own page | Unsaved text survives a page change |
| 11 | Politics and Villain (committed) | Rows and colours | Bounty rows appear when enabled |
| 12 | Settings and Keybinds (built, not yet checked in game) | Settings has a rail with Interface, Special Roles and Admin. Keybinds is one two-column page with search | Admin and non-admin, rebind and reset |

Slices 1 to 5 go in order. After 5, the pages are independent, except that 7 follows 6.

Review 3 and 5 hardest. 3 is the largest layout change, and 6 to 12 copy the pattern in 5.

## The repeated change (slices 5 to 12)

Same acts and same tooltips. Only the row changes:

| Now | Becomes |
|---|---|
| Button that opens a popup or prompt | `PrefRow.Pick` |
| Button that opens a text prompt | `PrefRow.Field` |
| Toggle, or a short list that fits on the row | `PrefRow.Choice` |
| Longer list | `PrefRow.Dropdown` |
| `Slider` | `PrefRow.Slider` |
| Small icon or colour button beside the value | the row's `extra` slot |

For slice 2, each act uses `params["value"]` when it is sent and otherwise opens the old prompt. Lists reject anything the prompt would not offer. Text runs the same checks as the prompt. The `verbose_pref_log_change` call stays.

## Traps

- The skin applies to the whole window, so slice 4 cannot be done page by page. Slice 1 prepares the colours for it.
- Slice 1 changes every parchment window in the game. Slice 4 makes this window follow the parchment skin instead of the player's TGUI theme.
- For the new default, change only the `parchment_skin` var in `preferences.dm`. Leave the `preferences_savefile.dm` fallback on Leatherbound, or older saves without a stored skin will switch.
- `PREFERENCE_SUBTAB_CLASS` in DM must match the subtab string `class`, or the Classes page gets no data.
- Save does different things on Character and Settings, and Keybinds has no `save` act. The header hides Save and Undo on Keybinds.
- Leave the `downstream/` folder alone and keep every hook it exports mounted. Its examples use `LabeledGridList`, so that component stays.
- Pterra has no `›` character and draws it as "4". Use the `angle-right` icon on picker rows.
- Headshot artist credit is stored HTML-encoded. An inline field must decode it before showing it, or saving it again encodes it twice.
- `handle_title_pref_selection()` is a downstream override. Titles stays a click-through row.
- The preview map draws over HTML. Keep the check that hides it while a popup is open.
- The preview mockup leaves out Androgynous, Race Title, Race Bonus, virtue bonus picks, vice options and Loathed Group. The real page needs room for them.

## Shipping

Slice 1 can be its own PR, since it affects other windows. Slices 2 to 12 are one PR, reviewed commit by commit.

## After the rework

- Four facing preview: render the mannequin once and show it in four directions. Until then the Rotate button stays.
- Dim text contrast: `--color-label` text (unselected options, "Off", locked classes, row labels) is hard to read. It measures 4.6:1 on Leatherbound and 4.9:1 on Charcoal. Raise `label` and `ink-soft` in the skin files, which affects every parchment window.
- Familiar: still an old browser window (`familiar_prefs.fam_show_ui()`). Move it to TGUI, possibly as a page in this menu instead of a separate window.
- Unsaved marker: set a flag in the `verbose_pref_log` helpers, clear it on save and load.
