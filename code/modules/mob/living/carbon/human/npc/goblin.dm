/mob/living/carbon/human/species/goblin
	name = "goblin"
	npc_archetype = /datum/npc_archetype/goblin/warrior

	icon = 'icons/roguetown/mob/monster/goblins.dmi'
	icon_state = "goblin"
	MAP_LABEL("GOB")
	race = /datum/species/goblin
	gender = MALE
	blood_toll_bucket = STATS_KILLED_GOBLINS
	bodyparts = list(/obj/item/bodypart/chest/goblin, /obj/item/bodypart/head/goblin, /obj/item/bodypart/l_arm/goblin,
					/obj/item/bodypart/r_arm/goblin, /obj/item/bodypart/r_leg/goblin, /obj/item/bodypart/l_leg/goblin)
	rot_type = /datum/component/rot/corpse/goblin
	ambushable = FALSE
	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)

/mob/living/carbon/human/species/goblin/npc
	MAP_LABEL("GOB")
	ai_controller = /datum/ai_controller/human_npc
	dodgetime = 30

/mob/living/carbon/human/species/goblin/siege //Slightly smarter varient for players in seiges, meant to last longer than the regular horde's masses + can do specials to make it worth a midround threat
	MAP_LABEL("GOB - SIEGE")
	npc_archetype = /datum/npc_archetype/goblin/siege

/mob/living/carbon/human/species/goblin/siege/after_creation()
	..()
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC) //no meme goblins, always plate-trained so they can parry
	//stand out as big-time threat
	name = "goblin soldier"
	real_name = "goblin soldier"

/mob/living/carbon/human/species/goblin/npc/siege //Slightly smarter varient for sieges
	MAP_LABEL("GOB - SIEGE")
	ai_controller = /datum/ai_controller/human_npc
	setparrytime = 30 //More competent than their lobotomised counterparts and can parry
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	npc_archetype = /datum/npc_archetype/goblin/siege

/mob/living/carbon/human/species/goblin/npc/siege/after_creation()
	..()
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC) //no meme goblins, always plate-trained so they can parry
	//stand out as big-time threat
	name = "goblin soldier"
	real_name = "goblin soldier"

/mob/living/carbon/human/species/goblin/npc/after_creation()
	..()
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	AddComponent(/datum/component/ai_aggro_system)

/mob/living/carbon/human/species/goblin/npc/ambush
	threat_point = THREAT_TRASH
	ambush_faction = "goblins"

/mob/living/carbon/human/species/goblin/npc/archer
	MAP_LABEL("GOB - ARC")
	threat_point = THREAT_LOW
	npc_archetype = /datum/npc_archetype/goblin/archer

/mob/living/carbon/human/species/goblin/npc/slinger
	MAP_LABEL("GOB - SLING")
	threat_point = THREAT_LOW
	npc_archetype = /datum/npc_archetype/goblin/slinger

/mob/living/carbon/human/species/goblin/npc/archer/cave
	MAP_LABEL("CAVEGOB - ARC")
	race = /datum/species/goblin/cave
/mob/living/carbon/human/species/goblin/npc/archer/sea
	MAP_LABEL("SEAGOB - ARC")
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/archer/moon
	MAP_LABEL("MOONGOB - ARC")
	npc_archetype = /datum/npc_archetype/goblin/archer/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/archer/hell
	MAP_LABEL("HELLGOB - ARC")
	npc_archetype = /datum/npc_archetype/goblin/archer/hell
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/npc/slinger/cave
	MAP_LABEL("CAVEGOB - SLING")
	race = /datum/species/goblin/cave
/mob/living/carbon/human/species/goblin/npc/slinger/sea
	MAP_LABEL("SEAGOB - SLING")
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/slinger/moon
	MAP_LABEL("MOONGOB - SLING")
	npc_archetype = /datum/npc_archetype/goblin/slinger/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/slinger/hell
	MAP_LABEL("HELLGOB - SLING")
	npc_archetype = /datum/npc_archetype/goblin/slinger/hell
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/npc/bomber/cave
	MAP_LABEL("CAVEGOB - BOMB")
	race = /datum/species/goblin/cave
