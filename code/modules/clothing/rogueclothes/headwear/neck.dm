// Neckpieces.
	// I'd make a topical joke, but it'd be in poor taste.
	// Handles everything with predominant neck coverage, including certain headpieces.

// Necklaces.
	// For not all that glimmers is gold..
/obj/item/clothing/neck/roguetown
	name = "necklace"
	desc = ""
	icon = 'icons/roguetown/clothing/object/neck.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/neck.dmi'
	bloody_icon_state = "bodyblood"
	experimental_inhand = TRUE
	alternate_worn_layer = NECK_LAYER
	var/overarmor

/obj/item/clothing/neck/roguetown/MiddleClick(mob/user, params)
	. = ..()
	overarmor = !overarmor
	to_chat(user, span_info("I [overarmor ? "wear \the [src] over my armor" : "wear \the [src] under my armor"]."))
	if(overarmor)
		alternate_worn_layer = NECK_LAYER
	else
		alternate_worn_layer = UNDER_ARMOR_LAYER
	user.update_inv_neck()
	user.update_inv_cloak()
	user.update_inv_armor()
	user.update_inv_shirt()

/obj/item/clothing/neck/roguetown/horus
	name = "amulet of appraisal"
	desc = "An amulet with a pristine eye embedded into it. Blind to everything, but to that which shines in gold."
	icon_state = "horus"
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF
	sellprice = 80
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/neck/roguetown/horus/examine()
	. = ..()
	. += span_info("Click on a turf or an item to see how much it is worth. Avoid tables.")

/obj/item/clothing/neck/roguetown/horus/afterattack(atom/A, mob/user, params)
	. = ..()
	var/total_sellprice = 0
	if(isturf(A))
		for(var/obj/item/I in A.contents)
			total_sellprice += I.get_real_price()
		to_chat(user, span_notice("Everything on the ground is worth [total_sellprice] mammons."))
	else if(istype(A, /obj/item))
		var/obj/item/I = A
		total_sellprice += I.get_real_price()
		for(var/obj/item/item in I.contents)
			total_sellprice += item.get_real_price()
		to_chat(user, span_notice("The item and its contents is worth [total_sellprice] mammons."))

/obj/item/clothing/neck/roguetown/shalal
	name = "desert rider medal"
	desc = "Made out of the silver from the Ranesheni mercenaries' first pay. A tradition is kept between these hired blades: to give this one away to someone is to symbolize a debt in their favor - to be redeemed by any other mercenary in times of need."
	icon_state = "shalal"
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_HIP|ITEM_SLOT_WRISTS|ITEM_SLOT_RING		//Hey I guess you could pretend it is wrapped around your hand? Just keep it on, don't be a hoe.
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF
	sellprice = 30		// what if the economy crashes...........
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/neck/roguetown/ornateamulet
	name = "ornate amulet"
	desc = "A beautiful amulet made of solid gold."
	icon_state = "ornateamulet"
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF
	anvilrepair = /datum/skill/craft/armorsmithing
	no_loot_taint = TRUE

/obj/item/clothing/neck/roguetown/ornateamulet/noble
	var/choicename = FALSE
	name = "heirloom amulet"
	desc = "An ornate amulet representing a prestigious noble house."
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_WRISTS|ITEM_SLOT_HIP
	sellprice = 10

/obj/item/clothing/neck/roguetown/ornateamulet/noble/attack_right(mob/user)
	if(choicename)
		return
	var/current_time = world.time
	var/namechoice = input(user, "Input a new name", "Rename Object")
	if(namechoice)
		name = namechoice
		choicename = TRUE
	else
		return
	if(world.time > (current_time + 30 SECONDS))
		return

/obj/item/clothing/neck/roguetown/skullamulet
	name = "skull amulet"
	desc = "Gold shaped into the form of a skull and strung into an amulet."
	icon_state = "skullamulet"
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF
	anvilrepair = /datum/skill/craft/armorsmithing

// Neckpieces, Gemcarved.
	// Letting it glimmer with pride.
/obj/item/clothing/neck/roguetown/carved
	name = "carved amulet"
	desc = "You shouldn't be seeing this."
	icon_state = "amulet_jade"
	item_state = "amulet_jade"
	sellprice = 0
	salvage_result = null
	smeltresult = null
	no_loot_taint = TRUE
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_HIP|ITEM_SLOT_WRISTS
	possible_item_intents = list(/datum/intent/use)
	experimental_onhip = TRUE
	anvilrepair = /datum/skill/craft/armorsmithing
	grid_width = 32
	grid_height = 32
	/// Used to see whether or not we display the wrist icon or the neck icon regardless.
	var/wrist_display = FALSE

/obj/item/clothing/neck/roguetown/carved/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	..()

	if(slot == SLOT_WRISTS || (wrist_display && slot != SLOT_NECK))
		mob_overlay_icon = 'icons/roguetown/clothing/onmob/wrists.dmi'
		sleeved = 'icons/roguetown/clothing/onmob/wrists.dmi'
	else
		mob_overlay_icon = initial(mob_overlay_icon)
		sleeved = initial(sleeved)

	return TRUE

/obj/item/clothing/neck/roguetown/carved/attack_right(mob/user)
	if(!ismob(loc))
		return ..()

	wrist_display = !wrist_display
	to_chat(user, span_info("You adjust \the [src] to [wrist_display ? "display on your wrists" : "display around your neck"]."))
	if(wrist_display)
		mob_overlay_icon = 'icons/roguetown/clothing/onmob/wrists.dmi'
		sleeved = 'icons/roguetown/clothing/onmob/wrists.dmi'
	else
		mob_overlay_icon = initial(mob_overlay_icon)
		sleeved = initial(sleeved)

	if(isliving(loc))
		var/mob/living/L = loc
		L.regenerate_clothes()
	return ..()

/obj/item/clothing/neck/roguetown/carved/jadeamulet
	name = "jade amulet"
	desc = "A beautiful amulet carved from jade, donnable on both the neck and wrist."
	icon_state = "amulet_jade"

/obj/item/clothing/neck/roguetown/carved/turqamulet
	name = "cerulite amulet"
	desc = "A beautiful amulet carved from cerulite, donnable on both the neck and wrist."
	icon_state = "amulet_turq"

/obj/item/clothing/neck/roguetown/carved/onyxaamulet
	name = "onyxa amulet"
	desc = "A beautiful amulet carved from onyxa, donnable on both the neck and wrist."
	icon_state = "amulet_onyxa"

/obj/item/clothing/neck/roguetown/carved/coralamulet
	name = "heartstone amulet"
	desc = "A beautiful amulet carved from heartstone, donnable on both the neck and wrist."
	icon_state = "amulet_coral"

/obj/item/clothing/neck/roguetown/carved/amberamulet
	name = "amber amulet"
	desc = "A beautiful amulet carved from amber, donnable on both the neck and wrist."
	icon_state = "amulet_amber"

/obj/item/clothing/neck/roguetown/carved/opalamulet
	name = "opal amulet"
	desc = "A beautiful amulet carved from opal, donnable on both the neck and wrist."
	icon_state = "amulet_opal"

/obj/item/clothing/neck/roguetown/carved/roseamulet
	name = "rosestone amulet"
	desc = "A beautiful amulet carved from rosestone, donnable on both the neck and wrist."
	icon_state = "amulet_rose"

/obj/item/clothing/neck/roguetown/carved/shellamulet
	name = "shell amulet"
	desc = "A beautiful amulet carved from shells, donnable on both the neck and wrist."
	icon_state = "amulet_shell"

/obj/item/clothing/neck/roguetown/carved/porcelainamulet
	name = "porcelain amulet"
	icon_state = "amulet_porcelain"
	desc = "A dainty amulet made out of fine porcelain, donnable on both the neck and wrist."
	toggle_icon_state = FALSE

/obj/item/clothing/neck/roguetown/carved/silveramber
	name = "silver amber amulet"
	icon_state = "silver_amber"
	desc = "A luxurious silver amulet encrusted with a polished piece of amber, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/silveronyxa
	name = "silver onyxa amulet"
	icon_state = "silver_onyxa"
	desc = "A luxurious silver amulet encrusted with a polished piece of onxya, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/silverrose
	name = "silver rosestone amulet"
	icon_state = "silver_rose"
	desc = "A luxurious silver amulet encrusted with a polished piece of rosestone, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/silveropal
	name = "silver opal amulet"
	icon_state = "silver_opal"
	desc = "A luxurious silver amulet encrusted with a polished piece of opal, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/silverjade
	name = "silver jade amulet"
	icon_state = "silver_jade"
	desc = "A luxurious silver amulet encrusted with a polished piece of jade, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/silverturq
	name = "silver cerulite amulet"
	icon_state = "silver_turq"
	desc = "A luxurious silver amulet encrusted with a polished piece of cerulite, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/silvercoral
	name = "silver heartstone amulet"
	icon_state = "silver_coral"
	desc = "A luxurious silver amulet encrusted with a polished piece of heartstone, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/silvershell
	name = "silver shell amulet"
	icon_state = "silver_shell"
	desc = "A luxurious silver amulet encrusted with a polished piece of heartstone, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldshell
	name = "golden shell amulet"
	icon_state = "gold_shell"
	desc = "A luxurious golden amulet encrusted with a polished piece of clam shell, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldonyxa
	name = "golden onyxa amulet"
	icon_state = "gold_onyxa"
	desc = "A luxurious golden amulet encrusted with a polished piece of onxya, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldrose
	name = "golden rosestone amulet"
	icon_state = "gold_rose"
	desc = "A luxurious golden amulet encrusted with a polished piece of rosestone, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldopal
	name = "golden opal amulet"
	icon_state = "gold_opal"
	desc = "A luxurious golden amulet encrusted with a polished piece of opal, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldjade
	name = "golden jade amulet"
	icon_state = "gold_jade"
	desc = "A luxurious golden amulet encrusted with a polished piece of jade, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldturq
	name = "golden cerulite amulet"
	icon_state = "gold_turq"
	desc = "A luxurious golden amulet encrusted with a polished piece of cerulite, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldcoral
	name = "golden heartstone amulet"
	icon_state = "gold_coral"
	desc = "A luxurious golden amulet encrusted with a polished piece of heartstone, donnable both on neck and wrist."

