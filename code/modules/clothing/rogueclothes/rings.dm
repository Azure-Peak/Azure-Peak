/datum/component/storage/concrete/roguetown/ring
	screen_max_rows = 2
	screen_max_columns = 2
	max_w_class = WEIGHT_CLASS_GIGANTIC

	cant_hold = list(
		/obj/item/storage,
		/obj/item/rogueweapon,
		/obj/item/explosive/fused/bottle,
		/obj/item/flashlight,
		/obj/item/recipe_book,
	)

	attack_hand_interact = FALSE
	silent = TRUE
	rustle_sound = null

	insert_preposition = "onto"
	allow_big_nesting = TRUE
	allow_nesting = TRUE
	intercept_parent_attack = FALSE
	intercept_parent_mousedrop = FALSE

/datum/component/storage/concrete/roguetown/ring/attackby(datum/source, obj/item/attacking_item, mob/user, params, storage_click)
	if(is_type_in_list(attacking_item, cant_hold))
		return FALSE
	return ..()

/datum/component/storage/concrete/roguetown/ring/update_icon()
	. = ..()
	var/obj/our_parent = real_location()
	var/mob/living/carbon/human/wearer = our_parent.loc
	if(ishuman(wearer))
		if(wearer.wear_ring == our_parent)
			wearer.update_inv_wear_id()
		if(wearer.gloves == our_parent)
			wearer.update_inv_gloves()

/datum/component/storage/concrete/roguetown/ring/can_be_inserted(obj/item/storing, stop_messages, mob/user, worn_check = FALSE, params, storage_click = FALSE)
	if(!(storing.slot_flags & ITEM_SLOT_RING))
		return FALSE
	if(storing.armor?.stab > 0 || storing.armor?.blunt > 0)
		return FALSE
	if(length(storing.contents))
		return FALSE
	return ..()

/obj/item/clothing/ring
	name = "ring"
	desc = "The only one to rule them all."
	icon_state = "ring"
	w_class = WEIGHT_CLASS_TINY
	icon = 'icons/roguetown/clothing/rings.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/rings.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/rings.dmi'
	sleevetype = "shirt"
	slot_flags = ITEM_SLOT_RING|ITEM_SLOT_GLOVES
	resistance_flags = FIRE_PROOF | ACID_PROOF
	anvilrepair = /datum/skill/craft/armorsmithing
	experimental_inhand = TRUE
	drop_sound = 'sound/foley/coinphy (1).ogg'
	salvage_result = null
	alternate_worn_layer = NECK_LAYER
	no_loot_taint = TRUE
	var/overarmor
	var/attachment_component = /datum/component/storage/concrete/roguetown/ring
	materia = list(/datum/materia_aspect/solar) // in absence of other traits, they're valuable

/obj/item/clothing/ring/Initialize(mapload)
	. = ..()
	if(attachment_component)
		AddComponent(attachment_component)

/obj/item/clothing/ring/get_examine_name(mob/user)
	var/default_examine_name = ..()
	if(attachment_component)
		var/datum/component/storage/concrete/roguetown/our_component = GetComponent(attachment_component)
		if(length(our_component.item_to_grid_coordinates))
			var/list/examine_strings = list()
			for(var/obj/item/thing as anything in our_component.item_to_grid_coordinates)
				examine_strings += thing.get_examine_name(user)
			default_examine_name += " ([examine_strings.Join(", ")])"
	return default_examine_name

/obj/item/clothing/ring/get_mechanics_examine(mob/user)
	. = ..()
	if(attachment_component)
		. += span_info("Shift + RMB will open aesthetic storage, allowing the user to layer extra decorations over \the [src].")
		. += span_info("Alt + RMB allows the user to toggle aesthetic storage (Shift + RMB) items on or off.")

/obj/item/clothing/ring/ShiftRightClick(mob/user)
	if(attachment_component)
		var/datum/component/storage/storage_component = GetComponent(attachment_component)
		if(storage_component)
			storage_component.rmb_show(user)
			return TRUE
	return ..()