/mob/living/carbon/human/species/goblin/npc/bomber/sea
	MAP_LABEL("SEAGOB - BOMB")
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/bomber/moon
	MAP_LABEL("MOONGOB - BOMB")
	npc_archetype = /datum/npc_archetype/goblin/bomber/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/bomber/hell
	MAP_LABEL("HELLGOB - BOMB")
	npc_archetype = /datum/npc_archetype/goblin/bomber/hell
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/npc/bomber/lieutenant
	MAP_LABEL("GOB - BOMB LT")
	threat_point = THREAT_MODERATE + THREAT_CASTER_PREMIUM
	npc_archetype = /datum/npc_archetype/goblin/bomber/lieutenant
/mob/living/carbon/human/species/goblin/npc/bomber/lieutenant/sea
	MAP_LABEL("SEAGOB - BOMB LT")
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/bomber/lieutenant/moon
	MAP_LABEL("MOONGOB - BOMB LT")
	npc_archetype = /datum/npc_archetype/goblin/bomber/lieutenant/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/bomber/lieutenant/hell
	MAP_LABEL("HELLGOB - BOMB LT")
	npc_archetype = /datum/npc_archetype/goblin/bomber/lieutenant/hell
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/hell
	MAP_LABEL("HELLGOB")
	npc_archetype = /datum/npc_archetype/goblin/warrior/hell
	name = "hell goblin"
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/npc/hell
	MAP_LABEL("HELLGOB")
	npc_archetype = /datum/npc_archetype/goblin/warrior/hell
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/npc/ambush/hell
	MAP_LABEL("HELLGOB")
	npc_archetype = /datum/npc_archetype/goblin/warrior/hell
	race = /datum/species/goblin/hell

/datum/species/goblin/hell
	name = "hell goblin"
	id = "goblin_hell"
	raceicon = "goblin_hell"

/datum/species/goblin/hell/spec_death(gibbed, mob/living/carbon/human/H)
	new /obj/item/alch/infernaldust(get_turf(H))
	H.visible_message("<span class='blue'>Infernal dust falls from [H]!</span>")

/mob/living/carbon/human/species/goblin/cave
	MAP_LABEL("CAVEGOB")
	npc_archetype = null // Player goblin job spawns into this type, it brings its own stats and gear
	name = "cave goblin"
	race = /datum/species/goblin/cave

/mob/living/carbon/human/species/goblin/npc/cave
	MAP_LABEL("CAVEGOB")
	race = /datum/species/goblin/cave

/mob/living/carbon/human/species/goblin/npc/ambush/cave
	MAP_LABEL("CAVEGOB")
	threat_point = THREAT_TRASH
	race = /datum/species/goblin/cave

/datum/species/goblin/cave
	id = "goblin_cave"
	raceicon = "goblin_cave"

/mob/living/carbon/human/species/goblin/sea
	MAP_LABEL("SEAGOB")
	name = "sea goblin"
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/sea
	MAP_LABEL("SEAGOB")
	threat_point = THREAT_TRASH
	ambush_faction = "goblins"
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/ambush/sea
	MAP_LABEL("SEAGOB")
	threat_point = THREAT_TRASH
	race = /datum/species/goblin/sea
/datum/species/goblin/sea
	raceicon = "goblin_sea"
	id = "goblin_sea"

/mob/living/carbon/human/species/goblin/moon
	MAP_LABEL("MOONGOB")
	npc_archetype = /datum/npc_archetype/goblin/warrior/moon
	name = "moon goblin"
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/moon
	MAP_LABEL("MOONGOB")
	npc_archetype = /datum/npc_archetype/goblin/warrior/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/ambush/moon
	MAP_LABEL("MOONGOB")
	npc_archetype = /datum/npc_archetype/goblin/warrior/moon
	threat_point = THREAT_TRASH
	race = /datum/species/goblin/moon
/datum/species/goblin/moon
	id = "goblin_moon"
	raceicon = "goblin_moon"

