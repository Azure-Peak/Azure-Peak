#define TRAIT_SOURCE_WILDSHAPE "wildshape_transform"

/mob/living/carbon/human/species/wildshape/death(gibbed, nocutscene = FALSE)
	if(untransform_on_death)
		wildshape_untransform(TRUE, gibbed)
	else
		. = ..()

//Will drop or destroy items depending on their allowed status within the proc
/mob/living/carbon/human/proc/wildshape_drop_items(list/allowed_types, list/disallowed_types)

	if(!disallowed_types)
		disallowed_types = list(/obj/item/storage,
											/obj/item/rogueweapon,
											)

	if(!allowed_types)
		allowed_types = list(/obj/item/rogueweapon/woodstaff,
											/obj/item/storage/belt
											)

	drop_all_held_items() //Drop what were in your hands

	for(var/obj/item/I in src)
		if(is_type_in_list(I, allowed_types)) //Allow items of allowed type no matter what
			continue
		if(is_type_in_list(I, disallowed_types)) //Drops all items of the disallowed type
			dropItemToGround(I)
		else if(I.has_armor_value()) //Drop armor
			dropItemToGround(I)

/mob/living/carbon/human/proc/wildshape_transformation(shapepath, list/allowed_equipment, list/disallowed_equipment, grant_devotion = TRUE)
	if(!mind)
		log_runtime("NO MIND ON [src.name] WHEN TRANSFORMING")
	Paralyze(1, ignore_canstun = TRUE)
	//before we shed our items, save our neck and ring, if we have any, so we can quickly rewear them
	var/obj/item/stored_neck = wear_neck
	var/obj/item/stored_ring = wear_ring
	dropItemToGround(stored_neck)
	dropItemToGround(stored_ring)

	wildshape_drop_items(allowed_equipment, disallowed_equipment)

	regenerate_icons()
	icon = null
	var/oldinv = invisibility
	invisibility = INVISIBILITY_MAXIMUM
	cmode = FALSE
	if(client)
		SSdroning.play_area_sound(get_area(src), client)

	var/mob/living/carbon/human/species/wildshape/W = new shapepath(loc) //We crate a new mob for the wildshaping player to inhabit

	W.set_patron(src.patron)
	W.gender = gender
	W.regenerate_icons()
	W.stored_mob = src
	W.cmode_music = 'sound/music/cmode/garrison/combat_warden.ogg'
	playsound(W.loc, pick('sound/combat/gib (1).ogg','sound/combat/gib (2).ogg'), 200, FALSE, 3)
	if (W.dna.species?.gibs_on_shapeshift)
		playsound(W.loc, pick('sound/combat/gib (1).ogg','sound/combat/gib (2).ogg'), 200, FALSE, 3)
		W.spawn_gibs(FALSE)
	if (TRAIT_DODGEEXPERT in W.dna.species?.inherent_traits)
		W.d_intent = INTENT_DODGE
	else
		W.d_intent = INTENT_PARRY
	playsound(W.loc, 'sound/body/shapeshift-start.ogg', 100, FALSE, 3)
	src.forceMove(W)
	// re-equip our stored neck and ring items, if we have them
	if (stored_ring)
		W.equip_to_slot_if_possible(stored_ring, SLOT_RING) // have to do this because we can wear psycrosses as rings even though we shouldn't be able to

	if (stored_neck)
		W.equip_to_slot_if_possible(stored_neck, SLOT_NECK)
	W.after_creation()
	W.stored_language = new
	W.stored_language.copy_known_languages_from(src)
	W.stored_skills = ensure_skills().known_skills.Copy()
	W.stored_experience = ensure_skills().skill_experience.Copy()
	W.stored_spells = mind.spell_list.Copy()
	W.voice_color = voice_color
	W.cmode_music_override = cmode_music_override
	W.cmode_music_override_name = cmode_music_override_name

	for(var/datum/wound/old_wound in W.get_wounds())
		var/obj/item/bodypart/bp = W.get_bodypart(old_wound.bodypart_owner.body_zone)
		bp?.remove_wound(old_wound.type)

	var/list/datum/wound/woundlist = src.get_wounds()
	if(woundlist.len)
		for(var/datum/wound/wound in woundlist)
			if (istype(wound, /datum/wound/dismemberment))
				continue
			var/target_zone = wound.bodypart_owner.body_zone
			if (target_zone == BODY_ZONE_TAUR)
				target_zone = pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)

			var/bleedrate = wound.bleed_rate
			var/obj/item/bodypart/w_bp = W.get_bodypart(target_zone)

			wound.apply_to_bodypart(w_bp, silent = TRUE, crit_message = FALSE)
			wound.set_bleed_rate(bleedrate) // restore bleed rate, since apply_to_bodypart resets it.


	W.adjustBruteLoss(getBruteLoss())
	W.adjustFireLoss(getFireLoss())
	W.adjustOxyLoss(getOxyLoss())

	src.adjustBruteLoss(-src.getBruteLoss())
	src.adjustFireLoss(-src.getFireLoss())
	src.adjustOxyLoss(-src.getOxyLoss())

	W.blood_volume = blood_volume
	W.set_nutrition(nutrition)
	W.set_hydration(hydration)

	// tired debuff transfer
	if(has_status_effect(/datum/status_effect/debuff/sleepytime))
		W.apply_status_effect(/datum/status_effect/debuff/sleepytime)

	mind.transfer_to(W)
	skills?.known_skills = list()
	skills?.skill_experience = list()
	W.grant_language(/datum/language/beast)
	W.base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB)
	W.update_a_intents()

	// temporal traits so our body won't die or snore
	ADD_TRAIT(src, TRAIT_NOSLEEP, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_PACIFISM, TRAIT_SOURCE_WILDSHAPE) // just an extra layer of protection in case something will go wrong
	src.status_flags |= GODMODE // so they won't die by any means
	invisibility = oldinv

	if(grant_devotion)
		W.grant_wildshape_devotion()
	W.gain_inherent_skills()

