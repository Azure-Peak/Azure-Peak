/datum/dungeon/goblin_fort
	name = "Goblin Fortress"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/under/cave/goblinfort)
	clear_value = DUNGEON_CLEAR_VALUE_GOBLIN_FORT
	boss_guards = DUNGEON_FIGHT_GUARDS_GOBLIN_FORT
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/goblin_fort/hell_goblins = 1,
	)

/datum/dungeon_faction/goblin_fort/hell_goblins
	name = "hell goblins"
	faction_id = QUEST_FACTION_HELL_GOBLIN
	boss_guard_types = list(
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 2,
		/mob/living/carbon/human/species/goblin/npc/archer/hell = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/mace/goden/artifact = 1,
		/obj/item/goblin_horn = 1,
		/obj/item/nightsoil_pot = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/quiver/sling/artifact = 1,
		/obj/item/dmusicbox = 1,
	)
