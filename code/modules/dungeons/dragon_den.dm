/datum/dungeon/dragon_den
	name = "Den of Dragons"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/under/cave/dragonden)
	clear_value = DUNGEON_CLEAR_VALUE_DRAGON_DEN
	occupying_factions = list(
		/datum/dungeon_faction/dragon_den/broodmother = 1,
	)

/datum/dungeon_faction/dragon_den/broodmother
	name = "the Broodmother"
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon/broodmother = 1,
	)
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/drakkynhide = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/siegebow_proofed = 1,
		/obj/item/rogueweapon/greatsword/grenz/champion = 1,
		/obj/item/rogueweapon/mace/maul/grand/siege_hammer = 1,
	)
