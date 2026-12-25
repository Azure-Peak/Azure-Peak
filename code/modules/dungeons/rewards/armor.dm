/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/dungeon_unique
	name = "Carrion"
	desc = "A rugged leather helmet reinforced with bands of iron and crowned by the front half of a weathered skull. Time has stripped away any clue as to the creature it once belonged to, though its hollow gaze remains unsettlingly intact.\
			</br>It feels like it could take a few more hits."
	max_integrity = ARMOR_INT_HELMET_HEAVY_STEEL
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/dungeon_unique
	name = "Fortress"
	desc = "Heavy and cumbersome, this enduring suit of bronze plate grants its wearer the resilience of heroes long past. Woe to those who shatter themselves against you, immovable bulwark. Stand firm and valiant. Never yield your back to the enemy, and let the innocent find refuge at your side.\
			</br> It feels like it could take a few more hits."
	max_integrity = ARMOR_INT_CHEST_PLATE_BRONZE + 200
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")
