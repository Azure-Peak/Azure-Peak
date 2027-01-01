/mob/living/carbon/human/species/human/northern/rogue_inquisitor
	MAP_LABEL("PSYDON - INQUIS")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_INQUISITOR
	npc_archetype = /datum/npc_archetype/infamous/inquisition/inquisitor

/mob/living/carbon/human/species/human/northern/rogue_inquisitor/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/rogue_ordinator
	MAP_LABEL("PSYDON - ORDIN")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ORDINATOR
	npc_archetype = /datum/npc_archetype/infamous/inquisition/ordinator

/mob/living/carbon/human/species/human/northern/rogue_ordinator/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
