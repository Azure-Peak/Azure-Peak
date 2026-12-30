/mob/living/carbon/human/species/human/northern/outlaw_paladin
	MAP_LABEL("PALADIN")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_FALLEN_PALADIN
	npc_archetype = /datum/npc_archetype/outlaw/paladin/mixed

/mob/living/carbon/human/species/human/northern/outlaw_paladin/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/outlaw_paladin/ravox
	MAP_LABEL("PALADIN - RAVOX")
	npc_archetype = /datum/npc_archetype/outlaw/paladin/ravox

/mob/living/carbon/human/species/human/northern/outlaw_paladin/ravox/infamous
	MAP_LABEL("PALADIN - R INF")
	npc_archetype = /datum/npc_archetype/outlaw/paladin/ravox/infamous
	threat_point = THREAT_APEX

/mob/living/carbon/human/species/human/northern/outlaw_paladin/astrata
	MAP_LABEL("PALADIN - ASTRA")
	npc_archetype = /datum/npc_archetype/outlaw/paladin/astrata

/mob/living/carbon/human/species/human/northern/outlaw_paladin/malum
	MAP_LABEL("PALADIN - MALUM")
	npc_archetype = /datum/npc_archetype/outlaw/paladin/malum

/mob/living/carbon/human/species/human/northern/outlaw_paladin/zizo
	MAP_LABEL("PALADIN - ZIZO")
	npc_archetype = /datum/npc_archetype/outlaw/paladin/zizo

/mob/living/carbon/human/species/human/northern/outlaw_paladin/graggar
	MAP_LABEL("PALADIN - GRAG")
	npc_archetype = /datum/npc_archetype/outlaw/paladin/graggar
