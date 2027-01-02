/datum/dungeon/goblin_fort
	name = "Goblin Fortress"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/under/cave/goblinfort)
	threat_bands_cleared = GOBLIN_FORT_THREAT_BANDS
	recommended_size = GOBLIN_FORT_FELLOWSHIP_SIZE
	clear_value = GOBLIN_FORT_CLEAR_VALUE
	boss_guards = GOBLIN_FORT_BOSS_GUARDS
	guard_spot_share = GOBLIN_FORT_GUARD_SPOT_SHARE
	stash_rooms = GOBLIN_FORT_STASH_ROOMS
	stash_room_loot = GOBLIN_FORT_STASH_ROOM_LOOT
	stash_room_guards = GOBLIN_FORT_STASH_ROOM_GUARDS
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/goblin_fort/hell_goblins = 40,
		/datum/dungeon_faction/dwarven_workshop/infernals = 20,
		/datum/dungeon_faction/drow = 15,
		/datum/dungeon_faction/rogue_aavnic = 10,
		/datum/dungeon_faction/orc_stronghold/orcs = 15,
	)

/datum/dungeon_faction/goblin_fort/hell_goblins
	name = "hell goblins"
	faction_id = QUEST_FACTION_HELL_GOBLIN
	boss_guard_types = list(
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 2,
		/mob/living/carbon/human/species/goblin/npc/archer/hell = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/goblin/npc/ambush/hell = 6,
		/mob/living/carbon/human/species/goblin/npc/archer/hell = 2,
		/mob/living/carbon/human/species/goblin/npc/slinger/hell = 1,
		/mob/living/carbon/human/species/goblin/npc/bomber/hell = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 1,
	)
	bomber_types = list(
		/mob/living/carbon/human/species/goblin/npc/bomber/hell = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/goblin/npc/large/hell = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/mace/goden/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/quiver/sling/artifact = 1,
	)
	utility_pool = list(
		/obj/item/nightsoil_pot = 1,
		/obj/item/goblin_horn = 1,
		/obj/item/dmusicbox/artifact = 1,
		/obj/item/storage/backpack/rogue/satchel/artifact = 1,
		/obj/item/storage/backpack/rogue/backpack/artifact = 1,
	)

/datum/dungeon_faction/goblin_fort/hell_goblins/goblin_led
	boss_types = list(
		/mob/living/carbon/human/species/goblin/npc/large/hell = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/goblin/npc/large/hell = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 1,
	)
