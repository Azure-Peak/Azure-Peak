/datum/dungeon/dwarven_workshop
	name = "Ancient Dwarven Workshop"
	area_types = list(/area/rogue/under/cave/dwarven_workshop)
	threat_bands_cleared = DWARVEN_WORKSHOP_THREAT_BANDS
	recommended_size = DWARVEN_WORKSHOP_FELLOWSHIP_SIZE
	clear_value = DWARVEN_WORKSHOP_CLEAR_VALUE_MIN
	clear_value_max = DWARVEN_WORKSHOP_CLEAR_VALUE_MAX
	boss_guards = DWARVEN_WORKSHOP_BOSS_GUARDS
	stash_rooms = DWARVEN_WORKSHOP_STASH_ROOMS
	stash_room_loot = DWARVEN_WORKSHOP_STASH_ROOM_LOOT
	stash_room_guards = DWARVEN_WORKSHOP_STASH_ROOM_GUARDS
	mook_spot_budget = DWARVEN_WORKSHOP_MOOK_SPOT_BUDGET
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_SMALL
	layouts = list(
		/datum/map_template/dungeon_layout/dwarven_workshop = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/dwarven_workshop/infernals = 40,
		/datum/dungeon_faction/rogue_dwarves = 15,
		/datum/dungeon_faction/rogue_mages = 10,
		/datum/dungeon_faction/goblin_fort/hell_goblins = 15,
		/datum/dungeon_faction/drow = 10,
		/datum/dungeon_faction/rogue_kazengunese = 10,
	)

/datum/dungeon_faction/dwarven_workshop/infernals
	name = "infernals"
	extra_boss_allowed = FALSE
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/fiend = 1,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 1,
	)
	guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 3,
	)
	elite_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher = 1,
	)
	boss_guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 2,
	)
	completion_pool = list(
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/artifact = 1,
	)
	utility_pool = list(
		/obj/item/rogueweapon/hammer/steel/artifact = 1,
		/obj/machinery/anvil/artifact = 1,
		/obj/item/rogueweapon/pick/steel/artifact = 1,
		/obj/item/dmusicbox/artifact = 1,
	)

/datum/map_template/dungeon_layout/dwarven_workshop
	name = "Ancient Dwarven Workshop"
	id = "dungeon_dwarven_workshop"
	mappath = "_maps/map_files/templates/dungeons/dwarven_workshop.dmm"
