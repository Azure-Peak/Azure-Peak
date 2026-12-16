/mob/living/carbon/human/species/human/northern/searaider/atgervi_varangian
	npc_tactics = NPC_TACTICS_ELITE
	dodgetime = 40
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_VARANGIAN
	npc_archetype = /datum/npc_archetype/infamous/gronn/varangian

/mob/living/carbon/human/species/human/northern/searaider/atgervi_varangian/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/searaider/fjall_jarnklaeddur
	npc_tactics = NPC_TACTICS_ELITE
	dodgetime = 40
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_JARNKLAEDDUR
	npc_archetype = /datum/npc_archetype/infamous/gronn/jarnklaeddur

/mob/living/carbon/human/species/human/northern/searaider/fjall_jarnklaeddur/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/searaider/ledurhals
	npc_tactics = NPC_TACTICS_ELITE
	dodgetime = 40
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_LEDURHALS
	npc_archetype = /datum/npc_archetype/infamous/gronn/ledurhals

/mob/living/carbon/human/species/human/northern/searaider/ledurhals/after_creation()
	..()
	def_intent_change(INTENT_PARRY)

/mob/living/carbon/human/species/human/northern/searaider/skemmdarvargur
	npc_tactics = NPC_TACTICS_ELITE
	dodgetime = 20
	d_intent = INTENT_DODGE
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SKEMMDARVARGUR
	npc_archetype = /datum/npc_archetype/infamous/gronn/skemmdarvargur

/mob/living/carbon/human/species/human/northern/searaider/skemmdarvargur/after_creation()
	..()
	def_intent_change(INTENT_DODGE)

/mob/living/carbon/human/species/human/northern/searaider/atgervi_shaman
	npc_tactics = NPC_TACTICS_ELITE
	dodgetime = 40
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SHAMAN
	npc_archetype = /datum/npc_archetype/infamous/gronn/shaman

/mob/living/carbon/human/species/human/northern/searaider/atgervi_shaman/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
