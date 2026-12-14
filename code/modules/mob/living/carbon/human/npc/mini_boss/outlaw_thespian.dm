/mob/living/carbon/human/species/human/northern/outlaw_thespian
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
	npc_archetype = /datum/npc_archetype/outlaw/thespian/thespian

/mob/living/carbon/human/species/human/northern/outlaw_thespian/gladiator
	npc_archetype = /datum/npc_archetype/outlaw/thespian/gladiator

/mob/living/carbon/human/species/human/northern/outlaw_thespian/shieldbearer
	npc_archetype = /datum/npc_archetype/outlaw/thespian/shieldbearer

/mob/living/carbon/human/species/human/northern/outlaw_thespian/bulwark
	npc_archetype = /datum/npc_archetype/outlaw/thespian/bulwark
