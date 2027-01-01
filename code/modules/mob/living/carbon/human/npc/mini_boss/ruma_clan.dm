/mob/living/carbon/human/species/human/northern/ruma_gunin
	MAP_LABEL("RUMA - GUNIN")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_GUNIN
	npc_archetype = /datum/npc_archetype/infamous/ruma/gunin

/mob/living/carbon/human/species/human/northern/ruma_gunin/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/ruma_sasu
	MAP_LABEL("RUMA - SASU")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SASU
	npc_archetype = /datum/npc_archetype/infamous/ruma/sasu

/mob/living/carbon/human/species/human/northern/ruma_sasu/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
