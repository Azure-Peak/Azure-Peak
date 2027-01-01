/obj/item/clothing/wrists/roguetown
	slot_flags = ITEM_SLOT_WRISTS
	sleeved = 'icons/roguetown/clothing/onmob/wrists.dmi'
	icon = 'icons/roguetown/clothing/wrists.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/wrists.dmi'
	sleevetype = "shirt"
	resistance_flags = FLAMMABLE
	sewrepair = TRUE
	anvilrepair = null
	experimental_inhand = TRUE
	grid_width = 32
	grid_height = 64
	var/overarmor
	throw_on_break = TRUE

/obj/item/clothing/wrists/roguetown/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Middle-clicking adjusts its layer, so it can be worn either above-or-below any armor and gloves.")

/obj/item/clothing/wrists/roguetown/MiddleClick(mob/user, params)
	. = ..()
	overarmor = !overarmor
	to_chat(user, span_info("I [overarmor ? "wear \the [src] over my armor" : "wear \the [src] under my armor"]."))
	alternate_worn_layer = overarmor ? OVER_ARMOR_LAYER : initial(alternate_worn_layer)
	user.update_inv_wrists()
	user.update_inv_gloves()
	user.update_inv_armor()
	user.update_inv_shirt()

/obj/item/clothing/wrists/roguetown/bracers
	name = "bracers"
	desc = "A pair of steel vambraces, protecting the arms from blows-most-foul."
	body_parts_covered = ARMS
	icon_state = "bracers"
	item_state = "bracers"
	armor = ARMOR_PLATE
	blocksound = PLATEHIT
	resistance_flags = FIRE_PROOF
	max_integrity = ARMOR_INT_SIDE_STEEL
	pickup_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	anvilrepair = /datum/skill/craft/armorsmithing
	sewrepair = FALSE
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/wrists/roguetown/bracers/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Allows unarmed parrying. Takes integrity damage when parrying. Expert Pugilists parry far more effectively with these.")
	. += span_notice("Unarmed attacks are swift-balanced: faster attackers are harder to parry and dodge.")

/obj/item/clothing/wrists/roguetown/bracers/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/gold
	name = "golden bracers"
	desc = "A resplendent pair of golden vambraces, further padded with besilked sleeves. Each halve is marked with a holy sigil, sloped upwards to help catch-and-reflect sunlight into the eyes of unsuspecting assailants."
	icon_state = "goldbracers"
	item_state = "goldbracers"
	body_parts_covered = ARMS | HANDS //Experimental, but should compliment the cost. Let all handhitters fear your presence.. for exactly five strikes.
	armor_class = ARMOR_CLASS_HEAVY //Ceremonial. Heavy is the head that bears the burden.
	armor = ARMOR_INDESTRUCTIBLE //Renders its wearer completely invulnerable to damage. The caveat is, however..
	max_integrity = ARMOR_INT_SIDE_GOLD // ..is that it's extraordinarily fragile. To note, this is lower than even Decrepit-tier armor.
	anvilrepair = null
	smeltresult = /obj/item/ingot/gold
	smelt_bar_num = 1
	grid_height = 96
	grid_width = 96
	unenchantable = TRUE

/obj/item/clothing/wrists/roguetown/bracers/gold/king
	name = "royal golden bracers"
	max_integrity = ARMOR_INT_SIDE_GOLDPLUS // Doubled integrity.
	sellprice = 300
	unenchantable = TRUE
	no_loot_taint = TRUE

/obj/item/clothing/wrists/roguetown/bracers/lirvas
	name = "lirvasi pauldrons"
	desc = "Oversized gold pauldrons that protect the forearms and upper-arms. Surprisingly protective and flashy, but heavy...!"
	icon_state = "goldpauldron"
	sellprice = 20

/obj/item/clothing/wrists/roguetown/bracers/psythorns
	name = "psydonic thorns"
	desc = "Thorns fashioned from pliable yet durable blacksteel - woven and interlinked, fashioned to be wrapped around the wrists."
	body_parts_covered = ARMS
	icon_state = "psybarbs"
	item_state = "psybarbs"
	armor = ARMOR_PLATE_BSTEEL
	blocksound = PLATEHIT
	resistance_flags = FIRE_PROOF
	max_integrity = ARMOR_INT_SIDE_BLACKSTEEL
	anvilrepair = /datum/skill/craft/armorsmithing
	sewrepair = FALSE
	alternate_worn_layer = WRISTS_LAYER

