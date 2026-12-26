/datum/dungeon/gundu_zirak
	name = "Gundu Zirak"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/outdoors/mountains/decap/gunduzirak)
	clear_value = DUNGEON_CLEAR_VALUE_GUNDU_ZIRAK
	guaranteed_valuable = /obj/effect/spawner/lootdrop/blacksteel_ingot
	guaranteed_valuable_min = GUNDU_BLACKSTEEL_MIN
	guaranteed_valuable_max = GUNDU_BLACKSTEEL_MAX
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/gundu_zirak/baroness = 1,
	)

/datum/dungeon_faction/gundu_zirak/baroness
	name = "the Baroness"
	boss_types = list(
		/mob/living/simple_animal/hostile/boss/baroness = 1,
	)
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/dungeon_unique = 1,
		/obj/item/rogueweapon/pick/militia/steel/warpick/dungeon_unique = 1,
		/obj/item/rogueweapon/shield/tower/metal/dwarf/dungeon_unique = 1,
		/obj/item/rogueweapon/stoneaxe/battle/hornwulf/aspirant = 1,
		/obj/item/dmusicbox = 1,
	)