/obj/item/clothing/ring/AltRightClick(mob/user)
	. = ..()
	if(!istype(loc, /mob/living/carbon))
		return
	if(attachment_component)
		var/datum/component/storage/concrete/roguetown/storage_component = GetComponent(attachment_component)
		if(storage_component && length(storage_component.item_to_grid_coordinates))
			var/list/options = list()
			for(var/obj/item/clothing/C in storage_component.item_to_grid_coordinates)
				if(!C || !isclothing(C))
					continue
				if(C.item_flags & NOT_SHOW_IN_STORAGE)
					options["[C.name] (Hidden)"] = C
				else
					options["[C.name] (Shown)"] = C
			var/choice = tgui_input_list(user, "Choose clothing to layer:", "Layering", null|options)
			if(choice)
				var/obj/item/clothing/C = options[choice]
				if(C.item_flags & NOT_SHOW_IN_STORAGE)
					C.item_flags &= ~NOT_SHOW_IN_STORAGE
				else
					C.item_flags |= NOT_SHOW_IN_STORAGE
				to_chat(user, span_info("[C] will be [(C.item_flags & NOT_SHOW_IN_STORAGE) ? "hidden" : "visible"] \the [src]"))
				var/mob/living/carbon/human/wearer = loc
				if(ishuman(wearer))
					if(wearer.wear_ring == src)
						wearer.update_inv_wear_id()
					if(wearer.gloves == src)
						wearer.update_inv_gloves()

/obj/item/clothing/ring/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	var/mutable_appearance/standing = ..()
	if(attachment_component)
		var/datum/component/storage/concrete/roguetown/our_component = GetComponent(attachment_component)
		if(our_component && length(our_component.item_to_grid_coordinates))
			for(var/obj/item/thing as anything in our_component.item_to_grid_coordinates)
				if(thing.item_flags & NOT_SHOW_IN_STORAGE)
					continue
				var/mutable_appearance/thing_appearance = thing.build_worn_icon(RING_LAYER, default_icon_file, isinhands, femaleuniform, override_state, female, customi, sleeveindex, boobed_overlay, clip_mask)
				thing_appearance.appearance_flags = RESET_COLOR
				thing_appearance.pixel_x -= standing.pixel_x
				thing_appearance.pixel_y -= standing.pixel_y
				standing.add_overlay(thing_appearance)
	return standing

/obj/item/clothing/ring/MiddleClick(mob/user, params)
	. = ..()
	overarmor = !overarmor
	to_chat(user, span_info("I [overarmor ? "wear \the [src] over my sleeves" : "wear \the [src] under my sleeves"]."))
	if(overarmor)
		alternate_worn_layer = NECK_LAYER
	else
		alternate_worn_layer = UNDER_ARMOR_LAYER
	user.update_inv_wear_id()
	user.update_inv_gloves()

/obj/item/clothing/ring/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Middle click to adjust whether the ring is layered above or below your character's sleeves. This is an experimental feature, and might require some fidgeting to get working.")

/obj/item/clothing/ring/aalloy
	name = "decrepit ring"
	desc = "A coil of rotted metal."
	icon_state = "ring_a"

/obj/item/clothing/ring/bronze
	name = "bronze ring"
	desc = "A ring of bronzen resilience."
	icon_state = "ring_b"
	materia = list(/datum/materia_aspect/motion)

/obj/item/clothing/ring/silver
	name = "silver ring"
	desc = "A ring of silvered glimmerance."
	icon_state = "ring_s"
	is_silver = TRUE
	is_lesser_silver = TRUE
	materia = list(/datum/materia_aspect/lunar)

/obj/item/clothing/ring/silver/cleric
	name = "clerical silver ring"
	desc = "A ring of silvered glimmerance, detailed with the etchings of a faith-militance's creed. In the closing daes of Psydonia's ancient calamity, such jewelry was worn \
	by the first crusaders; those who had been endowed with the power to invoke the miracles of His tenmost angels. Nowadaes, it is worn by their innumerable descendants in veneration."
	sellprice = 25

/obj/item/clothing/ring/gold
	name = "gold ring"
	desc = "A ring of golden beauty."
	icon_state = "ring_g"

/obj/item/clothing/ring/blacksteel
	name = "blacksteel ring"
	desc = "A ring of mythical blacksteel."
	icon_state = "ring_bs"
	materia = list(/datum/materia_aspect/defense)

/obj/item/clothing/ring/jade
	name = "jade ring"
	desc = "A ring of emeraldine wisdom."
	icon_state = "ring_jade"