/obj/item/clothing/neck/roguetown/carved/goldamber
	name = "golden amber amulet"
	icon_state = "gold_amber"
	desc = "A luxurious golden amulet encrusted with a polished piece of amber, donnable both on neck and wrist."

// Collars.
	// Sans the leash.
/obj/item/clothing/neck/roguetown/collar
	name = "collar"
	desc = "A band of leather which signifies bondage to another."
	icon_state = "collar"
	item_state = "collar"
	resistance_flags = FIRE_PROOF
	dropshrink = 0.5
	salvage_result = null

/obj/item/clothing/neck/roguetown/cravat
	name = "cravat"
	desc = "An otavan fashion, a strip of tied cloth that can be donned on the neck to make oneself look more sophisticated."
	icon_state = "cravat"

/obj/item/clothing/neck/roguetown/ruffle
	name = "ruffled collar"
	desc = "A ridiculous lace collar typically worn by jesters."
	icon_state = "ruffle"

/obj/item/clothing/neck/roguetown/collar/forlorn
	name = "light forlorn collar"
	desc = "A old reminder. A lighter version often used more as a status symbol for slaves. Then and now."
	icon_state = "iwolfcollaralt"

/obj/item/clothing/neck/roguetown/collar/bell_collar
	name = "bell collar"
	desc = "A band of leather with a bell that protects the local zads from the local catfolk."
	icon_state = "bell_collar"

/obj/item/clothing/neck/roguetown/collar/bell_collar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_JINGLE_BELLS)

/obj/item/clothing/neck/roguetown/collar/feldcollar
	name = "feldsher's collar"
	desc = "Dilligence pays dividends. An errant stroke of the scalpel is all it takes to lose everything, after all."
	icon_state = "feldcollar"
	item_state = "feldcollar"
	resistance_flags = FIRE_PROOF
	dropshrink = 0.5
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_MASK
	body_parts_covered = NECK|FACE

/obj/item/clothing/neck/roguetown/collar/surgcollar
	name = "physicker's collar"
	desc = "Medicine is more of an art than anything else; and what better canvas to practice one's brushstrokes on, than the body itself?"
	icon_state = "surgcollar"
	item_state = "surgcollar"
	resistance_flags = FIRE_PROOF
	dropshrink = 0.5
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_MASK
	body_parts_covered = NECK|FACE

/obj/item/clothing/neck/roguetown/collar/woolen
	name = "woolen collar"
	desc = "A comfortable and thick collar made of wools and cloth, not protective but it sure keeps your neck warm."
	icon_state = "woolencollar"
	item_state = "woolencollar"
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_MOUTH
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1
	color = CLOTHING_BLACK
	muteinmouth = FALSE
	spitoutmouth = FALSE
	sewrepair = TRUE

/obj/item/clothing/neck/roguetown/collar/fur
	name = "fur collar"
	desc = "A thick ruff of trapped fur, worn about the shoulders."
	icon_state = "furscarf"
	item_state = "furscarf"
	salvage_result = /obj/item/natural/fur
	salvage_amount = 1
	sewrepair = TRUE

/obj/item/clothing/neck/roguetown/collar/prisoner
	name = "castifico collar"
	icon_state = "castifico_collar"
	item_state = "castifico_collar"
	desc = "A metal collar that seals around the neck, making it impossible to remove. It seems to be enchanted with some kind of vile magic..."
	var/active_item
	var/issuing_faction
	var/bounty_amount = 0
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_NECK
	body_parts_covered = NONE //it's not armor

/obj/item/clothing/neck/roguetown/collar/prisoner/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("This cursed collar blocks spellcasting and weakens its wearer according to their bounty amount. A bounty over 500 mammon pacifies the wearer instead.")
	. += span_info("It can be removed using a LIBERTAS machine, a key of liberation, or a key of absolution issued by the same faction.")

/obj/item/clothing/neck/roguetown/collar/prisoner/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/neck/roguetown/collar/prisoner/dropped(mob/living/carbon/human/user)
	. = ..()
	REMOVE_TRAIT(user, TRAIT_PACIFISM, "castificocollar")
	REMOVE_TRAIT(user, TRAIT_SPELLCOCKBLOCK, "castificocollar")
	user.remove_status_effect(/datum/status_effect/debuff/castificot1)
	user.remove_status_effect(/datum/status_effect/debuff/castificot2)
	user.remove_status_effect(/datum/status_effect/debuff/castificot3)
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/neck/roguetown/collar/prisoner/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_NECK)
		active_item = TRUE
		to_chat(user, span_danger("Your wicked deeds have finally caught up to you, but this need not be the end of your story. The collar fastened around your neck may temporarily weaken you, but your freedom is not beyond reach. Seek out a LIBERTAS machine, purchase a key of liberation through the black market, or work with your captors and negotiate to earn your freedom."))
		ADD_TRAIT(user, TRAIT_SPELLCOCKBLOCK, "castificocollar")
		if(bounty_amount >= 100 && bounty_amount <= 250)
			user.apply_status_effect(/datum/status_effect/debuff/castificot1)
		else if(bounty_amount > 250 && bounty_amount <= 400)
			user.apply_status_effect(/datum/status_effect/debuff/castificot2)
		else if(bounty_amount > 400 && bounty_amount <= 500)
			user.apply_status_effect(/datum/status_effect/debuff/castificot3)
		if(bounty_amount > 500)
			to_chat(user, span_warning("The collar's magic overwhelms your body, forcing you into pacifism!"))
			ADD_TRAIT(user, TRAIT_PACIFISM, "castificocollar")
		if(HAS_TRAIT(user, TRAIT_RITUALIST))
			user.apply_status_effect(/datum/status_effect/debuff/ritesexpended)
	return

// Coifs.
	// Armored hoods, in essence.
/obj/item/clothing/neck/roguetown/coif
	name = "coif"
	desc = "A thin coif of cloth, favored by peasantry and highwaymen alike."
	icon_state = "coif"
	item_state = "coif"
	color = CLOTHING_BROWN
	flags_inv = HIDEEARS|HIDEHAIR
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_HEAD
	blocksound = SOFTHIT
	body_parts_covered = NECK|HAIR|EARS|HEAD
	armor = ARMOR_PADDED_BAD
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	sewrepair = TRUE

/obj/item/clothing/neck/roguetown/coif/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	var/mutable_appearance/standing = ..()
	// get attachment component and check if there's anything inside
	if(attachment_component)
		var/datum/component/storage/concrete/roguetown/our_component = GetComponent(attachment_component)
		if(our_component && length(our_component.item_to_grid_coordinates))
			for(var/obj/item/thing as anything in our_component.item_to_grid_coordinates)
				if(thing.item_flags & NOT_SHOW_IN_STORAGE)
					continue
				var/mutable_appearance/thing_appearance = thing.build_worn_icon(default_layer, default_icon_file, isinhands, femaleuniform, override_state, female, customi, sleeveindex, boobed_overlay, clip_mask)
				thing_appearance.appearance_flags = RESET_COLOR
				thing_appearance.pixel_x -= standing.pixel_x
				thing_appearance.pixel_y -= standing.pixel_y
				standing.add_overlay(thing_appearance)
	return standing

/obj/item/clothing/neck/roguetown/coif/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, null, null, (UPD_HEAD|UPD_MASK|UPD_NECK))	//Soundless coif
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/neck/roguetown/coif/padded
	name = "padded coif"
	desc = "A gambeson's coif, hewn from cloth. It can either be worn beneath a helmet to cushion one's skull from punishment, or worn on its own to keep one's cheeks warm in more frigid climates."
	icon_state = "ccoif"
	item_state = "ccoif"
	color = "#ad977d"
	flags_inv = HIDEEARS|HIDEHAIR
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_HEAD
	blocksound = SOFTHIT
	body_parts_covered = NECK|HAIR|EARS|HEAD
	armor = ARMOR_PADDED //gambeson for head
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	sewrepair = TRUE

/obj/item/clothing/neck/roguetown/coif/heavypadding
	name = "heavy padded coif"
	desc = "A padded gambeson's coif, bearing the distinct dorpel-styled stitchwork of its larger cousin. When layered properly, it can last through even the busiest of daes."
	icon_state = "fullpadded"
	item_state = "fullpadded"
	color = "#976E6B"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_HEAD
	blocksound = SOFTHIT
	body_parts_covered = NECK|MOUTH|NOSE|HAIR|EARS|HEAD
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //padded gambeson durability
	armor = ARMOR_PADDED //full padded gambeson basically
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	sewrepair = TRUE

