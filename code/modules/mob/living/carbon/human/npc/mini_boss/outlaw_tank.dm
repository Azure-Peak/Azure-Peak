/mob/living/carbon/human/species/human/northern/outlaw_tank
	MAP_LABEL("OUTLAW - TANK")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_TANK
	npc_archetype = /datum/npc_archetype/outlaw/tank

/mob/living/carbon/human/species/human/northern/outlaw_tank/after_creation()
	..()
	name = pick("the Bulwark", "the Immovable", "the Shieldwall", "the Ironclad", "the Unbreakable")
	real_name = name
	def_intent_change(INTENT_PARRY)
