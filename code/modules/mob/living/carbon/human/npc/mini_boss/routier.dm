/mob/living/carbon/human/species/human/northern/routier
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ROUTIER
	npc_archetype = /datum/npc_archetype/infamous/routier/falchion

/mob/living/carbon/human/species/human/northern/routier/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/routier/mace
	boss_class = BOSS_CLASS_ROUTIER_MACE
	npc_archetype = /datum/npc_archetype/infamous/routier/mace

/mob/living/carbon/human/species/human/northern/routier/flail
	boss_class = BOSS_CLASS_ROUTIER_FLAIL
	npc_archetype = /datum/npc_archetype/infamous/routier/flail

/mob/living/carbon/human/species/human/northern/routier/lancer
	boss_class = BOSS_CLASS_ROUTIER_LANCER
	npc_archetype = /datum/npc_archetype/infamous/routier/lancer

/mob/living/carbon/human/species/human/northern/routier/longsword
	boss_class = BOSS_CLASS_ROUTIER_LONGSWORD
	npc_archetype = /datum/npc_archetype/infamous/routier/longsword

/mob/living/carbon/human/species/human/northern/routier/stretcher
	boss_class = BOSS_CLASS_ROUTIER_STRETCHER
	npc_archetype = /datum/npc_archetype/infamous/routier/stretcher
