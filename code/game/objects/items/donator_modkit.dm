// Parent to donator_fluff_items.dm, and the root for all enchanting kit-related code.

// Handles donator modkit code - basically akin to old Citadel/F13 modkit donator system. TL;DR - click the assigned modkit to the object type's parent, it'll change it into the child. Modkits, aka enchanting kits, are what you get.
// In essence, this allows for someone to reskin a certain piece of equipment to whatever they see fit. Generally restricted to either Donator- or Triumph-centric items.|

// Two things to note;
	// Weapon-specific morphing elixirs are available under "enchantingkit/weapon". Make sure the resulting item(s) has "rogueweapon/example/[X]" as its path, or else the reskinning code'll screw up.
	// Morphing elixirs with multiple target items always use the listed path closest to the item's own, so the order of target_items doesn't matter.

/obj/item/enchantingkit
	name = "morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item."
	icon = 'icons/obj/items/donor_objects.dmi'	// We default to here just to avoid tons of unneeded sprites.
	icon_state = "enchanting_kit"
	grid_width = 32
	grid_height = 64
	w_class = WEIGHT_CLASS_SMALL	//So can fit in a bag, we don't need these large. They're just used to apply to items.
	var/list/target_items = list()
	/// Result item we'll exchange it to. Currently /weapon/ type kits use this as an example they'll copy all the visual data from. Keep this in mind if this never gets properly refactored!
	var/result_item = null
	/// Whether we'll be looking for exact types in target_items. This generally should be TRUE unless the user wants the elixir to be used on subtypes as well.
	var/exact_type = FALSE
	/// Basically checks whether anything forked off the listed paths can be transformed, or if it'll only work with the specifically-listed items. Tick this to TRUE if you want to avoid unintentional upgrades.
	var/custom_name = FALSE
	/// Similar to using a quill on an item, this attaches the original item's name onto the newly-transformed one (like "plate arm harness (bracers)".) If ticked, transforming an item makes it completely adopt the new name.
	var/reject_artifacts = FALSE
	/// Swaps the item for a new result item instead of only changing its look. For results with behavior of their own.
	var/replaces_item = FALSE

/obj/item/enchantingkit/proc/get_target_type(obj/item/I)
	if(exact_type)
		if(I.type in target_items)
			return I.type
		if(!HAS_TRAIT(I, TRAIT_RELIC))
			return null
		var/base_type = type2parent(I.type)
		while(base_type && is_abstract(base_type))
			base_type = type2parent(base_type)
		return (base_type in target_items) ? base_type : null
	var/current_type = I.type
	while(current_type)
		if(current_type in target_items)
			return current_type
		current_type = type2parent(current_type)
	return null

/obj/item/enchantingkit/pre_attack(obj/item/I, mob/user)
	if(!I || !user)
		return ..()

	if(!is_type_in_list(I, target_items))
		return ..()

	var/target_type = get_target_type(I)
	if(!target_type)
		to_chat(user, span_warning("[src] doesn't know how to morph [I]."))
		return TRUE

	var/R_type = target_items[target_type] || result_item
	if(!R_type)
		CRASH("No result_item on a donator kit while R_type was empty. Something went wrong.")

	if(I.item_flags & NO_RESKIN) // the above code is giving me a headache. i'm just putting this here, it's OK.
		to_chat(user, span_warning("[I] cannot be morphed."))
		return TRUE

	if(I.GetComponent(/datum/component/conjured_item))
		to_chat(user, span_warning("[src] cannot morph conjured items."))
		return TRUE

	var/is_relic = HAS_TRAIT(I, TRAIT_RELIC)
	if(is_relic && reject_artifacts)
		to_chat(user, span_warning("[src] cannot morph artifacts."))
		return TRUE

	if(is_relic || !replaces_item)
		var/obj/item/look = new R_type()
		to_chat(user, span_notice("You apply the [src] to [I], using the enchanting dust and tools to turn it into [look]."))
		if(is_relic)
			I.add_look_text(look.name, look.desc)
		else
			I.name = custom_name ? look.name : "[look.name] <font size = 1>([I.name])</font>"
			I.desc = look.desc
		I.adopt_look(look)
		qdel(look)
		I.update_slot_icon()
		user.update_inv_hands()
		user.update_body()
		qdel(src)
		return TRUE

	if(I.loc == user)
		// pulls from hands/slots/inventory cleanly
		user.temporarilyRemoveItemFromInventory(I, TRUE)

	remove_item_from_storage(I)
	var/turf/T = get_turf(user)
	if(!T)
		T = get_turf(I)
	if(!T)
		to_chat(user, span_warning("Nowhere to morph [I]."))
		return TRUE

	var/obj/item/R = new R_type(T)
	if(istype(I, /obj/item/rogueweapon) && istype(R, /obj/item/rogueweapon))
		var/obj/item/rogueweapon/old_weapon = I
		old_weapon.transfer_implement_state(R, user)
	to_chat(user, span_notice("You apply the [src] to [I], using the enchanting dust and tools to turn it into [R]."))
	if(custom_name == FALSE)
		R.name += " <font size = 1>([I.name])</font>"
	else
		R.name = R.name
	if(I.polished == 4)
		R.apply_full_polish()
	else
		I.polished = R.polished
	if(I.has_item_quality)
		R.item_quality = I.item_quality
	qdel(I)
	if(!user.put_in_hands(R))
		R.forceMove(get_turf(user))

	if(ismob(user))
		var/mob/M = user
		M.update_body()

	qdel(src)
	return TRUE

/obj/item/proc/add_look_text(look_name, look_desc)
	if(look_name_text)
		name = replacetextEx(name, look_name_text, "")
	if(look_desc_text)
		desc = replacetextEx(desc, look_desc_text, "")
	look_name_text = " <font size = 1>([look_name])</font>"
	look_desc_text = look_desc ? "</br>\"[look_desc]\"" : null
	name += look_name_text
	desc += look_desc_text

/obj/item/proc/get_base_icon_state()
	return look_icon_state || initial(icon_state)

/obj/item/proc/adopt_look(obj/item/look)
	cut_overlays()
	icon = look.icon
	icon_state = look.icon_state
	look_icon_state = look.icon_state
	item_state = look.item_state
	gripsprite = look.gripsprite
	override_state = gripsprite ? look.icon_state : null
	lefthand_file = look.lefthand_file
	righthand_file = look.righthand_file
	mob_overlay_icon = look.mob_overlay_icon
	alternate_worn_layer = look.alternate_worn_layer
	worn_x_dimension = look.worn_x_dimension
	worn_y_dimension = look.worn_y_dimension
	inhand_x_dimension = look.inhand_x_dimension
	inhand_y_dimension = look.inhand_y_dimension
	worn_offsets = look.worn_offsets
	bigboy = look.bigboy
	dropshrink = look.dropshrink
	pixel_x = look.pixel_x
	pixel_y = look.pixel_y
	icon_angle = look.icon_angle
	icon_angle_wielded = look.icon_angle_wielded
	experimental_inhand = look.experimental_inhand
	experimental_onhip = look.experimental_onhip
	experimental_onback = look.experimental_onback
	sleeved = look.sleeved
	sleevetype = look.sleevetype
	nodismemsleeves = look.nodismemsleeves
	boobed = look.boobed
	boobed_detail = look.boobed_detail
	sleeved_detail = look.sleeved_detail
	detail_tag = look.detail_tag
	detail_color = look.detail_color
	altdetail_tag = look.altdetail_tag
	altdetail_color = look.altdetail_color
	bloody_icon = look.bloody_icon
	bloody_icon_state = look.bloody_icon_state
	dam_icon = look.dam_icon
	dam_icon_state = look.dam_icon_state
	var/list/look_highlight = look.get_examine_highlight_status()
	examine_highlight_severity = look_highlight?[1]
	examine_highlight_desc = look_highlight?[2]
	remove_atom_colour(FIXED_COLOUR_PRIORITY)
	if(look.color)
		add_atom_colour(look.color, FIXED_COLOUR_PRIORITY)
	onprop = null
	adopted_onmob_props = list()
	for(var/prop_tag in list("gen", "wielded", "altgrip", "onbelt", "onback"))
		adopted_onmob_props[prop_tag] = look.getonmobprop(prop_tag)
	refresh_detail_overlay()
	update_damaged_state()
	var/datum/component/decal/blood/blood_decal = GetComponent(/datum/component/decal/blood)
	if(blood_decal)
		blood_decal.generate_appearance()
		blood_decal.apply()
	update_transform()

/obj/item/rogueweapon/adopt_look(obj/item/rogueweapon/look)
	if(istype(look))
		sheathe_icon = look.sheathe_icon
		if(!look.base_implement_name)
			base_implement_name = null
	return ..()

/obj/item/rogueweapon/scabbard/gwstrap/nodachi/adopt_look(obj/item/look)
	. = ..()
	adopted_onmob_props = null
	hol_comp?.update_icon()

/obj/item/rogueweapon/spellbook/adopt_look(obj/item/rogueweapon/spellbook/look)
	. = ..()
	if(istype(look))
		base_icon_state = look.base_icon_state
		picked = look.picked
	update_icon()

/obj/item/clothing/suit/roguetown/armor/gambeson/adopt_look(obj/item/look)
	. = ..()
	shiftable = FALSE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/adopt_look(obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/look)
	. = ..()
	if(istype(look))
		hasloadedsprite = look.hasloadedsprite
	update_icon()

/obj/item/enchantingkit/weapon/pre_attack(obj/item/I, mob/user)
	if(!I || !user)
		return ..()

	if(I.item_flags & NO_RESKIN)
		to_chat(user, span_warning("[I] cannot be morphed."))
		return TRUE

	if(!isturf(I.loc))
		to_chat(user, span_info("This should be on the floor, lest I spill it onto myself."))
		return

	if(!istype(I, /obj/item/rogueweapon))
		return ..()

	if(!is_type_in_list(I, target_items))
		return ..()

	var/R_type = get_target_type(I) ? result_item : null

	if(!R_type)
		to_chat(user, span_warning("[src] doesn't know how to morph [I]."))
		return TRUE

	var/obj/item/rogueweapon/RI = R_type
	var/obj/item/rogueweapon/TI = I
	TI.icon = RI::icon
	TI.icon_state = RI::icon_state
	TI.look_icon_state = RI::icon_state
	TI.item_state = RI::item_state
	TI.override_state = RI::icon_state
	TI.lefthand_file = RI::lefthand_file
	TI.righthand_file = RI::righthand_file
	TI.sheathe_icon = RI::sheathe_icon ? RI::sheathe_icon : TI.sheathe_icon
	TI.bigboy = RI::bigboy
	TI.gripsprite = RI::gripsprite
	if(!TI.gripsprite)
		TI.override_state = null
	TI.examine_highlight_severity = RI::examine_highlight_severity
	TI.examine_highlight_desc = RI::examine_highlight_desc
	TI.twirly = RI::twirly
	TI.twirl_speed = RI::twirl_speed
	TI.twirl_verb = RI::twirl_verb
	TI.twirl_sound = RI::twirl_sound
	TI.twirl_flourish_sound = RI::twirl_flourish_sound
	TI.twirl_cmode = RI::twirl_cmode
	TI.fumble_chance = RI::fumble_chance

	to_chat(user, span_notice("You apply the [src] to [I], using the enchanting dust and tools to turn it into [RI::name]."))
	if(HAS_TRAIT(I, TRAIT_RELIC))
		I.add_look_text(RI::name, RI::desc)
		I.adopted_onmob_props = null
		I.onprop = null
	else
		I.name = custom_name ? RI::name : "[RI::name] <font size = 1>([I.name])</font>"
		I.desc = RI::desc
	I.update_transform()

	if(ismob(user))
		var/mob/M = user
		M.update_body()

	qdel(src)
	return TRUE

