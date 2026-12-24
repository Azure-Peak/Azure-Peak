/mob/living/carbon/human/species/human/northern/outlaw_pugilist
	MAP_LABEL("OUTLAW - PUGIL")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 20
	d_intent = INTENT_DODGE
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_PUGILIST
	npc_archetype = /datum/npc_archetype/outlaw/pugilist

/mob/living/carbon/human/species/human/northern/outlaw_pugilist/after_creation()
	..()
	name = pick("the Pugilist", "the Fist", "the Brawler", "the Unarmed", "the Unbroken")
	real_name = name
	def_intent_change(INTENT_DODGE)
