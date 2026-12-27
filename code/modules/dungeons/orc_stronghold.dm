/datum/dungeon/orc_stronghold
	name = "Orc Stronghold"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/orc_stronghold)
	clear_value = DUNGEON_CLEAR_VALUE_ORC_STRONGHOLD
	boss_guards = DUNGEON_FIGHT_GUARDS_ORC_STRONGHOLD
	ghost_boss_guards = DUNGEON_FIGHT_GHOST_GUARDS_ORC_STRONGHOLD
	extra_bosses = DUNGEON_FIGHT_EXTRA_BOSSES_ORC_STRONGHOLD
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/orc_stronghold/orcs = 60,
		/datum/dungeon_faction/orc_stronghold/gronn = 40,
	)

/datum/dungeon_faction/orc_stronghold/orcs
	name = "orcs"
	faction_id = QUEST_FACTION_ORC
	excluded_guard_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord,
		/mob/living/carbon/human/species/orc/npc/juggernaut,
	)
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/artifact = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/quiver/sling/artifact = 1,
	)

/datum/dungeon_faction/orc_stronghold/gronn
	name = "Gronnic raiders"
	faction_id = QUEST_FACTION_GRONNMAN
	completion_pool = list(
		/obj/item/rogueweapon/greataxe/steel/doublehead/artifact = 1,
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
	)

/obj/structure/winch/boss/orc_stronghold

/obj/structure/gate/boss/orc_stronghold
