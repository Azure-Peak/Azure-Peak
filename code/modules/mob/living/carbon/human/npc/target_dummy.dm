/mob/living/carbon/human/species/human/northern/target_dummy
	ai_controller = /datum/ai_controller/human_npc/target_dummy
	faction = list(FACTION_HOSTILE)
	ambushable = FALSE

/mob/living/carbon/human/species/human/northern/target_dummy/Initialize(mapload)
	. = ..()
	set_species(/datum/species/human/northern)
	gender = pick(MALE, FEMALE)
	dna.species.random_character(src)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/human/northern/target_dummy/after_creation()
	..()
	AddComponent(/datum/component/ai_aggro_system)
	AddComponent(/datum/component/ranged_evasion)
	real_name = "target dummy"
	name = real_name
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/target_dummy)

/datum/outfit/job/roguetown/target_dummy/pre_equip(mob/living/carbon/human/H)
	..()
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	pants = /obj/item/clothing/under/roguetown/trou
	shoes = /obj/item/clothing/shoes/roguetown/boots
