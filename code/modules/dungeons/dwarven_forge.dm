/datum/dungeon/dwarven_forge
	name = "Ancient Dwarven Forge"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/outdoors/mountains/decap/minotaurfort)
	threat_bands_cleared = DWARVEN_FORGE_THREAT_BANDS
	recommended_size = DWARVEN_FORGE_FELLOWSHIP_SIZE
	clear_value = DWARVEN_FORGE_CLEAR_VALUE
	boss_guards = DWARVEN_FORGE_BOSS_GUARDS
	stash_rooms = DWARVEN_FORGE_STASH_ROOMS
	stash_room_loot = DWARVEN_FORGE_STASH_ROOM_LOOT
	stash_room_guards = DWARVEN_FORGE_STASH_ROOM_GUARDS
	occupying_factions = list(
		/datum/dungeon_faction/dwarven_forge/minotaurs = 50,
		/datum/dungeon_faction/melted_foundry/deadites = 25,
		/datum/dungeon_faction/rogue_dwarves = 25,
	)

/datum/dungeon_faction/dwarven_forge/minotaurs
	name = "minotaurs"
	extra_boss_allowed = FALSE
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/boss = 1,
	)
	guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/female = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/wounded = 2,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/wounded = 1,
	)
	elite_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/female = 1,
	)
	completion_pool = list(
		/obj/structure/haybale/artifact = 1,
		/obj/item/rogueweapon/greataxe/steel/doublehead/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
	)
