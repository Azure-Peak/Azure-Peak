/datum/dungeon/bandit_camp
	name = "Mount Reavers Bandit Camp"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(
		/area/rogue/outdoors/mountains/decap/banditcamp,
		/area/rogue/indoors/shelter/mountains/decap/banditcamp,
		/area/rogue/under/cave/minotaurcave,
	)
	threat_bands_cleared = BANDIT_CAMP_THREAT_BANDS
	recommended_size = BANDIT_CAMP_FELLOWSHIP_SIZE
	clear_value = BANDIT_CAMP_CLEAR_VALUE
	boss_guards = BANDIT_CAMP_BOSS_GUARDS
	stash_rooms = BANDIT_CAMP_STASH_ROOMS
	stash_room_loot = BANDIT_CAMP_STASH_ROOM_LOOT
	stash_room_guards = BANDIT_CAMP_STASH_ROOM_GUARDS
	guard_spot_budget = BANDIT_CAMP_GUARD_SPOT_BUDGET
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/bandit_camp/mount_reavers = 40,
		/datum/dungeon_faction/deserters = 10,
		/datum/dungeon_faction/rogue_etruscans = 10,
		/datum/dungeon_faction/orc_stronghold/gronn = 10,
		/datum/dungeon_faction/poachers = 10,
		/datum/dungeon_faction/rogue_azurcaephans = 10,
		/datum/dungeon_faction/rogue_aavnic = 10,
	)

/datum/dungeon_faction/bandit_camp/mount_reavers
	name = "mount reavers"
	faction_id = QUEST_FACTION_MOUNT_REAVER
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/militia/deserter = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/sharpshooter = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/champion = 1,
	)
	completion_pool = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/datum/dungeon_loot_batch/reiver_slurbows = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/artifact = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
	)
	utility_pool = list(
		/obj/item/storage/backpack/rogue/satchel/artifact = 1,
		/obj/item/grapplinghook/artifact = 1,
		/obj/item/twstrap/bombstrap/artifact/smoke = 1,
	)