/obj/item/clothing/ring/coral
	name = "heartstone ring"
	desc = "A ring of aeotal fortitude."
	icon_state = "ring_coral"

/obj/item/clothing/ring/onyxa
	name = "onyxa ring"
	desc = "A ring of obsidianic mystique."
	icon_state = "ring_onyxa"

/obj/item/clothing/ring/shell
	name = "shell ring"
	desc = "A ring of pearled surprise."
	icon_state = "ring_shell"

/obj/item/clothing/ring/amber
	name = "amber ring"
	desc = "A ring of sunglossed wonder."
	icon_state = "ring_amber"

/obj/item/clothing/ring/turq
	name = "cerulite ring"
	desc = "A ring of aquatic fascination."
	icon_state = "ring_turq"

/obj/item/clothing/ring/rose
	name = "rosestone ring"
	desc = "A ring of chiseled love."
	icon_state = "ring_rose"

/obj/item/clothing/ring/opal
	name = "opal ring"
	desc = "A ring of ever-shifting hues."
	icon_state = "ring_opal"

/obj/item/clothing/ring/porcelain
	name = "porcelain ring"
	desc = "A ring of shining porcelain."
	icon_state = "ring_porcelain"
	toggle_icon_state = FALSE

/obj/item/clothing/ring/active
	var/active = FALSE
	desc = "A golden ring that bears a runic enigma, capable of nullifying all incoming magicka. The runic enigma pulsates with crimson light, rendering me invulnerable to arcynic violence!"
	var/cooldowny
	var/cdtime
	var/activetime
	var/activate_sound

/obj/item/clothing/ring/active/attack_right(mob/user)
	if(loc != user)
		return
	if(cooldowny)
		if(world.time < cooldowny + cdtime)
			to_chat(user, span_warning("Nothing happens."))
			return
	user.visible_message(span_warning("[user] twists the [src]!"))
	if(activate_sound)
		playsound(user, activate_sound, 100, FALSE, -1)
	cooldowny = world.time
	addtimer(CALLBACK(src, PROC_REF(demagicify)), activetime)
	active = TRUE
	update_icon()
	activate(user)

/obj/item/clothing/ring/active/proc/activate(mob/user)
	user.update_inv_wear_id()

/obj/item/clothing/ring/active/proc/demagicify()
	active = FALSE
	update_icon()
	if(ismob(loc))
		var/mob/user = loc
		user.visible_message(span_warning("The ring settles down."))
		user.update_inv_wear_id()


/obj/item/clothing/ring/active/nomag
	name = "ring of null magic"
	icon_state = "ruby"
	desc = "A golden ring that bears a runic enigma, capable of nullifying all incoming magicka. Unfortuantely, like with most magic rings, its powers can only be used sparingly."
	activate_sound = 'sound/magic/antimagic.ogg'
	cdtime = 10 MINUTES
	activetime = 30 SECONDS
	sellprice = 100

/obj/item/clothing/ring/active/nomag/update_icon()
	..()
	if(active)
		icon_state = "rubyactive"
	else
		icon_state = "ruby"

/obj/item/clothing/ring/active/nomag/activate(mob/user)
	. = ..()
	AddComponent(/datum/component/anti_magic, TRUE, FALSE, FALSE, ITEM_SLOT_RING, INFINITY, FALSE)

/obj/item/clothing/ring/active/nomag/demagicify()
	. = ..()
	var/datum/component/magcom = GetComponent(/datum/component/anti_magic)
	if(magcom)
		magcom.ClearFromParent()

/obj/item/clothing/ring/active/nomag/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right click to activate the ring's ward, which provides temporary invulnerability against all direct magical attacks for thirty seconds.")
	. += span_info("Wearers with unholy ailments are also rendered invulnerable to being sundered by silver weaponry, for the ward's duration.")
	. += span_info("Once the ring's ward is exhausted, it'll require ten minutes to recharge enough power for another activation.")

//gold rings
/obj/item/clothing/ring/emerald
	name = "gemerald ring"
	icon_state = "g_ring_emerald"
	desc = "A beautiful golden ring with a polished gemerald set into it."
	smeltresult = /obj/item/roguegem/green

/obj/item/clothing/ring/ruby
	name = "rontz ring"
	icon_state = "g_ring_ruby"
	desc = "A beautiful golden ring with a polished rontz set into it."
	smeltresult = /obj/item/roguegem/ruby

