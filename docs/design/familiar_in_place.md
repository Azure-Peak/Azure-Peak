# Familiar preferences as a page in character setup

**Slices 0 to 3 built 2026-12-31, uncompiled.** Slice 4 (OOC Extra for viewers, admin purge) not built. Pulse stays open to everyone, "(Identity tab)" is deleted, no type sprite, typo kept.

Original plan, checked against `character-setup` at `3af45c7283` on 2026-12-31. Nothing was compiled or run.
"Read" means I saw it in the code. "Guess" means it still needs checking in game.

Paths, unless written in full:

- `fam` = `code/modules/client/familiar_prefs.dm`
- `CS` = `code/modules/client/character_setup`
- `PM` = `tgui/packages/tgui/interfaces/PreferencesMenu`
- `summon` = `code/modules/mob/living/carbon/human/familiars/familiar_summoning.dm`

## Recommendation

Add a full-width **Familiar** page to the rail. Four plane tabs on top, short rows and the headshot under them, the text editor below. Keep every savefile key. Remove both old windows in the same slice that adds the page, so the two never coexist.

## What is there today (read)

Two windows: the main one (`fam:50`) and "Examine Preferences" (`fam:338`). Every field is separate for each of the four planes: fae, infernal, elemental, void. Nothing is shared between planes except which plane is open (`cur_plane`, not saved).

| Field | Input and limit | Validation | Saved as (keyed by plane) |
|---|---|---|---|
| Name | Text prompt, `MAX_NAME_LEN` 42 | `reject_bad_name`; empty clears | `familiar_names` |
| Pronouns | List of 4 | From list | `familiar_pronouns` |
| Voice colour | Colour picker | `color_hex2num` at least 230 | `familiar_voice_colors` |
| Familiar type | List from `GLOB.planar_lists` (9 fae, 5 infernal, 6 elemental, 1 void) | From list | `familiar_species` (typepath) |
| Headshot | Text prompt, 2048 | `valid_headshot_link`: https, 5 hosts, jpg/png/jpeg | `familiar_headshot_link` |
| Flavortext | Big text prompt, `MAX_NOTE_SIZE` 8192 | Trim, `html_encode`, markdown | `familiar_flavortext`, `familiar_flavortext_display` |
| OOC notes | Same | Same | `familiar_ooc_notes`, `familiar_ooc_notes_display` |
| OOC Extra | Text prompt, 2048; a single space deletes | `valid_headshot_link` with jpg, jpeg, png, gif, mp4, mp3 | `familiar_ooc_extra_link`, and built HTML in `familiar_ooc_extra` |

| Action | What it does |
|---|---|
| Prev / Next | Changes `cur_plane` |
| Lore inspiration | Read-only text for the chosen type, `GLOB.familiar_lore_blurbs` |
| Pulse | Tells every living arcyne player how many familiars wait. 10 minute cooldown per ckey (`fam:278`) |
| (?) | Dead link, see below |

Load is `preferences_savefile.dm:583`, save is `:1031`. Everything is per character slot. Changes stay in memory until the header's Save, as with the rest of the menu.

### What reads it

- Summoning: `awaken_familiar` needs a name and a type (`summon:18`); a name already used this round is refused (`summon:19`). `summon_as_familiar` applies type, name, pronouns and voice colour (`summon:60-64`).
- `awaken_familiar` has three callers: `ritualrunes.dm:463`, `familiar_abilities.dm:150`, `magic_resources.dm:236`.
- Examine: `familiar.dm:301-315` and the examine panel, `examine_tgui.dm:41`. Both read the player's **live** prefs, so an edit shows on a familiar already in play.
- Counts: `leylines.dm:108-137` and Pulse.

### Who can use it, and when

- Only the rail button opens the main window (`PM/shell/Rail.tsx:52` → `CS/act/character_creator/identity.dm:191`). Nothing in `modular/` uses it. So the window can go.
- Character setup opens from the lobby (`new_player_panel.dm:60`), the ghost HUD (`ghost.dm:73`), and the "Game Preferences" verb for anyone, including living players (`preferences_toggles.dm:16`), who can then change tab.
- There is no permission check in the familiar code. A Familiar role ban is only checked by the ghost poll (`polling.dm:287`).

## Bugs and dead links found

