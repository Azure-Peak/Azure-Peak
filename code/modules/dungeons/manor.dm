/datum/dungeon/manor
	name = "Mad Duke's Manor"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/dukecourt)
	guard_spot_budget = MANOR_GUARD_SPOT_BUDGET
	threat_bands_cleared = MANOR_THREAT_BANDS
	recommended_size = MANOR_FELLOWSHIP_SIZE
	clear_value = MANOR_CLEAR_VALUE
	boss_guards = MANOR_BOSS_GUARDS
	stash_rooms = MANOR_STASH_ROOMS
	stash_room_loot = MANOR_STASH_ROOM_LOOT
	stash_room_guards = MANOR_STASH_ROOM_GUARDS
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/manor/fallen_duke = 40,
		/datum/dungeon_faction/deserters = 20,
		/datum/dungeon_faction/rogue_routiers = 10,
		/datum/dungeon_faction/peasant_rebels = 15,
		/datum/dungeon_faction/rogue_grenzelhoftian = 15,
	)

/datum/dungeon_faction/manor/fallen_duke
	name = "the Fallen Duke"
	faction_id = QUEST_FACTION_LICH_DEADITE
	boss_types = list(
		/mob/living/carbon/human/species/skeleton/npc/fallenduke = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/skeleton/npc/hardspread = 2,
		/mob/living/carbon/human/species/skeleton/npc/archer = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/skeleton/npc/easy = 3,
		/mob/living/carbon/human/species/skeleton/npc/supereasy = 2,
		/mob/living/carbon/human/species/skeleton/npc/ambush = 1,
	)
	elite_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/undead = 2,
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/contraption/steelprosthetic/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
		/obj/item/rogueweapon/woodstaff/implement/grand/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
	)
	utility_pool = list(
		/obj/item/broom/artifact = 1,
	)
