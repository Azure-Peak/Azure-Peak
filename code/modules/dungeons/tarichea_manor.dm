/datum/dungeon/tarichea_manor
	name = "Tarichean Manor"
	threat_region = THREAT_REGION_MOUNT_DECAP
	major = TRUE
	area_types = list(/area/rogue/under/cave/taricheamanor)
	clear_value = DUNGEON_CLEAR_VALUE_TARICHEA_MANOR
	boss_guards = DUNGEON_FIGHT_GUARDS_TARICHEA_MANOR
	ghost_boss_guards = DUNGEON_FIGHT_GHOST_GUARDS_TARICHEA_MANOR
	occupying_factions = list(
		/datum/dungeon_faction/tarichea_manor/deadites = 1,
	)

/datum/dungeon_faction/tarichea_manor/deadites
	name = "Tarichean deadites"
	faction_id = QUEST_FACTION_TARICHEA_DEADITE
	boss_types = list(
		/mob/living/carbon/human/species/skeleton/npc/notorious/ancient_knight = 1,
	)
	valuables = list(
		/obj/effect/spawner/lootdrop/ancient_equipment_spawner = 5,
		/obj/effect/spawner/lootdrop/silver_weapon_spawner = 1,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 1,
		/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 2,
		/obj/effect/spawner/lootdrop/random_gem = 2,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact = 1,
	)
