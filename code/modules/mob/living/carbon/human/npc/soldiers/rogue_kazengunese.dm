/mob/living/carbon/human/species/human/northern/rogue_kazengunese
	MAP_LABEL("KAZEN - SPEAR")
	npc_archetype = /datum/npc_archetype/rogue_kazengunese/spearman
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_kazengunese/levy
	MAP_LABEL("KAZEN - LEVY")
	npc_archetype = /datum/npc_archetype/rogue_kazengunese/levy
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_kazengunese/swordsman
	MAP_LABEL("KAZEN - SWORD")
	npc_archetype = /datum/npc_archetype/rogue_kazengunese/swordsman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_kazengunese/archer
	MAP_LABEL("KAZEN - ARCHER")
	npc_archetype = /datum/npc_archetype/rogue_kazengunese/archer
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_kazengunese/elite
	MAP_LABEL("KAZEN - HEAVY")
	npc_archetype = /datum/npc_archetype/rogue_kazengunese/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/rogue_kazengunese/assassin
	MAP_LABEL("KAZEN - ASSASSIN")
	npc_archetype = /datum/npc_archetype/rogue_kazengunese/assassin
	threat_point = THREAT_DANGEROUS
	d_intent = INTENT_DODGE

/mob/living/carbon/human/species/human/northern/hangyaku_kouken/rogue
	MAP_LABEL("KAZEN - R KOUKEN")
	npc_archetype = /datum/npc_archetype/infamous/hangyaku/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
