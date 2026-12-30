/datum/dungeon/desert_pyramid
	name = "Tomb of the Ancient"
	area_types = list(/area/rogue/under/cave/desert_pyramid)
	threat_bands_cleared = DESERT_PYRAMID_THREAT_BANDS
	recommended_size = DESERT_PYRAMID_FELLOWSHIP_SIZE
	clear_value = DESERT_PYRAMID_CLEAR_VALUE_MIN
	clear_value_max = DESERT_PYRAMID_CLEAR_VALUE_MAX
	boss_guards = DESERT_PYRAMID_BOSS_GUARDS
	extra_bosses = list()
	guard_spot_share = DESERT_PYRAMID_GUARD_SPOT_SHARE
	lever_rooms = DESERT_PYRAMID_LEVER_ROOMS
	lever_room_loot = DESERT_PYRAMID_LEVER_ROOM_LOOT
	lever_room_guards = DESERT_PYRAMID_LEVER_ROOM_GUARDS
	stash_rooms = DESERT_PYRAMID_STASH_ROOMS
	stash_room_loot = DESERT_PYRAMID_STASH_ROOM_LOOT
	stash_room_guards = DESERT_PYRAMID_STASH_ROOM_GUARDS
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_LARGE
	layouts = list(
		/datum/map_template/dungeon_layout/desert_pyramid = 1,
	)
	fixed_boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/voiddragon/no_loot = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/ifrit/matriarch = 2,
	)
	occupying_factions = list(
		/datum/dungeon_faction/desert_pyramid/void_drake = 40,
		/datum/dungeon_faction/desert_beasts = 15,
		/datum/dungeon_faction/ranesheni_raiders = 15,
		/datum/dungeon_faction/rogue_grenzelhoftian = 10,
		/datum/dungeon_faction/rogue_kazengunese = 10,
		/datum/dungeon_faction/rogue_mages = 10,
	)

/datum/dungeon_faction/desert_pyramid/void_drake
	name = "the void drake"
	extra_boss_allowed = FALSE
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/rock = 3,
		/mob/living/carbon/human/species/skeleton/npc/easy = 2,
	)
	guard_types = list(
		/mob/living/carbon/human/species/skeleton/npc/mediumspread = 4,
		/mob/living/carbon/human/species/skeleton/npc/archer = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/skeleton/npc/dungeon/lich = 2,
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/skeleton/npc/mediumspread = 1,
		/mob/living/carbon/human/species/skeleton/npc/hard = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/clothing/ring/dragon_ring = 1,
	)

/datum/map_template/dungeon_layout/desert_pyramid
	name = "Tomb of the Ancient"
	id = "dungeon_desert_pyramid"
	mappath = "_maps/map_files/templates/dungeons/desert_pyramid.dmm"