/obj/item/clothing/ring/topaz
	name = "toper ring"
	icon_state = "g_ring_topaz"
	desc = "A beautiful golden ring with a polished toper set into it."
	smeltresult = /obj/item/roguegem/yellow

/obj/item/clothing/ring/quartz
	name = "blortz ring"
	icon_state = "g_ring_quartz"
	desc = "A beautiful golden ring with a polished blortz set into it."
	smeltresult = /obj/item/roguegem/blue

/obj/item/clothing/ring/sapphire
	name = "saffira ring"
	icon_state = "g_ring_sapphire"
	desc = "A beautiful golden ring with a polished saffira set into it."
	smeltresult = /obj/item/roguegem/violet

/obj/item/clothing/ring/diamond
	name = "dorpel ring"
	icon_state = "g_ring_diamond"
	desc = "A beautiful golden ring with a polished dorpel set into it."
	smeltresult = /obj/item/roguegem/diamond

///

/obj/item/clothing/ring/signet
	name = "gold signet ring"
	icon_state = "signet"
	desc = "A ring of opulent gold, bearing the Lord's symbol. Its face is cut to seal writs of ducal importance, and a fresh bead of tallow rests in the underside."
	var/tallowed = FALSE
	var/tallow_color = "red"

/obj/item/clothing/ring/signet/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Certain letters can be folded and stamped with the ring, which proves minor financial benefits.")
	. += span_info("Pressed upon a quest scroll by a Steward, Clerk, or Grand Duke, the ring stamps it LEVY EXEMPT - waiving the Crown's Contract Levy on its reward.")

/obj/item/clothing/ring/signet/attack_right(mob/user)
	. = ..()
	if(tallowed)
		if(alert(user, "SCRAPE THE TALLOW OFF?", "SIGNET RING", "YES", "NO") != "NO")
			tallowed = FALSE
			update_icon()

/obj/item/clothing/ring/signet/update_icon()
	. = ..()
	if(tallowed)
		icon_state = "[initial(icon_state)]_[tallow_color]_stamp"
	else
		icon_state = initial(icon_state)

/obj/item/clothing/ring/signet/silver
	name = "silver signet ring"
	icon_state = "signet_silver"
	desc = "A ring of glistening silver, bearing the Lord's symbol. Its face is cut to seal writs of ducal importance, a bead of tallow nested in the underside."
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/ring/signet/psy
	name = "psydonian signet ring"
	icon_state = "psysignet"
	desc = "A ring of blessed silver, bearing the Archbishop's symbol. Its face is cut to seal writs of religious importance, a bead of tallow nested in the underside."
	is_silver = TRUE

/obj/item/clothing/ring/signet/psy/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Stamping a folded ACCUSATION or CONFESSION will increase the amount of MARQUES it'll reward, once sent through the HERMES.")
	. += span_info("Packing an INDEXER into an ACCUSATION or CONFESSION before folding-and-stamping it will further amplify this financial bonus.")

/obj/item/clothing/ring/signet/psy/g
	name = "psydonian gold signet ring"
	icon_state = "psysignet_gold"
	desc = "A ring of opulent gold, embodying the Naledian belief in Psydon's eternity. Its face is cut to seal writs of religious importance, a bead of tallow nested in the underside."
	is_silver = FALSE

///

/obj/item/clothing/ring/emeralds
	name = "silver gemerald ring"
	desc = "A glimmering silver ring with a polished gemerald set into it."
	icon_state = "s_ring_emerald"
	smeltresult = /obj/item/roguegem/green
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/ring/rubys
	name = "silver rontz ring"
	desc = "A glimmering silver ring with a polished rontz set into it."
	icon_state = "s_ring_ruby"
	smeltresult = /obj/item/roguegem/ruby
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/ring/topazs
	name = "silver toper ring"
	desc = "A glimmering silver ring with a polished toper set into it."
	icon_state = "s_ring_topaz"
	smeltresult = /obj/item/roguegem/yellow
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/ring/quartzs
	name = "silver blortz ring"
	desc = "A glimmering silver ring with a polished blortz set into it."
	icon_state = "s_ring_quartz"
	smeltresult = /obj/item/roguegem/blue
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/ring/sapphires
	name = "silver saffira ring"
	desc = "A glimmering silver ring with a polished saffira set into it."
	icon_state = "s_ring_sapphire"
	smeltresult = /obj/item/roguegem/violet
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/ring/diamonds
	name = "silver dorpel ring"
	desc = "A glimmering silver ring with a polished dorpel set into it."
	icon_state = "s_ring_diamond"
	smeltresult = /obj/item/roguegem/diamond
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/ring/duelist
	name = "duelist's ring"
	desc = "Born out of duelists desire for theatrics, this ring denotes a proposal — an honorable duel, with stakes set ahigh.\nIf both duelists wear this ring, successful baits will off balance them, and clashing disarms will never be unlikely.\n<i>'You shall know his name. You shall know his purpose. You shall die.'</i>"
	icon_state = "ring_duel"

