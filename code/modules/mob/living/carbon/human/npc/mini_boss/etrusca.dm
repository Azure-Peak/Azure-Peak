/mob/living/carbon/human/species/human/northern/condottiero
	MAP_LABEL("ETRUSC - CONDOT")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_CONDOTTIERO
	npc_archetype = /datum/npc_archetype/infamous/etrusca/condottiero

/mob/living/carbon/human/species/human/northern/condottiero/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/balestriero
	MAP_LABEL("ETRUSC - XBOW")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_BALESTRIERO
	npc_archetype = /datum/npc_archetype/infamous/etrusca/balestriero

/mob/living/carbon/human/species/human/northern/balestriero/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/vaquero
	MAP_LABEL("ETRUSC - VAQ")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_VAQUERO
	boss_name_file = "strings/rt/names/human/etruscaspanishm.txt"
	boss_female_name_file = "strings/rt/names/human/etruscaspanishf.txt"
	npc_archetype = /datum/npc_archetype/infamous/etrusca/vaquero

/mob/living/carbon/human/species/human/northern/vaquero/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