/datum/species/goblin/moon/spec_death(gibbed, mob/living/carbon/human/H)
	new /obj/item/reagent_containers/powder/moondust_purest(get_turf(H))
	H.visible_message("<span class='blue'>Moondust falls from [H]!</span>")
//	qdel(H)

/obj/item/bodypart/chest/goblin
	dismemberable = 0
/obj/item/bodypart/l_arm/goblin
	dismemberable = 0
/obj/item/bodypart/r_arm/goblin
	dismemberable = 0
/obj/item/bodypart/r_leg/goblin
	dismemberable = 0
/obj/item/bodypart/l_leg/goblin
	dismemberable = 0

/obj/item/bodypart/head/goblin/update_icon_dropped()
	return

/obj/item/bodypart/head/goblin/get_limb_icon(dropped, hideaux = FALSE)
	return

/obj/item/bodypart/head/goblin/skeletonize()
	. = ..()
	icon_state = "goblin_skel_head"
	sellprice = 2



/datum/species/goblin
	name = "goblin"
	id = "goblin"
	species_traits = list(NO_UNDERWEAR,NOEYESPRITES)
	inherent_traits = list(TRAIT_RESISTCOLD,
		TRAIT_CRITICAL_WEAKNESS,
		TRAIT_NASTY_EATER,
		TRAIT_LEECHIMMUNE) // For goblin armor
	no_equip = list(SLOT_SHIRT, SLOT_WEAR_MASK, SLOT_GLOVES, SLOT_SHOES, SLOT_PANTS, SLOT_S_STORE)
	nojumpsuit = 1
	sexes = 1
	offset_features = list(OFFSET_HANDS = list(0,-4), OFFSET_HANDS_F = list(0,-4))
	damage_overlay_type = ""
	changesource_flags = MIRROR_BADMIN | WABBAJACK | MIRROR_MAGIC | MIRROR_PRIDE | RACE_SWAP | SLIME_EXTRACT
	var/raceicon = "goblin"

/datum/species/goblin/regenerate_icons(mob/living/carbon/human/H)
//	H.cut_overlays()
	H.icon_state = ""
	if(H.notransform)
		return 1
	H.update_inv_hands()
	H.update_inv_handcuffed()
	H.update_inv_legcuffed()
	H.update_body()
	var/mob/living/carbon/human/species/goblin/G = H
	G.update_wearable()
	H.update_transform()
	return TRUE

/mob/living/carbon/human/species/goblin/update_body(redraw = FALSE)
	remove_overlay(BODY_LAYER)
	if(!dna || !dna.species)
		return
	var/datum/species/goblin/G = dna.species
	if(!istype(G))
		return
	icon_state = ""
	var/list/standing = list()
	var/mutable_appearance/body_overlay
	var/obj/item/bodypart/chesty = get_bodypart("chest")
	var/obj/item/bodypart/headdy = get_bodypart("head")
	if(!headdy)
		if(chesty && chesty.skeletonized)
			body_overlay = mutable_appearance(icon, "goblin_skel_decap", -BODY_LAYER)
		else
			body_overlay = mutable_appearance(icon, "[G.raceicon]_decap", -BODY_LAYER)
	else
		if(chesty && chesty.skeletonized)
			body_overlay = mutable_appearance(icon, "goblin_skel", -BODY_LAYER)
		else
			body_overlay = mutable_appearance(icon, "[G.raceicon]", -BODY_LAYER)

	if(body_overlay)
		standing += body_overlay
	if(standing.len)
		overlays_standing[BODY_LAYER] = standing

	apply_overlay(BODY_LAYER)
	dna.species.update_damage_overlays()

/mob/living/carbon/human/species/goblin/proc/update_wearable()
	remove_overlay(ARMOR_LAYER)

	var/list/standing = list()
	var/mutable_appearance/body_overlay
	if(wear_armor)
		body_overlay = mutable_appearance(icon, "[wear_armor.item_state]", -ARMOR_LAYER)
		if(body_overlay)
			standing += body_overlay
	if(head)
		body_overlay = mutable_appearance(icon, "[head.item_state]", -ARMOR_LAYER)
		if(body_overlay)
			standing += body_overlay
	if(standing.len)
		overlays_standing[ARMOR_LAYER] = standing

	apply_overlay(ARMOR_LAYER)

