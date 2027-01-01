/mob/living/carbon/human/species/skeleton
	MAP_LABEL("SKEL")
	name = "skeleton"

	race = /datum/species/human/northern
	gender = MALE
	bodyparts = list(/obj/item/bodypart/chest, /obj/item/bodypart/head, /obj/item/bodypart/l_arm,
						/obj/item/bodypart/r_arm, /obj/item/bodypart/r_leg, /obj/item/bodypart/l_leg)
	faction = list(FACTION_UNDEAD)
	var/skel_fragile = FALSE
	var/skel_untamable = FALSE
	ambushable = FALSE
	rot_type = null
	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)
	cmode_music = 'sound/music/combat_weird.ogg'
	taints_loot = TRUE

/mob/living/carbon/human/species/skeleton/npc
	ambush_faction = "undead"
	ai_controller = /datum/ai_controller/human_npc
	skel_fragile = TRUE
	blood_toll_bucket = STATS_KILLED_DEADITES

/mob/living/carbon/human/species/skeleton/npc/after_creation()
	..()
	gender = pick(MALE, FEMALE)
	src.grant_language(/datum/language/undead)
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/skeleton)
	src.regenerate_icons() //Fixes the weird body with random genders for NPCs.
	apply_culture_name()

/mob/living/carbon/human/species/skeleton/npc/ambush
	threat_point = THREAT_TRASH

// Ultra easy tier skeleton with no armor and just a single weapon.
/mob/living/carbon/human/species/skeleton/npc/supereasy
	MAP_LABEL("SKEL - VE")
	threat_point = THREAT_LOW
	npc_archetype = /datum/npc_archetype/skeleton/supereasy

// Easy tier skeleton, with only incomplete chainmail and kilt
// Ambushes people in "safe" route. A replacement for old skeletons that were effectively naked.
/mob/living/carbon/human/species/skeleton/npc/easy
	MAP_LABEL("SKEL - EZ")
	threat_point = THREAT_MODERATE
	npc_archetype = /datum/npc_archetype/skeleton/easy

// Also an "easy" tier skeleton, pirate themed, with a free hand to grab you
/mob/living/carbon/human/species/skeleton/npc/pirate
	MAP_LABEL("SKEL - PIRATE")
	threat_point = THREAT_MODERATE
	npc_archetype = /datum/npc_archetype/skeleton/pirate/mixed

// Medium tier skeleton, 3 skills.
/mob/living/carbon/human/species/skeleton/npc/medium
	MAP_LABEL("SKEL - MED")
	threat_point = THREAT_HIGH
	npc_archetype = /datum/npc_archetype/skeleton/medium

// High tier skeleton, 4 skills. Heavy Armor.
/mob/living/carbon/human/species/skeleton/npc/hard
	MAP_LABEL("SKEL - HARD")
	threat_point = THREAT_DANGEROUS
	npc_archetype = /datum/npc_archetype/skeleton/hard/mixed

// Medium tier skeleton archer, bow skill 3.
/mob/living/carbon/human/species/skeleton/npc/archer
	MAP_LABEL("SKEL - ARC")
	threat_point = THREAT_HIGH
	npc_archetype = /datum/npc_archetype/skeleton/archer

// For Duke Manor & Zizo Manor - Ground based spread, so no pirate in pool!
/mob/living/carbon/human/species/skeleton/npc/mediumspread
	MAP_LABEL("SKEL - MED SP")
	threat_point = THREAT_HIGH
	npc_archetype = /datum/npc_archetype/skeleton/mediumspread

// For underdark lich-miniboss + contracts - Cannot tame + different Spread
/mob/living/carbon/human/species/skeleton/npc/mediumspread/lich
	MAP_LABEL("SKEL - LICH SP")
	faction = list(FACTION_LICH)
	skel_untamable = TRUE //No taming this group w/ tame undead
	npc_archetype = /datum/npc_archetype/skeleton/mediumspread/lich