/obj/item/enchantingkit/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-clicking the appropriate item with this elixir will gift it a unique appearance.")

/obj/item/heelkit
	name = "heel-morphing elixir" // NOT ACTUALLY AN ENCHANTING KIT. Just wasn't sure where to put it, given its niche use.
	desc = "A small container of special morphing dust, specially designed to add heels to any foot-garment lacking them. Arcyne innovations have now reached fashion, much to the dismay of Otavan heel-smiths."
	icon = 'icons/obj/items/donor_objects.dmi'
	icon_state = "enchanting_kit"
	w_class = WEIGHT_CLASS_SMALL

/obj/item/heelkit/pre_attack(obj/item/I, mob/user)
	if(!user || !I)
		return
	if(!istype(I, /obj/item/clothing/shoes/roguetown))
		to_chat(user, span_warning("These are not the appropriate type of item for this elixir."))
		return
	I.visible_message(span_notice("The dust sparkles over the item, the contours shifting as \the [I] grows a pair of heels..?"))
	var/datum/component/SFX = I.GetComponent(/datum/component/item_equipped_movement_rustle)
	if(SFX)
		qdel(SFX)
	I.name += " (heeled)"
	var/datum/component/item_equipped_movement_rustle/heels = I.AddComponent(/datum/component/item_equipped_movement_rustle, SFX_HEELS, 2)
	if(ismob(I.loc))
		heels.on_equip(I, I.loc)
	var/obj/item/clothing/shoes/roguetown/SH = I
	SH.stepnoise_flag = STEPNOISE_HEELS
	do_sparks(2, TRUE, get_turf(SH))
	qdel(src)

// Donor Kits, Universal.
	// Not locked to any CKEY, accessable so long as you have the in-game "donator" status. Easily retrofittable into the main game without much issue, if desired.

/obj/item/enchantingkit/sabatons
	name = "'Foot Plates' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a set of Steel Plated Boots."
	target_items = list(
		/obj/item/clothing/shoes/roguetown/boots/armor							= /obj/item/clothing/shoes/roguetown/boots/armor/bare
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/maillekini
	name = "'Maillekini' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Bronze Hauberk, an Iron Hauberk, or a Steel Hauberk."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/bronze			= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/bronze/donator,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron				= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/donator,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk					= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/donator
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/beltedbackpack
	name = "'Belted Backpack' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Backpack. Note \
	that this will dissolve any items stored inside the chosen Backpack; make sure to empty it out, beforehand!"
	target_items = list(/obj/item/storage/backpack/rogue/backpack)
	result_item = /obj/item/storage/backpack/rogue/backpack/donator_beltpack
	custom_name = TRUE

/obj/item/enchantingkit/gothicironarmor
	name = "'Gothic Iron Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Breastplate, an Iron Halfplate, or a set of Iron Plate Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/scale/iron		= /obj/item/clothing/suit/roguetown/armor/plate/iron/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/full/iron			= /obj/item/clothing/suit/roguetown/armor/plate/full/iron/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/iron				= /obj/item/clothing/suit/roguetown/armor/plate/iron/donator_gothic
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/gothicsteelarmor
	name = "'Gothic Steel Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Chestplate, a Steel Cuirass, a set of Steel Halfplate, or a set of Steel Plate Armor, alongside \
	its Fluted and Psydonic variants."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/ornate/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/fluted/ornate				= /obj/item/clothing/suit/roguetown/armor/plate/fluted/ornate/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted				= /obj/item/clothing/suit/roguetown/armor/plate/full/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/fluted					= /obj/item/clothing/suit/roguetown/armor/plate/fluted/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass					= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/scale						= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/full						= /obj/item/clothing/suit/roguetown/armor/plate/full/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate							= /obj/item/clothing/suit/roguetown/armor/plate/donator_gothic
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/gothicburgeonet
	name = "'Gothic Burgeonet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet, or Sallet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface		= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/burgeonet,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/burgeonet,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface				= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/burgeonet,
		/obj/item/clothing/head/roguetown/helmet/sallet							= /obj/item/clothing/head/roguetown/helmet/sallet/burgeonet
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/gothicornatecuirass
	name = "'Ornate Gothic Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to make a Fluted Cuirass or Half-Plate appear like a Gothic Fluted Cuirass, instead of the plainer design present in \
	the 'Gothic Steel Armor' morphing elixir."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_gothic,
		/obj/item/clothing/suit/roguetown/armor/plate/fluted					= /obj/item/clothing/suit/roguetown/armor/plate/fluted/donator_gothic_ornate
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/gothicpsydoniccuirass
	name = "Psydonic Gothic Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to make a Psydonic Cuirass appear like a Gothic Cuirass, instead of the more ornate design present in the \
	'Gothic Steel Armor' morphing elixir."
	target_items = list(/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate)
	result_item = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_ornate
	custom_name = TRUE

/obj/item/enchantingkit/gothicsallet
	name = "'Gothic Visored Sallet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Visored Sallet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/sallet/visored			= /obj/item/clothing/head/roguetown/helmet/sallet/visored/gothic
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/croppedhaubergeon
	name = "'Cropped Haubergeon' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Bronze Haubergeon, an Iron Haubergeon, or a Steel Haubergeon."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/bronze		= /obj/item/clothing/suit/roguetown/armor/chainmail/bronze/donator,
		/obj/item/clothing/suit/roguetown/armor/chainmail/iron			= /obj/item/clothing/suit/roguetown/armor/chainmail/iron/donator,
		/obj/item/clothing/suit/roguetown/armor/chainmail				= /obj/item/clothing/suit/roguetown/armor/chainmail/donator
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

// Visually look skimpier for coverage, so making them reject artifacts for now.
/obj/item/enchantingkit/heartplate
	reject_artifacts = TRUE
	name = "'Heartplate' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Bronze Cuirass, an Iron Breastplate, a Steel Cuirass, or a set of Leather Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/holysee 	= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/heartplate,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/bronze			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/bronze/heartplate,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/heartplate,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass					= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/heartplate,
		/obj/item/clothing/suit/roguetown/armor/leather/studded					= /obj/item/clothing/suit/roguetown/armor/leather/studded/heartplate,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy					= /obj/item/clothing/suit/roguetown/armor/leather/heavy/heartplate,
		/obj/item/clothing/suit/roguetown/armor/leather							= /obj/item/clothing/suit/roguetown/armor/leather/heartplate,
		/obj/item/clothing/suit/roguetown/armor/plate							= /obj/item/clothing/suit/roguetown/armor/plate/heartplate
	)
	result_item = null

/obj/item/enchantingkit/elvenchainmail
	name = "'Elven Haubergeon' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Haubergeon, or a Steel Haubergeon."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/iron		= /obj/item/clothing/suit/roguetown/armor/chainmail/iron/donator_elven,
		/obj/item/clothing/suit/roguetown/armor/chainmail			= /obj/item/clothing/suit/roguetown/armor/chainmail/donator_elven
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/heroicleathercuirass
	name = "'Heroic Leather Cuirass' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a set of Leather Armor, Heavy Leather Armor, Studded Heavy Armor, or a Pyaltrist's Cuirass."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/studded/psyaltrist	= /obj/item/clothing/suit/roguetown/armor/leather/studded/psyaltrist/donator_cuirass,
		/obj/item/clothing/suit/roguetown/armor/leather/studded				= /obj/item/clothing/suit/roguetown/armor/leather/studded/donator_cuirass,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy				= /obj/item/clothing/suit/roguetown/armor/leather/heavy/donator_cuirass,
		/obj/item/clothing/suit/roguetown/armor/leather						= /obj/item/clothing/suit/roguetown/armor/leather/donator_cuirass
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/cackledagger
	name = "'Cackledagger' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Dagger, or a Decorated Dagger."
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel					= /obj/item/rogueweapon/huntingknife/idagger/steel/donator,
		/obj/item/rogueweapon/huntingknife/idagger/steel/decorated			= /obj/item/rogueweapon/huntingknife/idagger/steel/decorated/donator
	)
	result_item = null

/obj/item/enchantingkit/beltleather
	name = "'Belt of Caped Leather' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Belt. Note \
	that this will dissolve any items stored inside the chosen Belt; make sure to empty it out, beforehand!"
	target_items = list(/obj/item/storage/belt/rogue/leather)
	result_item = /obj/item/storage/belt/rogue/leather/donator
	custom_name = TRUE

/obj/item/enchantingkit/beltfur
	name = "'Belt of Caped Fur' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Belt. Note \
	that this will dissolve any items stored inside the chosen Belt; make sure to empty it out, beforehand!"
	target_items = list(/obj/item/storage/belt/rogue/leather)
	result_item = /obj/item/storage/belt/rogue/leather/donator_fur
	custom_name = TRUE

/obj/item/enchantingkit/beltbronzemaille
	name = "'Belt of Bronze Maille' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Belt. Note \
	that this will dissolve any items stored inside the chosen Belt; make sure to empty it out, beforehand!"
	target_items = list(/obj/item/storage/belt/rogue/leather)
	result_item = /obj/item/storage/belt/rogue/leather/donator_bronze
	custom_name = TRUE

/obj/item/enchantingkit/beltironmaille
	name = "'Belt of Iron Maille' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Belt. Note \
	that this will dissolve any items stored inside the chosen Belt; make sure to empty it out, beforehand!"
	target_items = list(/obj/item/storage/belt/rogue/leather)
	result_item = /obj/item/storage/belt/rogue/leather/donator_iron
	custom_name = TRUE

/obj/item/enchantingkit/beltsteelmaille
	name = "'Belt of Maille' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Belt. Note \
	that this will dissolve any items stored inside the chosen Belt; make sure to empty it out, beforehand!"
	target_items = list(/obj/item/storage/belt/rogue/leather)
	result_item = /obj/item/storage/belt/rogue/leather/donator_steel
	custom_name = TRUE

