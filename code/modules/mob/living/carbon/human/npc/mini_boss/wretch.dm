/mob/living/carbon/human/species/human/northern/wretch_outlaw
	MAP_LABEL("WRETCH - OUTLAW")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_OUTLAW
	npc_archetype = /datum/npc_archetype/infamous/wretch/outlaw

/mob/living/carbon/human/species/human/northern/wretch_outlaw/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/wretch_free_blade
	MAP_LABEL("WRETCH - FREE BL")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_FREE_BLADE
	npc_archetype = /datum/npc_archetype/infamous/wretch/free_blade

/mob/living/carbon/human/species/human/northern/wretch_free_blade/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_deserter
	MAP_LABEL("WRETCH - DESERT")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_DESERTER
	npc_archetype = /datum/npc_archetype/infamous/wretch/deserter

/mob/living/carbon/human/species/human/northern/wretch_deserter/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_disgraced_knight
	MAP_LABEL("WRETCH - KNIGHT")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_DISGRACED_KNIGHT
	npc_archetype = /datum/npc_archetype/infamous/wretch/disgraced_knight

/mob/living/carbon/human/species/human/northern/wretch_disgraced_knight/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_berserker
	MAP_LABEL("WRETCH - BERS")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_BERSERKER
	npc_archetype = /datum/npc_archetype/infamous/wretch/berserker

/mob/living/carbon/human/species/human/northern/wretch_berserker/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_mistwalker
	MAP_LABEL("WRETCH - MIST")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_MISTWALKER
	npc_archetype = /datum/npc_archetype/infamous/wretch/mistwalker/mixed

/mob/living/carbon/human/species/human/northern/wretch_mistwalker/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_poacher
	MAP_LABEL("WRETCH - POACH")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	npc_archetype = /datum/npc_archetype/infamous/wretch/poacher

/mob/living/carbon/human/species/human/northern/wretch_poacher/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/elf/wood/wretch_pariah
	MAP_LABEL("WRETCH - PARIAH")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_PARIAH
	boss_name_file = "strings/rt/names/elf/elfwm.txt"
	boss_female_name_file = "strings/rt/names/elf/elfwf.txt"
	npc_archetype = /datum/npc_archetype/infamous/wretch/pariah/mixed

/mob/living/carbon/human/species/elf/wood/wretch_pariah/after_creation()
	..()
	def_intent_change(HAS_TRAIT(src, TRAIT_DODGEEXPERT) ? INTENT_DODGE : INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_maestro
	MAP_LABEL("WRETCH - MAESTR")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_MAESTRO
	npc_archetype = /datum/npc_archetype/infamous/wretch/maestro/mixed

/mob/living/carbon/human/species/human/northern/wretch_maestro/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
	if(inspiration)
		inspiration.allegro_enabled = TRUE

/mob/living/carbon/human/species/human/northern/wretch_heretic_azurcaephan
	MAP_LABEL("WRETCH - AZURC")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_HERETIC_AZURCAEPHAN
	npc_archetype = /datum/npc_archetype/infamous/wretch/heretic_azurcaephan/mixed

/mob/living/carbon/human/species/human/northern/wretch_heretic_azurcaephan/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_heretic_spellfist
	MAP_LABEL("WRETCH - FIST")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_HERETIC_SPELLFIST
	npc_archetype = /datum/npc_archetype/infamous/wretch/heretic_spellfist

/mob/living/carbon/human/species/human/northern/wretch_heretic_spellfist/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/wretch_rogue_mage
	MAP_LABEL("WRETCH - MAGE")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ROGUE_MAGE
	npc_archetype = /datum/npc_archetype/infamous/wretch/rogue_mage

/mob/living/carbon/human/species/human/northern/wretch_rogue_mage/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
