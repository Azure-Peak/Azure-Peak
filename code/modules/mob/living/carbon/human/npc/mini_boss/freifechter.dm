/mob/living/carbon/human/species/human/northern/freifechter_fencer
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FREIFECHTER_FENCER
	npc_archetype = /datum/npc_archetype/infamous/freifechter/fencer

/mob/living/carbon/human/species/human/northern/freifechter_fencer/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/freifechter_lancer
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FREIFECHTER_LANCER
	npc_archetype = /datum/npc_archetype/infamous/freifechter/lancer

/mob/living/carbon/human/species/human/northern/freifechter_lancer/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/freifechter_sabrist
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FREIFECHTER_SABRIST
	npc_archetype = /datum/npc_archetype/infamous/freifechter/sabrist

/mob/living/carbon/human/species/human/northern/freifechter_sabrist/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
