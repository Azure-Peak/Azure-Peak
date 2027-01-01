/datum/dungeon/tarichea_manor
	name = "Tarichean Manor"
	threat_region = THREAT_REGION_MOUNT_DECAP
	major = TRUE
	area_types = list(/area/rogue/under/cave/taricheamanor)
	guard_spot_budget = TARICHEA_MANOR_GUARD_SPOT_BUDGET
	threat_bands_cleared = TARICHEA_MANOR_THREAT_BANDS
	recommended_size = TARICHEA_MANOR_FELLOWSHIP_SIZE
	clear_value = TARICHEA_MANOR_CLEAR_VALUE
	boss_guards = TARICHEA_MANOR_BOSS_GUARDS
	horde_boss_fight = TRUE
	ghost_boss_guards = TARICHEA_MANOR_GHOST_BOSS_GUARDS
	lever_rooms = TARICHEA_MANOR_LEVER_ROOMS
	lever_room_loot = TARICHEA_MANOR_LEVER_ROOM_LOOT
	lever_room_guards = TARICHEA_MANOR_LEVER_ROOM_GUARDS
	stash_rooms = TARICHEA_MANOR_STASH_ROOMS
	stash_room_loot = TARICHEA_MANOR_STASH_ROOM_LOOT
	stash_room_guards = TARICHEA_MANOR_STASH_ROOM_GUARDS
	occupying_factions = list(
		/datum/dungeon_faction/tarichea_manor/deadites = 40,
		/datum/dungeon_faction/drow = 15,
		/datum/dungeon_faction/baothans = 20,
		/datum/dungeon_faction/rogue_aavnic = 15,
		/datum/dungeon_faction/rogue_psydonites = 10,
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
	mook_types = list(
		/mob/living/carbon/human/species/skeleton/npc/easy = 3,
		/mob/living/carbon/human/species/skeleton/npc/supereasy = 2,
		/mob/living/carbon/human/species/skeleton/npc/ambush = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/undead = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact = 1,
	)
	utility_pool = list(
		/obj/item/broom/artifact = 1,
	)