1. **Format help is dead.** `formathelp` is linked three times (`fam:354-356`) and has no case in `fam_process_link`. The click just reopens the main window.
2. **The old window is never closed.** `CS/helpers.dm:42` closes `familiar_prefs`, but the windows are named "Familiar Preferences" and "Examine Preferences" (`fam:104`, `fam:357`).
3. **OOC Extra does nothing for viewers.** The panel only uses the saved HTML to light up the play button (`examine_tgui.dm:68-74`). Pressing play reads the mob's own `ooc_extra` (`examine_tgui.dm:273`), which I found no familiar code setting. Images and videos are never sent.
4. **Leyline count is wrong.** `leylines.dm:137` prints the fae count for infernal.
5. **The "already in round" filter never matches.** `character_ckey_list` is keyed by character name, but `fam:296` and `leylines.dm:122` search it for a ckey. Little effect, since only ghosts and lobby players are counted anyway.
6. **Pulse can lock for the round.** Its timer lives on the prefs datum (`fam:319`). Creating a new character deletes that datum (`preferences_randomization.dm:144`) and its timers, so the ckey is never removed.
7. **Old saves can hold null lists.** Three places patch this by hand (`fam:56-64`, `fam:348`, `summon:14`). `summon:64` does not, so a save without voice colours would runtime there. (Guess, not reproduced.)
8. **Plane is not checked.** A forged link can write any key into the lists, and so into the save.
9. **Admin purge skips familiars.** Purging a slot's text and links (`human.dm:661-720`) leaves familiar text and headshots.
10. **Apostrophes in names probably fail.** The familiar prompt encodes its text first (`fam:127`); the character name prompt does not (`identity.dm:23`). (Guess.)
11. **Stale directions.** `summon:26` tells players to look in "Familiar Preferences (Identity tab)".

## Proposed DM

### Savefile

No new keys, no version bump. Keep writing the `_display` keys and `familiar_ooc_extra`, so an older build still reads the save.

Add `familiar_prefs.sanitize_loaded()`, called at the end of `_load_familiar_prefs`:

- Null list → empty list with defaults.
- For each plane: type must be in that plane's list, pronouns one of the four, voice colour a valid hex. Otherwise use the default from `New()`.
- Names, texts and links are left alone.

This replaces the hand patches in bug 7. Do not rebuild all lists when one is null, as `New()` does now; that wipes good fields.

### Data

Send it only while the page is open, the way Classes does (`CS/data/character_creator.dm:8`). Add `PREFERENCE_SUBTAB_FAMILIAR "\"familiar\""`. Its value must match the TSX subtab.

```
familiar = {
  plane,
  named: { fae, infernal, elemental, void },
  name, pronouns, voice_color, species,
  headshot_link, ooc_extra_link,
  flavortext, ooc_notes,
  flavortext_cached, ooc_notes_cached,
  pulse_ready
}
```

- Only the open plane is sent. All four could be 64 KB of text on every click.
- `*_cached` only while its preview is on, as in `CS/data/character_creator/descriptors.dm:45`.
- Types and lore never change, so they go in `preferences.json` (`CS/constant_data.dm`): planes in order, each with `path`, `name`, `lore`.

`plane` is the existing `cur_plane`, changed by an act. With a client-side shared state the tab would change before its data arrived, and the editor could briefly show one plane's text under another plane's draft.

### Acts

New file `CS/act/character_creator/familiar.dm`. Each act except Pulse sends `plane`, and is refused unless `GLOB.planar_lists[plane]` exists.

| Act | Params | Server check |
|---|---|---|
| `familiar_plane` | `plane` | Known plane |
| `familiar_name` | `plane`, `value` | `get_submitted_text`, then `reject_bad_name`; empty clears |
| `familiar_pronouns` | `plane`, `value` | One of the four |
| `familiar_species` | `plane`, `value` | `text2path`, must be in that plane's list |
| `familiar_voice_color` | `plane` | Colour picker, at least 230 |
| `familiar_headshot` | `plane`, `value` | 2048, `valid_headshot_link`; empty clears; a bad link keeps the old one |
| `familiar_ooc_extra` | `plane`, `value` | 2048, same extension list; empty clears |
| `familiar_text` | `plane`, `type`, `value` | `type` is `flavortext` or `ooc_notes`; 8192, encode, markdown |
| `familiar_pulse` | none | Cooldown on the server |

- All use `verbose_pref_log_change`, and keep the `log_game` lines the old code has.
- A bad headshot link clears the saved one today (`fam:178`). Keeping it matches the character headshot.
- The colour picker waits for the player. Remember `loaded_slot` before it opens and drop the answer if the slot changed.
- Text is parsed with `hyperlink = TRUE`, like the character's own text. Today familiar links are not clickable. This is a small change in behaviour.
- Keep the `\n` to `<BR>` step out: the examine panel already preserves line breaks (`ExaminePanel/pages.tsx:83`, `:125`). Already saved text keeps its `<BR>` and still shows correctly.
- Pulse cooldown becomes `GLOB.familiar_advertised[ckey] = world.time + 10 MINUTES`, with no timer.
- One shared count proc for Pulse and leylines, without the filter from bug 5. The numbers stay as they are, except infernal is now right.

## Page layout

The window is 1000px, the rail 128px, so the page has about 848px. Add it to `FULL_WIDTH` in `PM/tabs/CharacterCreator.tsx`: the preview map shows the character, not the familiar.

```
+--------+------------------------------------------------------------+
| Sheet  | [ Fae ][ Infernal !][ Elemental ][ Void !]                 |
| Virtues| +-- Familiar (?) ----------------------+-----------------+ |
| Loadout| | Familiar Name   Sample               |   +---------+   | |
|#Famil..| | Pronouns  he/him she/her they/them.. |   | 100x100 |   | |
| -------| | Voice Color     [##] #a0a0a0         |   +---------+   | |
| Appear.| | Familiar Type   Mist Lynx            | Headshot   link | |
| Marking| | Lore inspiration: (fixed height,     | OOC Extra  link | |
| -------| |   room for the longest blurb)        |                 | |
| Descr. | +--------------------------------------+-----------------+ |
| Flavor | [ Flavortext * ][ OOC Notes ]                              |
|        | +-- Flavortext (?) -------- Preview  Undo  Submit -------+ |
|        | | text area, fills the rest                              | |
|        | +--------------------------------------------------------+ |
|        | [Formatting Help]                               [ Pulse ]  |
+--------+------------------------------------------------------------+
```

