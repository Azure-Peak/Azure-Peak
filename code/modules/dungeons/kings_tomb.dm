/datum/dungeon/kings_tomb
	name = "Tomb of the Forgotten Exarch"
	area_types = list(/area/rogue/under/cave/kings_tomb)
	clear_value = DUNGEON_CLEAR_VALUE_KINGS_TOMB_MIN
	clear_value_max = DUNGEON_CLEAR_VALUE_KINGS_TOMB_MAX
	boss_guards = DUNGEON_FIGHT_GUARDS_KINGS_TOMB
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	layouts = list(
		/datum/map_template/dungeon_layout/kings_tomb = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/kings_tomb/undead = 1,
	)

/datum/dungeon_faction/kings_tomb/undead
	name = "undead"
	boss_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/forgotten_king = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/king_guard = 1,
		/mob/living/simple_animal/hostile/rogue/spectral = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
	)

/datum/map_template/dungeon_layout/kings_tomb
	name = "Tomb of the Forgotten Exarch"
	id = "dungeon_kings_tomb"
	mappath = "_maps/map_files/templates/dungeons/kings_tomb.dmm"