/obj/item/enchantingkit/triheartfelt
	name = "'Azurian Plate Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of either a set of Steel Plate Armor, or a set of Fluted Plate Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/legacy				= /obj/item/clothing/suit/roguetown/armor/plate/full/donator_triheartfelt,
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted						= /obj/item/clothing/suit/roguetown/armor/plate/full/donator_triheartfelt,
		/obj/item/clothing/suit/roguetown/armor/plate/full/legacy						= /obj/item/clothing/suit/roguetown/armor/plate/full/donator_triheartfelt,
		/obj/item/clothing/suit/roguetown/armor/plate/full								= /obj/item/clothing/suit/roguetown/armor/plate/full/donator_triheartfelt
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/weapon/donator_longsword
	name = "'Elegant Longsword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/example/donator_longsword

/obj/item/enchantingkit/weapon/donator_imbuedlongsword
	name = "'Imbued Longsword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/example/donator_imbuedlongsword

/obj/item/enchantingkit/jadehalfmask
	name = "'Jade Halfmask' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Mask, Steel Mask, Bronze Mask, or a Carved Jade Mask."
	target_items = list(
		/obj/item/clothing/mask/rogue/facemask/carved/jademask		= /obj/item/clothing/mask/rogue/facemask/carved/jademask/donator,
		/obj/item/clothing/mask/rogue/facemask/bronze				= /obj/item/clothing/mask/rogue/facemask/bronze/donator,
		/obj/item/clothing/mask/rogue/facemask/steel				= /obj/item/clothing/mask/rogue/facemask/steel/donator,
		/obj/item/clothing/mask/rogue/facemask						= /obj/item/clothing/mask/rogue/facemask/donator
	)
	result_item = null
	custom_name = TRUE

// Visually look skimpier for coverage, so making them reject artifacts for now.
/obj/item/enchantingkit/plackart
	reject_artifacts = TRUE
	name = "'Plackart' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Bronze Cuirass, an Iron Breastplate, a Steel Cuirass, a Fencing Cuirass, or a set of Leather Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/holysee 	= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/bronze			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/bronze/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass					= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/leather/studded					= /obj/item/clothing/suit/roguetown/armor/leather/studded/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy					= /obj/item/clothing/suit/roguetown/armor/leather/heavy/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/plate/fluted					= /obj/item/clothing/suit/roguetown/armor/plate/fluted/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/plate/iron						= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/leather							= /obj/item/clothing/suit/roguetown/armor/leather/donator_girdle,
		/obj/item/clothing/suit/roguetown/armor/plate							= /obj/item/clothing/suit/roguetown/armor/plate/donator_girdle
	)
	result_item = null

/obj/item/enchantingkit/weapon/donator_universal_whips
	name = "'Elegant Whip' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Whip."
	target_items = list(/obj/item/rogueweapon/whip)
	result_item = /obj/item/rogueweapon/example/donator_elegant_whip

/obj/item/enchantingkit/weapon/donator_universal_urumi
	name = "'Elegant Urumi' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Whip with an Alloyed Tip."
	target_items = list(
		/obj/item/rogueweapon/whip/antique,
		/obj/item/rogueweapon/whip/bronze,
		/obj/item/rogueweapon/whip/blacksteel,
		/obj/item/rogueweapon/whip/silver,
		/obj/item/rogueweapon/whip/silver/psy
	)
	result_item = /obj/item/rogueweapon/example/donator_elegant_urumi

/obj/item/enchantingkit/donator_cropped_gambeson
	name = "'Low Cut Padded Gambeson' morphing elixr"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Padded Gambeson or Gambeson."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy			= /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_cropped,
		/obj/item/clothing/suit/roguetown/armor/gambeson				= /obj/item/clothing/suit/roguetown/armor/gambeson/donator_cropped
	)
	result_item = null

/obj/item/enchantingkit/donator_universal_shield
	name = "'Elegant Kite Shield' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Kite Shield."
	target_items = list(/obj/item/rogueweapon/shield/tower/metal)
	result_item = /obj/item/rogueweapon/shield/tower/metal/donator_elegant

/obj/item/enchantingkit/donator_woadshield
	name = "'Rossan Shield' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Kite Shield."
	target_items = list(/obj/item/rogueweapon/shield/tower/metal = /obj/item/rogueweapon/shield/tower/metal/woad)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/weapon/donator_woadblade
	name = "'Heirloom Woadblade' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Longsword or an Elvish Longsword."
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/long/elvish
	)
	result_item = /obj/item/rogueweapon/example/woadblade
	exact_type = TRUE

/obj/item/enchantingkit/weapon/donator_universal_grenzshortsword
	name = "'Katzbalger Shortsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Shortsword, Steel Messer, or a Steel Arming Sword."
	target_items = list(
		/obj/item/rogueweapon/sword/short/messer,
		/obj/item/rogueweapon/sword/short,
		/obj/item/rogueweapon/sword
	)
	result_item = /obj/item/rogueweapon/example/donator_grenzshortsword

/obj/item/enchantingkit/donator_universal_grenzrapier
	name = "'Smallsword Rapier' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Rapier."
	target_items = list(/obj/item/rogueweapon/sword/rapier)
	result_item = /obj/item/rogueweapon/sword/donator_smallsword

/obj/item/enchantingkit/donator_universal_armharness
	name = "'Plate Arm Harness' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a pair of Decrepit, Ancient, Bronze, Iron, or Steel Bracers."
	target_items = list(
		/obj/item/clothing/wrists/roguetown/bracers/paalloy				= /obj/item/clothing/wrists/roguetown/bracers/paalloy/armharness,
		/obj/item/clothing/wrists/roguetown/bracers/aalloy				= /obj/item/clothing/wrists/roguetown/bracers/aalloy/armharness,
		/obj/item/clothing/wrists/roguetown/bracers/bronze				= /obj/item/clothing/wrists/roguetown/bracers/bronze/armharness,
		/obj/item/clothing/wrists/roguetown/bracers/iron				= /obj/item/clothing/wrists/roguetown/bracers/iron/armharness,
		/obj/item/clothing/wrists/roguetown/bracers						= /obj/item/clothing/wrists/roguetown/bracers/armharness
	)
	result_item = null
	custom_name = TRUE
	exact_type = TRUE

/obj/item/enchantingkit/donator_jacketed_gambeson_short
	replaces_item = TRUE
	name = "'Short Jacketed Gambeson' morphing elixr"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Padded Gambeson, Gambeson, or Light Gambeson.."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy				= /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_arming,
		/obj/item/clothing/suit/roguetown/armor/gambeson/light				= /obj/item/clothing/suit/roguetown/armor/gambeson/light/donator_arming,
		/obj/item/clothing/suit/roguetown/armor/gambeson					= /obj/item/clothing/suit/roguetown/armor/gambeson/donator_arming
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/donator_jacketed_gambeson_long
	replaces_item = TRUE
	name = "'Long Jacketed Gambeson' morphing elixr"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Padded Gambeson, Gambeson, or Light Gambeson."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy				= /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_jacket,
		/obj/item/clothing/suit/roguetown/armor/gambeson/light				= /obj/item/clothing/suit/roguetown/armor/gambeson/light/donator_jacket,
		/obj/item/clothing/suit/roguetown/armor/gambeson					= /obj/item/clothing/suit/roguetown/armor/gambeson/donator_jacket
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/donator_universal_decapauldron
	name = "'Decablessed Pauldrons' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a pair of Steel Bracers."
	target_items = list(/obj/item/clothing/wrists/roguetown/bracers)
	result_item = /obj/item/clothing/wrists/roguetown/bracers/donator_decapauldron
	custom_name = TRUE

/obj/item/enchantingkit/donator_universal_steelpauldron
	name = "'Steel Pauldrons' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a pair of Steel Bracers."
	target_items = list(/obj/item/clothing/wrists/roguetown/bracers)
	result_item = /obj/item/clothing/wrists/roguetown/bracers/donator_steelpauldron
	custom_name = TRUE

/obj/item/enchantingkit/donator_case
	replaces_item = TRUE
	name = "'Cased Satchel' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Satchel, Backpack \
	or Rucksack. Note that this will dissolve any items stored inside the chosen Satchel; make sure to empty it out, beforehand!"
	target_items = list(
		/obj/item/storage/backpack/rogue/backpack/bagpack 	= /obj/item/storage/backpack/rogue/backpack/case/donator_thistle,
		/obj/item/storage/backpack/rogue/backpack			= /obj/item/storage/backpack/rogue/backpack/case,
		/obj/item/storage/backpack/rogue/satchel			= /obj/item/storage/backpack/rogue/satchel/case
	)
	result_item = null

/obj/item/enchantingkit/donator_avantynehelm
	name = "'Avantyne-Threaded Barbute' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Barbute. Note \
	that this will flag the chosen Barbute as an openly heretical item; use this at your risk!"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy/barbute)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/avantyne

