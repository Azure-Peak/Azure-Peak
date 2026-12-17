/mob/living/carbon/human/species/elf/wood/blackoak_guardian
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_BLACKOAK_GUARDIAN
	boss_name_file = "strings/rt/names/elf/elfwm.txt"
	boss_female_name_file = "strings/rt/names/elf/elfwf.txt"
	npc_archetype = /datum/npc_archetype/infamous/blackoak/guardian

/mob/living/carbon/human/species/elf/wood/blackoak_guardian/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/elf/wood/blackoak_adept
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 40
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_BLACKOAK_ADEPT
	boss_name_file = "strings/rt/names/elf/elfwm.txt"
	boss_female_name_file = "strings/rt/names/elf/elfwf.txt"
	npc_archetype = /datum/npc_archetype/infamous/blackoak/adept

/mob/living/carbon/human/species/elf/wood/blackoak_adept/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/elf/wood/blackoak_ranger
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/archer
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	dodgetime = 25
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_name_file = "strings/rt/names/elf/elfwm.txt"
	boss_female_name_file = "strings/rt/names/elf/elfwf.txt"
	npc_archetype = /datum/npc_archetype/infamous/blackoak/ranger

/mob/living/carbon/human/species/elf/wood/blackoak_ranger/after_creation()
	..()
	def_intent_change(INTENT_DODGE)
