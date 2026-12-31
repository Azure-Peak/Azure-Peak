/mob/living/carbon/human/species/human/northern/naledi_hierophant
	MAP_LABEL("NALEDI - HIERO")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_HIEROPHANT
	npc_archetype = /datum/npc_archetype/infamous/naledi/hierophant

/mob/living/carbon/human/species/human/northern/naledi_hierophant/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/naledi_pontifex
	MAP_LABEL("NALEDI - PONTI")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_PONTIFEX
	npc_archetype = /datum/npc_archetype/infamous/naledi/pontifex

/mob/living/carbon/human/species/human/northern/naledi_pontifex/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