/obj/item/clothing/wrists/roguetown/bracers/psythorns/equipped(mob/user, slot)
	. = ..()
	user.update_inv_wrists()
	user.update_inv_gloves()
	user.update_inv_armor()
	user.update_inv_shirt()

/obj/item/clothing/wrists/roguetown/bracers/psythorns/attack_self(mob/living/user)
	. = ..()
	user.visible_message(span_warning("[user] starts to reshape the [src]."))
	if(do_after(user, 4 SECONDS))
		var/obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns/P = new /obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns(get_turf(src.loc))
		if(user.is_holding(src))
			user.dropItemToGround(src)
			user.put_in_hands(P)
		P.obj_integrity = src.obj_integrity
		user.adjustBruteLoss(25)
		qdel(src)
	else
		user.visible_message(span_warning("[user] stops reshaping [src]."))
		return

/obj/item/clothing/wrists/roguetown/bracers/aalloy
	name = "decrepit bracers"
	desc = "Rotted metal cuffings, bound across the wrists. Don't bother counting the tallies left behind by their former legionnaires; none of them ever returned from the battlefields."
	max_integrity = ARMOR_INT_SIDE_DECREPIT
	icon_state = "ancientbracers"
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	smeltresult = /obj/item/ingot/aaslag
	anvilrepair = null

/obj/item/clothing/wrists/roguetown/bracers/paalloy
	name = "ancient bracers"
	desc = "Polished gilbranze cuffings, clasped around the wrists. Through ascension, the chains of mortality are broken; and only through death will the spirit be ready to embrace divinity."
	icon_state = "ancientbracers"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/wrists/roguetown/bracers/bronze
	name = "bronze wristguards"
	desc = "Padded with hide and cuffed to comfort the joints, these bronze plates fit perfectly around both forearms. Your fingers tingle with an unspoken purpose, as the bracers clasp into place; primordial, yet ever-clear."
	icon_state = "bronzebracers"
	body_parts_covered = ARMS | HANDS //Experimental, but should play well with the increased durability.
	smeltresult = /obj/item/ingot/bronze
	armor = ARMOR_BRONZE
	max_integrity = ARMOR_INT_SIDE_BRONZE

/obj/item/clothing/wrists/roguetown/bracers/leather
	name = "leather bracers"
	desc = "A pair of leather wristguards, which can protect one's arms from both bludgeons and bites."
	icon_state = "lbracers"
	item_state = "lbracers"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	blocksound = SOFTHIT
	pickup_sound = 'sound/foley/equip/equip_armor.ogg'
	equip_sound = 'sound/foley/equip/equip_armor.ogg'
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	smeltresult = null
	sewrepair = TRUE
	smeltresult = null
	salvage_amount = 0 // sry
	salvage_result = /obj/item/natural/hide/cured
	color = "#b76f61"

/obj/item/clothing/wrists/roguetown/bracers/leather/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	name = "hardened leather bracers"
	desc = "A pair of heavy leather wristguards, deliciously darkened for deterring dangers."
	icon_state = "albracers"
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_STEEL
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	color = "#7f829d"

/obj/item/clothing/wrists/roguetown/bracers/copper
	name = "copper bracers"
	desc = "Crude vambraces of copper, claspable around the wrists; stylish, if nothing else."
	icon_state = "copperarm"
	item_state = "copperarm"
	smeltresult = /obj/item/ingot/copper
	armor = ARMOR_BRONZE
	max_integrity = ARMOR_INT_SIDE_BRONZE

/obj/item/clothing/wrists/roguetown/wrappings
	name = "solar wrappings"
	slot_flags = ITEM_SLOT_WRISTS
	icon_state = "wrappings"
	item_state = "wrappings"
	sewrepair = TRUE

/obj/item/clothing/wrists/roguetown/nocwrappings
	name = "moon wrappings"
	slot_flags = ITEM_SLOT_WRISTS
	icon_state = "nocwrappings"
	item_state = "nocwrappings"
	sewrepair = TRUE

/obj/item/clothing/wrists/roguetown/allwrappings
	name = "wrappings"
	desc = "Strips of cloth, snuggly winding around your arms."
	slot_flags = ITEM_SLOT_WRISTS
	icon_state = "nocwrappings" //Greyscale. Accessable in the loadout.
	item_state = "nocwrappings"
	sewrepair = TRUE

