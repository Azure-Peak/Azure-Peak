/mob/living/carbon/human/species/human/northern/grenzelhoft_doppelsoldner
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_DOPPELSOLDNER
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/doppelsoldner

/mob/living/carbon/human/species/human/northern/grenzelhoft_doppelsoldner/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/grenzelhoft_halberdier
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_HALBERDIER
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/halberdier

/mob/living/carbon/human/species/human/northern/grenzelhoft_halberdier/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/grenzelhoft_armbrustschutze
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 25
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/armbrustschutze/mixed

/mob/living/carbon/human/species/human/northern/grenzelhoft_armbrustschutze/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 25
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_GEFECHTSGELEHRTER
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/mixed

/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
