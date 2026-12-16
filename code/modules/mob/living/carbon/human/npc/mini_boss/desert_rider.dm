/mob/living/carbon/human/species/human/northern/desert_rider_janissary
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_JANISSARY
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/janissary

/mob/living/carbon/human/species/human/northern/desert_rider_janissary/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/desert_rider_zeybek
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 20
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ZEYBEK
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/zeybek/mixed

/mob/living/carbon/human/species/human/northern/desert_rider_zeybek/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/desert_rider_zeybek/bow
	ai_controller = /datum/ai_controller/human_npc/archer
	boss_class = null
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/zeybek/bow

/mob/living/carbon/human/species/human/northern/desert_rider_almah
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ALMAH
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/almah

/mob/living/carbon/human/species/human/northern/desert_rider_almah/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/desert_rider_sahir
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 25
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SAHIR
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/sahir/mixed

/mob/living/carbon/human/species/human/northern/desert_rider_sahir/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/desert_rider_sahir/staff
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/sahir/staff