// for Lich Dungeon, albeit I think not entirely exclusive, so we don't add untamable
//They're not re-factionised either unlike the above, sire.
/mob/living/carbon/human/species/skeleton/npc/hardspread
	MAP_LABEL("SKEL - HARD SP")
	threat_point = THREAT_TOUGH
	npc_archetype = /datum/npc_archetype/skeleton/hardspread

// Casters - keep these in dungeons or contracts only, maybe something else down the line but definitely do not spam these.

/mob/living/carbon/human/species/skeleton/npc/caster
	MAP_LABEL("SKEL - MAGE")
	threat_point = THREAT_DANGEROUS
	npc_archetype = /datum/npc_archetype/skeleton/caster/mixed

/mob/living/carbon/human/species/skeleton/npc/caster/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/skeleton/smart)

/mob/living/carbon/human/species/skeleton/npc/caster/pyromancer
	MAP_LABEL("SKEL - PYRO")
	npc_archetype = /datum/npc_archetype/skeleton/caster/pyromancer

/mob/living/carbon/human/species/skeleton/npc/caster/cryomancer
	MAP_LABEL("SKEL - CRYO")
	npc_archetype = /datum/npc_archetype/skeleton/caster/cryomancer

/mob/living/carbon/human/species/skeleton/npc/caster/fulgarmancer
	MAP_LABEL("SKEL - FULG")
	npc_archetype = /datum/npc_archetype/skeleton/caster/fulgarmancer

/mob/living/carbon/human/species/skeleton/npc/caster/telomancer
	MAP_LABEL("SKEL - TELO")
	npc_archetype = /datum/npc_archetype/skeleton/caster/telomancer

/mob/living/carbon/human/species/skeleton/npc/caster/ferramancer
	MAP_LABEL("SKEL - FERRA")
	npc_archetype = /datum/npc_archetype/skeleton/caster/ferramancer

/mob/living/carbon/human/species/skeleton/npc/caster/geomancer
	MAP_LABEL("SKEL - GEO")
	npc_archetype = /datum/npc_archetype/skeleton/caster/geomancer

//unique duke NPC

/mob/living/carbon/human/species/skeleton/npc/fallenduke
	MAP_LABEL("SKEL - DUKE")
	threat_point = THREAT_ELITE
	cmode = 1
	setparrytime = 15
	npc_archetype = /datum/npc_archetype/skeleton/fallenduke

/mob/living/carbon/human/species/skeleton/Initialize(mapload)
	. = ..()
	cut_overlays()
	if(!npc_archetype)
		spawn(10) // To prevent dropping weapons
			after_creation()

/mob/living/carbon/human/species/skeleton/after_creation()
	skeletonize()
	..()
	if(ai_controller)
		AddComponent(/datum/component/ai_aggro_system)
		ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	if(dna && dna.species)
		dna.species.species_traits |= NOBLOOD
		dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/skeleton]
		dna.species.soundpack_f = GLOB.voice_packs[/datum/voicepack/skeleton]
	for(var/datum/charflaw/cf in charflaws)
		charflaws.Remove(cf)
		QDEL_NULL(cf)
	name = "Skeleton"
	real_name = "Skeleton"
	voice_type = VOICE_TYPE_MASC //So that "Unknown Man" properly substitutes in with face cover
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NO_VOICEPACK_OVERRIDE, TRAIT_GENERIC) //Yeah, no more daintly skeletons W/the moaning noises.
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_EASYDISMEMBER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DEATHLESS, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_LIMBATTACHMENT, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_SILVER_WEAK, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_ZOMBIE_IMMUNE, TRAIT_GENERIC)
	if(skel_untamable) //For Re-Factionised Groups
		ADD_TRAIT(src, TRAIT_NOZIZORECRUIT, TRAIT_GENERIC)
	if(skel_fragile)
		ADD_TRAIT(src, TRAIT_CRITICAL_WEAKNESS, TRAIT_GENERIC) //this surely can't end badly (Changing it to TRAIT_SHATTER_KILL did in fact end badly, FUUUUUUUUUUUUUUUUCK)
	else
		ADD_TRAIT(src, TRAIT_SELF_SUSTENANCE, TRAIT_GENERIC) // If not fragile, then you're summoned by a real antag
		// Therefore you get the trait to grind up to Jman.

