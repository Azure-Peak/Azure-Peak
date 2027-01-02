/mob/living/carbon/human/species/human/northern/freebooter_captain
	MAP_LABEL("FREEBTR - CAPTAIN")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_OUTLAW
	npc_archetype = /datum/npc_archetype/infamous/freebooter_captain

/mob/living/carbon/human/species/human/northern/freebooter_captain/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
