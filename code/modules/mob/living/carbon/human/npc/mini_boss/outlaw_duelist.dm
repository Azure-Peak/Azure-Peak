/mob/living/carbon/human/species/human/northern/outlaw_duelist
	MAP_LABEL("OUTLAW - DUEL")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 20
	d_intent = INTENT_DODGE
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_DUELIST
	npc_archetype = /datum/npc_archetype/outlaw/duelist

/mob/living/carbon/human/species/human/northern/outlaw_duelist/after_creation()
	..()
	name = pick("the Duelist", "the Fencer", "the Blade", "the Swift", "the Unmatched")
	real_name = name
	def_intent_change(INTENT_DODGE)
