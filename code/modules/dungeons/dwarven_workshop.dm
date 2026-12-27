/datum/dungeon/dwarven_workshop
	name = "Ancient Dwarven Workshop"
	area_types = list(/area/rogue/under/cave/dwarven_workshop)
	clear_value = DWARVEN_WORKSHOP_CLEAR_VALUE_MIN
	clear_value_max = DWARVEN_WORKSHOP_CLEAR_VALUE_MAX
	boss_guards = DWARVEN_WORKSHOP_BOSS_GUARDS
	stash_rooms = DWARVEN_WORKSHOP_STASH_ROOMS
	stash_room_loot = DWARVEN_WORKSHOP_STASH_ROOM_LOOT
	stash_room_guards = DWARVEN_WORKSHOP_STASH_ROOM_GUARDS
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	layouts = list(
		/datum/map_template/dungeon_layout/dwarven_workshop = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/dwarven_workshop/infernals = 1,
	)

/datum/dungeon_faction/dwarven_workshop/infernals
	name = "infernals"
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/fiend = 1,
	)
	boss_guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 2,
	)
	completion_pool = list(
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
	)

/datum/map_template/dungeon_layout/dwarven_workshop
	name = "Ancient Dwarven Workshop"
	id = "dungeon_dwarven_workshop"
	mappath = "_maps/map_files/templates/dungeons/dwarven_workshop.dmm"
