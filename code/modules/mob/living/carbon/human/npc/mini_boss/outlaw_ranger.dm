/mob/living/carbon/human/species/human/northern/outlaw_ranger
	MAP_LABEL("OUTLAW - RANGER")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 25
	d_intent = INTENT_DODGE
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_RANGER
	npc_archetype = /datum/npc_archetype/outlaw/ranger

/mob/living/carbon/human/species/human/northern/outlaw_ranger/after_creation()
	..()
	name = pick("the Marksman", "the Bowman", "the Deadeye", "the Hunter", "the Sharpshooter")
	real_name = name
