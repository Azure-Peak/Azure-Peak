# Character setup rework

Status: layout direction approved from the preview on 2026-12-30. Nothing coded.
Preview canvas: https://claude.ai/artifact/KtXQD9kZPs9RVYwzfo4Cbm (Sheet page and Classes page, skin switch in Tweaks)

## Goal

Clear the clutter in the TGUI character setup without losing the Roguetown look.
Same features, same backend datum, new layout and new row grammar.

## What stays (the soul)

- Black page, signature red `#ae3636` headings, Pterra type. Charcoal skin is the default look.
- Rune framed Patron label, gold virtues, red vices, department colours.
- Four facing preview and headshot always in view.
- Label then value rows, like the old HTML sheet. Flavor prompts in pickers stay ("The name of this vessel?").

## What changes

- One level of navigation. A grouped left rail replaces the six subtabs: Sheet, Loadout / Appearance, Markings / Descriptors, Flavor Text / Classes, Politics, Villain.
- Values are text, not filled full width buttons. Only actions (Save, Undo) look like buttons.
- Short option sets sit on the row (Age, Clothing, Dominance, Voice Type, toggles). No second window for them.
- Names are typed in place.
- Row pitch 24px, down from 32px. The whole Identity tab fits one screen with no scroll.
- Save and Undo live in the header. PQ, Triumphs, Verified, Lore Primer, Changelog, Logs, Export and the skin picker live in the footer.
- Classes: department columns, one priority cell per class. Left click steps up, right click steps down. Locked classes show the reason in place of the cell.
- Window runs on the Parchment skins, so it follows the player's skin pick.

## Decisions made

- [x] Leatherbound restored to its old palette with AA lifts only. Commit `69022e6e4132` on branch `thematic-things` in the main checkout. Not in this checkout yet.
- [x] Charcoal keeps the signature red title even though it is 3.1:1.

## Open decisions

- [ ] Charcoal as default for new players only, or also migrate saved Leatherbound picks (savefile version 37 to 38). Saves cannot tell a deliberate Leatherbound pick from an untouched default.
- [ ] Rail grouping and page names as listed above.
- [ ] Toggles on the Sheet page or on their own page.
- [ ] Whether Settings and Keybinds get the same rail layout in this PR or later.

## Slices

Each slice compiles and can be reviewed alone.

### 0. Theme groundwork
- [ ] Bring `69022e6e4132` over (one file, `parchment_leatherbound.scss`).
- [ ] Move Charcoal (`parchment_classic_black.scss`) onto the `parchment-skin` mixin. It lacks Dropdown, NumberInput, selected Button and selection rules.
- [ ] Charcoal AA lifts: label 4.4, red seal 3.8, blue seal 4.4, white badge text on seals. Title red untouched.
- [ ] Skin rules for `Tabs`, `Slider`, `Modal`, `Collapsible`, `ImageButton`, `Tooltip`. No parchment window uses the first three today.
- [ ] Default skin: `preferences.dm` var, sanitize fallback in `preferences_savefile.dm`, display fallback in `character_setup/data/game_settings.dm`.

### 1. Shell
- [ ] `PreferencesMenu/index.tsx`: `theme="parchment"`, drop the trey_liam override.
- [ ] Header: Character / Settings / Keybinds, Save, Undo, unsaved marker.
- [ ] Rail with group headings. Replaces the subtab bar in `tabs/CharacterCreator.tsx`.
- [ ] Right pane: preview, background, shown state, headshot and artist rows. Uses the existing `rotate_character_preview` and `cycle_preview_size` acts.
- [ ] Footer: status and utility links moved out of the sidebar.
- [ ] `PreferencesMenu.scss`: remove `--tab-color: #ccc`, add virtue / vice / faith colours per parchment skin.

### 2. Row kit
- [ ] One `PrefRow` family in `PreferencesMenu/components`: pick, field, choice, slider. Replaces `LabeledGridList` plus fluid `Button`.
- [ ] Kill the hardcoded light on dark colours: white dotted underlines, `color="yellow"`, `textColor="white"`.

### 3. Sheet page
- [ ] Merge Identity cards into two columns: Identity, Voice, Vocal Bark / Gameplay, Virtues and Quirks, Vices, Toggles.
- [ ] Backend: acts that take a value instead of opening `tgui_input_list` (age, voicetype, clothespref, domhand). Data sends the option lists (`possible_ages`, voice types).
- [ ] Backend: name, nickname, pen name acts take the typed text and still run `reject_bad_name`.
- [ ] Keep `SubtabIdentityDownstreamPaneLeft/Right` hooks.

### 4. Classes page
- [ ] Four department columns, single cycle cell, lock reason text.
- [ ] Department headings in title colour with a colour pip. Raw department hexes fail on black and on parchment.
- [ ] "If no class is free" row and one line of help replace the Controls and Key boxes.

### 5. Appearance and Markings
- [ ] Body rows on the row kit. Feature and marking tiles keep image buttons.

### 6. Descriptors and Flavor Text
- [ ] Mechanical descriptors on the row kit. Text editors and preview get the full content width.

### 7. Politics and Villain
- [ ] Row kit pass. Vampire colours and bounty rows are plain rows already.

### 8. Popups
- [ ] Species, Patron, Virtue, Quirk, Charflaw, Origin, Statpack, Combat Music checked on all four skins.

### 9. Settings and Keybinds
- [ ] Same rail layout. Settings groups: Interface, Special Roles, Admin.

## Reference

- Baseline numbers: both UIs use a 32px row pitch. Ours shows about 35 fields per screen, 19% of the content area is solid button fill, Identity tab alone has 37 buttons.
- Pattern source: Rotwood-Vale/Ratwood-2.0 PR #3758 (branch `prefs-datums`). Rides a datumized prefs backend, so read it for patterns, do not cherry pick.
- Old HTML sheet: commit `d5b7be743624` (Feb 2026 main).
- Current code: `tgui/packages/tgui/interfaces/PreferencesMenu` (9.8k lines), `code/modules/client/character_setup`.
