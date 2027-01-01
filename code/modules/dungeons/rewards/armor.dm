/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/artifact
	name = "helm of the warchief"
	max_integrity = ARMOR_INT_HELMET_HEAVY_STEEL
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, extra_desc = "This helmet has been specifically reinforced with bands of the best Grenzelhoftian steel.")

/obj/item/clothing/head/roguetown/helmet/skullcap/steel/artifact
	name = "wreath of Azurosa"
	desc = "Allegedly the wreath given to the first King of the Azurian, Eadri. The Azurosa seems to never wilt, and it also makes for a competent helmet."
	icon = 'icons/obj/items/donor_objects.dmi'
	mob_overlay_icon = 'icons/clothing/onmob/donor_clothes.dmi'
	icon_state = "azurosa_crown"
	item_state = "azurosa_crown"
	dynamic_hair_suffix = ""
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/clothing/head/roguetown/helmet/skullcap/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/artifact
	name = "legionnaire's mantle"
	max_integrity = ARMOR_INT_CHEST_PLATE_BRONZE + 200
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, extra_desc = "This suit of bronze plate seems thicker than usual, yet unusually flexible and feels just as light as a similar suit.")

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact
	name = "drakkynhide coat"
	desc = "A hardened leather coat made from drakkynhide, worked by a tailor and mage both. It is more durable than your usual coat."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + ARTIFACT_LIGHT_ARMOR_INTEGRITY
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/head/roguetown/headband/monk/artifact
	name = "headband of the master"
	desc = "A padded headband said to have been weaved in Lingyue, offering superior protection to a normal headband."
	max_integrity = ARMOR_INT_SIDE_STEEL + ARTIFACT_SIDE_ARMOR_INTEGRITY
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/clothing/head/roguetown/headband/monk/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/artifact
	name = "besilked padded gambeson"
	desc = "A padded gambeson weaved from only the most quality underdark spider silk, much more durable than a normal one."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + ARTIFACT_LIGHT_ARMOR_INTEGRITY
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/suit/roguetown/armor/plate/full/artifact
	name = "siegebow-proofed plate armor"
	desc = "This set of full plate armor bears the mark of two siegebow shot, to prove to its wearer that it can hold up against any and all assault."
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL + ARTIFACT_HEAVY_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/clothing/suit/roguetown/armor/plate/full/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/artifact
	name = "silk-reinforced coat of plates"
	desc = "The addition of a layer of silk to reinforce a normal coat of plates allows it to absorb blows and twist arrows that would otherwise go through it."
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE + ARMOR_INT_CHEST_PLATE_BRIGANDINE_WEIGHT_MODIFIER + ARTIFACT_HEAVY_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/suit/roguetown/armor/brigandine/light/artifact
	name = "reiver's lightweight brigandine"
	desc = "A lightweight brigandine, probably enchanted at arrowpoint by an enchanter held hostage by a reiver, made to resist more blows than usual."
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE - ARMOR_INT_CHEST_PLATE_BRIGANDINE_WEIGHT_MODIFIER + ARTIFACT_LIGHT_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/clothing/suit/roguetown/armor/brigandine/light/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/neck/roguetown/coif/heavypadding/artifact
	name = "spidersilk heavy padded coif"
	desc = "A heavy padded coif weaved with spidersilk for extra resilience and lighter weight."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + ARTIFACT_LIGHT_ARMOR_INTEGRITY
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PINK

