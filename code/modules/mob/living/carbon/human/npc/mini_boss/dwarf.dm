/mob/living/carbon/human/species/dwarf/mountain/isenban_dreng
	MAP_LABEL("DWARF - DRENG")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_ISENBAN
	boss_name_file = "strings/rt/names/dwarf/dwarmm.txt"
	boss_female_name_file = "strings/rt/names/dwarf/dwarmf.txt"
	npc_archetype = /datum/npc_archetype/infamous/dwarf/isenban_dreng

/mob/living/carbon/human/species/dwarf/mountain/isenban_dreng/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/dwarf/mountain/hornwulf
	MAP_LABEL("DWARF - HRNVLF")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_HORNWULF
	boss_name_file = "strings/rt/names/dwarf/dwarmm.txt"
	boss_female_name_file = "strings/rt/names/dwarf/dwarmf.txt"
	npc_archetype = /datum/npc_archetype/infamous/dwarf/hornwulf

/mob/living/carbon/human/species/dwarf/mountain/hornwulf/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
