/datum/dungeon/besieged_castle
	name = "Besieged Castle"
	area_types = list(/area/rogue/under/cave/besieged_castle)
	clear_value = DUNGEON_CLEAR_VALUE_BESIEGED_CASTLE_MIN
	clear_value_max = DUNGEON_CLEAR_VALUE_BESIEGED_CASTLE_MAX
	artifact_rolls = DUNGEON_ARTIFACT_ROLLS_BESIEGED_CASTLE
	global_gear_chance = DUNGEON_GLOBAL_GEAR_CHANCE_BESIEGED_CASTLE
	boss_guards = DUNGEON_FIGHT_GUARDS_BESIEGED_CASTLE
	ghost_boss_guards = DUNGEON_FIGHT_GHOST_GUARDS_BESIEGED_CASTLE
	extra_bosses = DUNGEON_FIGHT_EXTRA_BOSSES_BESIEGED_CASTLE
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
	boss_guard_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo = 2,
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_heavy = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
	)

/datum/map_template/dungeon_layout/besieged_castle
	name = "Besieged Castle"
	id = "dungeon_besieged_castle"
	mappath = "_maps/map_files/templates/dungeons/besieged_castle.dmm"