/obj/item/enchantingkit/donator_rockhillarmet
	replaces_item = TRUE
	name = "'Knight-Errant's Armet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel or Iron Knight's Armet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/old/iron			= /obj/item/clothing/head/roguetown/helmet/heavy/knight/rockhill/iron,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/iron				= /obj/item/clothing/head/roguetown/helmet/heavy/knight/rockhill/iron,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/old				= /obj/item/clothing/head/roguetown/helmet/heavy/knight/rockhill,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight					= /obj/item/clothing/head/roguetown/helmet/heavy/knight/rockhill
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/donator_rockhillmaille
	name = "'Jacketed Plate-And-Maille' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a set of \
	Steel or IronPlate-and-Maille."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy	= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/rockhill,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy			= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy/rockhill
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/donator_universal_armory
	name = "'Elegant Armory' morphing elixir" //Small compromise to avoid bloating the Loadout tab.
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of most Steel weapons, including their Decorated variants. Note that while this can be used on Silver weapons \
	as well, doing so will permanently transmute them into their Steel variants."
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/decorated			= /obj/item/rogueweapon/huntingknife/idagger/steel/decorated/donator_elegant,
		/obj/item/rogueweapon/huntingknife/idagger/steel					= /obj/item/rogueweapon/huntingknife/idagger/steel/donator_elegant,
		/obj/item/rogueweapon/flail/peasantwarflail/iron					= /obj/item/rogueweapon/flail/peasantwarflail/iron/donator_elegant,
		/obj/item/rogueweapon/mace/warhammer/steel							= /obj/item/rogueweapon/mace/warhammer/steel/donator_elegant,
		/obj/item/rogueweapon/mace/steel/silver								= /obj/item/rogueweapon/mace/steel/silver/donator_elegant,
		/obj/item/rogueweapon/mace/goden/steel								= /obj/item/rogueweapon/mace/goden/steel/donator_elegant,
		/obj/item/rogueweapon/sword/short/messer							= /obj/item/rogueweapon/sword/short/messer/donator_elegant,
		/obj/item/rogueweapon/sword/long/exe								= /obj/item/rogueweapon/sword/long/exe/donator_elegant,
		/obj/item/rogueweapon/sword/long/dec								= /obj/item/rogueweapon/sword/long/dec/donator_elegant,
		/obj/item/rogueweapon/sword/long/ap									= /obj/item/rogueweapon/sword/long/ap/donator_elegant,
		/obj/item/rogueweapon/sword/sabre/dec								= /obj/item/rogueweapon/sword/sabre/dec/donator_elegant,
		/obj/item/rogueweapon/sword/rapier/dec								= /obj/item/rogueweapon/sword/rapier/dec/donator_elegant,
		/obj/item/clothing/gloves/roguetown/knuckles						= /obj/item/clothing/gloves/roguetown/knuckles/donator_elegant,
		/obj/item/rogueweapon/stoneaxe/woodcut/steel						= /obj/item/rogueweapon/stoneaxe/woodcut/steel/donator_elegant,
		/obj/item/rogueweapon/woodstaff/quarterstaff/steel					= /obj/item/rogueweapon/woodstaff/quarterstaff/steel/donator_elegant,
		/obj/item/rogueweapon/spear/psyspear/old							= /obj/item/rogueweapon/spear/psyspear/old/donator_elegant,
		/obj/item/rogueweapon/greatsword/grenz								= /obj/item/rogueweapon/greatsword/grenz/donator_elegant,
		/obj/item/rogueweapon/sword/rapier									= /obj/item/rogueweapon/sword/rapier/donator_elegant,
		/obj/item/rogueweapon/sword/short									= /obj/item/rogueweapon/sword/short/donator_elegant,
		/obj/item/rogueweapon/sword/long									= /obj/item/rogueweapon/sword/long/donator_elegant,
		/obj/item/rogueweapon/sword/sabre									= /obj/item/rogueweapon/sword/sabre/donator_elegant,
		/obj/item/rogueweapon/sword/decorated								= /obj/item/rogueweapon/sword/decorated/donator_elegant,
		/obj/item/rogueweapon/flail/sflail									= /obj/item/rogueweapon/flail/sflail/donator_elegant,
		/obj/item/rogueweapon/greataxe/steel								= /obj/item/rogueweapon/greataxe/steel/donator_elegant,
		/obj/item/rogueweapon/spear/lance									= /obj/item/rogueweapon/spear/lance/donator_elegant,
		/obj/item/rogueweapon/mace/steel									= /obj/item/rogueweapon/mace/steel/donator_elegant,
		/obj/item/rogueweapon/stoneaxe/battle								= /obj/item/rogueweapon/stoneaxe/battle/donator_elegant,
		/obj/item/rogueweapon/spear/boar									= /obj/item/rogueweapon/spear/boar/donator_elegant,
		/obj/item/rogueweapon/greatsword									= /obj/item/rogueweapon/greatsword/donator_elegant,
		/obj/item/rogueweapon/katar											= /obj/item/rogueweapon/katar/donator_elegant,
		/obj/item/rogueweapon/halberd										= /obj/item/rogueweapon/halberd/donator_elegant,
		/obj/item/rogueweapon/eaglebeak										= /obj/item/rogueweapon/eaglebeak/donator_elegant,
		/obj/item/rogueweapon/estoc											= /obj/item/rogueweapon/estoc/donator_elegant,
		/obj/item/rogueweapon/contraption/linker/mace/big/steel				= /obj/item/rogueweapon/contraption/linker/mace/big/steel/donator_elegant,
		/obj/item/rogueweapon/sword											= /obj/item/rogueweapon/sword/donator_elegant
	)
	result_item = null

// Donor Kits, Specific
	// These are specifically restricted to certain CKEYs, and aren't intended for widespread use. If possible, consult the CKEYs beforehand if you're intending to modify them at all.
	// Organized by CKEY, or - in the case of kits with multiple 'owners' - the initial commissioner(s).

// Plexiant
/obj/item/enchantingkit/plexiant
	name = "'Rapier di Aliseo' morphing elixir"
	target_items = list(/obj/item/rogueweapon/sword/rapier)		//Takes any subpated rapier and turns it into unique one.
	result_item = /obj/item/rogueweapon/sword/rapier/aliseo

// Ryebread
/obj/item/enchantingkit/ryebread
	name = "'Worttrager' morphing elixir"
	target_items = list(/obj/item/rogueweapon/estoc)		//Takes any subpated rapier and turns it into unique one.
	result_item = /obj/item/rogueweapon/estoc/worttrager

// Srusu
/obj/item/enchantingkit/srusu
	name = "'Emerald Dress' morphing elixir"
	target_items = list(/obj/item/clothing/suit/roguetown/shirt/dress)	//Literally any type of dress
	result_item = /obj/item/clothing/suit/roguetown/shirt/dress/emerald

// Strudel
/obj/item/enchantingkit/strudel1
	replaces_item = TRUE
	name = "'Grenzelhoft Mage Vest' morphing elixir"
	target_items = list(/obj/item/clothing/suit/roguetown/shirt/robe,
						/obj/item/clothing/suit/roguetown/shirt)
	result_item = /obj/item/clothing/cloak/tabard/stabard/surcoat/sofiavest

/obj/item/enchantingkit/strudel2
	replaces_item = TRUE
	name = "'Xylixian Fasching Leotard' morphing elixir"
	target_items = list(/obj/item/clothing/cloak/templar/xylixian/,
						/obj/item/clothing/cloak/tabard/devotee/xylix,
						/obj/item/clothing/suit/roguetown/shirt/robe,
						/obj/item/clothing/cloak/raincloak/mortus)
	result_item = /obj/item/clothing/cloak/templar/xylixian/faux

/obj/item/enchantingkit/strudel3
	replaces_item = TRUE
	name = "'Experimental Azurian Fellowshippe Staff' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a mage staff."
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/greater/		= /obj/item/rogueweapon/woodstaff/implement/greater/fellowshippe,
		/obj/item/rogueweapon/woodstaff/implement/grand/		= /obj/item/rogueweapon/woodstaff/implement/grand/fellowshippe,
		/obj/item/rogueweapon/woodstaff/implement/grand/magos	= /obj/item/rogueweapon/woodstaff/implement/grand/magos/fellowshippe,
		/obj/item/rogueweapon/woodstaff/implement				= /obj/item/rogueweapon/woodstaff/implement/fellowshippe
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/strudel4
	name = "'Form-Fitting Padded Gambeson' morphing elixir"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/gambeson/heavy)
	result_item = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/strudels

// Bat
/obj/item/enchantingkit/bat
	name = "'Handcrafted Harp' morphing elixir"
	target_items = list(/obj/item/rogue/instrument/harp)
	result_item = /obj/item/rogue/instrument/harp/handcarved

// Rebel
/obj/item/enchantingkit/rebel
	name = "'Gilded Sallet' morphing elixir"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/sallet/visored)
	result_item = /obj/item/clothing/head/roguetown/helmet/sallet/visored/gilded

/obj/item/enchantingkit/rebel_sabre
	replaces_item = TRUE
	name = "'Tribute' morphing elixir"
	target_items = list(/obj/item/rogueweapon/sword/sabre)
	result_item = /obj/item/rogueweapon/sword/sabre/tribute

// Bigfoot
/obj/item/enchantingkit/bigfoot
	name = "'Gilded Knight Helm' morphing elixir"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy/knight)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/knight/gilded

/obj/item/enchantingkit/bigfoot_axe
	name = "'Aureline' morphing elixir"
	target_items = list(/obj/item/rogueweapon/greataxe/steel)
	result_item = /obj/item/rogueweapon/greataxe/steel/gilded

// Zydras
/obj/item/enchantingkit/zydrashauberk
	name = "Mailled Cuirass morphing elixir"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy)
	result_item = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/zycuirass

/obj/item/enchantingkit/zydrasgreataxe
	name = "Greataxe morphing elixir"
	target_items = list(/obj/item/rogueweapon/greataxe)
	result_item = /obj/item/rogueweapon/greataxe/zygreataxe

// Eiren
/obj/item/enchantingkit/weapon/eiren_m
	name = "'glintstone longsword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/eirenxiv/eiren_m

// Waffai
/obj/item/enchantingkit/weapon/waff
	name = "'Weeper's Lathe' morphing elixir"
	target_items = list(/obj/item/rogueweapon/sword/long/broadsword/silver)
	result_item = /obj/item/rogueweapon/example/waffai_broadsword // silver broadsword is actually a kriegmesser subtype, who knew?

/obj/item/enchantingkit/weapon/wafflamberge
	name = "'Xenolalia' morphing elixir"
	target_items = list(/obj/item/rogueweapon/greatsword/grenz/flamberge)
	result_item = /obj/item/rogueweapon/example/waffai_flamberge

// Inverserun
/obj/item/enchantingkit/weapon/inverserun
	name = "'Votive Thorns' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/greatsword/grenz/flamberge,
		/obj/item/rogueweapon/greatsword/zwei,
		/obj/item/rogueweapon/greatsword
		)
	result_item = /obj/item/rogueweapon/example/inverserun_greatsword

/obj/item/enchantingkit/weapon/arra_amdir
	name = "'Amdir' morphing elixir"
	target_items = list(
	/obj/item/rogueweapon/greataxe/steel/knight,
	/obj/item/rogueweapon/greataxe/steel/knight/silver,
	/obj/item/rogueweapon/greataxe/steel/knight/silver/psy

	)
	result_item = /obj/item/rogueweapon/example/arra_amdir

// Zoe
/obj/item/enchantingkit/zoe
	name = "'Shroud of the Undermaiden' morphing elixir"
	target_items = list(/obj/item/clothing/cloak/darkcloak/bear)
	result_item = /obj/item/clothing/cloak/raincloak/feather_cloak

/obj/item/enchantingkit/zoe_shovel
	name = "'Silence' morphing elixir"
	target_items = list(/obj/item/rogueweapon/shovel)
	result_item = /obj/item/rogueweapon/shovel/zoe_silence

// DasFox
/obj/item/enchantingkit/dasfox_lance
	name = "'decorated jousting lance' morphing elixir"
	target_items = list(/obj/item/rogueweapon/spear/lance)
	result_item = /obj/item/rogueweapon/spear/lance/dasfox