/mob/living/carbon/human/species/goblin/update_inv_head(hide_nonstandard = FALSE)
	update_wearable()

/mob/living/carbon/human/species/goblin/update_inv_armor()
	update_wearable()

/datum/species/goblin/update_damage_overlays(mob/living/carbon/human/H)
	return

/mob/living/carbon/human/species/goblin/Initialize(mapload)
	. = ..()
	if(!npc_archetype)
		addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)



/mob/living/carbon/human/species/goblin/after_creation()
	..()
	// Goblins shrug off their own bottle bombs
	ADD_TRAIT(src, TRAIT_HARDSOLE, INNATE_TRAIT)
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/goblin)
	gender = MALE
	if(src.dna && src.dna.species)
		src.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/other/goblin]
		src.dna.species.soundpack_f = GLOB.voice_packs[/datum/voicepack/other/goblin]
		var/obj/item/headdy = get_bodypart("head")
		if(headdy)
			headdy.icon = 'icons/roguetown/mob/monster/goblins.dmi'
			headdy.icon_state = "[src.dna.species.id]_head"
			headdy.sellprice = HEAD_BOUNTY_GOBLIN
	src.grant_language(/datum/language/orcish)
	var/obj/item/organ/eyes/eyes = src.getorganslot(ORGAN_SLOT_EYES)
	if(eyes)
		eyes.Remove(src,1)
		QDEL_NULL(eyes)
	eyes = new /obj/item/organ/eyes/night_vision/wild_goblin
	eyes.Insert(src)
	for(var/datum/charflaw/cf in charflaws)
		charflaws.Remove(cf)
		QDEL_NULL(cf)
	update_body()
	faction = list(FACTION_ORCS)
	if(is_species(src, /datum/species/goblin/hell))
		faction += FACTION_INFERNAL
		ADD_TRAIT(src, TRAIT_FIRE_RESIST, TRAIT_GENERIC) //50% less fire damage.
	name = "goblin"
	real_name = "goblin"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_WEAKNESS, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	if(prob(80)) // It is funnier that way, I swear
		ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	if(is_species(src, /datum/species/goblin/sea))
		ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_GENERIC)

/datum/component/rot/corpse/goblin/process()
	var/amt2add = 10 //1 second
	var/time_elapsed = last_process ? (world.time - last_process)/10 : 1
	if(last_process)
		amt2add = ((world.time - last_process)/10) * amt2add
	last_process = world.time
	amount += amt2add
	if(has_world_trait(/datum/world_trait/pestra_mercy))
		amount -= 5 * time_elapsed
	var/mob/living/carbon/C = parent
	if(!C)
		qdel(src)
		return
	if(C.stat != DEAD)
		qdel(src)
		return
	var/should_update = FALSE
	if(amount > 20 MINUTES)
		for(var/obj/item/bodypart/B in C.bodyparts)
			if(!B.skeletonized)
				B.skeletonized = TRUE
				should_update = TRUE
	else if(amount > 12 MINUTES)
		for(var/obj/item/bodypart/B in C.bodyparts)
			if(!B.rotted)
				B.rotted = TRUE
				should_update = TRUE
			if(B.rotted)
				var/turf/open/T = C.loc
				if(istype(T))
					T.pollute_turf(/datum/pollutant/rot, 1)
	if(should_update)
		C.update_body()
	if(amount > 20 MINUTES)
		if(C.mind || C.last_mind || C.ckey)
			qdel(src)
			return
		if(amount > 25 MINUTES)
			qdel(src)
			C.dust(drop_items = FALSE)


