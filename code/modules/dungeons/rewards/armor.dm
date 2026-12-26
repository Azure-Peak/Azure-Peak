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

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/drakkynhide
	name = "drakkynhide coat"
	desc = "A hardened leather coat made from drakkynhide, worked by a tailor and mage both. It is more durable than your usual coat."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + DUNGEON_UNIQUE_LIGHT_ARMOR_INTEGRITY
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/drakkynhide/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/head/roguetown/headband/monk/master
	name = "headband of the master"
	desc = "A padded headband said to have been weaved in Lingyue, offering superior protection to a normal headband."
	max_integrity = ARMOR_INT_SIDE_STEEL + DUNGEON_UNIQUE_SIDE_ARMOR_INTEGRITY
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/head/roguetown/headband/monk/master/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/besilked
	name = "besilked padded gambeson"
	desc = "A padded gambeson weaved from only the most quality underdark spider silk, much more durable than a normal one."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + DUNGEON_UNIQUE_LIGHT_ARMOR_INTEGRITY
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/besilked/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/suit/roguetown/armor/plate/full/siegebow_proofed
	name = "siegebow-proofed plate armor"
	desc = "This set of full plate armor bears the mark of two siegebow shot, to prove to its wearer that it can hold up against any and all assault."
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL + DUNGEON_UNIQUE_HEAVY_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/suit/roguetown/armor/plate/full/siegebow_proofed/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/silk_reinforced
	name = "silk-reinforced coat of plates"
	desc = "The addition of a layer of silk to reinforce a normal coat of plates allows it to absorb blows and twist arrows that would otherwise go through it."
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE + ARMOR_INT_CHEST_PLATE_BRIGANDINE_WEIGHT_MODIFIER + DUNGEON_UNIQUE_HEAVY_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/silk_reinforced/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/suit/roguetown/armor/brigandine/light/reiver
	name = "reiver's lightweight brigandine"
	desc = "A lightweight brigandine, probably enchanted at arrowpoint by an enchanter held hostage by a reiver, made to resist more blows than usual."
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE - ARMOR_INT_CHEST_PLATE_BRIGANDINE_WEIGHT_MODIFIER + DUNGEON_UNIQUE_LIGHT_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/suit/roguetown/armor/brigandine/light/reiver/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/neck/roguetown/coif/heavypadding/spidersilk
	name = "spidersilk heavy padded coif"
	desc = "A heavy padded coif weaved with spidersilk for extra resilience and lighter weight."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + DUNGEON_UNIQUE_LIGHT_ARMOR_INTEGRITY
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/neck/roguetown/coif/heavypadding/spidersilk/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/wrists/roguetown/bracers/cloth/monk/master
	name = "master monk's padded wrapping"
	desc = "Padded arm wrapping made from unknown textiles imported from east Psydonia for extra durability."
	max_integrity = ARMOR_INT_SIDE_STEEL + DUNGEON_UNIQUE_SIDE_ARMOR_INTEGRITY
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/wrists/roguetown/bracers/cloth/monk/master/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/gloves/roguetown/plate/azurian_knight
	name = "gauntlets of the Azurian knight"
	desc = "A unique, glowing pair of plate gauntlets forged from the best Hagenwald steel. Engraved on the right: An image of a knight on horseback with an exaggerated middle finger flipping off what looks like a man with a sabre. Engraved on the left: A saiga stomping on what looks like a man with a sabre. On the wrists are engraved in Old Azurian: 'I HOLD', 'I HAVE DARED IT'."
	max_integrity = ARMOR_INT_SIDE_STEEL + DUNGEON_UNIQUE_SIDE_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/gloves/roguetown/plate/azurian_knight/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")
