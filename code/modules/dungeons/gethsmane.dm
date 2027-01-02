/datum/dungeon/gethsmane
	name = "Gethsmane"
	threat_region = THREAT_REGION_AZURE_GROVE
	major = TRUE
	area_types = list(/area/rogue/under/cave/dungeon1/gethsmane)
	threat_bands_cleared = GETHSMANE_THREAT_BANDS
	recommended_size = GETHSMANE_FELLOWSHIP_SIZE
	clear_value = GETHSMANE_CLEAR_VALUE
	boss_guards = GETHSMANE_BOSS_GUARDS
	horde_boss_fight = TRUE
	ghost_boss_guards = GETHSMANE_GHOST_BOSS_GUARDS
	lever_rooms = GETHSMANE_LEVER_ROOMS
	lever_room_loot = GETHSMANE_LEVER_ROOM_LOOT
	lever_room_guards = GETHSMANE_LEVER_ROOM_GUARDS
	stash_rooms = GETHSMANE_STASH_ROOMS
	stash_room_loot = GETHSMANE_STASH_ROOM_LOOT
	stash_room_guards = GETHSMANE_STASH_ROOM_GUARDS
	occupying_factions = list(
		/datum/dungeon_faction/zizites/gethsmane = 40,
		/datum/dungeon_faction/deep_ones/brawler_led = 10,
		/datum/dungeon_faction/poachers = 10,
		/datum/dungeon_faction/tarichea_manor/deadites = 10,
		/datum/dungeon_faction/rogue_blackoaks = 10,
		/datum/dungeon_faction/rogue_ruma = 5,
		/datum/dungeon_faction/rogue_psydonites = 10,
		/datum/dungeon_faction/baothans = 5,
	)

/datum/dungeon_faction/deep_ones/brawler_led
	boss_types = list(
		/mob/living/carbon/human/species/deepone/arm/boss = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/deepone/arm/boss = 1,
	)

/datum/dungeon_faction/zizites/gethsmane
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/heretical_fiend_no_gear/zizo_cultist = 4,
		/mob/living/carbon/human/species/skeleton/npc/easy = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/bigrat/gethsmane = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/construct/metal/zizoconstruct/ambush = 3,
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo = 2,
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_heavy = 1,
	)
	valuables = list(
		/obj/effect/spawner/lootdrop/steel_weapon_spawner = 4,
		/obj/effect/spawner/lootdrop/heavy_armor_spawner = 3,
		/obj/effect/spawner/lootdrop/component_spawner/tier_2 = 3,
		/obj/effect/spawner/lootdrop/component_spawner/tier_3 = 2,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 2,
		/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 4,
		/obj/effect/spawner/lootdrop/random_gem = 3,
	)