/obj/item/enchantingkit/dasfox_ranger_woadsleeve
	name = "'ranger's woadmaille bodysleeve' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a set of Woad Elven Plate."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/elven_plate			= /obj/item/clothing/suit/roguetown/armor/plate/elven_plate/dasfox_ranger,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk			= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/dasfox_ranger
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/dasfox_ranger_undersuit
	name = "'ranger's undersuit' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Padded Gambeson."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy				= /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/dasfox_ranger
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/dasfox_ranger_demigaunts
	name = "'ranger's woadwoven demigaunts' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a pair of Woad Elven Gloves or Hardened Leather Gloves."
	target_items = list(
		/obj/item/clothing/gloves/roguetown/elven_gloves					= /obj/item/clothing/gloves/roguetown/elven_gloves/dasfox_ranger,
		/obj/item/clothing/gloves/roguetown/angle							= /obj/item/clothing/gloves/roguetown/angle/dasfox_ranger
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/dasfox_ranger_schynbalds
	name = "'ranger's woadwoven stirruped schynbalds' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a pair of Woad Elven Boots or Hardened Leather Boots."
	target_items = list(
		/obj/item/clothing/shoes/roguetown/boots/elven_boots				= /obj/item/clothing/shoes/roguetown/boots/elven_boots/dasfox_ranger,
		/obj/item/clothing/shoes/roguetown/boots/leather/reinforced			= /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/dasfox_ranger
	)
	result_item = null
	custom_name = TRUE

// Ryan180602
/obj/item/enchantingkit/ryan_psyhelm
	name = "'maimed psydonic helm' morphing elixir"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy/psydonhelm)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/psydonhelm/ryan

/obj/item/enchantingkit/ryan_ogremask
	name = "'snouted ogre mask' morphing elixir"
	target_items = list(/obj/item/clothing/mask/rogue/facemask/steel/kazengun/full)
	result_item = /obj/item/clothing/mask/rogue/facemask/steel/kazengun/full/ryan

/obj/item/enchantingkit/weapon/ryan_naginata
	name = "'+5 common profane naginata' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of most polearms."
	target_items = list(
		/obj/item/rogueweapon/spear,
		/obj/item/rogueweapon/halberd
	)
	result_item = /obj/item/rogueweapon/example/ryan_naginata

// Dakken12
/obj/item/enchantingkit/dakken_zizhelm
	name = "'armoured avantyne barbute' morphing elixir"
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet				= /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/dakken,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/dakken,
		/obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor			= /obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor/dakken
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/dakken_alloybsword
	name = "'avantyne-threaded sword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long	= /obj/item/rogueweapon/sword/long/dakken_longsword,
		/obj/item/rogueweapon/sword			= /obj/item/rogueweapon/sword/dakken_sword
	)
	result_item = null

// StinkethStonketh
/obj/item/enchantingkit/weapon/stinketh_shashka
	name = "'fencer's shashka' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/sabre/freifechter,
		/obj/item/rogueweapon/sword/sabre/steppesman
	)
	result_item = /obj/item/rogueweapon/example/stinketh_sabre

/obj/item/enchantingkit/stinketh_pike
	name = "'Kindness of Ravens Standard' morphing elixir"
	target_items = list(/obj/item/rogueweapon/spear/boar/frei/pike)
	result_item = /obj/item/rogueweapon/spear/boar/frei/pike/stinketh

// Koruu
/obj/item/enchantingkit/koruu_glaive
	name = "'Sixty Five Yils' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/spear/naginata	= /obj/item/rogueweapon/spear/naginata/koruu,
		/obj/item/rogueweapon/halberd/glaive	= /obj/item/rogueweapon/halberd/glaive/koruu
		)
	result_item = null

/obj/item/enchantingkit/weapon/koruu_kukri
	name = "'Leachwhacker' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger,
		/obj/item/rogueweapon/huntingknife/idagger/steel,
		/obj/item/rogueweapon/huntingknife/combat,
		/obj/item/rogueweapon/huntingknife
		)
	result_item = /obj/item/rogueweapon/koruu/kukri

/obj/item/enchantingkit/weapon/koruu_kukri/warden
	name = "'Warden Leachwhacker' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/warden_machete
		)
	result_item = /obj/item/rogueweapon/koruu/kukri/warden

/obj/item/enchantingkit/weapon/koruu_kukri_silver
	name = "'Psydonic Leachwhacker' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/psy,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver

	)
	result_item = /obj/item/rogueweapon/koruu/kukri/silver

/obj/item/enchantingkit/weapon/koruu_longsword
	name = "'Excaliber' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/long/dec,
		/obj/item/rogueweapon/sword/long/etruscan)
	result_item = /obj/item/rogueweapon/example/koruu_longsword

/obj/item/enchantingkit/weapon/pneumothorax_etrusc
	name = "'Colada' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/long/dec,
		/obj/item/rogueweapon/sword/long/etruscan)
	result_item = /obj/item/rogueweapon/example/pneumothorax_etrusc

/obj/item/enchantingkit/weapon/pneumothorax_judgement
	name = "'A Durthurian Tale' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/long/dec,
		/obj/item/rogueweapon/sword/long/etruscan,
		/obj/item/rogueweapon/sword/long/judgement)
	result_item = /obj/item/rogueweapon/example/pneumothorax_judgement

/obj/item/enchantingkit/bloakplate
	name = "'Woad-Blessed Cuirass' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of \
	a Steel Cuirass, Fluted Cuirass, a set of Scalemail, or a set of Woad Elven Plate."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/bloakplate,
		/obj/item/clothing/suit/roguetown/armor/plate/scale					= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/bloakplate,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/bloakplate,
		/obj/item/clothing/suit/roguetown/armor/plate/elven_plate			= /obj/item/clothing/suit/roguetown/armor/plate/elven_plate/bloakplate
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/bloakbarbute
	name = "'Woad-Blessed Barbute' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of \
	a Bascinet, a Sugarloaf Helmet, a Great Barbute, or a Woad Elven Helmet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/barbute/great		= /obj/item/clothing/head/roguetown/helmet/sallet/warden/bloakbarbute,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader		= /obj/item/clothing/head/roguetown/helmet/sallet/warden/bloakbarbute,
		/obj/item/clothing/head/roguetown/helmet/heavy/elven_helm			= /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/bloakbarbute,
		/obj/item/clothing/head/roguetown/helmet/bascinet					= /obj/item/clothing/head/roguetown/helmet/sallet/warden/bloakbarbute
	)
	result_item = null
	custom_name = TRUE

// DRD21
/obj/item/enchantingkit/drd_lsword
	name = "'ornate basket-hilt longsword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/sword/long/drd

/obj/item/enchantingkit/weapon/drd_shield
	name = "'House Woerden shield' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/shield/tower/metal
	)
	result_item = /obj/item/rogueweapon/drd/shield

/obj/item/enchantingkit/drd_rapier
	name = "'Mære' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/rapier
	)
	result_item = /obj/item/rogueweapon/sword/donator_smallsword/drd_maere

// Lmwevil
/obj/item/enchantingkit/lmwevil_brassbeak
	name = "brass beak mask morphing elixir"
	target_items = list(
		/obj/item/clothing/mask/rogue/courtphysician,
		/obj/item/clothing/mask/rogue/physician
	)
	result_item = /obj/item/clothing/mask/rogue/courtphysician/brassbeak

// Shudderfly
/obj/item/enchantingkit/shudderfly_dagger
	name = "'Eoran Spike' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel
	)
	result_item = /obj/item/rogueweapon/huntingknife/idagger/steel/shudderfly

// Maesune
/obj/item/enchantingkit/weapon/maesune_shield
	name = "'Fy Annwyl' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/shield/tower/metal
	)
	result_item = /obj/item/rogueweapon/maesune/shield

/obj/item/enchantingkit/weapon/maesune_sabre
	name = "'Y Ceirw' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/long/silver,
		/obj/item/rogueweapon/sword,
		/obj/item/rogueweapon/sword/silver,
		/obj/item/rogueweapon/sword/long/kriegmesser
	)
	result_item = /obj/item/rogueweapon/maesune/sabre

/obj/item/enchantingkit/weapon/regnum
	name = "'Regnum' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/long/judgement
	)
	result_item = /obj/item/rogueweapon/example/regnum

/obj/item/enchantingkit/weapon/aeternum
	name = "'Aeternum' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/greatsword,
		/obj/item/rogueweapon/greatsword/zwei,
		/obj/item/rogueweapon/greatsword/grenz,
		/obj/item/rogueweapon/greatsword/grenz/flamberge,
		/obj/item/rogueweapon/greatsword/grenz/flamberge/blacksteel
	)
	result_item = /obj/item/rogueweapon/example/aeternum

// CastorTroy23
/obj/item/enchantingkit/weapon/darling
	name = "'Darling' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/example/darling

// Solis
/obj/item/enchantingkit/weapon/sumquoderis
	name = "'Vial of Crimson Ichor'"
	target_items = list(
		/obj/item/rogueweapon/sword/long/exe
	)
	result_item = /obj/item/rogueweapon/example/sumquoderis

/obj/item/enchantingkit/weapon/euthanasia
	name = "'Ritual Dagger Mould'"
	target_items = list(
		/obj/item/rogueweapon/huntingknife/combat
	)
	result_item = /obj/item/rogueweapon/example/euthanasia

/obj/item/enchantingkit/donator_rivercadaver_tabis
	replaces_item = TRUE
	name = "'Tabis' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of some Leather Boots, Hardened \
	Leather Boots, Psydonic Leather Boots, or Inquisitorial Boots."
	target_items = list(
	/obj/item/clothing/shoes/roguetown/boots/otavan/inqboots		=	/obj/item/clothing/shoes/roguetown/boots/tabi/otavan/inqboots,
	/obj/item/clothing/shoes/roguetown/boots/psydonboots			=	/obj/item/clothing/shoes/roguetown/boots/tabi/otavan,
	/obj/item/clothing/shoes/roguetown/boots/leather/reinforced		=	/obj/item/clothing/shoes/roguetown/boots/tabi/hardened,
	/obj/item/clothing/shoes/roguetown/boots/leather				=	/obj/item/clothing/shoes/roguetown/boots/tabi,
	/obj/item/clothing/shoes/roguetown/boots						=	/obj/item/clothing/shoes/roguetown/boots/tabi
	)
	result_item = null
	exact_type = TRUE

// Nicksone
/obj/item/enchantingkit/weapon/nicksonessang
	name = "'Dark Delight' morphing elixir"
	target_items = list(/obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo)
	result_item = /obj/item/rogueweapon/example/ssangsudo_long

// Nerocavalier
/obj/item/enchantingkit/weapon/nero_lsword
	name = "'Sylvan Longsword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/long/dec,
		/obj/item/rogueweapon/sword/long/ap
	)
	result_item = /obj/item/rogueweapon/example/nero_sylvanlsword

/obj/item/enchantingkit/weapon/nero_sabre
	name = "'Sylvan Sabre' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword/sabre/elf,
		/obj/item/rogueweapon/sword/sabre/dec,
		/obj/item/rogueweapon/sword/sabre/banneret
	)
	result_item = /obj/item/rogueweapon/example/nero_sylvansabre

/obj/item/enchantingkit/weapon/nero_dagger
	name = "'Sylvan Dagger' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger,
		/obj/item/rogueweapon/huntingknife/idagger/steel,
		/obj/item/rogueweapon/huntingknife/idagger/steel/decorated,
		/obj/item/rogueweapon/huntingknife/idagger/steel/special
	)
	result_item = /obj/item/rogueweapon/example/nero_sylvandagger