/obj/item/clothing/wrists/roguetown/allwrappings/scarlet
	color = CLOTHING_SCARLET

/obj/item/clothing/wrists/roguetown/bracers/cloth
	name = "cloth bracers"
	desc = "This shouldn't be used in code."
	smeltresult = null
	armor = ARMOR_PADDED
	icon_state = "nocwrappings"
	item_state = "nocwrappings"
	max_integrity = ARMOR_INT_SIDE_STEEL //Heavy leather-tier protection and critical resistances, steel-tier integrity. Integrity boost encourages hand-to-hand parrying. Weaker than the Psydonic Thorns. Uncraftable.
	blocksound = SOFTHIT
	anvilrepair = null
	sewrepair = TRUE
	pickup_sound = 'sound/foley/equip/equip_armor.ogg'
	equip_sound = 'sound/foley/equip/equip_armor.ogg'
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'

/obj/item/clothing/wrists/roguetown/bracers/cloth/monk
	name = "padded wrappings"
	desc = "Sheared burlap and cloth, meticulously fashioned around the forearms. Taut fibers turn weeping gashes into mere tears along the cloth, allowing for Monks to more confidently parry blades with their bare hands."
	color = "#BFB8A9"

/obj/item/clothing/wrists/roguetown/bracers/cloth/naledi
	name = "sojourner's wrappings"
	desc = "Sheared burlap and cloth, meticulously fashioned around the forearms. Naledian-trained monks rarely share the same fatalistic mindset as their Otavan cousins, and - consequently - tend to be averse with binding their wrists in jagged thorns. Unbloodied fingers tend to work far better with the arcyne, too. </br>'..And so, the great tears that they wept when it took its last breath, the rain of the Weeper, is what marked this era of silence. Fools would tell you that Psydon has died, that they splintered into ‘ten smaller fragments', but that does not make sense. They are everything within and without, they are beyond size and shape. How can everything become something? No, they have merely turned their ear from us. They mourn, for their greatest child and their worst..'"
	color = "#48443B"

/obj/item/clothing/wrists/roguetown/bracers/cloth/gladiator
	name = "padded wrappings"
	desc = "Sheared burlap and cloth, meticulously fashioned around the forearms. Taut fibers turn weeping gashes into mere tears along the cloth. </br>"
	color = "#BFB8A9"

//Queensleeves
/obj/item/clothing/wrists/roguetown/royalsleeves
	name = "royal sleeves"
	desc = "Sleeves befitting an elaborate gown."
	slot_flags = ITEM_SLOT_WRISTS
	icon_state = "royalsleeves"
	item_state = "royalsleeves"
	detail_tag = "_detail"
	detail_color = CLOTHING_BLACK

/obj/item/clothing/wrists/roguetown/royalsleeves/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/wrists/roguetown/royalsleeves/lordcolor(primary,secondary)
	detail_color = primary
	color = secondary
	update_icon()

	if(ishuman(loc))
		var/mob/living/carbon/human/H = loc
		H.update_inv_wrists()

/obj/item/clothing/wrists/roguetown/royalsleeves/Initialize(mapload)
	. = ..()
	GLOB.lordcolor += src
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary, GLOB.lordsecondary)

/obj/item/clothing/wrists/roguetown/royalsleeves/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/wrists/roguetown/goldbracelet
	name = "gold bracelets"
	desc = "A pair of purely decorative golden bracelets, polished to a mirror sheen."
	slot_flags = ITEM_SLOT_WRISTS
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	icon_state = "braceletg"
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/gold
	sellprice = 65

/obj/item/clothing/wrists/roguetown/silverbracelet
	name = "silver bracelets"
	desc = "A pair of purely decorative silver bracelets, polished to a mirror sheen."
	slot_flags = ITEM_SLOT_WRISTS
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	icon_state = "bracelets"
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/silver
	is_silver = TRUE
	is_lesser_silver = TRUE
	materia = list(/datum/materia_aspect/lunar)
	sellprice = 50

/obj/item/clothing/wrists/roguetown/bracers/brigandine
	name = "brigandine rerebraces"
	desc = "Brigandine bracers, pauldrons and a set of metal couters, designed to protect the arms while still providing almost complete free range of movement."
	body_parts_covered = ARMS
	icon_state = "splintarms"
	item_state = "splintarms"
	armor = ARMOR_BRIGANDINE
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_SIDE_STEEL
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel
	w_class = WEIGHT_CLASS_NORMAL
	resistance_flags = FIRE_PROOF
	sewrepair = FALSE

