/datum/dungeon/old_temple
	name = "Old Temple of the Ten"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/mazedungeon)
	threat_bands_cleared = OLD_TEMPLE_THREAT_BANDS
	recommended_size = OLD_TEMPLE_FELLOWSHIP_SIZE
	clear_value = OLD_TEMPLE_CLEAR_VALUE_MIN
	clear_value_max = OLD_TEMPLE_CLEAR_VALUE_MAX
	boss_guards = OLD_TEMPLE_BOSS_GUARDS
	stash_rooms = OLD_TEMPLE_STASH_ROOMS
	stash_room_loot = OLD_TEMPLE_STASH_ROOM_LOOT
	stash_room_guards = OLD_TEMPLE_STASH_ROOM_GUARDS
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/old_temple/orcs = 40,
		/datum/dungeon_faction/rogue_ruma = 15,
		/datum/dungeon_faction/rogue_blackoaks = 15,
		/datum/dungeon_faction/fae = 20,
		/datum/dungeon_faction/freebooters = 10,
	)

/datum/dungeon_faction/old_temple/orcs
	family = "orcs"
	name = "orcs"
	extra_boss_allowed = FALSE
	faction_id = QUEST_FACTION_ORC
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon/broodmother = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/orc/npc/berserker = 1,
		/mob/living/carbon/human/species/orc/npc/marauder = 1,
		/mob/living/carbon/human/species/orc/npc/archer = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/goblin/npc/ambush/cave = 3,
		/mob/living/carbon/human/species/goblin/npc/ambush = 2,
		/mob/living/carbon/human/species/goblin/npc/ambush/sea = 1,
		/mob/living/carbon/human/species/goblin/npc/archer = 2,
		/mob/living/carbon/human/species/goblin/npc/slinger = 1,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 1,
	)
	bomber_types = list(
		/mob/living/carbon/human/species/goblin/npc/bomber = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord = 2,
		/mob/living/carbon/human/species/orc/npc/juggernaut = 2,
		/mob/living/carbon/human/species/goblin/npc/large = 1,
	)
	completion_pool = list(
		/datum/dungeon_loot_batch/global_gear = 3,
		/obj/item/rogueweapon/woodstaff/implement/grand/artifact = 1,
	)
	utility_pool = list(
		/obj/structure/handcart/artifact = 1,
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