/////////////////////////
// Wedding Rings/Bands //
/////////////////////////

// These are meant to not be smelted down for anything or sell for much. Loadout items for roleplay, kinda simple.
// Also, can rename their name/desc to put parnters name in it and stuff. Some customization. TODO: allow sprite selection between 2-3 types of wedding band sprites.
/obj/item/clothing/ring/band
	name = "silver wedding band"
	desc = "A glimmering wedding band of silver, ornately decorated with the engravings of a lover's name."
	icon_state = "s_ring_wedding"
	var/choicename = FALSE
	var/choicedesc = FALSE
	is_silver = FALSE //Love wins.

/obj/item/clothing/ring/band/attack_right(mob/user)
	if(choicename)
		return
	if(choicedesc)
		return
	var/current_time = world.time
	var/namechoice = input(user, "Input a new name", "Rename Object")
	var/descchoice = input(user, "Input a new description", "Describe Object")
	if(namechoice)
		name = namechoice
		choicename = TRUE
	if(descchoice)
		desc = descchoice
		choicedesc = TRUE
	else
		return
	if(world.time > (current_time + 30 SECONDS))
		return

/obj/item/clothing/ring/band/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-click to add a custom name and description to the wedding band.")
	. += span_info("If your character is meant to be already married to someone else, offer the ring to them while they are offering theirs to you. This will mark you as spouses, but will not change your names.")

/obj/item/clothing/ring/band/gold
	name = "gold wedding band"
	desc = "A beautiful wedding band of gold, ornately decorated with the engravings of a lover's name."
	icon_state = "g_ring_wedding"

/obj/item/clothing/ring/band/bronze
	name = "bronze wedding band"
	desc = "A resilient wedding band of bronze, ornately decorated with the engravings of a lover's name."
	icon_state = "b_ring_wedding"

/obj/item/clothing/ring/band/aalloy
	name = "decrepit wedding band"
	desc = "A decaying wedding band of rotted metal, ornately decorated with the engravings of a lover's name."
	icon_state = "a_ring_wedding"
	color = "#bb9696"
	anvilrepair = null

/obj/item/clothing/ring/band/paalloy
	name = "ancient wedding band"
	desc = "An enchanting wedding band of polished gilbranze, ornately decorated with the engravings of a lover's name."
	icon_state = "a_ring_wedding"

/////////////////////////
// Blacksteel Rings	//
/////////////////////////

/obj/item/clothing/ring/emeraldbs
	name = "gemerald ring of blacksteel"
	icon_state = "bs_ring_emerald"
	desc = "A mythical blacksteel ring with a polished Gemerald set into it."
	sellprice = 295

/obj/item/clothing/ring/rubybs
	name = "rontz ring of blacksteel"
	icon_state = "bs_ring_ruby"
	desc = "A mythical blacksteel ring with a polished Rontz set into it."
	sellprice = 355

/obj/item/clothing/ring/topazbs
	name = "toper ring of blacksteel"
	icon_state = "bs_ring_topaz"
	desc = "A mythical blacksteel ring with a polished Toper set into it."
	sellprice = 380

/obj/item/clothing/ring/quartzbs
	name = "blortz ring of blacksteel"
	icon_state = "bs_ring_quartz"
	desc = "A mythical blacksteel ring with a polished Blortz set into it."
	sellprice = 345

/obj/item/clothing/ring/sapphirebs
	name = "saffira ring of blacksteel"
	icon_state = "bs_ring_sapphire"
	desc = "A mythical blacksteel ring with a polished Saffira set into it."
	sellprice = 300