/obj/item/clothing/neck/roguetown/coif/heavypadding/AdjustClothes(mob/user)
	if(loc == user)
		if(adjustable == CAN_CADJUST)
			adjustable = CADJUSTED
			if(toggle_icon_state)
				icon_state = "fullpadded_down"
			flags_inv = HIDEEARS|HIDEHAIR
			body_parts_covered = NECK|HAIR|EARS|HEAD
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED)
			adjustable = CADJUSTED_MORE
			if(toggle_icon_state)
				icon_state = "fullpadded_neck"
			flags_inv = null
			body_parts_covered = NECK
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED_MORE)
			ResetAdjust(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_neck()
			H.update_inv_head()

/obj/item/clothing/neck/roguetown/coif/heavypadding/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/neck/roguetown/chaincoif
	name = "chain coif"
	desc = "A maille-hood, fashioned from interlinked steel rings - a favorite amongst Psydonia's more noble-hearted errants. It offers superior coverage to gorgets and bevors, though it sacrifices some protection in return."
	icon_state = "chaincoif"
	item_state = "chaincoif"
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	flags_inv = HIDEEARS|HIDEHAIR
	armor = ARMOR_MAILLE
	max_integrity = ARMOR_INT_SIDE_STEEL
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_HEAD
	body_parts_covered = NECK|HAIR|EARS|HEAD
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	blocksound = CHAINHIT
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel
	dynamic_hair_suffix = "+generic"

/obj/item/clothing/neck/roguetown/chaincoif/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, "sound/foley/equip/chain_equip.ogg", null, (UPD_HEAD|UPD_MASK|UPD_NECK))	//Chain coif.
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/neck/roguetown/chaincoif/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	var/mutable_appearance/standing = ..()
	// get attachment component and check if there's anything inside
	if(attachment_component)
		var/datum/component/storage/concrete/roguetown/our_component = GetComponent(attachment_component)
		if(our_component && length(our_component.item_to_grid_coordinates))
			for(var/obj/item/thing as anything in our_component.item_to_grid_coordinates)
				if(thing.item_flags & NOT_SHOW_IN_STORAGE)
					continue
				var/mutable_appearance/thing_appearance = thing.build_worn_icon(default_layer, default_icon_file, isinhands, femaleuniform, override_state, female, customi, sleeveindex, boobed_overlay, clip_mask)
				thing_appearance.appearance_flags = RESET_COLOR
				thing_appearance.pixel_x -= standing.pixel_x
				thing_appearance.pixel_y -= standing.pixel_y
				standing.add_overlay(thing_appearance)
	return standing

/obj/item/clothing/neck/roguetown/chaincoif/paalloy
	name = "ancient coif"
	desc = "Polished gilbranze rings, linked together to form a billowing hood. Let it not be a crown of thorns that saves this dying world, but a crown of progress; of fettered metal and stained bone, rejuvenated by Zizo's will to herald Her greatest works yet."
	icon_state = "achaincoif"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/neck/roguetown/chaincoif/iron/aalloy
	name = "decrepit coif"
	desc = "Rotted metal rings, linked together to form a billowing hood. Shrapnel peppers the linkage; arrowheads and speartips, brought along from a battlefield whose history - and legionnaires - have been lost to tyme."
	icon_state = "achaincoif"
	max_integrity = ARMOR_INT_SIDE_DECREPIT
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_CHAINMAIL
	smeltresult = /obj/item/ingot/aaslag
	anvilrepair = null

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	name = "chain mantle"
	desc = "A thicker and more durable piece of neck protection that also covers the mouth when pulled up."
	icon_state = "chainmantle"
	armor = ARMOR_MAILLE
	body_parts_covered = NECK|MOUTH
	slot_flags = ITEM_SLOT_NECK
	flags_inv = HIDEFACE|HIDEFACIALHAIR|HIDESNOUT

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/lamplighter
	name = "lamplighter's collar"
	desc = "A large neck covering made to protect the neck from splashing oil and jumping flames."
	icon = 'icons/roguetown/clothing/special/lamplighter.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/lamplighter.dmi'
	icon_state = "lampneck"

/obj/item/clothing/neck/roguetown/chaincoif/iron
	name = "iron chain coif"
	desc = "A maille-hood, fashioned from interlinked iron rings. Levymen oft-wear these atop a padded coif or beneath a kettle, depending on the nature of their rally; be it to defend their hearth-and-home from beastes or Bandits."
	icon_state = "ichaincoif"
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/iron
	max_integrity = ARMOR_INT_SIDE_IRON

/obj/item/clothing/neck/roguetown/chaincoif/iron/full
	name = "full iron chain coif"
	icon_state = "ifullchaincoif"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	resistance_flags = FIRE_PROOF
	body_parts_covered = NECK|MOUTH|NOSE|HAIR|EARS|HEAD
	adjustable = CAN_CADJUST
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/neck/roguetown/chaincoif/iron/full/AdjustClothes(mob/user)
	if(loc == user)
		if(adjustable == CAN_CADJUST)
			adjustable = CADJUSTED
			if(toggle_icon_state)
				icon_state = "ichaincoif"
			flags_inv = HIDEEARS|HIDEHAIR
			body_parts_covered = NECK|HAIR|EARS|HEAD
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED)
			adjustable = CADJUSTED_MORE
			if(toggle_icon_state)
				icon_state = "ichaincoif_t"
			flags_inv = null
			body_parts_covered = NECK
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED_MORE)
			ResetAdjust(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_neck()
			H.update_inv_head()

/obj/item/clothing/neck/roguetown/chaincoif/iron/full/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/neck/roguetown/chaincoif/bronze
	name = "bronze chain coif"
	desc = "A maille-hood, fashioned from interlinked bronze rings. As preached by the Pantheon, these maille-hoods were originally made in mimicry of what was worn by the earliest priests."
	icon_state = "bchaincoif"
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/bronze
	max_integrity = ARMOR_INT_SIDE_BRONZE
	armor = ARMOR_BRONZE

/obj/item/clothing/neck/roguetown/chaincoif/full
	name = "full chain coif"
	icon_state = "fchaincoif"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	resistance_flags = FIRE_PROOF
	body_parts_covered = NECK|MOUTH|NOSE|HAIR|EARS|HEAD
	adjustable = CAN_CADJUST

/obj/item/clothing/neck/roguetown/chaincoif/full/AdjustClothes(mob/user)
	if(loc == user)
		if(adjustable == CAN_CADJUST)
			adjustable = CADJUSTED
			if(toggle_icon_state)
				icon_state = "chaincoif"
			flags_inv = HIDEEARS|HIDEHAIR
			body_parts_covered = NECK|HAIR|EARS|HEAD
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED)
			adjustable = CADJUSTED_MORE
			if(toggle_icon_state)
				icon_state = "chaincoif_t"
			flags_inv = null
			body_parts_covered = NECK
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED_MORE)
			ResetAdjust(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_neck()
			H.update_inv_head()

/obj/item/clothing/neck/roguetown/chaincoif/full/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/neck/roguetown/chaincoif/full/black
	color = "#323232"

/obj/item/clothing/neck/roguetown/coif/baotha
	name = "saccharine veil"
	desc = "Their methods differed; Eora's love and warmth promised comfort. But love was not enough to save the lepers. If it was, the priestess' beloved would have lived forever."
	icon_state = "baothacoif"
	item_state = "baothacoif"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + 150
	flags_inv = HIDEFACE
	body_parts_covered = NECK | HAIR | EARS | HEAD | NOSE
	armor_class = ARMOR_CLASS_LIGHT
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	color = null
	chunkcolor = "#645567"
	smeltresult = /obj/item/ingot/component/baotha
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/neck/roguetown/coif/baotha/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_DEPRAVED, "VEIL")
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, "sound/foley/cloth_wipe (1).ogg", null, (UPD_HEAD|UPD_MASK|UPD_NECK))
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/neck/roguetown/coif/baotha/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/neck/roguetown/coif/baotha/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_BAOTHA_ARMOR))

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/matthios
	name = "gilded chain mantle"
	desc = "The world is yours, as they say - yet, why doth the Gods still led us astray?"
	icon_state = "matthioschainmantle"
	item_state = "matthioschainmantle"
	smeltresult = /obj/item/ingot/component/matthios
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/matthios/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_FREEMAN, "ARMOR")
	/*add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = "#fff385", "alpha" = 120, "size" = 1)) //IS THIS TRVE?
*/ // Combine with #ffc960 to make an easier, do-it-yourself version of Gilded items without the need for exotic sprites.

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/matthios/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_MATTHIOS_ARMOR))

// Gorgets.
	// Loses the coverage of Coifs, but has improved durability and toughness. Generally.
