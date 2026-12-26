/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_pursuer
	MAP_LABEL("DROW - PURSUE")
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_PURSUER
	d_intent = INTENT_PARRY
	npc_archetype = /datum/npc_archetype/infamous/anthraxi/pursuer

/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_pursuer/after_creation()
	..()
	REMOVE_TRAIT(src, TRAIT_DODGEEXPERT, TRAIT_GENERIC)
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_assassin
	MAP_LABEL("DROW - ASSN")
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ASSASSIN
	npc_archetype = /datum/npc_archetype/infamous/anthraxi/assassin/sabres

/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_assassin/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_assassin/bow
	MAP_LABEL("DROW - ASN ARC")
	ai_controller = /datum/ai_controller/human_npc/archer
	boss_class = null
	npc_archetype = /datum/npc_archetype/infamous/anthraxi/assassin/bow
