/datum/dungeon/old_temple
	name = "Old Temple of the Ten"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/mazedungeon)
	clear_value = DUNGEON_CLEAR_VALUE_OLD_TEMPLE_MIN
	clear_value_max = DUNGEON_CLEAR_VALUE_OLD_TEMPLE_MAX
	boss_guards = DUNGEON_FIGHT_GUARDS_OLD_TEMPLE
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/old_temple/orcs = 1,
	)

/datum/dungeon_faction/old_temple/orcs
	name = "orcs"
	faction_id = QUEST_FACTION_ORC
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon/broodmother = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/orc/npc/berserker = 1,
		/mob/living/carbon/human/species/orc/npc/marauder = 1,
		/mob/living/carbon/human/species/orc/npc/archer = 1,
	)
	completion_pool = list(
		/datum/dungeon_loot_batch/global_gear = 3,
		/obj/item/rogueweapon/woodstaff/implement/grand/artifact = 1,
	)
	valuables = list(
		/obj/effect/spawner/lootdrop/random_gem = 8,
		/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 6,
		/obj/effect/spawner/lootdrop/component_spawner/tier_2 = 4,
		/obj/effect/spawner/lootdrop/component_spawner/tier_3 = 3,
		/obj/effect/spawner/lootdrop/staff_spawner = 2,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 2,
		/obj/effect/spawner/lootdrop/silver_weapon_spawner = 1,
	)