/obj/item/clothing/neck/roguetown/leather
	name = "hardened leather gorget"
	desc = "Sturdy. Durable. Will protect your neck from some good lumbering."
	icon_state = "lgorget"
	slot_flags = ITEM_SLOT_NECK
	blocksound = SOFTHIT
	body_parts_covered = NECK
	body_parts_inherent = NECK
	armor = ARMOR_LEATHER
	sewrepair = TRUE
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER + ARMOR_INT_SIDE_COVERAGE_BONUS
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/gorget
	name = "gorget"
	desc = "A series of iron plates designed to protect the neck, traditionally atop a jacket or cuirass. While it lacks a coif's coverage, it is more-than-capable of thwarting a dagger's vicious bite."
	icon_state = "gorget"
	armor = ARMOR_PLATE
	smeltresult = /obj/item/ingot/iron
	anvilrepair = /datum/skill/craft/armorsmithing
	equip_sound = 'sound/foley/equip/equip_armor.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	max_integrity = ARMOR_INT_SIDE_IRON + ARMOR_INT_SIDE_COVERAGE_BONUS
	resistance_flags = FIRE_PROOF
	body_parts_inherent = NECK
	slot_flags = ITEM_SLOT_NECK
	body_parts_covered = NECK
	blocksound = PLATEHIT

/obj/item/clothing/neck/roguetown/gorget/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/neck/roguetown/gorget/aventail
	name = "aventail"
	desc = "A thick garment of steel maille and padding, traditionally attached to bascinets. It's burdensome on the shoulders of those who aren't properly \
	trained to wear knightly garments."
	icon_state = "aventailbase"
	body_parts_covered = NECK|MOUTH
	slot_flags = ITEM_SLOT_NECK
	max_integrity = ARMOR_INT_SIDE_STEEL + ARMOR_INT_SIDE_COVERAGE_BONUS //In essence, a chainmail gorget.
	flags_inv = HIDEFACE|HIDEFACIALHAIR|HIDESNOUT
	armor_class = ARMOR_CLASS_MEDIUM
	armor = ARMOR_MAILLE
	blocksound = CHAINHIT
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/neck/roguetown/gorget/aventail/iron
	name = "iron aventail"
	desc = "A thick garment of iron maille and padding, traditionally attached to bascinets. It's burdensome on the shoulders of those who aren't properly \
	trained to wear knightly garments."
	icon_state = "iaventailbase"
	max_integrity = ARMOR_INT_SIDE_IRON + ARMOR_INT_SIDE_COVERAGE_BONUS
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/neck/roguetown/gorget/bronze
	name = "bronze neckguard"
	desc = "An interlinked veil of bronze plates, shielding the throat from terrible wounds since the dawn of tyme. Piercing blows may sunder the plate, but - as long as the alloy persists - so shall you."
	icon_state = "bronzegorget"
	armor = ARMOR_BRONZE
	smeltresult = /obj/item/ingot/bronze
	max_integrity = ARMOR_INT_SIDE_BRONZE + ARMOR_INT_SIDE_COVERAGE_BONUS

/obj/item/clothing/neck/roguetown/gorget/aalloy
	name = "decrepit gorget"
	desc = "Rotted metal plates, shingled together to shroud the neck. Primitive scrapes line the flanks, yet the center seems to've been cored out by a spear's thrust."
	icon_state = "ancientgorget"
	max_integrity = ARMOR_INT_SIDE_DECREPIT
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	smeltresult = /obj/item/ingot/aaslag
	anvilrepair = null

/obj/item/clothing/neck/roguetown/gorget/copper
	name = "neck protector"
	icon_state = "copperneck"
	desc = "A curved disk of copper, rounded out to cradle one's neck; vulnerable, but far better than nothing at all."
	armor = ARMOR_BRONZE
	armor = ARMOR_INT_SIDE_BRONZE
	smeltresult = /obj/item/ingot/copper

/obj/item/clothing/neck/roguetown/fencerguard
	name = "fencing guard"
	icon_state = "fencercollar"
	armor = ARMOR_PLATE
	smeltresult = /obj/item/ingot/steel
	anvilrepair = /datum/skill/craft/armorsmithing
	max_integrity = ARMOR_INT_SIDE_STEEL + ARMOR_INT_SIDE_COVERAGE_BONUS
	body_parts_inherent = NECK
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_NECK
	body_parts_covered = NECK
	blocksound = PLATEHIT
	allowed_race = NON_DWARVEN_RACE_TYPES
	detail_tag = "_detail"
	color = "#5058c1"
	detail_color = "#e98738"
	var/picked = FALSE

/obj/item/clothing/neck/roguetown/fencerguard/attack_right(mob/user)
	..()
	if(!picked)
		var/choice = tgui_input_list(user, "Choose a color.", "Otavan colors", COLOR_MAP)
		var/playerchoice = COLOR_MAP[choice]
		picked = TRUE
		detail_color = playerchoice
		detail_tag = "_detail"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_shirt()
			H.update_icon()

/obj/item/clothing/neck/roguetown/fencerguard/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/neck/roguetown/fencerguard/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/neck/roguetown/fencerguard/generic
	color = "#FFFFFF"
	detail_color = "#5E4440"

/obj/item/clothing/neck/roguetown/gorget/forlorncollar
	name = "forlorn collar"
	desc = "A old reminder."
	icon_state = "iwolfcollaralt"
	max_integrity = ARMOR_INT_SIDE_STEEL + ARMOR_INT_SIDE_COVERAGE_BONUS //Thicker than a standard iron gorget.

/obj/item/clothing/neck/roguetown/gorget/steel
	name = "steel gorget"
	desc = "A series of steel plates designed to protect the neck, traditionally worn atop a jacket or cuirass. It bears a mammon-sized divot along its right flank; the certification of its 'proofedness' against a longbow's strike."
	smeltresult = /obj/item/ingot/steel
	max_integrity = ARMOR_INT_SIDE_STEEL + ARMOR_INT_SIDE_COVERAGE_BONUS
	icon_state = "sgorget"

/obj/item/clothing/neck/roguetown/gorget/gold
	name = "golden gorget"
	desc = "A series of resplendent golden plates designed to protect the neck, traditionally worn atop a jacket or cuirass. The holy sigil between its buckled halves promises to carry the flame of its wearer, no matter what strike's poised its way."
	icon_state = "goldgorget"
	armor_class = ARMOR_CLASS_HEAVY //Ceremonial. Heavy is the head that bears the burden.
	armor = ARMOR_INDESTRUCTIBLE //Renders its wearer completely invulnerable to damage. The caveat is, however..
	max_integrity = ARMOR_INT_SIDE_GOLD // ..is that it's extraordinarily fragile. To note, this is lower than even Decrepit-tier armor.
	anvilrepair = null
	smeltresult = /obj/item/ingot/gold
	smelt_bar_num = 1
	grid_height = 96
	grid_width = 96
	unenchantable = TRUE

/obj/item/clothing/neck/roguetown/gorget/gold/king
	name = "royal golden gorget"
	max_integrity = ARMOR_INT_SIDE_GOLDPLUS // Doubled integrity.
	sellprice = 300
	unenchantable = TRUE

/obj/item/clothing/neck/roguetown/gorget/steel/kazengun
	name = "kazengunite gorget"
	desc = "A series of interlocking rings of metal set around the throat. Used by the kouken of Kazengun for precisely the same reason as the knights of Psydonia."
	icon_state = "kazengunneckguard"

/obj/item/clothing/neck/roguetown/gorget/paalloy
	name = "ancient gorget"
	desc = "Polished gilbranze plates, layered atop one-another to guard the neck. The spine; a sacred leyline between spirit and sinew. It must remain unsevered, lest Her blessings be lost."
	icon_state = "ancientgorget"
	max_integrity = ARMOR_INT_SIDE_STEEL + ARMOR_INT_SIDE_COVERAGE_BONUS
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/neck/roguetown/gorget/prisoner/Initialize(mapload)
	. = ..()
	name = "cursed collar"
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/neck/roguetown/gorget/prisoner/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/neck/roguetown/gorget/cursed_collar
	name = "cursed collar"
	desc = "A metal collar that seems to radiate an ominous aura."
	icon_state = "cursed_collar"
	item_state = "cursed_collar"
	armor = ARMOR_CLOTHING
	smeltresult = /obj/item/ingot/iron
	anvilrepair = /datum/skill/craft/armorsmithing
	max_integrity = ARMOR_INT_SIDE_DECREPIT
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_NECK
	body_parts_covered = NECK
	blocksound = PLATEHIT

/obj/item/clothing/neck/roguetown/gorget/steel/graggar
	name = "vicious gorget"
	desc = "Curled plate, cradling the neck. Once, they were chains - now, they've allowed you to break free."
	icon_state = "graggargorget"
	item_state = "graggargorget"
	smeltresult = /obj/item/ingot/component/graggar
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/neck/roguetown/gorget/steel/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "ARMOR", "RENDERED ASUNDER")
	/*add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = "#1a146e", "alpha" = 120, "size" = 1)) //Cursed look.
*/ // Combine with #ddc0a7 to make an easier, do-it-yourself version of Vicious items without the need for exotic sprites.

/obj/item/clothing/neck/roguetown/gorget/steel/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_ARMOR))

// Bevors.
	// Gorgets+. Used to have some additional mechanics in relation to the now-depricated 'Peel' intent.
/obj/item/clothing/neck/roguetown/bevor
	name = "bevor"
	desc = "A steel neckguard, traditionally mounted to the collar of a cuirass. It restricts the head's motion, but ensures the absence of abusable gaps."
	icon_state = "bevor"
	armor = ARMOR_PLATE
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel
	equip_sound = 'sound/foley/equip/equip_armor.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	max_integrity = ARMOR_INT_SIDE_STEEL
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_NECK
	body_parts_covered = NECK|MOUTH|NOSE
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	blocksound = PLATEHIT