//////////////////	OUTFITS	//////////////////
/datum/outfit/job/roguetown/npc/goblin/pre_equip(mob/living/carbon/human/H)
	..()
	H.STASTR = 8
	if(is_species(H, /datum/species/goblin/moon) || is_species(H, /datum/species/goblin/hell))
		H.STASPD = 16
	else
		H.STASPD = 14
	if(is_species(H, /datum/species/goblin/hell))
		H.STACON = 6
		if(prob(5)) //5% on ALL loadouts to be a pyromancer
			neck = /obj/item/storage/belt/rogue/pouch/bombs
			armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
			H.name = "goblin pyromancer"
			H.real_name = "goblin pyromancer"
			H.AddComponent(/datum/component/npc_barks, /datum/npc_voice/goblin/pyromancer)
	else
		H.STACON = 4
	H.STAWIL = 4
	H.STAPER = 8
	if(is_species(H, /datum/species/goblin/moon))
		H.STAINT = 8
	else
		H.STAINT = 4
	var/loadout = rand(1,5)
	switch(loadout)
		if(1) //tribal spear
			r_hand = /obj/item/rogueweapon/spear/stone
			armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
		if(2) //tribal axe
			r_hand = /obj/item/rogueweapon/stoneaxe
			armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
		if(3) //tribal club
			r_hand = /obj/item/rogueweapon/mace/woodclub
			armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
			if(prob(10))
				head = /obj/item/clothing/head/roguetown/helmet/leather/goblin
		if(4) //lightly armored sword/flail/daggers
			if(prob(50))
				r_hand = /obj/item/rogueweapon/sword/iron
			else
				r_hand = /obj/item/rogueweapon/mace/spiked
			if(prob(30))
				l_hand = /obj/item/rogueweapon/shield/wood
			if(prob(23))
				r_hand = /obj/item/rogueweapon/huntingknife/stoneknife
				l_hand = /obj/item/rogueweapon/huntingknife/stoneknife
				ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC) //I am a cruel god
			armor = /obj/item/clothing/suit/roguetown/armor/leather/goblin
			if(prob(80))
				head = /obj/item/clothing/head/roguetown/helmet/leather/goblin
		if(5) //heavy armored sword/flail/shields
			if(prob(30))
				armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/goblin
			else
				armor = /obj/item/clothing/suit/roguetown/armor/leather/goblin
			if(prob(80))
				head = /obj/item/clothing/head/roguetown/helmet/goblin
			else
				head = /obj/item/clothing/head/roguetown/helmet/leather/goblin
			if(prob(50))
				r_hand = /obj/item/rogueweapon/sword/iron
			else
				r_hand = /obj/item/rogueweapon/mace/spiked
			if(prob(20))
				r_hand = /obj/item/rogueweapon/flail
				l_hand = /obj/item/rogueweapon/shield/wood
	H.adjust_skillrank_up_to(/datum/skill/combat/polearms, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/maces, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/axes, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/shields, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_APPRENTICE, TRUE) // Trash mob
	H.adjust_skillrank_up_to(/datum/skill/misc/swimming, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/misc/climbing, SKILL_LEVEL_APPRENTICE, TRUE)
	//Upto is nessessary so latejoin goblins on raids don't have EXPERT SKILLS WHAAAAAAAAAT

/mob/living/carbon/human/species/goblin/npc/bomber
	MAP_LABEL("GOB - BOMB")
	name = "goblin pyromancer"
	threat_point = THREAT_MODERATE
	npc_archetype = /datum/npc_archetype/goblin/bomber

/mob/living/carbon/human/species/goblin/npc/bomber/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/goblin/pyromancer)
	name = "goblin pyromancer"
	real_name = "goblin pyromancer"

/mob/living/carbon/human/species/goblin/npc/brickomancer
	MAP_LABEL("GOB - BRICK")
	name = "goblin brickomancer"
	threat_point = THREAT_LOW
	npc_archetype = /datum/npc_archetype/goblin/brickomancer

/mob/living/carbon/human/species/goblin/npc/brickomancer/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/goblin/brickomancer)
	name = "goblin brickomancer"
	real_name = "goblin brickomancer"

/mob/living/carbon/human/species/goblin/npc/brickomancer/cave
	MAP_LABEL("CAVEGOB - BRICK")
	race = /datum/species/goblin/cave
