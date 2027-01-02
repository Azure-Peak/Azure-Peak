/datum/dungeon/lich_domain
	name = "Lich's Domain"
	threat_region = THREAT_REGION_UNDERDARK
	major = TRUE
	repopulates = FALSE
	drops_artifacts = FALSE
	area_types = list(/area/rogue/under/cave/licharena)
	threat_bands_cleared = LICH_DOMAIN_THREAT_BANDS
	recommended_size = LICH_DOMAIN_FELLOWSHIP_SIZE
	garrison_weights = list(DUNGEON_GARRISON_HEAVY = 1)
	extra_bosses = list()
	ghost_extra_bosses = list()
	occupying_factions = list(
		/datum/dungeon_faction/archlich = 1,
	)

/datum/dungeon_faction/archlich
	name = "unknown"
	extra_boss_allowed = FALSE
	boss_types = list(
		/mob/living/simple_animal/hostile/boss/lich = 1,
	)
