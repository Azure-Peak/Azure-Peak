/mob/living/carbon/human/species/human/northern/condottiero
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_CONDOTTIERO
	npc_archetype = /datum/npc_archetype/infamous/etrusca/condottiero

/mob/living/carbon/human/species/human/northern/condottiero/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/balestriero
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 25
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	npc_archetype = /datum/npc_archetype/infamous/etrusca/balestriero

/mob/living/carbon/human/species/human/northern/balestriero/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/vaquero
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 20
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_VAQUERO
	npc_archetype = /datum/npc_archetype/infamous/etrusca/vaquero

/mob/living/carbon/human/species/human/northern/vaquero/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
