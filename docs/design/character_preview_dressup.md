# Dressed preview and four facings

Part 5 of the character setup follow-ups. 2026-12-31. Four facings are built but not compiled or run in game. Class outfits are dropped for now. The Loadout part is still a plan.

Paths: `PV` is `code/modules/client/character_setup/preview_view.dm`.

## Recommendation

- Four facings: build the character once, show that result on four screen objects, one per direction.
- Dress-up: a Wearing choice on the preview: Nothing, Loadout, Class. Off by default, not saved.
- Ship in that order. Facings are small and safe, Loadout is medium, Class is the risky one.

## Why the subclass preview was removed

`b563afcc68`, 2026-02-28, "Re-remove Subclass Preview. No longer force redraw."

- It ran the real spawn outfit on the mannequin (`preview_subclass.equipme(mannequin, dummy = TRUE)`).
- The old menu redrew the mannequin on every click, on any page. With an outfit on, each click dressed it again.
- Live profile from the earlier research notes: 139.6 seconds over 730 calls, about 190 ms each.
- The same commit also stopped a forced redraw of every body part, so not all of the 190 ms was clothing. How much was is unknown.

What changed since: the mannequin is now redrawn only by acts that return `CHARACTER_ACT_PREVIEW_UPDATE` (`act.dm`). A bare redraw costs 35 to 46 ms in the November profiles. The main reason for removal is gone, but the cost of dressing is not.

## Four facings

The old menu did this (`show_character_previews`, removed in `293284dd66`): build one appearance, assign it to four screen objects, set a different `dir` on each.

- The character is built once. The overlays are shared, so extra facings cost almost no server time.
- The Rotate button already relies on the same thing: `rotate_character_preview` only changes `dir` and rebuilds nothing.

Build:

- `char_preview` gets three helper screen objects on the same `assigned_map`, registered in `display_to_client` like `preview_background`.
- `update_body()` copies `appearance` to all four, then sets `dir`, `plane`, `layer` and `screen_loc` again, because assigning `appearance` overwrites them.
- `update_size()` lays them out 2 x 2 and fills the background to twice the grid.
- A button switches between one and four. Rotate is disabled in four mode, not hidden, so nothing moves.

The box stays 184px. For a normal-sized character each facing is about 92px. Characters on a 2 x 2 grid are about 46px per tile, so four mode suits them less.

## Dress-up: Loadout

Equip the picked items directly on the mannequin. No outfit code runs.

- Slot comes from the item's `slot_flags`. Two items for one slot: the first picked wins.
- Apply the player's colours before the body update.
- One body update at the end, not one per item.
- Items that are not worn (food, tools) are skipped.

In game, loadout items go to the stash and are not worn at spawn. The preview shows what they look like on, not what you spawn in.

**Delete dyed items, never recycle them.** The dummy's `delete_equipment()` hands empty items to `SSwardrobe` (`dummy.dm`), which gives them to real players at spawn. A dyed preview hat could end up on someone else.

This changes `loadout_in_place.md`, which drops the preview from the Loadout page. If this is approved, the top of its right-hand panel becomes the preview.

## Dress-up: Class

Default to the highest-priority class. A dropdown picks the subclass.

| Trap | Detail | Answer |
|---|---|---|
| Outfits do more than dress | About 200 files override `pre_equip`. Only 12 of those files check `visualsOnly` | Skills and traits land on the mannequin. Use a separate mannequin for class outfits and delete it after each draw |
| One mannequin for the whole server | `DUMMY_HUMAN_SLOT_PREFERENCES` is shared by every player. If an outfit errors, it stays marked in use and everyone else waits | The separate mannequin, plus a guard that always releases it |
| Equipment questions | They return nothing at once, because the mannequin has no player | The outfit shows without the chosen weapon or helmet. Say so in the tooltip |
| Random outfits | Hand items swap at random (`outfit.dm`), and many class files roll dice | The look can change between draws. Accept it |
| Masculine or feminine clothes | Without a mind, outfits go by pronouns, not the Clothes preference (`_job.dm`) | Set the same preference on the mannequin and read it in those two procs |

The two counts are text searches over whole files, so treat them as rough.

## Keeping it cheap

1. Off by default, and off again when the menu closes.
2. Redraw only when the body, picks or class change.
3. Wait a moment after quick clicks and draw once.
4. Changing facing, background or page never redresses.

## Slices

| # | Slice | Test in game |
|---|---|---|
| 0 | Mock-up of the preview controls on four skins | You approve the layout |
| 1 | Four facings | Taur, tall and small characters, tails and hair, background, closing and reopening |
| 2 | Loadout on the mannequin | Dyed items. Then spawn and check nobody receives a dyed item |
| 3 | Profile slice 2 on a test server | Time per draw against the 35 to 46 ms bare draw |
| 4 | Class outfits, only if slice 3 is acceptable | Every class once, watching for errors and for the preview freezing for others |

Slice 1 depends on nothing and can go in early.

## Decided

1. Two buttons, One Side and Four Sides. Four by default.
2. No class outfits for now. Slice 4 is on hold.
3. Loadout shows on its own, since there is no class outfit to wear it over.

## Not verified

- The current cost of dressing.
- Four facings on characters above 100% size.
- Whether any outfit still errors on the mannequin.
