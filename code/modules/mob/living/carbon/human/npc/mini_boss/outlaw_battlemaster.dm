/mob/living/carbon/human/species/human/northern/outlaw_battlemaster
	MAP_LABEL("OUTLAW - BTLMST")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_BATTLEMASTER
	npc_archetype = /datum/npc_archetype/outlaw/battlemaster/mixed

/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/sword
	MAP_LABEL("OUTLAW - BM SWD")
	boss_class = BOSS_CLASS_SWORDMASTER
	npc_archetype = /datum/npc_archetype/outlaw/battlemaster/sword

/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/mace
	MAP_LABEL("OUTLAW - BM MCE")
	boss_class = BOSS_CLASS_MACEMASTER
	npc_archetype = /datum/npc_archetype/outlaw/battlemaster/mace

/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/spear
	MAP_LABEL("OUTLAW - BM SPR")
	boss_class = BOSS_CLASS_SPEARMASTER
	npc_archetype = /datum/npc_archetype/outlaw/battlemaster/spear