/mob/living/carbon/human/species/skeleton/fully_heal(admin_revive = FALSE, break_restraints = FALSE)
	. = ..()
	skeletonize()

/mob/living/carbon/human/species/skeleton/proc/skeletonize()
	mob_biotypes |= MOB_UNDEAD
	var/obj/item/bodypart/O = get_bodypart(BODY_ZONE_R_ARM)
	if(O)
		O.drop_limb()
		qdel(O)
	O = get_bodypart(BODY_ZONE_L_ARM)
	if(O)
		O.drop_limb()
		qdel(O)
	regenerate_limb(BODY_ZONE_R_ARM)
	regenerate_limb(BODY_ZONE_L_ARM)
	var/obj/item/organ/eyes/eyes = getorganslot(ORGAN_SLOT_EYES)
	if(eyes)
		eyes.Remove(src,1)
		QDEL_NULL(eyes)
	eyes = SSwardrobe.provide_type(/obj/item/organ/eyes/night_vision/zombie)
	eyes.Insert(src)
	for(var/obj/item/bodypart/B in bodyparts)
		B.skeletonize(FALSE)
	update_body()

/mob/living/carbon/human/species/skeleton/npc/no_equipment
	MAP_LABEL("SKEL - NAKED")

/mob/living/carbon/human/species/skeleton/npc/no_equipment/after_creation()
	..()
	STAINT = 1
	if(src.charflaws)
		for(var/datum/charflaw/cf in src.charflaws)
			src.charflaws.Remove(cf)
			QDEL_NULL(cf)


/mob/living/carbon/human/species/skeleton/no_equipment
	MAP_LABEL("SKEL - NAKED")
	var/datum/weakref/crystal

/mob/living/carbon/human/species/skeleton/no_equipment/death(gibbed, nocutscene = FALSE)
	..()
	var/obj/item/necro_relics/necro_crystal/active_crystal = crystal?.resolve()
	if(active_crystal)
		for(var/datum/weakref/W in active_crystal.active_skeletons)
			if(W.resolve() == src)
				active_crystal.active_skeletons -= W
	active_crystal = null
	playsound(src, pick('sound/vo/mobs/skel/skeleton_death (1).ogg','sound/vo/mobs/skel/skeleton_death (2).ogg','sound/vo/mobs/skel/skeleton_death (3).ogg','sound/vo/mobs/skel/skeleton_death (4).ogg','sound/vo/mobs/skel/skeleton_death (5).ogg'), 60, TRUE)
	gib(no_brain = TRUE, no_organs = TRUE)

////////////////////////////////
////////////////////////////////
////////////////////////////////

/mob/living/carbon/human/species/skeleton/conjured
	MAP_LABEL("SKEL - CONJ")
	ai_controller = /datum/ai_controller/human_npc/melee
	d_intent = INTENT_PARRY
	faction = list()
	ambushable = FALSE
	skel_fragile = TRUE

	var/loadout = "sword_shield"
	var/datum/weakref/summoner_ref

/mob/living/carbon/human/species/skeleton/conjured/Destroy()
	release_conjured_gear()
	return ..()

/mob/living/carbon/human/species/skeleton/conjured/death(gibbed, nocutscene = FALSE)
	. = ..()
	if(!gibbed)
		dust(FALSE, FALSE, TRUE)

