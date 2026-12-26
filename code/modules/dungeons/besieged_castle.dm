/datum/dungeon/besieged_castle
	name = "Besieged Castle"
	area_types = list(/area/rogue/under/cave/besieged_castle)
	min_party = DUNGEON_MIN_PARTY_BESIEGED_CASTLE
	clear_value = DUNGEON_CLEAR_VALUE_BESIEGED_CASTLE_MIN
	clear_value_max = DUNGEON_CLEAR_VALUE_BESIEGED_CASTLE_MAX
	threat_bands_cleared = DUNGEON_CLEAR_THREAT_BANDS_BESIEGED_CASTLE
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	layouts = list(
		/datum/map_template/dungeon_layout/besieged_castle = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/besieged_castle/undead = 1,
	)

/datum/dungeon_faction/besieged_castle/undead
	name = "undead"
	faction_id = QUEST_FACTION_LICH_DEADITE
	boss_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_pyromancer = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/exarch = 1,
		/obj/item/rogueweapon/greatsword/grenz/champion = 1,
		/obj/item/rogueweapon/halberd/champion = 1,
		/obj/item/rogueweapon/mace/maul/grand/siege_hammer = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/fifteen_stones = 1,
	)

/datum/map_template/dungeon_layout/besieged_castle
	name = "Besieged Castle"
	id = "dungeon_besieged_castle"
	mappath = "_maps/map_files/templates/dungeons/besieged_castle.dmm"