/obj/item/clothing/wrists/roguetown/bracers/brigandine/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/splint
	name = "splint bracers"
	desc = "A pair of leather sleeves backed with iron splints, couters, and shoulderpieces that protect your arms and remain decently light."
	body_parts_covered = ARMS
	icon_state = "ironsplintarms"
	item_state = "ironsplintarms"
	armor = ARMOR_BRIGANDINE //not plate armor, is leather + iron bits
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_SIDE_IRON
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/iron
	w_class = WEIGHT_CLASS_NORMAL
	resistance_flags = FIRE_PROOF
	sewrepair = FALSE

/obj/item/clothing/wrists/roguetown/bracers/splint/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/iron
	name = "iron bracers"
	desc = "A pair of iron vambrace, pounded together from segmented plates and kept firm with leather straps."
	body_parts_covered = ARMS
	icon_state = "ibracers"
	item_state = "ibracers"
	max_integrity = ARMOR_INT_SIDE_IRON
	smeltresult = /obj/item/ingot/iron
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/wrists/roguetown/bracers/jackchain
	name = "jack chains"
	desc = "Thin strips of steel attached to small shoulder and elbow plates, worn on the outside of the arms to protect against slashes."
	icon_state = "jackchain"
	item_state = "jackchain"
	armor = ARMOR_BRIGANDINE
	max_integrity = ARMOR_INT_SIDE_LEATHER // Make it slightly worse than brigandine because fencing dex classes use this.
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	smeltresult = /obj/item/ingot/iron
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/wrists/roguetown/bracers/jackchain/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/jackchain/alloyed
	name = "alloyed jack chains"
	desc = "Thin strips of darkened, dirty steel riveted to thin shoulder and elbow plates, with a thin strip of gold running through them."
	max_integrity = ARMOR_INT_SIDE_STEEL
	armor = ARMOR_MAILLE

/obj/item/clothing/wrists/roguetown/bracers/jackchain/alloyed/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_MATTHIOS_GRINNING))


/obj/item/clothing/wrists/roguetown/gem
	name = "gem bracelet base"
	desc = "You shouldn't be seeing this."
	body_parts_covered = ARMS
	slot_flags = ITEM_SLOT_WRISTS
	armor = ARMOR_PLATE
	max_integrity = ARMOR_INT_SIDE_CLOTH
	icon = 'icons/roguetown/clothing/wrists.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/gembracelet.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_gembracelet.dmi'
	salvage_result = null

/obj/item/clothing/wrists/roguetown/gem/jadebracelet
	name = "jade bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved from jade."
	icon_state = "br_jade"

/obj/item/clothing/wrists/roguetown/gem/turqbracelet
	name = "cerulite bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved out from cerulite."
	icon_state = "br_turq"

/obj/item/clothing/wrists/roguetown/gem/onyxabracelet
	name = "onyxa bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved out from onyxa."
	icon_state = "br_onyxa"

/obj/item/clothing/wrists/roguetown/gem/coralbracelet
	name = "heartstone bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved out from heartstones."
	icon_state = "br_coral"

/obj/item/clothing/wrists/roguetown/gem/amberbracelet
	name = "amber bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved out from amber."
	icon_state = "br_amber"

/obj/item/clothing/wrists/roguetown/gem/shellbracelet
	name = "shell bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved out from shells."
	icon_state = "br_shell"

/obj/item/clothing/wrists/roguetown/gem/rosebracelet
	name = "rosestone bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved out from rosestones."
	icon_state = "br_rose"

/obj/item/clothing/wrists/roguetown/gem/opalbracelet
	name = "opal bracelets"
	desc = "An ornate pair of gemstone bracelets that've been carved out from opals."
	icon_state = "br_opal"

//