/obj/item/clothing/neck/roguetown/bevor/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, "sound/items/visor.ogg", null, (UPD_HEAD|UPD_MASK|UPD_NECK)) // adjustable falling buffe for the bevor
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/neck/roguetown/bevor/iron
	name = "iron bevor"
	desc = "An iron neckguard, traditionally mounted to the collar of a cuirass. It restricts the head's motion, but ensures the absence of abusable gaps."
	icon_state = "ibevor"
	smeltresult = /obj/item/ingot/iron
	max_integrity = ARMOR_INT_SIDE_IRON
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/neck/roguetown/bevor/bronze
	name = "bronze gorgette"
	desc = "A jutting slab of bronze, traditionally mounted atop a panoplic assembly to veil the neck from precise strikes. </br>To tip the chin up while grounded is an ancient gesture; one which willingly beckons for the 'gift of mercy'."
	icon_state = "bbevor"
	armor = ARMOR_BRONZE
	max_integrity = ARMOR_INT_SIDE_BRONZE
	smeltresult = /obj/item/ingot/bronze
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/neck/roguetown/bevor/zizo
	name = "avantyne bevor"
	desc = "An avantyne neckguard cut for the medium rite, still protective without becoming impossible to remove."
	icon_state = "zizobevor"
	item_state = "zizobevor"
	chunkcolor = "#363030"
	material_category = ARMOR_MAT_PLATE
	armor_class = ARMOR_CLASS_MEDIUM
	smeltresult = /obj/item/ingot/component/zizo
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/neck/roguetown/bevor/zizo/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")
	/*add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = "#5f1515", "alpha" = 120, "size" = 1)) //Cursed look.
*/ // Combine with #c1b18d to make an easier, do-it-yourself version of Avantyne items without the need for exotic sprites.

/obj/item/clothing/neck/roguetown/bevor/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

// Amulets.
	// Otherwise known as 'psicrosses'. Integral to pretty much anyone that can cast Miracles.
/obj/item/clothing/neck/roguetown/psicross
	name = "psycross"
	desc = "'With every broken bone, I swore I lived!'"
	icon_state = "psycross"
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_ALL
	obj_flags = CAN_BE_HIT | UNIQUE_RENAME
	possible_item_intents = list(/datum/intent/use)
	experimental_onhip = TRUE
	anvilrepair = /datum/skill/craft/armorsmithing
	grid_width = 32
	grid_height = 32
	/// Used to see whether or not we display the wrist icon or the neck icon regardless.
	var/wrist_display = FALSE
	no_loot_taint = TRUE
	allowed_race = list(RACES_CLOTHED /datum/species/gnoll)

/obj/item/clothing/neck/roguetown/psicross/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	if(slot == SLOT_WRISTS || (wrist_display && slot != SLOT_NECK))
		mob_overlay_icon = 'icons/roguetown/clothing/onmob/wrists.dmi'
		sleeved = 'icons/roguetown/clothing/onmob/wrists.dmi'
	else
		mob_overlay_icon = initial(mob_overlay_icon)
		sleeved = initial(sleeved)

	return ..()

/obj/item/clothing/neck/roguetown/psicross/attack_right(mob/user)
	if(!ismob(loc))
		return ..()

	wrist_display = !wrist_display
	to_chat(user, span_info("You adjust \the [src] to [wrist_display ? "display on your wrists" : "display around your neck"]."))
	if(wrist_display)
		mob_overlay_icon = 'icons/roguetown/clothing/onmob/wrists.dmi'
		sleeved = 'icons/roguetown/clothing/onmob/wrists.dmi'
	else
		mob_overlay_icon = initial(mob_overlay_icon)
		sleeved = initial(sleeved)

	if(isliving(loc))
		var/mob/living/L = loc
		L.regenerate_clothes()
	return ..()

/obj/item/clothing/neck/roguetown/psicross/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right click to adjust how your character visibly wears the amulet. Most amulets can cycle between being visibly worn on the neck, and being worn around the wrist.")
	. += span_info("Middle click to kneel in prayer. Praying generates Devotion, which can be used to cast most miracles.")
	. += span_info("By typing '*pray' into your chatbar, you can write a dedicated prayer to your character's patron. Dedicated prayers have a rare chance of being answered by higher powers.")
	. += span_info("Adjusting an amulet while wearing it in the ring slot allows you to visibly layer it over most sleeves and clothing.")

/obj/item/clothing/neck/roguetown/psicross/reform
	name = "reformist psycross"
	desc = "'It occured to me that our God had left us, but not our ability to endure hardship. We shall make something out of this world, I said, before we pass onto the next.'"
	sellprice = 0	//Heresy of the highest order. Unless...
	icon_state = "reformistcross"

/obj/item/clothing/neck/roguetown/psicross/reform/wood
	name = "wooden reformist psycross"
	desc = "'No matter if God is dead or not, it is clear that He had gifted us lyfe for a reason. Who are we, if we do not work to fufill His last wish?'"
	icon_state = "reformistcross_w"
	item_state = "reformistcross_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/reform/g
	name = "golden reformist psycross"
	desc = "'Tell me; in the end, will I stand up?'"
	icon_state = "reformistcross_g"
	item_state = "reformistcross_g"
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/g
	name = "golden psycross"
	desc = "'Purity afloat, for paradise awaits!'"
	icon_state = "psycross_g"
	item_state = "psycross_g"
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/silver/naledi
	name = "golden psycross"
	desc = "'Purity afloat, for paradise awaits!' </br>The surface is meticulously lined with Naledian glyphs, said to ward off the possessive allure of djinns."
	icon_state = "psycross_g"
	item_state = "psycross_g"
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF
	sellprice = 100

/obj/item/clothing/neck/roguetown/psicross/aalloy
	name = "decrepit psycross"
	desc = "'A comet capable of rending all the enemies of humanity apart; oh, how graceful His power was! And His sacrifice, ever so noble! Yet now He slumbers, unaware of the fruits His efforts came to give. And He sighs. And He weeps.'"
	icon_state = "psycross_a"
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE

/obj/item/clothing/neck/roguetown/psicross/paalloy
	name = "ancient psycross"
	desc = "'A comet capable of rending all the enemies of humanity apart; oh, how graceful His power was! And His sacrifice, ever so noble! Yet now He slumbers, unaware of the fruits His efforts came to give. And He sighs. And He weeps.'"
	icon_state = "psycross_a"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE

/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy
	name = "decrepit zcross"
	desc = "A symbol of progress from an era that had reason to believe in it."
	icon_state = "zcross_a"
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/paalloy
	name = "ancient zcross"
	desc = "'Progress. Ascension. Destiny. A mandate, commanded by God, to be fulfilled by Man. She called us forth from the edge of reality - and with Her dying breath, rasped out the final truth; the fire is gone, and the world will soon follow.'"
	icon_state = "zcross_a"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/inhumen/paalloy/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/wood
	name = "wooden inverted psycross"
	desc = "'The greatest lie ever told is that our fates are set in stone.'"
	icon_state = "zcross_w"
	item_state = "zcross_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/inhumen/wood/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/iron
	name = "inverted psycross"
	desc = "'Progress commands sacrifice!'"
	icon_state = "zcross_iron"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/inhumen/iron/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/bronze
	name = "bronze inverted psycross"
	desc = "'Look upon mine works, thee-mighty, and despair!'"
	icon_state = "zcross_b"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/inhumen/bronze/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/g
	name = "golden inverted psycross"
	desc = "'Doth thee wish to live deliciously? Mortality is but a shackle; and if you wish to break free from its steely grasp, all you need to do.. is put thine faith in me.'"
	icon_state = "zcross_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/inhumen/g/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios
	name = "amulet of Matthios"
	desc = "He was but one flame in the dark. Together, His flock shall outblaze the Tyrant-Sun."
	icon_state = "matthios"
	resistance_flags = FIRE_PROOF
	smeltresult = null

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_MATTHIOS_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/wood
	name = "wooden amulet of Matthios"
	desc = "Is a man not entitled to the sweat of their brow?"
	icon_state = "matthios_w"
	item_state = "matthios_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/g
	name = "golden amulet of Matthios"
	desc = "He was but one flame in the dark. Together, His flock shall outblaze the Tyrant-Sun, and shall live deliciously atop the highest throne."
	icon_state = "matthios"

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar
	name = "amulet of Graggar"
	desc = "Blood leads only to glory, and violence begets divinity. Nothing less. Conquest is simply another name for victory."
	icon_state = "graggar"
	resistance_flags = FIRE_PROOF
	smeltresult = null

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_GRAGGAR_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/g
	name = "golden amulet of Graggar"
	desc = "Might makes right."
	icon_state = "graggar_g"

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/wood
	name = "wooden amulet of Graggar"
	desc = "When all you have is a hammer, every problem tends to look like a nail."
	icon_state = "graggar_w"
	item_state = "graggar_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/inhumen/baotha
	name = "amulet of Baotha"
	desc = "A hollow promise rendered in gold. It weighs heavy with the memory of sweet wine turned to poison, and the comfort of a sorrow that refuses to fade."
	icon_state = "baotha"
	resistance_flags = FIRE_PROOF
	smeltresult = null

