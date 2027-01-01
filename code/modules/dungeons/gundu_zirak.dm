/datum/dungeon/gundu_zirak
	name = "Gundu Zirak"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/outdoors/mountains/decap/gunduzirak)
	threat_bands_cleared = GUNDU_ZIRAK_THREAT_BANDS
	recommended_size = GUNDU_ZIRAK_FELLOWSHIP_SIZE
	clear_value = GUNDU_ZIRAK_CLEAR_VALUE
	artifact_rolls = GUNDU_ZIRAK_ARTIFACT_ROLLS
	boss_guards = GUNDU_ZIRAK_BOSS_GUARDS
	stash_rooms = GUNDU_ZIRAK_STASH_ROOMS
	stash_room_loot = GUNDU_ZIRAK_STASH_ROOM_LOOT
	stash_room_guards = GUNDU_ZIRAK_STASH_ROOM_GUARDS
	guaranteed_valuable = /obj/effect/spawner/lootdrop/blacksteel_ingot
	guaranteed_valuable_min = GUNDU_ZIRAK_BLACKSTEEL_MIN
	guaranteed_valuable_max = GUNDU_ZIRAK_BLACKSTEEL_MAX
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/gundu_zirak/baroness = 1,
	)

/datum/dungeon_faction/gundu_zirak/baroness
	name = "the Baroness"
	boss_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/baroness = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush = 3,
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush = 4,
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/artifact = 1,
		/obj/item/rogueweapon/pick/militia/steel/warpick/artifact = 1,
		/obj/item/rogueweapon/shield/tower/metal/dwarf/artifact = 1,
		/obj/item/rogueweapon/stoneaxe/battle/hornwulf/artifact = 1,
		/obj/item/dmusicbox = 1,
	)
	utility_pool = list(
		/obj/item/rogueweapon/hammer/steel/artifact = 1,
		/obj/machinery/anvil/artifact = 1,
		/obj/item/rogueweapon/pick/steel/artifact = 1,
		/obj/item/dmusicbox/artifact = 1,
	)