/obj/item/clothing/wrists/roguetown/bracers/aalloy/chain
	name = "decrepit chain sleeves"
	desc = "Coverings of rotted metal maille, fashioned from hundreds of interlinked rings. An aura of decaying harlotry emanates from these sleeves. \
	</br>I can adjust these sleeves to hang further down, rather than simply hugging my wrists."
	icon_state = "ancientchainsleevesalt"
	item_state = "ancientchainsleevesalt"
	blocksound = CHAINHIT
	armor = ARMOR_MAILLE
	material_category = ARMOR_MAT_CHAINMAIL
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	var/wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/aalloy/chain/attack_right(mob/user)
	. = ..()
	if(!wrapped)
		icon_state = "ancientchainsleeves"
		item_state = "ancientchainsleeves"
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = TRUE
	else
		icon_state = initial(icon_state)
		item_state = initial(item_state)
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/aalloy/chain/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/paalloy/chain
	name = "ancient chain sleeves"
	desc = "Coverings of polished gilbranze-maille, fashioned from hundreds of interlinked rings. An aura of undying harlotry emanates from these sleeves. \
	</br>I can adjust these sleeves to hang further down, rather than simply hugging my wrists."
	icon_state = "ancientchainsleevesalt"
	item_state = "ancientchainsleevesalt"
	blocksound = CHAINHIT
	armor = ARMOR_MAILLE
	material_category = ARMOR_MAT_CHAINMAIL
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	var/wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/paalloy/chain/attack_right(mob/user)
	. = ..()
	if(!wrapped)
		icon_state = "ancientchainsleeves"
		item_state = "ancientchainsleeves"
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = TRUE
	else
		icon_state = initial(icon_state)
		item_state = initial(item_state)
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/paalloy/chain/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/iron/chain
	name = "iron chain sleeves"
	desc = "Coverings of iron maille, fashioned from hundreds of interlinked rings. An aura of traditional harlotry emanates from these sleeves. \
	</br>I can adjust these sleeves to hang further down, rather than simply hugging my wrists."
	icon_state = "ichainsleevesalt"
	item_state = "ichainsleevesalt"
	blocksound = CHAINHIT
	armor = ARMOR_MAILLE
	material_category = ARMOR_MAT_CHAINMAIL
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	var/wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/iron/chain/attack_right(mob/user)
	. = ..()
	if(!wrapped)
		icon_state = "ichainsleeves"
		item_state = "ichainsleeves"
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = TRUE
	else
		icon_state = initial(icon_state)
		item_state = initial(item_state)
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/iron/chain/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/bronze/chain
	name = "bronze chain sleeves"
	desc = "Coverings of bronze maille, fashioned from hundreds of interlinked rings. An aura of antiqual harlotry emanates from these sleeves. \
	</br>I can adjust these sleeves to hang further down, rather than simply hugging my wrists."
	icon_state = "bchainsleevesalt"
	item_state = "bchainsleevesalt"
	blocksound = CHAINHIT
	armor = ARMOR_BRONZE
	material_category = ARMOR_MAT_CHAINMAIL
	body_parts_covered = ARMS
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	var/wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/bronze/chain/attack_right(mob/user)
	. = ..()
	if(!wrapped)
		icon_state = "bchainsleeves"
		item_state = "bchainsleeves"
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = TRUE
	else
		icon_state = initial(icon_state)
		item_state = initial(item_state)
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/bronze/chain/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/wrists/roguetown/bracers/chain
	name = "chain sleeves"
	desc = "Coverings of steel maille, fashioned from hundreds of interlinked rings. An aura of inexplicable harlotry emanates from these sleeves. \
	</br>I can adjust these sleeves to hang further down, rather than simply hugging my wrists."
	icon_state = "chainsleevesalt"
	item_state = "chainsleevesalt"
	blocksound = CHAINHIT
	armor = ARMOR_MAILLE
	material_category = ARMOR_MAT_CHAINMAIL
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	var/wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/chain/attack_right(mob/user)
	. = ..()
	if(!wrapped)
		icon_state = "chainsleeves"
		item_state = "chainsleeves"
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = TRUE
	else
		icon_state = initial(icon_state)
		item_state = initial(item_state)
		user.update_inv_wrists()
		user.update_inv_gloves()
		user.update_inv_armor()
		user.update_inv_shirt()
		playsound(user, 'sound/foley/equip/chain_equip.ogg', 50, TRUE)
		wrapped = FALSE

/obj/item/clothing/wrists/roguetown/bracers/chain/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

//

/obj/item/clothing/wrists/roguetown/bracers/matthios
	name = "gilded bracers"
	desc = "Away with you, vile beggar!"
	icon_state = "matthiosbracers"
	item_state = "matthiosbracers"
	smeltresult = /obj/item/ingot/component/matthios
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/wrists/roguetown/bracers/matthios/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_FREEMAN, "ARMOR")
	/*add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = "#fff385", "alpha" = 120, "size" = 1)) //IS THIS TRVE?
*/ // Combine with #ffc960 to make an easier, do-it-yourself version of Gilded items without the need for exotic sprites.