/mob/living/carbon/human/species/goblin/npc/brickomancer/sea
	MAP_LABEL("SEAGOB - BRICK")
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/brickomancer/moon
	MAP_LABEL("MOONGOB - BRICK")
	npc_archetype = /datum/npc_archetype/goblin/brickomancer/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/brickomancer/hell
	MAP_LABEL("HELLGOB - BRICK")
	npc_archetype = /datum/npc_archetype/goblin/brickomancer/hell
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/npc/knifomancer
	MAP_LABEL("GOB - KNIFE")
	name = "goblin knifomancer"
	threat_point = THREAT_LOW
	npc_archetype = /datum/npc_archetype/goblin/knifomancer

/mob/living/carbon/human/species/goblin/npc/knifomancer/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/goblin/knifomancer)
	name = "goblin knifomancer"
	real_name = "goblin knifomancer"

/mob/living/carbon/human/species/goblin/npc/knifomancer/cave
	MAP_LABEL("CAVEGOB - KNIFE")
	race = /datum/species/goblin/cave
/mob/living/carbon/human/species/goblin/npc/knifomancer/sea
	MAP_LABEL("SEAGOB - KNIFE")
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/knifomancer/moon
	MAP_LABEL("MOONGOB - KNIFE")
	npc_archetype = /datum/npc_archetype/goblin/knifomancer/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/knifomancer/hell
	MAP_LABEL("HELLGOB - KNIFE")
	npc_archetype = /datum/npc_archetype/goblin/knifomancer/hell
	race = /datum/species/goblin/hell

/mob/living/carbon/human/species/goblin/npc/magos
	MAP_LABEL("GOB - MAGE")
	name = "goblin magos"
	threat_point = THREAT_MODERATE
	npc_archetype = /datum/npc_archetype/goblin/magos

/mob/living/carbon/human/species/goblin/npc/magos/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/goblin/magos)
	name = "goblin magos"
	real_name = "goblin magos"

/mob/living/carbon/human/species/goblin/npc/magos/cave
	MAP_LABEL("CAVEGOB - MAGE")
	race = /datum/species/goblin/cave
/mob/living/carbon/human/species/goblin/npc/magos/sea
	MAP_LABEL("SEAGOB - MAGE")
	race = /datum/species/goblin/sea
/mob/living/carbon/human/species/goblin/npc/magos/moon
	MAP_LABEL("MOONGOB - MAGE")
	npc_archetype = /datum/npc_archetype/goblin/magos/moon
	race = /datum/species/goblin/moon
/mob/living/carbon/human/species/goblin/npc/magos/hell
	MAP_LABEL("HELLGOB - MAGE")
	npc_archetype = /datum/npc_archetype/goblin/magos/hell
	race = /datum/species/goblin/hell

////////////////// NAME SELF SPELL /////////////////
//Designed so that you don't get spammed w/ this during spawning in
//Due to the nature of portals basically throwing you in there mid-fight
/obj/effect/proc_holder/spell/self/name_self_goblin
	name = "Pick a name"
	desc = "Pick a name for yourself, when you're ready. You can only do this once."
	action_icon = 'icons/mob/actions/goblin_spell.dmi'
	action_icon_state = "pick_name"
	overlay_icon = 'icons/mob/actions/goblin_spell.dmi'
	overlay_state = "pick_name"
	antimagic_allowed = TRUE
	clothes_req = FALSE
	recharge_time = (2 MINUTES)
	invocation_type = "none"

/obj/effect/proc_holder/spell/self/name_self_goblin/cast(mob/living/carbon/human/user)
	user.mind.RemoveSpell(new /obj/effect/proc_holder/spell/self/name_self_goblin)
	user.choose_name_popup("Goblin") //This is so dumb but funny
	return TRUE

//////////////////	INVADER ZIM	//////////////////

