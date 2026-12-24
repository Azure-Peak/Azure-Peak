/mob/living/carbon/human/species/goblin/npc/large
	MAP_LABEL("GOB - BOSS")
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_GOBLIN_CHIEF
	name = "unusually large goblin"
	npc_archetype = /datum/npc_archetype/goblin/chief
	faction = list(FACTION_DUNDEAD, FACTION_ORCS)
	dodgetime = 20
	d_intent = INTENT_PARRY
	ai_controller = /datum/ai_controller/human_npc/melee/abilities

/mob/living/carbon/human/species/goblin/npc/large/after_creation()
	..()
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/goblin/large)
	REMOVE_TRAIT(src, TRAIT_CRITICAL_WEAKNESS, SPECIES_TRAIT)
	REMOVE_TRAIT(src, TRAIT_CRITICAL_WEAKNESS, TRAIT_GENERIC)
	if(!skin_armor)
		skin_armor = new /obj/item/clothing/suit/roguetown/armor/skin_armor/goblin_skin(src)
	if(!(locate(/datum/action/cooldown/spell/rage) in actions))
		var/datum/action/cooldown/spell/rage/rage = new(src)
		rage.Grant(src)
	src.transform = src.transform.Scale(1.25, 1.25)
	src.pixel_y += round(0.25 * 16)

/mob/living/carbon/human/species/goblin/npc/large/hell
	MAP_LABEL("HELLGOB - BOSS")
	race = /datum/species/goblin/hell
	boss_class = BOSS_CLASS_HELL_GOBLIN_CHIEF

/mob/living/carbon/human/species/goblin/npc/large/moon
	MAP_LABEL("MOONGOB - BOSS")
	race = /datum/species/goblin/moon
	boss_class = BOSS_CLASS_MOON_GOBLIN_CHIEF

/mob/living/carbon/human/species/goblin/npc/large/cave
	MAP_LABEL("CAVEGOB - BOSS")
	race = /datum/species/goblin/cave

/mob/living/carbon/human/species/goblin/npc/large/sea
	MAP_LABEL("SEAGOB - BOSS")
	race = /datum/species/goblin/sea
