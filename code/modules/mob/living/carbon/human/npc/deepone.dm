/datum/species/deepone
	name = "deep one"
	id = "deepone"
	species_traits = list(NO_UNDERWEAR, NOEYESPRITES)
	inherent_traits = list(TRAIT_RESISTCOLD)
	no_equip = list(SLOT_HEAD, SLOT_WEAR_MASK, SLOT_ARMOR, SLOT_SHIRT, SLOT_CLOAK, SLOT_GLOVES, SLOT_SHOES, SLOT_PANTS, SLOT_S_STORE)
	nojumpsuit = 1
	sexes = 1
	damage_overlay_type = ""
	changesource_flags = MIRROR_BADMIN | WABBAJACK
	soundpack_m = /datum/voicepack/zombie/m
	soundpack_f = /datum/voicepack/zombie/m
	meat = /obj/item/reagent_containers/food/snacks/rogue/meat/crab

/datum/species/deepone/regenerate_icons(mob/living/carbon/human/H)
	H.icon_state = ""
	if(H.notransform)
		return TRUE
	H.update_inv_hands()
	H.update_inv_handcuffed()
	H.update_inv_legcuffed()
	H.update_body()
	H.update_transform()
	return TRUE

/datum/species/deepone/update_damage_overlays(mob/living/carbon/human/H)
	return

/obj/item/bodypart/head/deepone/update_icon_dropped()
	return

/obj/item/bodypart/head/deepone/get_limb_icon(dropped, hideaux = FALSE)
	return

/obj/item/clothing/suit/roguetown/armor/skin_armor/deepone_skin
	slot_flags = null
	name = "deep one's skin"
	desc = ""
	icon_state = null
	body_parts_covered = FULL_BODY
	body_parts_inherent = FULL_BODY
	armor = ARMOR_LEATHER_NPC
	blocksound = SOFTHIT
	blade_dulling = DULLING_BASHCHOP
	sewrepair = FALSE
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	item_flags = DROPDEL

/obj/item/clothing/suit/roguetown/armor/skin_armor/deepone_skin/thick
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_ELITE

/mob/living/carbon/human/species/deepone
	name = "Deep One"
	desc = "It is said that, when the world was young and Abyssor did not yet dream, he took a mass of humenity \
	in his hand and brought them to the abyss, sculpting from them speechless men in his own image."
	icon = 'icons/roguetown/mob/monster/fishman.dmi'
	icon_state = "deep1"
	MAP_LABEL("DEEP ONE")
	race = /datum/species/deepone
	gender = MALE
	bodyparts = list(/obj/item/bodypart/chest, /obj/item/bodypart/head/deepone, /obj/item/bodypart/l_arm,
					/obj/item/bodypart/r_arm, /obj/item/bodypart/r_leg, /obj/item/bodypart/l_leg)
	faction = list(FACTION_DEEPONE)
	ambushable = FALSE
	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	setparrytime = 30
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)
	threat_point = THREAT_MODERATE
	ambush_faction = "deepones"
	npc_archetype = /datum/npc_archetype/deepone
	ai_controller = /datum/ai_controller/human_npc
	var/body_state = "deep1"
	var/skin_type = /obj/item/clothing/suit/roguetown/armor/skin_armor/deepone_skin

/mob/living/carbon/human/species/deepone/arm
	MAP_LABEL("DEEP ONE - ARM")
	threat_point = THREAT_HIGH
	npc_archetype = /datum/npc_archetype/deepone/arm
	body_state = "deep1_arm"
	skin_type = /obj/item/clothing/suit/roguetown/armor/skin_armor/deepone_skin/thick

/mob/living/carbon/human/species/deepone/arm/boss
	MAP_LABEL("DEEP ONE - ARM BOSS")
	name = "Muscular Deep One"
	threat_point = THREAT_DEADLY
	npc_archetype = /datum/npc_archetype/deepone/arm/boss

/mob/living/carbon/human/species/deepone/spit
	MAP_LABEL("DEEP ONE - SPIT")
	npc_archetype = /datum/npc_archetype/deepone/spit
	body_state = "deep1_spit"

/mob/living/carbon/human/species/deepone/wiz
	MAP_LABEL("DEEP ONE - WIZ")
	name = "Deep One Devout"
	threat_point = THREAT_MODERATE + THREAT_CASTER_PREMIUM
	npc_archetype = /datum/npc_archetype/deepone/wiz
	body_state = "deep1_wiz"

/mob/living/carbon/human/species/deepone/wiz/boss
	MAP_LABEL("DEEP ONE - BOSS")
	threat_point = THREAT_DEADLY + THREAT_CASTER_PREMIUM
	npc_archetype = /datum/npc_archetype/deepone/wiz/boss
	skin_type = /obj/item/clothing/suit/roguetown/armor/skin_armor/deepone_skin/thick

/mob/living/carbon/human/species/deepone/update_body(redraw = FALSE)
	remove_overlay(BODY_LAYER)
	icon_state = ""
	overlays_standing[BODY_LAYER] = mutable_appearance('icons/roguetown/mob/monster/fishman.dmi', body_state, -BODY_LAYER)
	apply_overlay(BODY_LAYER)

/mob/living/carbon/human/species/deepone/after_creation()
	..()
	AddComponent(/datum/component/ai_aggro_system)
	name = initial(name)
	real_name = initial(name)
	faction -= FACTION_NEUTRAL
	faction |= FACTION_DEEPONE
	if(!skin_armor)
		skin_armor = new skin_type(src)
		if(threat_point < THREAT_DEADLY)
			skin_armor.weaken_as_npc_chest_layer(NPC_CHEST_ARMOR_INTEGRITY_MULT)
	var/obj/item/organ/eyes/eyes = getorganslot(ORGAN_SLOT_EYES)
	if(eyes)
		eyes.Remove(src, TRUE)
		QDEL_NULL(eyes)
	eyes = new /obj/item/organ/eyes/night_vision
	eyes.Insert(src)
	for(var/datum/charflaw/flaw in charflaws)
		charflaws.Remove(flaw)
		qdel(flaw)
	regenerate_icons()