/mob/living/carbon/human/species/skeleton/conjured/after_creation()
	..()

	patron = /datum/patron/inhumen/zizo

	AddComponent(/datum/component/ai_aggro_system)

	job = "Lesser Skeleton"
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DUSTABLE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DUST_DELETE_GEAR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CABAL, TRAIT_GENERIC)

	ADD_TRAIT(src, TRAIT_NOZIZORECRUIT, TRAIT_GENERIC) //Ask the Zizite cleric for a gravemark, sire.

	var/datum/component/conjured_minion/minion = GetComponent(/datum/component/conjured_minion)
	var/mob/living/master = minion?.summoner_ref?.resolve()

	if(master)
		if(master.mind && master.mind.current)
			master = master.mind.current
		summoner = master.real_name
		faction = list("[master.real_name]_faction")
		apply_fellowship_faction(master, src)
		faction -= FACTION_UNDEAD
		faction -= FACTION_SKELETON
		faction -= FACTION_DUNDEAD

	equip_loadout()

	def_intent_change(INTENT_PARRY)

	regenerate_icons()

/mob/living/carbon/human/species/skeleton/conjured/proc/equip_loadout()
	switch(loadout)
		if("sword_shield")
			outfit_skeleton(new /datum/outfit/job/roguetown/conjured_skeleton/sword_shield)
		if("spear")
			outfit_skeleton(new /datum/outfit/job/roguetown/conjured_skeleton/spear)
		if("dual_daggers")
			outfit_skeleton(new /datum/outfit/job/roguetown/conjured_skeleton/dual_daggers)

/mob/living/carbon/human/species/skeleton/conjured/proc/outfit_skeleton(datum/outfit/outfit)
	if(!outfit)
		return

	equipOutfit(outfit)

	for(var/obj/item/equipped_item in get_equipped_items() + held_items)
		equipped_item.AddComponent(/datum/component/item_on_drop/dust)
	for(var/obj/item/held_item in held_items)
		ADD_TRAIT(held_item, TRAIT_NODROP, TRAIT_GENERIC)

/mob/living/carbon/human/species/skeleton/conjured/undead
	loadout = null
	var/undead_job

/mob/living/carbon/human/species/skeleton/conjured/undead/after_creation()
	..()
	job = undead_job
	faction |= FACTION_CABAL
	var/mob/living/master = summoner_ref?.resolve()
	if(master && (FACTION_UNDEAD in master.faction))
		faction |= FACTION_UNDEAD

/mob/living/carbon/human/species/skeleton/conjured/undead/equip_loadout()
	if(ispath(loadout, /datum/outfit))
		outfit_skeleton(new loadout)

/datum/outfit/job/roguetown/conjured_skeleton

/datum/outfit/job/roguetown/conjured_skeleton/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	ADD_TRAIT(H, TRAIT_NOZIZORECRUIT, TRAIT_GENERIC) //Ask the Cleric for a Gravemark
	H.STASTR = 10
	H.STASPD = 12
	H.STACON = 8
	H.STAWIL = 10
	H.STAPER = 10
	H.STAINT = 1
	H.STALUC = 10
	H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 3, TRUE)

/datum/outfit/job/roguetown/conjured_skeleton/sword_shield/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	r_hand = /obj/item/rogueweapon/sword/sabre/palloy
	l_hand = /obj/item/rogueweapon/shield/tower/metal/palloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	gloves = /obj/item/clothing/gloves/roguetown/leather
	neck = /obj/item/clothing/neck/roguetown/gorget/copper
	head = /obj/item/clothing/head/roguetown/headband/bloodied
	mask = /obj/item/clothing/mask/rogue/facemask/aalloy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/bronzeskirt
	shirt = /obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/copper
	wrists = /obj/item/clothing/wrists/roguetown/bracers/copper

/datum/outfit/job/roguetown/conjured_skeleton/spear/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	r_hand = /obj/item/rogueweapon/spear/paalloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	gloves = /obj/item/clothing/gloves/roguetown/leather
	neck = /obj/item/clothing/neck/roguetown/gorget/copper
	head = /obj/item/clothing/head/roguetown/helmet/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/copper
	wrists = /obj/item/clothing/wrists/roguetown/bracers/copper

