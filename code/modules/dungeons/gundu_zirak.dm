/datum/dungeon/gundu_zirak
	name = "Gundu Zirak"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/outdoors/mountains/decap/gunduzirak)
	occupying_factions = list(
		/datum/dungeon_faction/gundu_zirak/baroness = 1,
	)

/datum/dungeon_faction/gundu_zirak/baroness
	name = "the Baroness"
	boss_types = list(
		/mob/living/simple_animal/hostile/boss/baroness = 1,
	)
