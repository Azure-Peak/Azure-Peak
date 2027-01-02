/datum/dungeon/besieged_castle
	name = "Besieged Castle"
	area_types = list(/area/rogue/under/cave/besieged_castle)
	guard_spot_budget = BESIEGED_CASTLE_GUARD_SPOT_BUDGET
	clear_value = BESIEGED_CASTLE_CLEAR_VALUE_MIN
	clear_value_max = BESIEGED_CASTLE_CLEAR_VALUE_MAX
	artifact_rolls = BESIEGED_CASTLE_ARTIFACT_ROLLS
	global_gear_chance = BESIEGED_CASTLE_GLOBAL_GEAR_CHANCE
	boss_guards = BESIEGED_CASTLE_BOSS_GUARDS
	ghost_boss_guards = BESIEGED_CASTLE_GHOST_BOSS_GUARDS
	lever_rooms = BESIEGED_CASTLE_LEVER_ROOMS
	lever_room_loot = BESIEGED_CASTLE_LEVER_ROOM_LOOT
	lever_room_guards = BESIEGED_CASTLE_LEVER_ROOM_GUARDS
	stash_rooms = BESIEGED_CASTLE_STASH_ROOMS
	stash_room_loot = BESIEGED_CASTLE_STASH_ROOM_LOOT
	stash_room_guards = BESIEGED_CASTLE_STASH_ROOM_GUARDS
	threat_bands_cleared = BESIEGED_CASTLE_THREAT_BANDS
	recommended_size = BESIEGED_CASTLE_FELLOWSHIP_SIZE
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_LARGE
	layouts = list(
		/datum/map_template/dungeon_layout/besieged_castle = 1,
	)
	occupying_factions = list(
		list(/datum/dungeon_faction/besieged_castle/undead, /datum/dungeon_faction/orc_stronghold/orcs) = 40,
		list(/datum/dungeon_faction/zizites, /datum/dungeon_faction/deserters) = 15,
		list(/datum/dungeon_faction/besieged_castle/undead, /datum/dungeon_faction/orc_stronghold/gronn) = 15,
		list(/datum/dungeon_faction/rogue_kazengunese, /datum/dungeon_faction/rogue_ruma) = 15,
		list(/datum/dungeon_faction/rogue_routiers, /datum/dungeon_faction/rogue_grenzelhoftian) = 15,
	)

/datum/dungeon_faction/besieged_castle/undead
	family = "castle_undead"
	name = "undead"
	faction_id = QUEST_FACTION_LICH_DEADITE
	boss_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_pyromancer = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/skeleton/npc/hard = 1,
		/mob/living/carbon/human/species/skeleton/npc/hardspread = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/skeleton/npc/easy = 3,
		/mob/living/carbon/human/species/skeleton/npc/supereasy = 2,
		/mob/living/carbon/human/species/skeleton/npc/ambush = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo = 3,
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_heavy = 1,
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 2,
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