/obj/item/clothing/neck/roguetown/psicross/inhumen/baotha/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_BAOTHA_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/baotha/g
	name = "golden amulet of Baotha"
	desc = "A hollow promise, rendered in gold and glistening with value. It weighs heavy with the memory of sweet wine turned to poison, and the comfort of a sorrow that refuses to fade."
	icon_state = "baotha"

/obj/item/clothing/neck/roguetown/psicross/inhumen/baotha/wood
	name = "wooden amulet of Baotha"
	desc = "Drown in the past, live in the present, and forget the future."
	icon_state = "baotha_w"
	item_state = "baotha_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/undivided
	name = "amulet of Ten"
	desc = "The Ten eternal, strength in unity. Stalwart for centuries against the darkness."
	icon_state = "undivided"

/obj/item/clothing/neck/roguetown/psicross/silver/undivided
	name = "silver amulet of Ten"
	desc = "Ward of silver, sigil of eternity; by the Ten, I command thee back to Hell!"
	icon_state = "undivided_s"

/obj/item/clothing/neck/roguetown/psicross/undivided/g
	name = "golden amulet of Ten"
	desc = "The Ten eternal, unified in strength. For centuries, their glistening light has remained stalwart against the darkness."
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/undivided/wood
	name = "wooden amulet of Ten"
	desc = "A talisman of the faithful, hewn from sticks and fibers."
	icon_state = "undivided_w"
	item_state = "undivided_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/astrata
	name = "amulet of Astrata"
	desc = "As sure as the sun rises, tomorrow will come."
	icon_state = "astrata"

/obj/item/clothing/neck/roguetown/psicross/silver/astrata
	name = "silver amulet of Astrata"
	desc = "Let no monster hold comfort in Her brother's shadow."
	icon_state = "astrata_s"

/obj/item/clothing/neck/roguetown/psicross/astrata/g
	name = "golden amulet of Astrata"
	desc = "The sun's blinding glare, adorning the faithful and scorning the faithless."
	icon_state = "astrata_g"

/obj/item/clothing/neck/roguetown/psicross/astrata/wood
	name = "wooden amulet of Astrata"
	desc = "Hope needs only the smallest ember to kindle."
	icon_state = "astrata_w"
	item_state = "astrata_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/noc
	name = "amulet of Noc"
	desc = "There is always more to know, more to learn, more to be."
	icon_state = "noc"

/obj/item/clothing/neck/roguetown/psicross/silver/noc
	name = "blessed amulet of Noc"
	desc = "Within the Beyond, where dreams and daemons coalesce, lies the secret to all knowledge; both arcyne and aeternal. Under my ward, I shall guide thee forth to this pedestal."
	icon_state = "noc"

/obj/item/clothing/neck/roguetown/psicross/noc/bronze
	name = "bronze amulet of Noc"
	desc = "Knowledge predates lyfe and death itself. Who art thou, to assume the quill's works are no holier than a sword or masterwork?"
	icon_state = "noc_b"

/obj/item/clothing/neck/roguetown/psicross/noc/wood
	name = "wooden amulet of Noc"
	desc = "They say that such a talisman was the first to be carved by mankind, once the first thought-of-beyond struck their minds."
	icon_state = "noc_w"
	item_state = "noc_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/noc/g
	name = "golden amulet of Noc"
	desc = "His sister's radiance would mean nothing without comparison - or more importantly, the capacity to compare at all."
	icon_state = "noc_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/noc/aalloy
	name = "decrepit amulet of Noc"
	desc = "The ultimate answer to the ultimate question is not a parable, but a pair of numbers; 'four' and 'two'. Thou may not understand it, yet, but I assure thee; it shall all make sense in due tyme."
	icon_state = "noc_a"
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/noc/paalloy
	name = "ancient amulet of Noc"
	desc = "The ultimate answer to the ultimate question is not a parable, but a pair of numbers; 'four' and 'two'. Thou may not understand it, yet, but I assure thee; it shall all make sense in due tyme."
	icon_state = "noc_a"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/abyssor
	name = "amulet of Abyssor"
	desc = "To fear the unknown is to turn away from the greatest mysteries of all."
	icon_state = "abyssor"
	salvage_result = /obj/item/pearl/blue
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/abyssor/wood
	name = "wooden amulet of Abyssor"
	desc = "Don't tell me you aren't fond o' me lobster.."
	icon_state = "abyssor_w"
	item_state = "abyssor_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/abyssor/g
	name = "golden amulet of Abyssor"
	desc = "Fortune favors the bold."
	icon_state = "abyssor_g"
	item_state = "abyssor_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/dendor
	name = "amulet of Dendor"
	desc = "If you need something to worship, then worship life. Every last crawling bit of it."
	icon_state = "dendor"

/obj/item/clothing/neck/roguetown/psicross/dendor/wood
	name = "wooden amulet of Dendor"
	desc = "The primordial life force thrums through your hands."
	icon_state = "dendor_w"
	item_state = "dendor_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/dendor/g
	name = "golden amulet of Dendor"
	desc = "Nature provides in all avenues, as long as one has the faith to dig it out."
	icon_state = "dendor_g"
	item_state = "dendor_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/necra
	name = "amulet of Necra"
	desc = "The certainty of death is a reminder to enjoy the time you have."
	icon_state = "necra"

/obj/item/clothing/neck/roguetown/psicross/necra/wood
	name = "wooden amulet of Necra"
	desc = "From dust, we came; and to dust, we will return."
	icon_state = "necra_w"
	item_state = "necra_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/necra/g
	name = "golden amulet of Necra"
	desc = "No matter if you're a king or a sweeper, all will prance - in due tyme - with the blessed reaper."
	icon_state = "necra_g"
	item_state = "necra_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/silver/necra
	name = "silver amulet of Necra"
	desc = "Guide the lost, the forgotten, and the damned to their final resting place."
	icon_state = "necra_s"

/obj/item/clothing/neck/roguetown/psicross/pestra
	name = "amulet of Pestra"
	desc = "The healthy wear a crown only the sick can see."
	icon_state = "pestra"

/obj/item/clothing/neck/roguetown/psicross/pestra/wood
	name = "wooden amulet of Pestra"
	desc = "Faithlessness is no different from a malaise; gift it the right care, and it will heal into something greater before long."
	icon_state = "pestra_w"
	item_state = "pestra_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/pestra/g
	name = "golden amulet of Pestra"
	desc = "My elixirs are far too strong for you, adventurer; they would stagger a hero, much less a vagabond like thineself."
	icon_state = "pestra_g"
	item_state = "pestra_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/ravox
	name = "amulet of Ravox"
	desc = "What are you fighting for?"
	icon_state = "ravox"

/obj/item/clothing/neck/roguetown/psicross/ravox/wood
	name = "wooden amulet of Ravox"
	desc = "There is no justice in murder."
	icon_state = "ravox_w"
	item_state = "ravox_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/ravox/g
	name = "golden amulet of Ravox"
	desc = "No man, whether they be anointed or royal, is above the rite of arbitration."
	icon_state = "ravox_g"
	item_state = "ravox_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/ravox/bronze
	name = "bronze amulet of Ravox"
	desc = "'YOU FIGHT WELL, RAVOX OF UR-SYON. YOUR CLEMENCY HATH BEEN EARNED. SURRENDER NOW, AND GRAGGAR SHALL-'</br>‎	</br>'No.' </br>‎	</br>'-WHAT? YOU'RE GOING TO THROW AWAY YOUR LYFE FOR A GOD THAT HAS NO LOVE FOR YOU?' </br>‎	</br>'One of us will.'"
	icon_state = "ravox_b"

/obj/item/clothing/neck/roguetown/psicross/astrata/bronze
	name = "bronze amulet of Astrata"
	desc = "'We are Her soldiers, the Legion of light.' </br>'We are the center, the depth of the Sun.' </br>'Fire and flame - we are one.'"
	icon_state = "astrata_b"
	item_state = "astrata_b"

/obj/item/clothing/neck/roguetown/psicross/malum/bronze
	name = "bronze amulet of Malum"
	desc = "Stone to steel, bone to bronze, mulched to masterworked."
	icon_state = "malum_b"
	item_state = "malum_b"

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/bronze
	name = "bronze amulet of Graggar"
	desc = "'EVERYTHING - AND EVERYONE YOU LOVE - WILL BE GONE! WHAT WILL YOU HAVE, AFTER THE LAST FIRE'S BEEN SMOTHERED OUT?!' </br>‎	</br>'..You. I'd still have you.'"
	icon_state = "graggar_b"
	item_state = "graggar_b"

/obj/item/clothing/neck/roguetown/psicross/malum
	name = "amulet of Malum"
	desc = "From the ashes, creation."
	icon_state = "malum"

/obj/item/clothing/neck/roguetown/psicross/malum/wood
	name = "wooden amulet of Malum"
	desc = "Losing is fun; not because of what you once had, but because of the chance to start again."
	icon_state = "malum_w"
	item_state = "malum_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/malum/g
	name = "golden amulet of Malum"
	desc = "This is a ☼golden amulet☼. All craftsmanship is of the highest quality. It menaces with spikes of gold."
	icon_state = "malum_g"
	item_state = "malum_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/eora
	name = "amulet of Eora"
	desc = "In a world full of horror and hardship, all we have is each other."
	icon_state = "eora"