/obj/structure/gob_portal
	name = "goblin portal"
	desc = "A bloodred portal torn through the fabric of the world, sounds of marching and goblin warcries can be heard on the other side. This can't be good."
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "graggarportal"
	max_integrity = 400 //keep it a bit more intact, you'll need an axe to properly take it down quickly.
	anchored = TRUE
	density = FALSE
	layer = BELOW_OBJ_LAYER
	var/gobs = 0
	var/maxgobs = 6 //CHAOS, CHAOS, CHAOS
	var/playergobs = 0 //Seperate so that goblin NPCs don't hog player slots
	var/maxplayergobs = 10 //upped for player shenngions with these. Below 30 active living players this will be capped to 5.
	var/datum/looping_sound/boneloop/soundloop
	var/spawning = FALSE
	var/moon_goblins = 0
	attacked_sound = 'sound/vo/mobs/ghost/skullpile_hit.ogg'

/obj/structure/gob_portal/Initialize(mapload)
	. = ..()
	soundloop = new(src, FALSE)
	soundloop.start()
	spawn_gob()

	set_light(3, 2, 20, l_color = "#c03030")
	playsound(loc, 'sound/misc/portalopen.ogg', 100, FALSE, pressure_affected = FALSE)
	new /obj/effect/temp_visual/kinetic_blast(get_turf(src))
	visible_message(span_userdanger("The air tears open as a bloodred portal manifests before your eyes, goblins begin to pour out!"))

/obj/structure/gob_portal/attack_ghost(mob/dead/observer/user)
	if(QDELETED(user))
		return
	if(!in_range(src, user))
		return
	if(playergobs >= (maxplayergobs+1))
		to_chat(user, "<span class='danger'>Too many player Goblins.</span>")
		return
	playergobs++
	var/mob/living/carbon/human/species/goblin/siege/N = new (get_turf(src))
	N.key = user.key
	N.base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/simple/claw) //As intended from seige goblins, so it is here.
	N.update_a_intents()
	N.set_patron(/datum/patron/inhumen/graggar)
	N.cmode_music = 'sound/music/combat_shaman2.ogg' //GRAGGAR. GRAGGAR. GRAGGAR. (Different to Gnolls/Heretics, you're just a barbaric goblin shocktrooper)
	N.mind.AddSpell(new /obj/effect/proc_holder/spell/self/name_self_goblin) //workaround so you can pick a name in a safe spot.
	if(N.mind)
		N.mind.add_antag_datum(new /datum/antagonist/goblin()) //Ensures we are in fact, a goblin (so friend/foe examines + admin antag tracking)
	to_chat(N, span_danger("You are a disposable antagonist, expect to die rather quickly. Now go cause problems and stir some conflict! Remember to roleplay where possible."))
	N.set_cmode(TRUE)
	qdel(user)


/obj/structure/gob_portal/proc/creategob()
	if(QDELETED(src))
		return
	if(!spawning)
		return
	spawning = FALSE
	if(moon_goblins == 0)
		if(GLOB.tod == "night")
			if(prob(30))
				moon_goblins = 2
			else
				moon_goblins = 3
	if(moon_goblins == 1)
		new /mob/living/carbon/human/species/goblin/npc/moon(get_turf(src))
	else
		new /mob/living/carbon/human/species/goblin/npc/siege(get_turf(src))
	gobs++
	update_icon()
	if(living_player_count() < 30) //Lowpop Measures
		maxgobs = 3 //Three NPCs at most, like old portals
		maxplayergobs = 5 //Five is very generous
	if(gobs < maxgobs)
		spawn_gob()

/obj/structure/gob_portal/examine(mob/user) //Ghosts only can examine this.
	. = ..()
	if(!isliving(user))
		. += span_bloody("Graggar demands blood! You can click this portal to join as a goblin if there are open slots. There are [playergobs] out of [maxplayergobs] goblins taken.")

/obj/structure/gob_portal/proc/spawn_gob()
	if(QDELETED(src))
		return
	if(spawning)
		return
	spawning = TRUE
	update_icon()
	addtimer(CALLBACK(src, PROC_REF(creategob)), 2 SECONDS)

/obj/structure/gob_portal/Destroy()
	soundloop.stop()
	playsound(loc, 'sound/misc/portalactivate.ogg', 100, FALSE, pressure_affected = FALSE)
	new /obj/effect/temp_visual/kinetic_blast(get_turf(src))
	visible_message(span_userdanger("A loud crackle of power can be heard as the portal destabilises before it finally closes!"))
	. = ..()