/obj/item/clothing/neck/roguetown/coif/heavypadding/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/wrists/roguetown/bracers/cloth/monk/artifact
	name = "master monk's padded wrapping"
	desc = "Padded arm wrapping made from unknown textiles imported from east Psydonia for extra durability."
	max_integrity = ARMOR_INT_SIDE_STEEL + ARTIFACT_SIDE_ARMOR_INTEGRITY
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/clothing/wrists/roguetown/bracers/cloth/monk/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/gloves/roguetown/plate/artifact
	name = "gauntlets of the Azurian knight"
	desc = "A unique, glowing pair of plate gauntlets forged from the best Hagenwald steel. Engraved on the right: An image of a knight on horseback with an exaggerated middle finger flipping off what looks like a man with a sabre. Engraved on the left: A saiga stomping on what looks like a man with a sabre. On the wrists are engraved in Old Azurian: 'I HOLD', 'I HAVE DARED IT'."
	max_integrity = ARMOR_INT_SIDE_STEEL + ARTIFACT_SIDE_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/clothing/gloves/roguetown/plate/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/gloves/roguetown/knuckles/artifact
	name = "imported Gronnic knuckles"
	desc = "This pair of steel knuckles appears to have been forged in Grenzelhoft, and then imparted with motifs of the gods of the north. With this pair of knuckles, I shall pummel the heathens to death!"
	max_integrity = ARMOR_INT_SIDE_LEATHER + ARTIFACT_SIDE_ARMOR_INTEGRITY
	unarmed_bonus = 8 + ARTIFACT_1H_FORCE
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/clothing/gloves/roguetown/knuckles/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/artifact
	name = "assuredly self-shocking voltaic gauntlets"
	desc = "This great invention taps into some unknown horrid dimension to ensure you will NEVER need to recharge this with gears to shock someone. Once every minute and a half."
	max_integrity = ARMOR_INT_SIDE_BRONZE + ARTIFACT_SIDE_ARMOR_INTEGRITY
	accepted_power_source = null
	current_charge = 1
	misfire_chance = 0
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_YELLOW

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/artifact/charge_deduction(obj/O, mob/living/user, deduction)
	return

/obj/item/clothing/shoes/roguetown/boots/armor/artifact
	abstract_type = /obj/item/clothing/shoes/roguetown/boots/armor/artifact
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	var/built_in_enchantment

/obj/item/clothing/shoes/roguetown/boots/armor/artifact/ComponentInitialize()
	. = ..()
	if(built_in_enchantment)
		AddComponent(/datum/component/magic_item, new built_in_enchantment)
	AddComponent(/datum/component/artifact)

/obj/item/clothing/shoes/roguetown/boots/armor/artifact/nimbleness
	name = "plated boots of nimbleness"
	desc = "This pair of plated boots will make you as fast as a hungry venard pouncing on an unsuspecting adventurer!"
	max_integrity = ARMOR_INT_SIDE_STEEL + ARTIFACT_NIMBLE_BOOTS_INTEGRITY
	built_in_enchantment = /datum/magic_item/superior/featherstep/built_in
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/clothing/shoes/roguetown/boots/armor/artifact/bog_guard
	name = "plated boots of the bog guard"
	desc = "This pair of plated boots will make you immune to leeches and walk over kneestingers. Now, if only there's a reason to visit that wretched place."
	max_integrity = ARMOR_INT_SIDE_STEEL + ARTIFACT_SIDE_ARMOR_INTEGRITY
	built_in_enchantment = /datum/magic_item/dungeon/dendor/built_in
	artifact_glow = ARTIFACT_GLOW_GREEN

/obj/item/clothing/head/roguetown/helmet/heavy/knight/gold/king/artifact
	name = "helm of Judicael I"
	desc = "What is little known amongst Azurian history is that the second Duke of the House of Karhart went on a three-yil expedition with three other Grenzelhoftian Dukes and one great magnate of Etrusca, invading the coast of Aavnr to rid it of orcish sea raiders. That expedition ended within a decade as the holy warriors were unable to hold ground on distant shores, but the helmet worn and blessed from the day of Judicael remains a symbol of royal and sacred might."
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/clothing/head/roguetown/helmet/heavy/knight/gold/king/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/suit/roguetown/armor/brigandine/haraate/artifact
	name = "Tatenashi"
	desc = "A true warrior of Astrata needs no shield. Only a very thick brigandine."
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE + ARTIFACT_HEAVY_ARMOR_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD

/obj/item/clothing/suit/roguetown/armor/brigandine/haraate/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
