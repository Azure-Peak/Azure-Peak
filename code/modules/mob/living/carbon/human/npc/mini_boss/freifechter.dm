/mob/living/carbon/human/species/human/northern/freifechter_fencer
	MAP_LABEL("FREI - FENCER")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FREIFECHTER_FENCER
	npc_archetype = /datum/npc_archetype/infamous/freifechter/fencer

/mob/living/carbon/human/species/human/northern/freifechter_fencer/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/freifechter_lancer
	MAP_LABEL("FREI - LANCER")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FREIFECHTER_LANCER
	npc_archetype = /datum/npc_archetype/infamous/freifechter/lancer

/mob/living/carbon/human/species/human/northern/freifechter_lancer/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/freifechter_sabrist
	MAP_LABEL("FREI - SABRE")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FREIFECHTER_SABRIST
	npc_archetype = /datum/npc_archetype/infamous/freifechter/sabrist

/mob/living/carbon/human/species/human/northern/freifechter_sabrist/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