// Desminus
/obj/item/enchantingkit/weapon/des_gaebolg
	name = "'Gae Bolg' morphing elixer"
	target_items = list(
		/obj/item/rogueweapon/spear,
		/obj/item/rogueweapon/spear/partizan,
		/obj/item/rogueweapon/halberd,
		/obj/item/rogueweapon/halberd/glaive,
		/obj/item/rogueweapon/eaglebeak
	)
	result_item = /obj/item/rogueweapon/example/des_gaebolg

// Sakuyzo
/obj/item/enchantingkit/weapon/sakuyzo
	name = "'Hævatein' morphing elixir"
	target_items = list(/obj/item/rogueweapon/sword/long/kriegmesser/noc, /obj/item/rogueweapon/sword/long/undivided, /obj/item/rogueweapon/sword/long/silver)
	result_item = /obj/item/rogueweapon/sakuyzo/sword

// Ollanius
/obj/item/enchantingkit/ollanius_maille
	name = "'shoulderless haubergeon' morphing elixir"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/chainmail)
	result_item = /obj/item/clothing/suit/roguetown/armor/chainmail/ollanius_maille

/obj/item/enchantingkit/weapon/ollanius
	name = "'azurosa-wrapped sword' morphing elixer"
	target_items = list(
		/obj/item/rogueweapon/sword/short/messer,
		/obj/item/rogueweapon/sword/short,
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword
	)
	result_item = /obj/item/rogueweapon/example/ollanius_sword

// Olympus7
/obj/item/enchantingkit/olygsword
	name = "'Gre'as'anto d'Shar' morphing elixir"
	target_items = list(/obj/item/rogueweapon/greatsword)
	result_item = /obj/item/rogueweapon/greatsword/olygsword

// SpartanBobby
/obj/item/enchantingkit/bobby_helm
	name = "'Holy Astratan Bascinet' morphing elixir"
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/astratan,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface

	)
	result_item = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/spartanbobby

// Spaz
/obj/item/enchantingkit/spaz_helm
	name = "'hound-nosed bascinet' morphing elixir"
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet				= /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/spaz,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/spaz,
		/obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor			= /obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor/spaz
	)
	result_item = null

// LimeTease
/obj/item/enchantingkit/limetease
	replaces_item = TRUE
	name = "'visored sallet - abyssor templar' morphing elixir"
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/sallet/visored					= /obj/item/clothing/head/roguetown/helmet/sallet/visored/limetease,
		/obj/item/clothing/head/roguetown/helmet/heavy/abyssorgreathelm			= /obj/item/clothing/head/roguetown/helmet/heavy/abyssorgreathelm/limetease,
	)
	result_item = null

/obj/item/enchantingkit/limetease_swordspear
	name = "'avantyne-threaded sword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/greatsword	= /obj/item/rogueweapon/greatsword/limetease,
		/obj/item/rogueweapon/halberd		= /obj/item/rogueweapon/halberd/limetease
	)
	result_item = null

/obj/item/enchantingkit/weapon/limesaber
	name = "'The Malignant Sabre' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Sabre."
	target_items = list(/obj/item/rogueweapon/sword/sabre)
	result_item = /obj/item/rogueweapon/sword/sabre/donator_limetease

// Tyesca
/obj/item/enchantingkit/weapon/tyesca_sword
	name = "'Szöréndnížine montante' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long/etruscan/freifechter
	)
	result_item = /obj/item/rogueweapon/sword/long/etruscan/freifechter/tyesca

/obj/item/enchantingkit/tyesca_brigandine
	name = "'fencer's brigandine' morphing elixir"
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/tyesca,
		/obj/item/clothing/suit/roguetown/armor/brigandine/light			= /obj/item/clothing/suit/roguetown/armor/brigandine/light/tyesca
	)
	result_item = null
	exact_type = TRUE

// Racobio
/obj/item/enchantingkit/racobio_staff
	name = "'Obsidian Tower' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/grand/magos	= /obj/item/rogueweapon/woodstaff/implement/grand/magos/racobio,
		/obj/item/rogueweapon/woodstaff/implement				= /obj/item/rogueweapon/woodstaff/implement/racobio
	)
	result_item = null

// Cobb Anti-Christ
/obj/item/enchantingkit/weapon/cobb_conviction
	name = "'Conviction' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/sword/long/cobb

// Athena14
/obj/item/enchantingkit/weapon/athena_solace
	name = "'Solace' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/rapier
	)
	result_item = /obj/item/rogueweapon/sword/rapier/athena

// Aticius
/obj/item/enchantingkit/aticius_fls
	name = "'For Love's Sake' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/sword/long/aticius

// Octus
/obj/item/enchantingkit/weapon/falling_star
	name = "'Falling Star' morphing elixer"
	target_items = list(
		/obj/item/rogueweapon/greatsword,
		/obj/item/rogueweapon/greatsword/paalloy
	)
	result_item = /obj/item/rogueweapon/greatsword/falling_star

// Oddbomber3768
/obj/item/enchantingkit/chivalre_aasimar
	name = "'Aasimaric Equipment' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. This particular elixir can be used to alter the appearance of any Steel-tiered armor piece, a \
	Steel Cuirass, a Steel Spear, a Steel Mace, and a Longsword."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted	= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/aasimar,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/aasimar,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored			= /obj/item/clothing/head/roguetown/helmet/sallet/visored/aasimar,
		/obj/item/clothing/shoes/roguetown/boots/armor					= /obj/item/clothing/shoes/roguetown/boots/armor/aasimar,
		/obj/item/clothing/under/roguetown/platelegs					= /obj/item/clothing/under/roguetown/platelegs/aasimar,
		/obj/item/clothing/wrists/roguetown/bracers						= /obj/item/clothing/wrists/roguetown/bracers/aasimar,
		/obj/item/clothing/gloves/roguetown/plate						= /obj/item/clothing/gloves/roguetown/plate/aasimar,
		/obj/item/clothing/neck/roguetown/bevor							= /obj/item/clothing/neck/roguetown/bevor/aasimar,
		/obj/item/rogueweapon/spear/partizan							= /obj/item/rogueweapon/spear/partizan/aasimar,
		/obj/item/rogueweapon/spear/boar								= /obj/item/rogueweapon/spear/boar/aasimar,
		/obj/item/rogueweapon/sword/long								= /obj/item/rogueweapon/sword/long/aasimar,
		/obj/item/rogueweapon/mace/steel								= /obj/item/rogueweapon/mace/steel/aasimar
	)
	result_item = null
	exact_type = TRUE

/obj/item/storage/roguebag/donator_chivalre_elixirs
	populate_contents = list(
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar,
	/obj/item/enchantingkit/chivalre_aasimar
	) //Allows for a loadout's complete rethemeing, without retroactively bloating the loadout.dm file. Quick, dirty, but it'll work.


/obj/item/enchantingkit/donator_chivalre_drowmantle
	name = "'Scourge Mantle' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Hounskull Bascinet, a Pigface Bascinet, a \
	Visored Sallet, or a Sayovard."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/shadowplate,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface				= /obj/item/clothing/head/roguetown/helmet/shadowplate,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored					= /obj/item/clothing/head/roguetown/helmet/shadowplate,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard					= /obj/item/clothing/head/roguetown/helmet/shadowplate
	)
	result_item = null

/obj/item/enchantingkit/donator_chivalre_drowgreatflail
	name = "'Jagged Skikuldic Greatflail' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Greatflail."
	target_items = list(
		/obj/item/rogueweapon/flail/peasantwarflail/iron						=	/obj/item/rogueweapon/flail/peasantwarflail/drow
	)
	result_item = null

/obj/item/enchantingkit/donator_chivalre_drowgreatflailalt
	name = "'Smooth Skikuldic Greatflail' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Greatflail."
	target_items = list(
		/obj/item/rogueweapon/flail/peasantwarflail/iron						=	/obj/item/rogueweapon/flail/peasantwarflail/drow/alt
	)
	result_item = null

// Truill
/obj/item/enchantingkit/truill_flowerblade
	replaces_item = TRUE
	name = "'Beflowered Longsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Enduring Longsword, a Psydonic Longsword, or an Anointed Longsword."
	target_items = list(
		/obj/item/rogueweapon/sword/long/oldpsysword	= /obj/item/rogueweapon/sword/long/oldpsysword/donator_truill,
		/obj/item/rogueweapon/sword/long/psysword		= /obj/item/rogueweapon/sword/long/psysword/donator_truill,
		/obj/item/rogueweapon/sword/long/cleric			= /obj/item/rogueweapon/sword/long/cleric/donator_truill
	)
	result_item = null
	exact_type = TRUE

// RhynnRhynn
/obj/item/enchantingkit/rhynnrhynn_staff
	name = "'Celestial Staff' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Blacksteel Staff."
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel			= /obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn
	)
	result_item = null

/obj/item/enchantingkit/rhynnrhynn_staff_crested
	name = "'Celestial Staff, Crested' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Blacksteel Staff."
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel			= /obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/crested
	)
	result_item = null

/obj/item/enchantingkit/rhynnrhynn_staff_winged
	name = "'Celestial Staff, Winged' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Blacksteel Staff."
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel			= /obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/winged
	)
	result_item = null

/obj/item/enchantingkit/rhynnrhynn_staff_solar
	name = "'Celestial Staff, Solar' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Blacksteel Staff."
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel			= /obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/solar
	)
	result_item = null

/obj/item/enchantingkit/rhynnrhynn_staff_glow
	name = "'Celestial Staff, Glow' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Blacksteel Staff."
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel			= /obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/glow
	)
	result_item = null

// Have sex restrictions, so cannot accept artifacts.
/obj/item/enchantingkit/rhynnrhynn_brigandine
	reject_artifacts = TRUE
	name = "'Jacketed Brigandine' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Lightweight Brigandine vest."
	target_items = list(/obj/item/clothing/suit/roguetown/armor/brigandine/light)
	result_item = /obj/item/clothing/suit/roguetown/armor/brigandine/light/donator_rhynn

// Lamprey
/obj/item/enchantingkit/lamprey_stechhelm
	name = "'Stechhelm' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance either an Aventailed Bascinet or an Iron \
	Aventailed Bascinet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/aventail/iron	= /obj/item/clothing/head/roguetown/helmet/heavy/aventail/iron/donator_lamprey,
		/obj/item/clothing/head/roguetown/helmet/heavy/aventail		= /obj/item/clothing/head/roguetown/helmet/heavy/aventail/donator_lamprey
	)
	result_item = null