- `!` means no name, so that plane cannot be summoned. `*` means an unsent draft. Both use the existing tab mark, which is absolutely placed and moves nothing.
- The intro paragraph (`fam:73`) goes under the section's (?), word for word. The two "Please use a relatively SFW image" lines go under Headshot's (?), and the OOC Extra lines under its own, minus the "single space to delete" line.
- Lore, image and link rows have fixed heights, so changing plane or type moves nothing.
- Rows follow the house style: striped, plain labels, coloured values.

### Reuse

| Part | From |
|---|---|
| Plane and text tabs | `NavStrip`, `NavButton variant="tab"` |
| Name, links | `PrefRow.Field` |
| Pronouns | `PrefRow.Choice` |
| Voice colour | `PrefRow.Color` |
| Type | `PrefRow.Dropdown` |
| Text | `TextEditor`, `useDrafts`, `isEdited` |
| Help window | `act('formatting_help')`, already works on this tab |

`HeadshotButton` cannot send params and opens a prompt. Use a plain image with a `PrefRow.Field` for the link instead, so nothing pops up.

`TextEditor.tsx` and `FlavorText.tsx` have uncommitted edits right now (`warning` is now required and shown as placeholder text). Build on top of those.

## Drafts

- Drafts are stored by editor id plus character slot (`TextEditor.tsx`, `useDrafts`). Use ids like `preview_familiar_flavortext_fae`, so each plane has its own.
- They survive changing plane, page or slot, and closing the window.
- Submit sends the draft to the server; the header's Save writes it to disk. Same as Flavor Text.
- The header's Undo reloads the slot but keeps drafts. Same as Flavor Text today.
- Short fields commit when you click away or press Enter.

## Risks

- **Subtab string.** If the DM define and the TSX value differ, the page gets no data. Classes has the same trap.
- **Saved list type.** The code uses `alist()`. I did not confirm how it comes back from a savefile. Test with a real old save.
- **Living players.** They can edit and Pulse mid-round today, and still could. A live edit shows at once on a familiar in play.
- **Small screens.** The top card is about 200px. Check the editor at the short window height, where the font drops to 12px.
- **Downstream.** Ochre Valley may call the old procs. I did not check their repo.

## Slices, for one PR

| # | Slice | Files | Test in game |
|---|---|---|---|
| 0 | Rendered preview of the page on all four skins, for approval | None in the repo | Switch plane, type and skin: nothing moves |
| 1 | DM cleanup: `sanitize_loaded`, shared count, Pulse cooldown | `fam`, `preferences_savefile.dm`, `summon`, `leylines.dm` | Old save loads; leyline counts are right; Pulse, make a new character, wait 10 minutes, Pulse again |
| 2 | Data and acts; old window still works | New `act/character_creator/familiar.dm` and `data/character_creator/familiar.dm`, both `character_creator.dm`, `constant_data.dm`, `preferences.dm` defines, the `.dme` | Old window unchanged |
| 3 | The page; remove both old windows and their Topic case | New `subtabs/Familiar.tsx` and `Familiar.scss`, `Rail.tsx`, `CharacterCreator.tsx`, `data.ts`, `constant_data.ts`, `fam`, `client_procs.dm:166`, `helpers.dm:42`, `identity.dm:191` | List below |
| 4 | Optional fixes: OOC Extra shown to viewers, admin purge covers familiars | `examine_tgui.dm`, `human.dm` | mp3 plays and image shows on a familiar; purge clears its text |

Slice 3 checks:

1. Set all fields on two planes, Save, reconnect: both are kept and separate.
2. Bad name, bad link, dark colour: refused, old value stays.
3. Type a draft, change plane, page and slot, come back: still there.
4. Get summoned from the lobby and as a ghost: type, name, pronouns, colour and examine are right.
5. Formatting Help opens beside the page and stays open while typing.

For slice 4, the examine panel already shows an image sent as `ooc_extra_image`, so images are cheap. It has no video player, so mp4 needs a decision.

## Questions for the user

1. OOC Extra: make mp3 and images work and drop mp4 (my pick), or leave it as it is?
2. Pulse: keep it for everyone, or only ghosts and lobby players?
3. `summon:26` says "(Identity tab)". What should it say? I suggest just deleting those words.
4. Show the familiar's existing sprite beside the type? Not in the plan; it needs icon data for each type.
5. The intro has a typo ("familar"). Fix it, or keep it word for word?

## Not verified

- Nothing was run, so every in-game effect above comes from reading code.
- Bugs 7 and 10, and how `alist` is saved.
- The page height at small window sizes.
- Downstream use of the old procs.
