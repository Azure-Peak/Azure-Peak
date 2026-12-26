/datum/dungeon/bandit_camp
	name = "Mount Reavers Bandit Camp"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(
		/area/rogue/outdoors/mountains/decap/banditcamp,
		/area/rogue/indoors/shelter/mountains/decap/banditcamp,
		/area/rogue/under/cave/minotaurcave,
	)
	clear_value = DUNGEON_CLEAR_VALUE_BANDIT_CAMP
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/bandit_camp/mount_reavers = 1,
	)

/datum/dungeon_faction/bandit_camp/mount_reavers
	name = "mount reavers"
	faction_id = QUEST_FACTION_MOUNT_REAVER
	completion_pool = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/dungeon_unique = 1,
		/datum/dungeon_loot_batch/reiver_slurbows = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/returning = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel/returning = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/fifteen_stones = 1,
	)
