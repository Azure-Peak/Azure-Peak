/mob/living/carbon/human/species/human/northern/desert_rider_janissary
	MAP_LABEL("DESERT - JANIS")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_JANISSARY
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/janissary

/mob/living/carbon/human/species/human/northern/desert_rider_janissary/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/desert_rider_zeybek
	MAP_LABEL("DESERT - ZEYBEK")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ZEYBEK
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/zeybek/mixed

/mob/living/carbon/human/species/human/northern/desert_rider_zeybek/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/desert_rider_zeybek/bow
	MAP_LABEL("DESERT - ZEY ARC")
	ai_controller = /datum/ai_controller/human_npc/archer
	boss_class = null
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/zeybek/bow

/mob/living/carbon/human/species/human/northern/desert_rider_almah
	MAP_LABEL("DESERT - ALMAH")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ALMAH
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/almah

/mob/living/carbon/human/species/human/northern/desert_rider_almah/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/desert_rider_sahir
	MAP_LABEL("DESERT - SAHIR")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SAHIR
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/sahir/mixed

/mob/living/carbon/human/species/human/northern/desert_rider_sahir/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/desert_rider_sahir/staff
	MAP_LABEL("DESERT - SAH ST")
	npc_archetype = /datum/npc_archetype/infamous/desert_rider/sahir/staff