/obj/item/clothing/ring/diamondbs
	name = "dorpel ring of blacksteel"
	icon_state = "bs_ring_diamond"
	desc = "A mythical blacksteel ring with a polished Dorpel set into it."
	sellprice = 370

/////////////////////////
// Stat-Boosting Rings //
/////////////////////////

//Anything above +1 that bestows positive traits or has no downsides should be restricted to higher-tier dungeons and loot pools.
//Anything below that - either a +1, or anything that comes with a negative trait or malus - should be acceptable for lower-tier dungeons and loot pools.
//These rings shouldn't be craftable under any circumstance, unless it involves combining multiple rings or rare components. Don't add recipes unless you absolutely know what you're doing.

/obj/item/clothing/ring/statgemerald
	name = "ring of swiftness"
	desc = "A gemerald ring, glimmering with verdant brilliance. The closer your hand drifts to it, the stronger that the wind howls."
	icon_state = "g_newring_emerald"
	sellprice = 222
	var/active_item

/obj/item/clothing/ring/statgemerald/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_RING)
		active_item = TRUE
		to_chat(user, span_green("'..the way of lyfe, bountiful but fleeting..'"))
		user.change_stat(STATKEY_SPD, 1)
		user.change_stat(STATKEY_LCK, 1)
	return

/obj/item/clothing/ring/statgemerald/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_green("'..but without an end to the journey, what would become of lyfe's meaning?'"))
		user.change_stat(STATKEY_SPD, -1)
		user.change_stat(STATKEY_LCK, -1)
		active_item = FALSE
	return

/obj/item/clothing/ring/statonyx
	name = "ring of vitality"
	desc = "An onyx ring, shining with violet determination. The closer your hand drifts to it, the faster your heart pounds."
	icon_state = "g_newring_quartz"
	sellprice = 222
	var/active_item

/obj/item/clothing/ring/statonyx/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_RING)
		active_item = TRUE
		to_chat(user, span_purple("'..the way of blood, shed from you in vain..'"))
		user.change_stat(STATKEY_CON, 1)
		user.change_stat(STATKEY_WIL, 1)
	return

/obj/item/clothing/ring/statonyx/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_purple("'..but if you don't stand for those who cannot, who will?'"))
		user.change_stat(STATKEY_CON, -1)
		user.change_stat(STATKEY_WIL, -1)
		active_item = FALSE
	return

/obj/item/clothing/ring/statamythortz
	name = "ring of wisdom"
	desc = "A saffira ring, crackling with azuric fascination. The closer your hand drifts to it, the clearer your mind becomes."
	icon_state = "g_newring_sapphire"
	sellprice = 222
	var/active_item

/obj/item/clothing/ring/statamythortz/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_RING)
		active_item = TRUE
		to_chat(user, span_rose("'..the way of knowledge, cursing its pursuers with inzanity..'"))
		user.change_stat(STATKEY_INT, 1)
		user.change_stat(STATKEY_PER, 1)
	return

/obj/item/clothing/ring/statamythortz/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_rose("'..but if we root ourselves in the thoughtless, how else will we progress?'"))
		user.change_stat(STATKEY_INT, -1)
		user.change_stat(STATKEY_PER, -1)
		active_item = FALSE
	return

/obj/item/clothing/ring/statrontz
	name = "ring of courage"
	desc = "A rontz ring, radiating with crimson authority. The closer your hand drifts to it, the tighter your knuckles curl."
	icon_state = "g_newring_ruby"
	sellprice = 222
	var/active_item