/obj/item/clothing/neck/roguetown/psicross/eora/wood
	name = "wooden amulet of Eora"
	desc = "Like the wind, you're going somewhere.. so let a smile be your companion.."
	icon_state = "eora_w"
	item_state = "eora_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/eora/g
	name = "golden amulet of Eora"
	desc = "Love wins."
	icon_state = "eora_g"
	item_state = "eora_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/xylix
	name = "amulet of Xylix"
	desc = "In lyfe a smile is sharper than any blade."
	icon_state = "xylix"
	toggle_icon_state = FALSE
	var/disguised_type = null

/obj/item/clothing/neck/roguetown/psicross/xylix/wood
	name = "wooden amulet of Xylix"
	desc = "I can do anything!"
	icon_state = "xylix_w"
	item_state = "xylix_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/xylix/g
	name = "golden amulet of Xylix"
	desc = "That's all, folks!"
	icon_state = "xylix_g"
	item_state = "xylix_g"
	resistance_flags = FIRE_PROOF

/obj/item/clothing/neck/roguetown/psicross/xylix/examine(mob/user)
	. = ..()

	if(!ishuman(user))
		return

	var/mob/living/carbon/human/human = user
	if(human.patron == GLOB.patronlist[/datum/patron/divine/xylix])
		. += span_notice("This is an amulet of Xylix! By shift-right clicking it, I can alter its shape to whatever befits my whim.")

/obj/item/clothing/neck/roguetown/psicross/xylix/get_examine_highlight_status()
	. = ..()
	if(.)
		return
	// If the cross is not disguised, it's a regular Xylixian amulet. Not heretical, just silly.
	if(!disguised_type)
		return null

	if(is_zizo_amulet(disguised_type))
		return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_ICON)
	if(is_graggar_amulet(disguised_type))
		return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_GRAGGAR_ICON)
	if(is_baotha_amulet(disguised_type))
		return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_BAOTHA_ICON)
	if(is_matthios_amulet(disguised_type))
		return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_MATTHIOS_ICON)
	if(is_gronn_amulet(disguised_type))
		return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN)

	// Otherwise, we assume it isn't disguised as anything heretical.
	return null

/obj/item/clothing/neck/roguetown/psicross/xylix/ShiftRightClick(mob/user, params)
	if(!ishuman(user))
		return

	var/mob/living/carbon/human/human = user
	if(human.patron != GLOB.patronlist[/datum/patron/divine/xylix])
		return

	var/list/psycross_types = typesof(/obj/item/clothing/neck/roguetown/psicross)
	var/list/choices = list()
	for(var/type in psycross_types)
		var/obj/item/clothing/neck/roguetown/psicross/cross = type
		choices[initial(cross.name)] = type

	var/selected_cross = tgui_input_list(user, "Choose the Psycross you would like to disguise this one as.", "Psycross Selection", choices)
	if(!selected_cross)
		return

	disguised_type = choices[selected_cross]
	var/obj/item/clothing/neck/roguetown/psicross/cross_type = disguised_type

	name = initial(cross_type.name)
	desc = initial(cross_type.desc)
	icon_state = initial(cross_type.icon_state)
	item_state = initial(cross_type.item_state)

	human.regenerate_clothes()

/obj/item/clothing/neck/roguetown/psicross/wood
	name = "wooden psycross"
	desc = "'A man with nothing can still have faith!'"
	icon_state = "psycross_w"
	item_state = "psycross_w"
	sellprice = 0
	salvage_result = /obj/item/grown/log/tree/stick
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/psicross/bronze
	name = "bronze psycross"
	desc = "'Until my heart ceases beating, and until my vigil ends - I will bring you down with me!'"
	icon_state = "psycross_b"
	item_state = "psycross_b"

/obj/item/clothing/neck/roguetown/psicross/silver
	name = "silver psycross"
	desc = "'The horrors persist, but so do I!'"
	icon_state = "psycross_s"
	item_state = "psycross_s"
	is_silver = TRUE

/obj/item/clothing/neck/roguetown/psicross/silver/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Silver amulets protect against most unholy curses, hexes, and other mind-altering spells.")

/obj/item/clothing/neck/roguetown/psicross/pearl //put it as a psycross so it can be used for miracles
	name = "pearl amulet"
	icon_state = "pearlcross"
	desc = "An amulet made of white pearls, usually worn by fishers or sailors."
	sellprice = 80
	salvage_result = /obj/item/pearl
	salvage_amount = 3 // Pearls are easy to cut off from an amulet

/obj/item/clothing/neck/roguetown/psicross/bpearl
	name = "blue pearl amulet"
	icon_state = "bpearlcross"
	desc = "An amulet made of rare blue pearls, usually worn by priests and worshippers of Abyssor, or as lucky charms for captains of ships."
	sellprice = 220
	salvage_result = /obj/item/pearl/blue
	salvage_amount = 3 // Pearls are easy to cut off from an amulet

/obj/item/clothing/neck/roguetown/psicross/shell
	name = "oyster shell necklace"
	icon_state = "oyster_necklace"
	desc = "A necklace of strung-up sea shells, the calming noise they make when they clack together is reminiscent of a shellfish's claws. They remind you that while men no longer live in water, Abyssor will always remember our origins."
	sellprice = 25
	salvage_result = /obj/item/oystershell
	salvage_amount = 5

/obj/item/clothing/neck/roguetown/psicross/shell/bracelet
	name = "shell bracelet"
	icon_state = "oyster_bracelet"
	desc = "A beaded bracelet made from sea shells, their rough exterior and glossy interior reminding you that Abyssor's children hide the best gifts at the deepest spots beneath the waves."
	sellprice = 15
	slot_flags = ITEM_SLOT_WRISTS
	salvage_result = /obj/item/oystershell
	salvage_amount = 3

/obj/item/clothing/neck/roguetown/psicross/naledi
	name = "naledian psy-bracelet"
	desc = "A peculiar icon of worship from a foreign land. Forming the three-pronged Psydonite cross in a circular ring, this bracelet embodies the Naledian belief of Psydon's eternity."
	icon_state = "psybracelet"
	item_state = null

// Neckpieces, Secret.
	// Technically not 'secret-secret', but otherwise meant to be rarely found with consistency.
/obj/item/clothing/neck/roguetown/psicross/malum/secret
	name = "beriddled amulet"
	desc = "A familiar necklace, blisteringly hot to the touch. Yet, as warm as it gets, the metal does not sear my flesh. </br>It whispers with divine inspiration; should I dare don it?"
	icon_state = "malum"
	sellprice = 333
	edelay_type = 1
	equip_delay_self = 33
	smeltresult = /obj/item/riddleofsteel
	equip_delay_self = 3 SECONDS
	unequip_delay_self = 3 SECONDS
	inv_storage_delay = 1 SECONDS
	var/active_item

/obj/item/clothing/neck/roguetown/psicross/malum/secret/Initialize(mapload)
	..()
	add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = GLOW_COLOR_ARCANE, "alpha" = 200, "size" = 1))

/obj/item/clothing/neck/roguetown/psicross/malum/secret/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_NECK)
		active_item = TRUE
		to_chat(user, span_hypnophrase("..the warmth flows through my veins, yet I do not burn; in fact, my mind feels clearer than ever before.. </br>	</br>..glowing runes race past my eyes, gradually deciphering into the forge's greatest secrets..	</br>	</br>'BLACKSTEEL AND GOLD, SAFFIRA AND BLORTZ - BOUND WITH A PSICROSS O' SILVER, TO FOSTER THE DRAGON'S FURY.'	</br>	</br>'FOUR ENCHANTED RINGS, BOUND IN SILVER. A GEMERALD, ONYX, AMYTHORTZ, RONTZ - OMNIPOTENT, TOGETHER.'	</br>	</br>'A SILVER CATALYST, A BERSERKER'S GREATSWORD ANOINTED WITH GNOLL-BLOOD - MERGED WITH AN ANCIENT GREATSWORD OF GILBRANZE, THE REMAINS OF A DRACONIC RING AND WEEPING PSICROSS, AND WHAT LIES WITHIN THIS AMULET: TO SLAY THE ULTIMATE EVYLLE.'"))
		user.change_stat(STATKEY_INT, 3)
		user.change_stat(STATKEY_LCK, 3)
		user.change_stat(STATKEY_WIL, 3)
		user.change_stat(STATKEY_STR, -3)
		ADD_TRAIT(user, TRAIT_SMITHING_EXPERT, TRAIT_GENERIC)
		ADD_TRAIT(user, TRAIT_FORGEBLESSED, TRAIT_GENERIC)
	return

/obj/item/clothing/neck/roguetown/psicross/malum/secret/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_monkeyhive("..the runes morph into indiscernable smudges, before fading into the world once more. For just a moment, you forget that the heat's blistering within your palm..	</br>	</br>..perhaps, this would better fit in the smoldering heat of a forge.."))
		user.change_stat(STATKEY_INT, -3)
		user.change_stat(STATKEY_LCK, -3)
		user.change_stat(STATKEY_WIL, -3)
		user.change_stat(STATKEY_STR, 3)
		REMOVE_TRAIT(user, TRAIT_SMITHING_EXPERT, TRAIT_GENERIC)
		REMOVE_TRAIT(user, TRAIT_FORGEBLESSED, TRAIT_GENERIC)
		active_item = FALSE
	return

