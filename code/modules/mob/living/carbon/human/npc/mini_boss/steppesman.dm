/mob/living/carbon/human/species/human/northern/steppesman_szabrista
	MAP_LABEL("AAVNIC - SZABR")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SZABRISTA
	npc_archetype = /datum/npc_archetype/infamous/steppesman/szabrista

/mob/living/carbon/human/species/human/northern/steppesman_szabrista/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/steppesman_arkasz
	MAP_LABEL("AAVNIC - ARKASZ")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ARKASZ
	npc_archetype = /datum/npc_archetype/infamous/steppesman/arkasz

/mob/living/carbon/human/species/human/northern/steppesman_arkasz/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/steppesman_kozak
	MAP_LABEL("AAVNIC - KOZAK")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_KOZAK
	npc_archetype = /datum/npc_archetype/infamous/steppesman/kozak

/mob/living/carbon/human/species/human/northern/steppesman_kozak/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/steppesman_druzhina
	MAP_LABEL("AAVNIC - DRUZH")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_DRUZHINA
	npc_archetype = /datum/npc_archetype/infamous/steppesman/druzhina

/mob/living/carbon/human/species/human/northern/steppesman_druzhina/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
