/mob/living/carbon/human/species/dwarf/mountain/grudgebearer_soldier
	MAP_LABEL("DWARF - SOLDR")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ISENBAN
	boss_name_file = "strings/rt/names/dwarf/dwarmm.txt"
	boss_female_name_file = "strings/rt/names/dwarf/dwarmf.txt"
	npc_archetype = /datum/npc_archetype/infamous/dwarf/grudgebearer_soldier

/mob/living/carbon/human/species/dwarf/mountain/grudgebearer_soldier/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/dwarf/mountain/trollslayer
	MAP_LABEL("DWARF - SLAYER")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_HORNVULF
	boss_name_file = "strings/rt/names/dwarf/dwarmm.txt"
	boss_female_name_file = "strings/rt/names/dwarf/dwarmf.txt"
	npc_archetype = /datum/npc_archetype/infamous/dwarf/trollslayer

/mob/living/carbon/human/species/dwarf/mountain/trollslayer/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