/mob/living/carbon/human/proc/wildshape_untransform(dead,gibbed)
	if(!stored_mob)
		return
	if(!mind)
		log_runtime("NO MIND ON [src.name] WHEN UNTRANSFORMING")
	Paralyze(1, ignore_canstun = TRUE)
	// as before, save our worn stuff and prepare to move it back to the mob
	var/obj/item/stored_neck = wear_neck
	var/obj/item/stored_ring = wear_ring
	dropItemToGround(stored_neck)
	dropItemToGround(stored_ring)

	wildshape_drop_items()

	icon = null
	invisibility = INVISIBILITY_MAXIMUM

	var/mob/living/carbon/human/W = stored_mob
	stored_mob = null

	REMOVE_TRAIT(W, TRAIT_NOSLEEP, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOBREATH, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOPAIN, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_TOXIMMUNE, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOHUNGER, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOMOOD, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_PACIFISM, TRAIT_SOURCE_WILDSHAPE)
	W.status_flags &= ~GODMODE
	// re-equip our stored neck and ring items, if we have them
	if (stored_ring)
		W.equip_to_slot_if_possible(stored_ring, SLOT_RING) // have to do this because we can wear psycrosses as rings even though we shouldn't be able to

	if (stored_neck)
		W.equip_to_slot_if_possible(stored_neck, SLOT_NECK)
	if(dead)
		W.death()

	for(var/datum/wound/old_wound in W.get_wounds())
		var/obj/item/bodypart/bp = W.get_bodypart(old_wound.bodypart_owner.body_zone)
		bp?.remove_wound(old_wound.type)

	var/list/datum/wound/woundlist = get_wounds()
	if(woundlist.len)
		for(var/datum/wound/wound in woundlist)
			var/target_zone = wound.bodypart_owner.body_zone

			var/bleedrate = wound.bleed_rate
			var/obj/item/bodypart/w_bp = W.get_bodypart(target_zone)

			wound.apply_to_bodypart(w_bp, silent = TRUE, crit_message = FALSE)
			wound.set_bleed_rate(bleedrate)

	W.adjustBruteLoss(getBruteLoss())
	W.adjustFireLoss(getFireLoss())
	W.adjustOxyLoss(getOxyLoss())

	src.adjustBruteLoss(-src.getBruteLoss())
	src.adjustFireLoss(-src.getFireLoss())
	src.adjustOxyLoss(-src.getOxyLoss())
	W.blood_volume = blood_volume

	W.set_nutrition(nutrition)
	W.set_hydration(hydration)

// tired debuff transfer
	if(has_status_effect(/datum/status_effect/debuff/sleepytime))
		W.apply_status_effect(/datum/status_effect/debuff/sleepytime)

	W.forceMove(get_turf(src))
	mind.transfer_to(W)

	var/mob/living/carbon/human/species/wildshape/WA = src
	W.copy_known_languages_from(WA.stored_language)
	skills?.known_skills = WA.stored_skills.Copy()
	skills?.skill_experience = WA.stored_experience.Copy()
	playsound(W.loc, 'sound/body/shapeshift-end.ogg', 100, FALSE, 3)
	//Compares the list of spells we had before transformation with those we do now. If there are any that don't match, we remove them
	for(var/obj/effect/proc_holder/spell/self/originspell in WA.stored_spells)
		for(var/obj/effect/proc_holder/spell/self/wildspell in W.mind.spell_list)
			if(wildspell != originspell)
				W.RemoveSpell(wildspell)

	W.regenerate_icons()
	to_chat(W, span_userdanger("I return to my old form."))

	qdel(src)

#undef TRAIT_SOURCE_WILDSHAPE
