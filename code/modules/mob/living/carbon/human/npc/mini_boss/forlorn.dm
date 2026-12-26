/mob/living/carbon/human/species/human/northern/forlorn_hope
	MAP_LABEL("FORLORN")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FORLORN
	npc_archetype = /datum/npc_archetype/infamous/forlorn_hope

/mob/living/carbon/human/species/human/northern/forlorn_hope/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
