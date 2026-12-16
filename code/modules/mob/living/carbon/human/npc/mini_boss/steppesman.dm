/mob/living/carbon/human/species/human/northern/steppesman_szabrista
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SZABRISTA
	npc_archetype = /datum/npc_archetype/infamous/steppesman/szabrista

/mob/living/carbon/human/species/human/northern/steppesman_szabrista/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/steppesman_arkasz
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ARKASZ
	npc_archetype = /datum/npc_archetype/infamous/steppesman/arkasz

/mob/living/carbon/human/species/human/northern/steppesman_arkasz/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/steppesman_kozak
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 20
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_KOZAK
	npc_archetype = /datum/npc_archetype/infamous/steppesman/kozak

/mob/living/carbon/human/species/human/northern/steppesman_kozak/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/steppesman_druzhina
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 25
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	npc_archetype = /datum/npc_archetype/infamous/steppesman/druzhina

/mob/living/carbon/human/species/human/northern/steppesman_druzhina/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
