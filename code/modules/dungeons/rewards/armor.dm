/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/dungeon_unique
	name = "helm of the warchief"
	max_integrity = ARMOR_INT_HELMET_HEAVY_STEEL
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", extra_desc = "This helmet has been specifically reinforced with bands of the best Grenzelhoftian steel.")

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/dungeon_unique
	name = "legionnaire's mantle"
	max_integrity = ARMOR_INT_CHEST_PLATE_BRONZE + 200
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", extra_desc = "This suit of bronze plate seems thicker than usual, yet unusually flexible and feels just as light as a similar suit.")
