/datum/dungeon/manor
	name = "Mad Duke's Manor"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/dukecourt)
	clear_value = DUNGEON_CLEAR_VALUE_MANOR
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/manor/fallen_duke = 1,
	)

/datum/dungeon_faction/manor/fallen_duke
	name = "the Fallen Duke"
	faction_id = QUEST_FACTION_LICH_DEADITE
	boss_types = list(
		/mob/living/carbon/human/species/skeleton/npc/fallenduke = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/contraption/steelprosthetic/sword_arm = 1,
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/exarch = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/gross = 1,
		/obj/item/rogueweapon/woodstaff/implement/grand/melee_magi = 1,
		/obj/item/rogueweapon/greatsword/grenz/champion = 1,
	)