// Squidqueen
/obj/item/enchantingkit/squidqueen_longcoat
	name = "'Ragged Longcoat' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance either a Longcoat, or a Hardened Leather Coat. This \
	variant happens to be more dirty than the Frayed Longcoat."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat			= /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/donator_squidqueen,
		/obj/item/clothing/suit/roguetown/armor/longcoat					= /obj/item/clothing/suit/roguetown/armor/longcoat/donator_squidqueen
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/squidqueen_longcoat_alt
	name = "'Frayed Longcoat' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance either a Longcoat, or a Hardened Leather Coat."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat			= /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/donator_squidqueen_alt,
		/obj/item/clothing/suit/roguetown/armor/longcoat					= /obj/item/clothing/suit/roguetown/armor/longcoat/donator_squidqueen_alt
	)
	result_item = null
	exact_type = TRUE

// Hellpossum
/obj/item/enchantingkit/hellpossum_apostle_armor
	name = "'Apostle's Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Cuirass or a set of Steel Plate Armor, alongside \
	its Fluted variants."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/apostle,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/apostle,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/apostle,
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted				= /obj/item/clothing/suit/roguetown/armor/plate/full/apostle,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass					= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/apostle,
		/obj/item/clothing/suit/roguetown/armor/plate/scale						= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/apostle,
		/obj/item/clothing/suit/roguetown/armor/plate/full						= /obj/item/clothing/suit/roguetown/armor/plate/full/apostle
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/hellpossum_robed_apostle_armor
	name = "'Apostle's Robed Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Cuirass, a set of Steel Plate Armor, or a set of Steel Plate-and-Maille, alongside \
	its Fluted variants."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/robed,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/robed,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/robed,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate		= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate/robed,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted		= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted/robed,
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted				= /obj/item/clothing/suit/roguetown/armor/plate/full/robed,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass					= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/robed,
		/obj/item/clothing/suit/roguetown/armor/plate/scale						= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/robed,
		/obj/item/clothing/suit/roguetown/armor/plate/full						= /obj/item/clothing/suit/roguetown/armor/plate/full/robed
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/hellpossum_apostle_helm
	replaces_item = TRUE
	name = "'Apostle's Heavy Burgeonet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet, or its Aventailed \
	variant."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface		= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface				= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle,
		/obj/item/clothing/head/roguetown/helmet/heavy/aventail					= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle/aventail
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/hellpossum_apostle_winghelm
	replaces_item = TRUE
	name = "'Apostle's Winged Burgeonet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Pigface Bascinet, Hounskull Bascinet, or Roundface Bascinet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface		= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle_winged,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle_winged,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface				= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle_winged
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/hellpossum_apostle_wingsallet
	replaces_item = TRUE
	name = "'Apostle's Winged Sallet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Visored Sallet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/sallet/visored
	)
	result_item = /obj/item/clothing/head/roguetown/helmet/sallet_winged

// RosySaturniidae
/obj/item/enchantingkit/rosy/birdmask
	name = "'Beaked Mask' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Maille Mask, alongside \
	its Fluted variant."
	target_items = list(
		/obj/item/clothing/mask/rogue/facemask/steel/maille,
		/obj/item/clothing/mask/rogue/facemask/steel/maille/fluted
	)
	result_item = /obj/item/clothing/mask/rogue/facemask/steel/maille/birdmask

// Noire
/obj/item/enchantingkit/nero_woodlandbrig
	name = "'Woodland Brigandine' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Light Brigandine vest, \
	a set of Studded Leather Armor, a Steel Cuirass, a Fluted Cuirass, a Haubergeon, or a Hauberk."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/woodland,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk			= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/woodland,
		/obj/item/clothing/suit/roguetown/armor/brigandine/light			= /obj/item/clothing/suit/roguetown/armor/brigandine/light/woodland,
		/obj/item/clothing/suit/roguetown/armor/leather/studded				= /obj/item/clothing/suit/roguetown/armor/leather/studded/woodland,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/woodland,
		/obj/item/clothing/suit/roguetown/armor/chainmail					= /obj/item/clothing/suit/roguetown/armor/chainmail/woodland
	)
	result_item = null

/obj/item/enchantingkit/nero_woodlandbrigplackart
	name = "'Woodland Brigandine' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Light Brigandine vest, \
	a set of Studded Leather Armor, a Steel Cuirass, a Fluted Cuirass, a Haubergeon, or a Hauberk."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/woodland/plackart,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk			= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/woodland/plackart,
		/obj/item/clothing/suit/roguetown/armor/brigandine/light			= /obj/item/clothing/suit/roguetown/armor/brigandine/light/woodland/plackart,
		/obj/item/clothing/suit/roguetown/armor/leather/studded				= /obj/item/clothing/suit/roguetown/armor/leather/studded/woodland/plackart,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/woodland/plackart,
		/obj/item/clothing/suit/roguetown/armor/chainmail					= /obj/item/clothing/suit/roguetown/armor/chainmail/woodland/plackart
	)
	result_item = null

/obj/item/enchantingkit/weapon/moonlightdussack
	name = "'Moonlight Dussack' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a sabre, or a Steel Shortsword."
	target_items = list(
		/obj/item/rogueweapon/sword/short,
		/obj/item/rogueweapon/sword/sabre
	)
	result_item = /obj/item/rogueweapon/example/dussack/moonlight

/obj/item/enchantingkit/weapon/kadeguandao
	name = "'Dawn Cometh' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item."
	target_items = list(
		/obj/item/rogueweapon/halberd,
		/obj/item/rogueweapon/spear/naginata,
		/obj/item/rogueweapon/greataxe
	)
	result_item = /obj/item/rogueweapon/example/kadeguandao

/obj/item/enchantingkit/kadedruid
	name = "'Cropped druidic armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of A druid's armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/druid
	)
	result_item = /obj/item/clothing/suit/roguetown/armor/leather/druid/kade

/obj/item/enchantingkit/weapon/kadedao
	name = "'Spring Cometh' morphing elixr"
	desc = "A small container of special morphing dust, perfect to make a specific item."
	target_items = list(
		/obj/item/rogueweapon/sword/short,
		/obj/item/rogueweapon/sword/sabre
	)
	result_item = /obj/item/rogueweapon/example/kadedao

// Lagomorphica, Stalkerino
/obj/item/enchantingkit/weapon/donator_lagomorphica_obligatoire
	name = "'Obligatoire' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of most two-handed swords."
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword/rapier
	)
	result_item = /obj/item/rogueweapon/example/lagomorphica_obligatoire

/obj/item/enchantingkit/weapon/donator_lagomorphica_delirante
	name = "'Delirante' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of most two-handed swords."
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword/rapier
	)
	result_item = /obj/item/rogueweapon/example/lagomorphica_delirante

/obj/item/enchantingkit/weapon/donator_lagomorphica_traitresse
	name = "'Traitresse' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of most non-blunt polearms."
	target_items = list(
		/obj/item/rogueweapon/spear,
		/obj/item/rogueweapon/halberd,
		/obj/item/rogueweapon/greataxe
	)
	result_item = /obj/item/rogueweapon/example/lagomorphica_traitresse

/obj/item/enchantingkit/weapon/donator_stalkerino_drowsword
	name = "'Skikuldic Sword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of most two-handed swords."
	target_items = list(
		/obj/item/rogueweapon/sword,
		/obj/item/rogueweapon/sword/long,
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword/rapier
	)
	result_item = /obj/item/rogueweapon/example/stalkerino_drowsword

/obj/item/enchantingkit/donator_stalkerino_drowcrossbow
	name = "'Skikuldic Crossbow' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of either a Crossbow or a Slurbow."
	target_items = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow			= /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/donator_stalkerino,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow					= /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/donator_stalkerino
	)
	result_item = null

/obj/item/enchantingkit/donator_stalkerino_drowhelmet
	name = "'Skikudic Savoyard' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Hounskull Bascinet, a Pigface Bascinet, a \
	Visored Sallet, or a Sayovard."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/donator_stalkerino,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface				= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/donator_stalkerino,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored					= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/donator_stalkerino,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard					= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/donator_stalkerino
	)
	result_item = null

// Naman
/obj/item/enchantingkit/donator_naman_deccoatofplates
	name = "'Decorated Coat Of Plates' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Coat-Of-Plates."
	target_items = list(/obj/item/clothing/suit/roguetown/armor/brigandine/heavy)
	result_item = /obj/item/clothing/suit/roguetown/armor/brigandine/heavy/decorated

/obj/item/enchantingkit/donator_naman_tassetedbeltpack
	name = "'Tasseted Beltpack' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of either a Steel Tasseted Belt or \
	a Beltpack. Note that this will dissolve any items stored inside the chosen Backpack; make sure to empty it out, beforehand!"
	target_items = list(
		/obj/item/storage/belt/rogue/leather/steel/tasset			= /obj/item/storage/belt/rogue/leather/steel/tasset/donator_naman,
		/obj/item/storage/backpack/rogue/satchel/beltpack			= /obj/item/storage/backpack/rogue/satchel/beltpack/donator_naman
	)
	result_item = null

/obj/item/enchantingkit/donator_naman_sabre
	name = "'Noble Sabre' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Sabre."
	target_items = list(/obj/item/rogueweapon/sword/sabre)
	result_item = /obj/item/rogueweapon/sword/sabre/donator_naman

/obj/item/enchantingkit/donator_naman_lance
	name = "'Noble Lance' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Lance."
	target_items = list(/obj/item/rogueweapon/spear/lance)
	result_item = /obj/item/rogueweapon/spear/lance/donator_naman

// Sanshoom
/obj/item/enchantingkit/donator_sanshoom_prowlerrobe
	name = "'Prowler Robe' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of both Stalker Robe variants."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe			= /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe/donator_sanshoom,
		/obj/item/clothing/suit/roguetown/armor/gambeson/shadowrobe					= /obj/item/clothing/suit/roguetown/armor/gambeson/shadowrobe/donator_sanshoom
	)
	result_item = null

/obj/item/enchantingkit/donator_sanshoom_prowlermask
	name = "'Prowler Halfmask' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Purple Halfmask."
	target_items = list(
		/obj/item/clothing/mask/rogue/shepherd/shadowmask
	)
	result_item = /obj/item/clothing/mask/rogue/shepherd/shadowmask/donator_sanshoom

// Guidesa
/obj/item/enchantingkit/weapon/guidesa_bonebuckler
	name = "'Bone Buckler' morphing elixir"
	desc = "A small container of morphing dust. It can alter the appearance of a Buckler."
	target_items = list(/obj/item/rogueweapon/shield/buckler)
	result_item = /obj/item/rogueweapon/shield/buckler/guidesa_bonebuckler

/obj/item/enchantingkit/weapon/guidesa_bonesickle
	name = "'Bone Sickle' morphing elixir"
	desc = "A small container of morphing dust. It can alter the appearance of a Combat Knife."
	target_items = list(/obj/item/rogueweapon/huntingknife/combat)
	result_item = /obj/item/rogueweapon/huntingknife/combat/guidesa_bonesickle