/obj/item/clothing/neck/roguetown/psicross/weeping
	name = "weeping psicross"
	desc = "'Let His name be naught but forgot'n.' </br>The alloy is familiar, but unmentionable. Blood oozes from cracks within the psicross; ensnared in a perpetual state of half-coagulation. A deathly chill tugs your neck, and your cheeks feel wet - are those tears?"
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_WRISTS
	icon_state = "psicrossblood"
	max_integrity = 666
	edelay_type = 1
	equip_delay_self = 66
	smeltresult = /obj/item/ingot/weeping
	sellprice = 666
	equip_delay_self = 3 SECONDS
	unequip_delay_self = 7 SECONDS
	inv_storage_delay = 3 SECONDS
	var/active_item

/obj/item/clothing/neck/roguetown/psicross/weeping/Initialize(mapload)
	..()
	add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = GLOW_COLOR_VAMPIRIC, "alpha" = 200, "size" = 1))

/obj/item/clothing/neck/roguetown/psicross/weeping/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_VERYODD, HERESYDESC_WEEPING_CROSS)) //Cursed ass Psicross, you probably should be giving this thing suspicious looks.

/obj/item/clothing/neck/roguetown/psicross/weeping/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_NECK)
		if(!istype(user.patron, /datum/patron/old_god))
			to_chat(user, span_warning("The [src] feels heavy around my neck. But it's no albatross of mine. It does nothing to me."))
			return
		active_item = TRUE
		to_chat(user, span_red("As you don the psicross, the chains tighten like a vice around your neck!	</br>	</br>You're overcome with a sense of terrible anguish - all of humenity's suffering, thrust upon your very spirit!	</br>	</br>Your chest grows cold, yet your blood boils hotter than magma! Psydonia's villains may be brutal and merciless, but you will be WORSE!	</br>	</br>You've gone BERSERK!"))
		user.change_stat(STATKEY_STR, 3)
		user.change_stat(STATKEY_CON, 3)
		user.change_stat(STATKEY_WIL, 3)
		user.change_stat(STATKEY_INT, -3)
		ADD_TRAIT(user, TRAIT_PSYCHOSIS, TRAIT_GENERIC) //Imitates the fact that you are, in fact, going bonkers.
		ADD_TRAIT(user, TRAIT_NOCSHADES, TRAIT_GENERIC) //Roughly ~30% reduced vision with a sharp red overlay. Provides night vision in the visible tiles.
		ADD_TRAIT(user, TRAIT_DNR, TRAIT_GENERIC) //If you die while the necklace's on, that's it. Technically saveable if someone knows to remove the necklace, before attempting resurrection.
		ADD_TRAIT(user, TRAIT_STRONGKICK, TRAIT_GENERIC)
		ADD_TRAIT(user, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
	return

/obj/item/clothing/neck/roguetown/psicross/weeping/dropped(mob/living/user)
	..()
	if(active_item)
		to_chat(user, span_monkeyhive("..and at once, the mania subsides. A familiar warmth creeps back into your chest. Though your mind is clear, the thought lingers; was it truly just a malaise, or something more? </br>	</br>..perhaps, this would better fit in the smoldering heat of a forge.."))
		user.change_stat(STATKEY_STR, -3)
		user.change_stat(STATKEY_CON, -3)
		user.change_stat(STATKEY_WIL, -3)
		user.change_stat(STATKEY_INT, 3)
		REMOVE_TRAIT(user, TRAIT_PSYCHOSIS, TRAIT_GENERIC)
		REMOVE_TRAIT(user, TRAIT_NOCSHADES, TRAIT_GENERIC)
		REMOVE_TRAIT(user, TRAIT_DNR, TRAIT_GENERIC)
		REMOVE_TRAIT(user, TRAIT_STRONGKICK, TRAIT_GENERIC)
		REMOVE_TRAIT(user, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
		active_item = FALSE
	return

/obj/item/clothing/neck/roguetown/luckcharm
	name = "luck charm"
	desc = "A cabbit's foot necklace. Some say it brings good luck. It only feels more lucky when it's worn around the neck."
	icon_state = "luckcharm"
	possible_item_intents = list(/datum/intent/use)
	slot_flags = ITEM_SLOT_NECK|ITEM_SLOT_HIP|ITEM_SLOT_WRISTS
	grid_width = 32
	grid_height = 32
	var/goodluckactivated = FALSE
	salvage_result = /obj/item/natural/fibers
	salvage_amount = 1

/obj/item/clothing/neck/roguetown/luckcharm/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(slot == SLOT_NECK)
		user.change_stat(STATKEY_LCK, 1) //how much luck stat it gives when equipped
		goodluckactivated = TRUE
	return

/obj/item/clothing/neck/roguetown/luckcharm/dropped(mob/living/carbon/human/user)
	. = ..()
	if(goodluckactivated == TRUE)
		user.change_stat(STATKEY_LCK, -1) //how much luck stat taken away when unequipped
		goodluckactivated = FALSE
	return

/obj/item/clothing/neck/roguetown/skullamulet/gemerald
	name = "gemerald skull amulet"
	desc = "A massive gemerald, meticulously chiseled into a skull and affixed to a chain. </br>'You're mocking me, aren't you?'"
	slot_flags = ITEM_SLOT_NECK
	icon_state = "skullamulet"
	//dropshrink = 0.75
	color = "#00FF00"
	resistance_flags = FIRE_PROOF
	sellprice = 222
	no_loot_taint = TRUE
	smeltresult = /obj/item/roguegem/green
	anvilrepair = /datum/skill/craft/armorsmithing
	var/luckyskull = FALSE

/obj/item/clothing/neck/roguetown/skullamulet/gemerald/Initialize(mapload)
	..()
	add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = GLOW_COLOR_BUFF, "alpha" = 200, "size" = 1))

/obj/item/clothing/neck/roguetown/skullamulet/gemerald/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(slot == SLOT_NECK)
		user.change_stat(STATKEY_LCK, 2)
		luckyskull = TRUE
	return

/obj/item/clothing/neck/roguetown/skullamulet/gemerald/dropped(mob/living/carbon/human/user)
	. = ..()
	if(luckyskull == TRUE)
		user.change_stat(STATKEY_LCK, -2)
		luckyskull = FALSE
	return

/obj/item/clothing/neck/roguetown/blkknight
	name = "dragonscale necklace" //Who the hell put a NECKLACE in the CLOAKS file?
	desc = "A blacksteel chain, laced through a dozen of the Hoardmaster's golden teeth. Attuned to the beating heart of Psydonia's financial systems, its true strength can only be harnessed by those who covet wealth above all else."
	icon_state = "dragonnecklace"
	max_integrity = ARMOR_INT_SIDE_IRON //Iron gorget now.
	armor = ARMOR_PLATE
	blocksound = PLATEHIT
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF
	sellprice = 666
	static_price = TRUE
	smeltresult = /obj/item/riddleofsteel
	anvilrepair = /datum/skill/craft/armorsmithing
	var/active_item = FALSE

/obj/item/clothing/neck/roguetown/blkknight/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_MATTHIOS_ICON))

/obj/item/clothing/neck/roguetown/blkknight/equipped(mob/living/user, slot)
	. = ..()
	if(active_item)
		return
	if(slot == SLOT_NECK)
		active_item = TRUE
		if(user.mind.special_role == "Bandit")
			to_chat(user, span_monkeyhive("Matthios empowers me! My body glistens with spiritual wealth!"))
			user.change_stat(STATKEY_STR, 1)
			user.change_stat(STATKEY_PER, 1)
			user.change_stat(STATKEY_INT, 1)
			user.change_stat(STATKEY_CON, 1)
			user.change_stat(STATKEY_WIL, 1)
			user.change_stat(STATKEY_SPD, 1)
			user.change_stat(STATKEY_LCK, 1)
		else
			to_chat(user, span_suicide("As I don the necklace, I feel my very worth draining away.."))
			ADD_TRAIT(user, TRAIT_CURSE_MATTHIOS, TRAIT_GENERIC)

/obj/item/clothing/neck/roguetown/blkknight/dropped(mob/living/user)
	..()
	if(!active_item)
		return
	active_item = FALSE
	if(user.mind.special_role == "Bandit")
		to_chat(user, span_monkeyhive("Golden sparks flutter from the teeth, before they fade away - and with it, the blessing of Matthios.."))
		user.change_stat(STATKEY_STR, -1)
		user.change_stat(STATKEY_PER, -1)
		user.change_stat(STATKEY_INT, -1)
		user.change_stat(STATKEY_CON, -1)
		user.change_stat(STATKEY_WIL, -1)
		user.change_stat(STATKEY_SPD, -1)
		user.change_stat(STATKEY_LCK, -1)
	else
		to_chat(user, span_suicide("..dripping down from the heavens, I feel my worth returning once more.."))
		REMOVE_TRAIT(user, TRAIT_CURSE_MATTHIOS, TRAIT_GENERIC)

// Unique Neckpieces.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/neck/roguetown/talkstone
	name = "talkstone"
	desc = "In moments of quiet it whispers softly, as though deciphering the silence itself."
	icon_state = "talkstone"
	item_state = "talkstone"
	//dropshrink = 0.75
	resistance_flags = FIRE_PROOF
	allowed_race = CLOTHED_RACES_TYPES
	sellprice = 70
	anvilrepair = /datum/skill/craft/armorsmithing
