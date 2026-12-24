/mob/living/carbon/human/species/human/northern/outlaw_thespian
	MAP_LABEL("THESP")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 30
	d_intent = INTENT_PARRY
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_THESPIAN
	npc_archetype = /datum/npc_archetype/outlaw/thespian/mixed

/mob/living/carbon/human/species/human/northern/outlaw_thespian/after_creation()
	..()
	if(HAS_TRAIT(src, TRAIT_DODGEEXPERT))
		dodgetime = 20
		def_intent_change(INTENT_DODGE)
		return
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/outlaw_thespian/thespian
	MAP_LABEL("THESP - THESP")
	npc_archetype = /datum/npc_archetype/outlaw/thespian/thespian

/mob/living/carbon/human/species/human/northern/outlaw_thespian/gladiator
	MAP_LABEL("THESP - GLAD")
	npc_archetype = /datum/npc_archetype/outlaw/thespian/gladiator

/mob/living/carbon/human/species/human/northern/outlaw_thespian/shieldbearer
	MAP_LABEL("THESP - SHIELD")
	npc_archetype = /datum/npc_archetype/outlaw/thespian/shieldbearer

/mob/living/carbon/human/species/human/northern/outlaw_thespian/bulwark
	MAP_LABEL("THESP - BULWRK")
	npc_archetype = /datum/npc_archetype/outlaw/thespian/bulwark