/obj/item/clothing/wrists/roguetown/bracers/matthios/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_MATTHIOS_ARMOR))

//

/obj/item/clothing/wrists/roguetown/bracers/zizo
	name = "avantyne bracers"
	desc = "Clasped yet practical, these avantyne wristguards are reinforced for the rite without binding themselves to the wearer forever."
	icon_state = "zizobracers"
	item_state = "zizobracers"
	chunkcolor = "#363030"
	material_category = ARMOR_MAT_PLATE
	max_integrity = ARMOR_INT_SIDE_STEEL
	armor_class = ARMOR_CLASS_MEDIUM
	smeltresult = /obj/item/ingot/component/zizo
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/wrists/roguetown/bracers/zizo/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")
	/*add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = "#5f1515", "alpha" = 120, "size" = 1)) //Cursed look.
*/ // Combine with #c1b18d to make an easier, do-it-yourself version of Avantyne items without the need for exotic sprites.

/obj/item/clothing/wrists/roguetown/bracers/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

//

/obj/item/clothing/wrists/roguetown/bracers/graggar
	name = "vicious bracers"
	desc = "Oh, to plunge hands into cold water; to play a melody upon an ivory-keyed piano; to watch steam rise from boiling, twisting entrails.."
	icon_state = "graggarbracers"
	item_state = "graggarbracers"
	smeltresult = /obj/item/ingot/component/graggar
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/wrists/roguetown/bracers/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "ARMOR", "RENDERED ASUNDER")
	/*add_filter(FORCE_FILTER, 2, list("type" = "outline", "color" = "#1a146e", "alpha" = 120, "size" = 1)) //Cursed look.
*/ // Combine with #ddc0a7 to make an easier, do-it-yourself version of Vicious items without the need for exotic sprites.

/obj/item/clothing/wrists/roguetown/bracers/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_ARMOR))

/obj/item/clothing/wrists/roguetown/bracers/graggar/heavy
	name = "vicious wristguards"
	desc = "Swaying chains, padded with a mixture of twine, leather and entrails. Steel and bone on the outside. It won't survive the onslaught - but it's \
	not meant to. </br>Everything He did, He did for Ravox. To see them squander such power in favor of mortality's chains - it broke Him. Yils of resentment, \
	of jealousy and frustration; released all at once. Through flowing tears, He disemboweled the divine filament and shattered His chains once and for all.. \
	for if He would not be loved, then He would settle for hatred instead."
	icon_state = "graggarplatebracer_heavy"
	max_integrity = ARMOR_INT_SIDE_ANTAG
	color = null
	smeltresult = /obj/item/ingot/component/graggar

/obj/item/clothing/wrists/roguetown/bracers/graggar/heavy/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/wrists/roguetown/bracers/graggar/heavy/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/wrists/roguetown/bracers/leather/baotha
	name = "saccharine cuffs"
	desc = "The priestess, desperate to relieve the pain of her sickly congregation, attempted to take more than Eora's grace would give; but she was discovered, and the Eleven were incensed."
	icon_state = "baothabracers"
	chunkcolor = "#6d1c87"
	armor = ARMOR_PADDED
	resistance_flags = FIRE_PROOF
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + 150
	smeltresult = /obj/item/ingot/component/baotha
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/wrists/roguetown/bracers/leather/baotha/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_DEPRAVED, "BRACERS")
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/wrists/roguetown/bracers/leather/baotha/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/wrists/roguetown/bracers/leather/baotha/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_BAOTHA_ARMOR))

//

/obj/item/clothing/wrists/roguetown/bracers/hand
	name = "hand's bracers"
	desc = "Discretion had always been the better part of valour, and nobody understands that better than the one holding an ace up their sleeve."
	color = null
	armor = ARMOR_MAILLE //chausses parity, unique
	icon = 'icons/roguetown/clothing/special/hand.dmi'
	icon_state = "bracersheath"

/obj/item/clothing/wrists/roguetown/bracers/hand/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/holster, /obj/item/rogueweapon/huntingknife, null, list(/obj/item/rogueweapon/huntingknife/idagger/stake, /obj/item/rogueweapon/huntingknife/idagger/steel/silver/stake))