/obj/item/clothing/ring/statrontz/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_RING)
		active_item = TRUE
		to_chat(user, span_red("'..the way of death, indiscriminate and total..'"))
		user.change_stat(STATKEY_STR, 1)
		ADD_TRAIT(user, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
	return

/obj/item/clothing/ring/statrontz/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_red("'..but without violence, what would stop evil from triumphing?'"))
		user.change_stat(STATKEY_STR, -1)
		REMOVE_TRAIT(user, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
		active_item = FALSE
	return

/obj/item/clothing/ring/statgemerald/antiquarian
	sellprice = 30
	desc = "A gemerald ring, glimmering with verdant brilliance. The closer your hand drifts to it, the stronger that the wind howls. The precious stone has chipped with long use, and is quite worthless except in its magick."
/obj/item/clothing/ring/statonyx/antiquarian
	sellprice = 30
	desc = "An onyx ring, shining with violet determination. The closer your hand drifts to it, the faster your heart pounds. The precious stone has chipped with long use, and is quite worthless except in its magick."
/obj/item/clothing/ring/statamythortz/antiquarian
	sellprice = 30
	desc = "A saffira ring, crackling with azuric fascination. The closer your hand drifts to it, the clearer your mind becomes. The precious stone has chipped with long use, and is quite worthless except in its magick."
///

/obj/item/clothing/ring/statdorpel
	name = "ring of omnipotence"
	desc = "A dorpel ring, glowing with resplendent beauty. The closer your hand drifts to it, the more that your fears melt away."
	icon_state = "newmulticolor"
	smeltresult = /obj/item/riddleofsteel
	is_silver = TRUE
	sellprice = 777
	var/active_item

/obj/item/clothing/ring/statdorpel/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_RING)
		active_item = TRUE
		to_chat(user, span_blue("'..the way of hope, unbreakable and unifying..'"))
		user.change_stat(STATKEY_SPD, 1)
		user.change_stat(STATKEY_LCK, 1)
		user.change_stat(STATKEY_INT, 1)
		user.change_stat(STATKEY_PER, 1)
		user.change_stat(STATKEY_CON, 1)
		user.change_stat(STATKEY_WIL, 1)
		user.change_stat(STATKEY_STR, 1)
		ADD_TRAIT(user, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
		ADD_TRAIT(user, TRAIT_INFINITE_STAMINA, TRAIT_GENERIC)
	return

/obj/item/clothing/ring/statdorpel/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_blue("'..I know that kindness exists, for I am kind..' </br>'..I know hope exists, for I have hope..' </br>'..and I know love exists, for I love.'"))
		user.change_stat(STATKEY_SPD, -1)
		user.change_stat(STATKEY_LCK, -1)
		user.change_stat(STATKEY_INT, -1)
		user.change_stat(STATKEY_PER, -1)
		user.change_stat(STATKEY_CON, -1)
		user.change_stat(STATKEY_WIL, -1)
		user.change_stat(STATKEY_STR, -1)
		REMOVE_TRAIT(user, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
		REMOVE_TRAIT(user, TRAIT_INFINITE_STAMINA, TRAIT_GENERIC)
		active_item = FALSE
	return

///

/obj/item/clothing/ring/dragon_ring
	name = "dragonstone ring"
	icon_state = "dragonring" //Should be safe for vampyres to wear, as the ring itself isn't made of silver. If they've suffered enough to make this ring, they should be able to wear it.
	desc = "A gilded blacksteel ring with a drake's head, sculpted from silver. Perched within its sockets is a blortz and saffira - each, crackling with the reflection of a raging fire."
	smeltresult = /obj/item/ingot/draconic
	sellprice = 666
	var/active_item

/obj/item/clothing/ring/dragon_ring/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_RING)
		active_item = TRUE
		to_chat(user, span_suicide("Draconic fire courses through my veins! I feel powerful!"))
		user.change_stat(STATKEY_STR, 2)
		user.change_stat(STATKEY_CON, 2)
		user.change_stat(STATKEY_WIL, 2)
		update_icon()
	return

/obj/item/clothing/ring/dragon_ring/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_suicide("A chilling sensation courses through my body, and the ring's heat remains oh-so-alluring.. </br>..yet, one must wonder.. could such fiery strength withstand a forge's heat?"))
		user.change_stat(STATKEY_STR, -2)
		user.change_stat(STATKEY_CON, -2)
		user.change_stat(STATKEY_WIL, -2)
		active_item = FALSE
		update_icon()
	return

/obj/item/clothing/ring/dragon_ring/update_icon()
	..()
	if(active_item)
		icon_state = "factive"
	else
		icon_state = "dragonring"

/obj/item/clothing/ring/lief_ring
	name = "Blortz Blacksteel Engagement Ring"
	desc = "A promise bound in blacksteel and a memory to stand the tests of time. The glimmering gem winks back at you to remind you of a time unchanged. Delicately engraved on the inside of the band, Always there for you. -Lief."
	icon_state = "blacksteel_blortz"
