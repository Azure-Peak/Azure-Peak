/mob/living/carbon/human/species/human/northern/searaider/atgervi_varangian
	MAP_LABEL("GRONN - VARANG")
	npc_tactics = NPC_TACTICS_ELITE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_VARANGIAN
	npc_archetype = /datum/npc_archetype/infamous/gronn/varangian

/mob/living/carbon/human/species/human/northern/searaider/atgervi_varangian/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/searaider/fjall_jarnklaeddur
	MAP_LABEL("GRONN - JARN")
	npc_tactics = NPC_TACTICS_ELITE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_JARNKLAEDDUR
	npc_archetype = /datum/npc_archetype/infamous/gronn/jarnklaeddur

/mob/living/carbon/human/species/human/northern/searaider/fjall_jarnklaeddur/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/searaider/ledurhals
	MAP_LABEL("GRONN - LEDUR")
	npc_tactics = NPC_TACTICS_ELITE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_LEDURHALS
	npc_archetype = /datum/npc_archetype/infamous/gronn/ledurhals

/mob/living/carbon/human/species/human/northern/searaider/ledurhals/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/searaider/skemmdarvargur
	MAP_LABEL("GRONN - SKEMM")
	npc_tactics = NPC_TACTICS_ELITE
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SKEMMDARVARGUR
	npc_archetype = /datum/npc_archetype/infamous/gronn/skemmdarvargur

/mob/living/carbon/human/species/human/northern/searaider/skemmdarvargur/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/searaider/atgervi_shaman
	MAP_LABEL("GRONN - SHAMAN")
	npc_tactics = NPC_TACTICS_ELITE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SHAMAN
	npc_archetype = /datum/npc_archetype/infamous/gronn/shaman

/mob/living/carbon/human/species/human/northern/searaider/atgervi_shaman/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
