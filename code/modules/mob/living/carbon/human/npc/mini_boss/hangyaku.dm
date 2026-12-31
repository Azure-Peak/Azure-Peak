/mob/living/carbon/human/species/human/northern/hangyaku_kouken
	MAP_LABEL("HANGYA - KOUKEN")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_KOUKEN
	npc_archetype = /datum/npc_archetype/infamous/hangyaku

/mob/living/carbon/human/species/human/northern/hangyaku_kouken/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
