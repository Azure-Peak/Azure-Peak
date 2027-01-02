/mob/living/carbon/human/species/skeleton/npc/notorious
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_LICH
	skel_untamable = TRUE

/mob/living/carbon/human/species/skeleton/npc/notorious/Login()
	. = ..()
	if(!client)
		return
	skel_fragile = FALSE
	REMOVE_TRAIT(src, TRAIT_CRITICAL_WEAKNESS, TRAIT_GENERIC)

/mob/living/carbon/human/species/skeleton/npc/notorious/lich_knight
	MAP_LABEL("SKEL - LICH KN")
	npc_archetype = /datum/npc_archetype/skeleton/notorious/lich_knight

/mob/living/carbon/human/species/skeleton/npc/notorious/ancient_knight
	MAP_LABEL("SKEL - ANC KN")
	npc_archetype = /datum/npc_archetype/skeleton/notorious/ancient_knight

/mob/living/carbon/human/species/skeleton/npc/notorious/bog_master
	MAP_LABEL("SKEL - BOG BOSS")
	npc_archetype = /datum/npc_archetype/skeleton/notorious/bog_master
