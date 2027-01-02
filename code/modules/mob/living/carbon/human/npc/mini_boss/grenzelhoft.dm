/mob/living/carbon/human/species/human/northern/grenzelhoft_doppelsoldner
	MAP_LABEL("GRENZ - DOPPEL")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_DOPPELSOLDNER
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/doppelsoldner

/mob/living/carbon/human/species/human/northern/grenzelhoft_doppelsoldner/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/grenzelhoft_halberdier
	MAP_LABEL("GRENZ - HALB")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_HALBERDIER
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/halberdier

/mob/living/carbon/human/species/human/northern/grenzelhoft_halberdier/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/grenzelhoft_armbrustschutze
	MAP_LABEL("GRENZ - XBOW")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/armbrustschutze/mixed

/mob/living/carbon/human/species/human/northern/grenzelhoft_armbrustschutze/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter
	MAP_LABEL("GRENZ - MAGE")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_GEFECHTSGELEHRTER
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/mixed

/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