/datum/outfit/job/roguetown/conjured_skeleton/dual_daggers/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/padagger
	l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/padagger
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	gloves = /obj/item/clothing/gloves/roguetown/leather
	neck = /obj/item/clothing/neck/roguetown/gorget/copper
	head = /obj/item/clothing/head/roguetown/helmet/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/copper
	wrists = /obj/item/clothing/wrists/roguetown/bracers/copper

//*!*!*// Avantyne clad skeletons and high-level gear we do NOT want in the hands of regular players below here //*!*!*//

/mob/living/carbon/human/species/skeleton/unstrippable_npc
	MAP_LABEL("SKEL - LOCKED")
	ambush_faction = "undead"
	ai_controller = /datum/ai_controller/human_npc/melee
	skel_fragile = TRUE
	blood_toll_bucket = STATS_KILLED_DEADITES
	d_intent = INTENT_PARRY
	ambushable = FALSE

/mob/living/carbon/human/species/skeleton/unstrippable_npc/death(gibbed, nocutscene = FALSE)
	. = ..()
	if(!gibbed)
		dust(FALSE, FALSE, TRUE)

/mob/living/carbon/human/species/skeleton/unstrippable_npc/after_creation()
	..()
	AddComponent(/datum/component/ai_aggro_system)

	gender = pick(MALE, FEMALE)
	src.grant_language(/datum/language/undead)
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/skeleton)
	src.regenerate_icons() //Fixes the weird body with random genders for NPCs.
	apply_culture_name()

	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DUSTABLE, TRAIT_GENERIC) //nessessary
	ADD_TRAIT(src, TRAIT_DUST_DELETE_GEAR, TRAIT_GENERIC)

	ADD_TRAIT(src, TRAIT_NOZIZORECRUIT, TRAIT_GENERIC) //No cheesing these with tame undead

	for(var/obj/item/equipped_item in get_equipped_items() + held_items)
		equipped_item.AddComponent(/datum/component/item_on_drop/dust)
	for(var/obj/item/held_item in held_items)
		ADD_TRAIT(held_item, TRAIT_NODROP, TRAIT_GENERIC)

///*!*!*!*/// begin our loadouts ///*!*!*!*///

/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo
	MAP_LABEL("SKEL - ZIZO")
	threat_point = THREAT_ELITE
	npc_archetype = /datum/npc_archetype/skeleton/zizo

/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/skeleton/smart)

/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_heavy
	MAP_LABEL("SKEL - ZIZO HV")
	threat_point = THREAT_ELITE_PLUS //above the prior b.c fullplate
	npc_archetype = /datum/npc_archetype/skeleton/zizo_heavy

/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_heavy/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/skeleton/smart)

/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_pyromancer
	MAP_LABEL("SKEL - ZIZO PYR")
	threat_point = THREAT_ELITE_PLUS + THREAT_CASTER_PREMIUM
	boss_class = BOSS_CLASS_PYROMANCER
	skel_fragile = FALSE
	npc_archetype = /datum/npc_archetype/skeleton/zizo_pyromancer

/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_pyromancer/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/skeleton/smart)

/mob/living/carbon/human/species/skeleton/unstrippable_npc/king_guard
	MAP_LABEL("SKEL - KING GD")
	threat_point = THREAT_ELITE
	npc_archetype = /datum/npc_archetype/skeleton/king_guard

/mob/living/carbon/human/species/skeleton/unstrippable_npc/forgotten_king
	MAP_LABEL("SKEL - KING")
	threat_point = THREAT_ELITE_PLUS
	boss_class = BOSS_CLASS_LICH
	skel_fragile = FALSE
	npc_archetype = /datum/npc_archetype/skeleton/forgotten_king

/mob/living/carbon/human/species/skeleton/unstrippable_npc/forgotten_king/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/skeleton/smart)
