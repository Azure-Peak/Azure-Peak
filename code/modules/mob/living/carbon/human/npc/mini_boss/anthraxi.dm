/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_pursuer
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_PURSUER
	dodgetime = 40
	d_intent = INTENT_PARRY
	npc_archetype = /datum/npc_archetype/infamous/anthraxi/pursuer

/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_pursuer/after_creation()
	..()
	REMOVE_TRAIT(src, TRAIT_DODGEEXPERT, TRAIT_GENERIC)
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_assassin
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ASSASSIN
	dodgetime = 20
	npc_archetype = /datum/npc_archetype/infamous/anthraxi/assassin/mixed

/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_assassin/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