/obj/item/enchantingkit/donator_koruu_ravoxclerichelm
	name = "'Gebura' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Justice Eagle."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm		= /obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm/cleric/koruu,
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/donator_koruu_astrataclerichelm
	name = "'Lux In Tenebris' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Astratan Helmet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/astratan		= /obj/item/clothing/head/roguetown/helmet/heavy/astratahelm/cleric/koruu,
	)
	result_item = null
	exact_type = TRUE

/obj/item/enchantingkit/weapon/donator_rezathedwarf_blade
	name = "'The Enclave Blade' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Sabre."
	target_items = list(/obj/item/rogueweapon/sword/sabre)
	result_item = /obj/item/rogueweapon/sword/sabre/donator_rezathedwarf

// Scidragon
/obj/item/enchantingkit/sci_flame
	replaces_item = TRUE
	name = "'Flametongue' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Shamshir."
	target_items = list(
		/obj/item/rogueweapon/sword/sabre/shamshir = /obj/item/rogueweapon/sword/sabre/shamshir/dono_scidragon_flame
	)

/obj/item/enchantingkit/sci_sand
	replaces_item = TRUE
	name = "'Sandlash' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Shamshir."
	target_items = list(
		/obj/item/rogueweapon/sword/sabre/shamshir = /obj/item/rogueweapon/sword/sabre/shamshir/dono_scidragon_sand
	)

// Tamaya
/obj/item/enchantingkit/weapon/forgefiend_wrench
	name = "'Forgefiend Wrench' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any massive wrench."
	target_items = list(
		/obj/item/rogueweapon/contraption/linker/mace/big
	)
	result_item = /obj/item/rogueweapon/example/forgefiend_wrench

// Yoshi
/obj/item/enchantingkit/weapon/yoshi_estoc
	name = "'Xylixian Estoc' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Stecher or an Estoc."
	target_items = list(
		/obj/item/rogueweapon/sword/long/ap,
		/obj/item/rogueweapon/estoc
	)
	result_item = /obj/item/rogueweapon/sword/long/ap/yoshi_estoc

/obj/item/enchantingkit/limeastratahelm
	replaces_item = TRUE
	name = "The True Astratan Helmet"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Astratan Helmet."
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy/astratahelm)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/astratahelm/limeastratahelm

// Shaseng
/obj/item/enchantingkit/weapon/dominion_sword
	name = "'Dominion Sword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Falchion, a Falx, an Arming Sword, or a Silver Sword."
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/falx,
		/obj/item/rogueweapon/sword,
		/obj/item/rogueweapon/sword/iron,
		/obj/item/rogueweapon/sword/silver
	)
	result_item = /obj/item/rogueweapon/example/dominion_sword

/obj/item/enchantingkit/weapon/dominion_knife
	name = "'Dominion Knife' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Dagger, an Iron Dagger, an Iron Combat Knife, \
	a Steel Combat Knife, a Parrying Dagger, or a Messer."
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel,
		/obj/item/rogueweapon/huntingknife/idagger,
		/obj/item/rogueweapon/huntingknife/combat/iron,
		/obj/item/rogueweapon/huntingknife/combat,
		/obj/item/rogueweapon/huntingknife/idagger/steel/parrying,
		/obj/item/rogueweapon/huntingknife/combat/messser,
		)
	result_item = /obj/item/rogueweapon/example/dominion_knife

/obj/item/enchantingkit/weapon/dominion_greatsword
	name = "'Dominion Greatsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Greatsword, an Iron Greatsword, a Zweihänder, \
	a Grenzlander, a Flamberge, a Blacksteel Flamberge, an Executioner's Sword, a Silver Executioner's Sword, or Terminus Est."
	target_items = list(
		/obj/item/rogueweapon/greatsword,
		/obj/item/rogueweapon/greatsword/iron,
		/obj/item/rogueweapon/greatsword/zwei,
		/obj/item/rogueweapon/greatsword/grenz,
		/obj/item/rogueweapon/greatsword/grenz/flamberge,
		/obj/item/rogueweapon/greatsword/grenz/flamberge/blacksteel,
		/obj/item/rogueweapon/sword/long/exe,
		/obj/item/rogueweapon/sword/long/exe/silver,
		/obj/item/rogueweapon/sword/long/exe/cloth
	)
	result_item = /obj/item/rogueweapon/example/dominion_greatsword

/obj/item/enchantingkit/weapon/dominion_shotel
	name = "'Dominion Shotel' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Shotel or an Iron Shotel."
	target_items = list(
		/obj/item/rogueweapon/sword/long/shotel,
		/obj/item/rogueweapon/sword/long/shotel/iron,
	)
	result_item = /obj/item/rogueweapon/example/dominion_shotel

/obj/item/enchantingkit/weapon/dominion_shield
	name = "'Dominion Shield' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Metal Tower Shield, a Wooden Tower Shield, a Heater Shield, \
	an Iron Shield, a Buckler Shield, a Hoplon Shield, or a Hoplon Greatshield."
	target_items = list(
		/obj/item/rogueweapon/shield/tower/metal,
		/obj/item/rogueweapon/shield/tower,
		/obj/item/rogueweapon/shield/heater,
		/obj/item/rogueweapon/shield/iron,
		/obj/item/rogueweapon/shield/buckler,
		/obj/item/rogueweapon/shield/bronze,
		/obj/item/rogueweapon/shield/bronze/great,
	)
	result_item = /obj/item/rogueweapon/example/dominion_shield

/obj/item/enchantingkit/dominion_cestus
	replaces_item = TRUE
	name = "'Dominion Cestus' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of Weighted Bandages, Pugilistic Bandages, \
	Leather Gloves, Hardened Leather Gloves, Chain Gauntlets, Plate Gauntlets, Steel Knuckles, Bronze Knuckles, Iron Knuckles, Silver Knuckles, or Blacksteel Knuckles."
	target_items = list(
		/obj/item/clothing/gloves/roguetown/knuckles/bronze						= /obj/item/clothing/gloves/roguetown/knuckles/bronze/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/knuckles/iron						= /obj/item/clothing/gloves/roguetown/knuckles/iron/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/knuckles/silver						= /obj/item/clothing/gloves/roguetown/knuckles/silver/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/knuckles/blacksteel					= /obj/item/clothing/gloves/roguetown/knuckles/blacksteel/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/bandages/weighted					= /obj/item/clothing/gloves/roguetown/bandages/weighted/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/bandages/pugilist					= /obj/item/clothing/gloves/roguetown/bandages/pugilist/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/leather								= /obj/item/clothing/gloves/roguetown/leather/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/angle								= /obj/item/clothing/gloves/roguetown/angle/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/chain								= /obj/item/clothing/gloves/roguetown/chain/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/plate								= /obj/item/clothing/gloves/roguetown/plate/dominion_cestus,
		/obj/item/clothing/gloves/roguetown/knuckles							= /obj/item/clothing/gloves/roguetown/knuckles/dominion_cestus
	)
	result_item = null

// TrueTerrydactyl
/obj/item/enchantingkit/terry_rapier
	name = "'Fatalis' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Rapier."
	target_items = list(/obj/item/rogueweapon/sword/rapier)
	result_item = /obj/item/rogueweapon/sword/rapier/terrydactyl_fatalis

// Kilozombie
/obj/item/enchantingkit/donator_kilozombie_woodaxe
	name = "'chipped woodcutter's axe' elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Woodcutter's Axe."
	target_items = list(/obj/item/rogueweapon/stoneaxe/woodcut/steel/woodcutter)
	result_item = /obj/item/rogueweapon/stoneaxe/woodcut/steel/woodcutter/chipped

// Flybrokenwings, Revennui
/obj/item/enchantingkit/slagsword
	replaces_item = TRUE
	name = "'slag sword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Longsword."
	target_items = list(/obj/item/rogueweapon/sword/long = /obj/item/rogueweapon/sword/long/slagsword)
	exact_type = TRUE

// No_Originality
/obj/item/enchantingkit/donator_norgi_deccrossbow
	name = "'Decorated Crossbow' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of either a Siegebow, a Crossbow, a Slurbow."
	target_items = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow			= /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/decorated,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy				= /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy/decorated,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow					= /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/decorated
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/donator_norgi_burgeonet
	name = "'Visored Burgeonet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet, or its Aventailed \
	variant."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/sallet/visored			= /obj/item/clothing/head/roguetown/helmet/sallet/visored/donator_norgi_burgeonet
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/donator_norgi_burgeonetdec
	name = "'Decorated Burgeonet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet, or its Aventailed \
	variant."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/sallet/visored			= /obj/item/clothing/head/roguetown/helmet/sallet/visored/donator_norgi_burgeonet/dec
	)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/donator_norgi_mask
	name = "'Radiant Naledian Mask' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Naledian mask."
	target_items = list(
		/obj/item/clothing/mask/rogue/lordmask/naledi			= /obj/item/clothing/mask/rogue/lordmask/naledi/radiant
	)
	result_item = null
	custom_name = TRUE

// Grasshand
/obj/item/enchantingkit/weapon/grasshand_gobstaff
	name = "'Goblin Staff' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Staffed Implement, or a Quarterstaff."
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/grand,
		/obj/item/rogueweapon/woodstaff/implement/greater,
		/obj/item/rogueweapon/woodstaff/implement,
		/obj/item/rogueweapon/woodstaff/quarterstaff
	)
	result_item = /obj/item/rogueweapon/example/goblinstaff

// PurplePineapple
/obj/item/enchantingkit/weapon/litepurple_longsword
	name = "'swept-hilt longsword' morphin elixer"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of any Longsword."
	target_items = list(/obj/item/rogueweapon/sword/long)
	result_item = /obj/item/rogueweapon/sword/long/litepurple
	custom_name = TRUE

// LimeTease
/obj/item/enchantingkit/wazkatana
	name = "'Shogyō Mujō' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Ssangsudo."
	target_items = list(/obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo)
	result_item = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo/wazkatana

// LimeTease
/obj/item/enchantingkit/limekatana
	name = "'Sureiyā' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Ssangsudo."
	target_items = list(/obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo)
	result_item = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo/limekatana

// PersephoneQ
/obj/item/enchantingkit/sakanoue_nodachi
	name = "'Shayō' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Nodachi."
	target_items = list(/obj/item/rogueweapon/greatsword/nodachi)
	result_item = /obj/item/rogueweapon/greatsword/nodachi/sakanoue

/obj/item/enchantingkit/sakanoue_saya
	name = "'Ornate Kazengun Saya' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Nodachi's Saya."
	target_items = list(/obj/item/rogueweapon/scabbard/gwstrap/nodachi)
	result_item = /obj/item/rogueweapon/scabbard/gwstrap/nodachi/sakanoue
