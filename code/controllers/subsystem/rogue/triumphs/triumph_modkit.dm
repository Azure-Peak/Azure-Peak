// Mirror to donator_fluff_items.dm, and handler of all non-donator-locked goodies.

// Modkits work off the same principle as the old Citadel/F13 modkit donator system. TL;DR - click the assigned modkit to the object type's parent, it'll change it into the child. Modkits, aka enchanting kits, are what you get.
// In essence, this allows for someone to reskin a certain piece of equipment to whatever they see fit. Generally restricted to either Donator- or Triumph-centric items.|

// Two things to note;
	// Weapon-specific morphing elixirs are available under "enchantingkit/weapon". Make sure the resulting item(s) has "rogueweapon/example/[X]" as its path, or else the reskinning code'll screw up.
	// Non-weapon-specific mrphing elixirs with multiple target items should be sorted by the amount of subpaths they have, from highest to lowest, to avoid unintended overwrites.
		// I.E - "sword/long/exe/cloth" should be placed above "sword/long/exe", "sword/long/exe" should be placed above "sword/long", and so forth.

/obj/item/enchantingkit/triumph_armorkit
	name = "'Valorian Steel Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can restore the original appearance of a Steel Cuirass, a Steel Halfplate, a set of Steel Plate Armor, or a set of Fluted Plate Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/legacy,
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted			= /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/legacy,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/legacy,
		/obj/item/clothing/suit/roguetown/armor/plate/full					= /obj/item/clothing/suit/roguetown/armor/plate/full/legacy,
		/obj/item/clothing/suit/roguetown/armor/plate							= /obj/item/clothing/suit/roguetown/armor/plate/legacy
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_iron
	name = "'Valorian Iron Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can restore the original appearance of an Iron Breastplate, an Iron Halfplate, or a set of Iron Plate Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron			= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/legacy,
		/obj/item/clothing/suit/roguetown/armor/plate/full/iron					= /obj/item/clothing/suit/roguetown/armor/plate/full/iron/legacy,
		/obj/item/clothing/suit/roguetown/armor/plate/iron					= /obj/item/clothing/suit/roguetown/armor/plate/iron/legacy
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_slimmedsteel
	name = "'Slimfitted Steel Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can alter the appearance of a set of a Steel Halfplate, a Fluted Halfplate, a set of Steel Plate armor, or a set of Fluted Plate Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted			= /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/full					= /obj/item/clothing/suit/roguetown/armor/plate/full/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/fluted				= /obj/item/clothing/suit/roguetown/armor/plate/fluted/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate							= /obj/item/clothing/suit/roguetown/armor/plate/triumph_slim
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_heavybrig
	name = "'Brigandine with Plate' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can alter the appearance of a set of a Steel Coat of Plates."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/brigandine/heavy = /obj/item/clothing/suit/roguetown/armor/brigandine/heavy/triumph
	)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_drow
	name = "'Drowcraft Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a set of Hardened Leather Armor, or a set of Studded Leather Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy		= /obj/item/clothing/suit/roguetown/armor/leather/heavy/shadowvest,
		/obj/item/clothing/suit/roguetown/armor/leather/studded		= /obj/item/clothing/suit/roguetown/armor/leather/heavy/shadowvest
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_axe
	name = "'Valorian Axe' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Axe, or an Iron Hatchet."
	target_items = list(
		/obj/item/rogueweapon/stoneaxe/handaxe							= /obj/item/rogueweapon/stoneaxe/handaxe/triumph,
		/obj/item/rogueweapon/stoneaxe/woodcut								= /obj/item/rogueweapon/stoneaxe/woodcut/triumph
		)
	result_item = null
	custom_name = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_axedouble
	name = "'Doublehead' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Axe, a Bronze Axe, a Steel Axe, a Battle Axe, a Silver War Axe, a Psydonic War Axe, or a Blacksteel Axe."
	target_items = list(
		/obj/item/rogueweapon/stoneaxe/woodcut/steel					= /obj/item/rogueweapon/stoneaxe/woodcut/steel/triumph,
		/obj/item/rogueweapon/stoneaxe/woodcut/bronze					= /obj/item/rogueweapon/stoneaxe/woodcut/bronze/triumph,
		/obj/item/rogueweapon/stoneaxe/woodcut/silver					= /obj/item/rogueweapon/stoneaxe/woodcut/silver/triumph,
		/obj/item/rogueweapon/stoneaxe/battle/blacksteel				= /obj/item/rogueweapon/stoneaxe/battle/blacksteel/triumph,
		/obj/item/rogueweapon/stoneaxe/battle/psyaxe					= /obj/item/rogueweapon/stoneaxe/battle/psyaxe/triumph,
		/obj/item/rogueweapon/stoneaxe/battle								= /obj/item/rogueweapon/stoneaxe/battle/triumph,
		/obj/item/rogueweapon/stoneaxe/woodcut							= /obj/item/rogueweapon/stoneaxe/woodcut/triumph_doublehead
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_fancymace
	name = "'Rungu-Shishpar' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Mace, an Iron Warhammer, a Steel Mace, a Steel Warhammer, or a Silver Mace."
	target_items = list(
		/obj/item/rogueweapon/mace/warhammer/steel				= /obj/item/rogueweapon/mace/warhammer/steel/shishpar,
		/obj/item/rogueweapon/mace/warhammer					= /obj/item/rogueweapon/mace/warhammer/shishpar,
		/obj/item/rogueweapon/mace/steel/silver					= /obj/item/rogueweapon/mace/steel/silver/rungu,
		/obj/item/rogueweapon/mace/steel						= /obj/item/rogueweapon/mace/steel/rungu,
		/obj/item/rogueweapon/mace								= /obj/item/rogueweapon/mace/rungu
		)
	result_item = null

/obj/item/enchantingkit/triumph_weaponkit_kris
	name = "'Kris' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Bauernwehr, a Combat Knife, an Iron Dagger, or a Steel Dagger."
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel			= /obj/item/rogueweapon/huntingknife/idagger/steel/kris,
		/obj/item/rogueweapon/huntingknife/idagger					= /obj/item/rogueweapon/huntingknife/idagger/kris,
		/obj/item/rogueweapon/huntingknife/combat/iron				= /obj/item/rogueweapon/huntingknife/combat/iron/kris,
		/obj/item/rogueweapon/huntingknife/combat					= /obj/item/rogueweapon/huntingknife/combat/kris
		)
	result_item = null

/obj/item/enchantingkit/triumph_weaponkit_njora
	name = "'Njora' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Dagger, an Iron Dagger, a Hunting Knife, or a Combat Knife."
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel				= /obj/item/rogueweapon/huntingknife/idagger/steel/njora,
		/obj/item/rogueweapon/huntingknife/idagger						= /obj/item/rogueweapon/huntingknife/idagger/njora,
		/obj/item/rogueweapon/huntingknife/combat						= /obj/item/rogueweapon/huntingknife/combat/njora,
		/obj/item/rogueweapon/huntingknife								= /obj/item/rogueweapon/huntingknife/njora
		)
	result_item = null

/obj/item/enchantingkit/triumph_weaponkit_whip
	name = "'Alloytip' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Whip, a Bronze whip, a Silver Whip, or a Blacksteel Whip."
	target_items = list(
		/obj/item/rogueweapon/whip/silver				= /obj/item/rogueweapon/whip/silver/triumph,
		/obj/item/rogueweapon/whip/bronze				= /obj/item/rogueweapon/whip/bronze/triumph,
		/obj/item/rogueweapon/whip/blacksteel			= /obj/item/rogueweapon/whip/blacksteel/triumph,
		/obj/item/rogueweapon/whip						= /obj/item/rogueweapon/whip/triumph
		)
	result_item = null

/obj/item/enchantingkit/triumph_weaponkit_urumi
	name = "'Urumi' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Whip, a Bronze whip, a Silver Whip, or a Blacksteel Whip."
	target_items = list(
		/obj/item/rogueweapon/whip/silver				= /obj/item/rogueweapon/whip/silver/urumi,
		/obj/item/rogueweapon/whip/bronze				= /obj/item/rogueweapon/whip/bronze/urumi,
		/obj/item/rogueweapon/whip/blacksteel			= /obj/item/rogueweapon/whip/blacksteel/urumi,
		/obj/item/rogueweapon/whip						= /obj/item/rogueweapon/whip/urumi
		)
	result_item = null

/obj/item/enchantingkit/triumph_weaponkit_pata
	name = "'Pata' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Katar, Silver Katar, or Bronze Katar."
	target_items = list(
		/obj/item/rogueweapon/katar/bronze				= /obj/item/rogueweapon/katar/pata/bronze,
		/obj/item/rogueweapon/katar/silver				= /obj/item/rogueweapon/katar/pata/silver,
		/obj/item/rogueweapon/katar						= /obj/item/rogueweapon/katar/pata
		)
	result_item = null

/obj/item/enchantingkit/triumph_weaponkit_tri
	name = "'Valorian Longsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Longsword."
	target_items = list(/obj/item/rogueweapon/sword/long)
	result_item = /obj/item/rogueweapon/sword/long/triumph
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_agedskullcap
	name = "'Aged Skull Cap' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Skull Cap."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/skullcap/steel				= /obj/item/clothing/head/roguetown/helmet/skullcap/old,
		/obj/item/clothing/head/roguetown/helmet/skullcap					= /obj/item/clothing/head/roguetown/helmet/skullcap/old
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_wide
	name = "'Wideguard' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Longsword, or a Rapier."
	target_items = list(
		/obj/item/rogueweapon/sword/long					= /obj/item/rogueweapon/sword/long/triumph/wideguard,
		/obj/item/rogueweapon/sword/rapier						= /obj/item/rogueweapon/sword/rapier/wideguard
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_sabre
	name = "'Sabreguard' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Longsword, or a Kriegmesser."
	target_items = list(
		/obj/item/rogueweapon/sword/long/kriegmesser					= /obj/item/rogueweapon/sword/long/kriegmesser/sabreguard,
		/obj/item/rogueweapon/sword/long							= /obj/item/rogueweapon/sword/long/triumph/sabreguard
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_estoc
	name = "'Kriegstetcher' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Stecher, or an Estoc."
	target_items = list(
		/obj/item/rogueweapon/sword/long/ap						= /obj/item/rogueweapon/sword/long/ap/triumph,
		/obj/item/rogueweapon/estoc							= /obj/item/rogueweapon/estoc/triumph
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_psy
	name = "'Psycrucifix' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Longsword, an Enduring Longsword, or a Psydonic Longsword."
	target_items = list(
		/obj/item/rogueweapon/sword/long/psysword						= /obj/item/rogueweapon/sword/long/psysword/psycrucifix,
		/obj/item/rogueweapon/sword/long/oldpsysword					= /obj/item/rogueweapon/sword/long/oldpsysword/psycrucifix,
		/obj/item/rogueweapon/sword/long							= /obj/item/rogueweapon/sword/long/triumph/psycrucifix
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_classiciron
	name = "'Aged Iron Breastplate' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Breastplate."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/triumph
	)
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_classicleather
	name = "'Classic Leathers' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Leather Coat, a set of Leather Armor, or a set of Hardened Leather Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/cuirass			= /obj/item/clothing/suit/roguetown/armor/leather/cuirass/triumph,
		/obj/item/clothing/suit/roguetown/armor/leather					= /obj/item/clothing/suit/roguetown/armor/leather/triumph,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat		= /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/triumph
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_pleather
	name = "'Padded Leathers' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a set of Leather Armor, a Leather Cuirass, a set of Studded Leather Armor, or a set of Hardened Leather Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/studded			= /obj/item/clothing/suit/roguetown/armor/leather/studded/triumph_padded,
		/obj/item/clothing/suit/roguetown/armor/leather/cuirass			= /obj/item/clothing/suit/roguetown/armor/leather/cuirass/triumph_padded,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy			= /obj/item/clothing/suit/roguetown/armor/leather/heavy/triumph_padded,
		/obj/item/clothing/suit/roguetown/armor/leather					= /obj/item/clothing/suit/roguetown/armor/leather/triumph_padded
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_classicdaggers
	name = "'Classic Daggers' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Dagger or Steel Dagger."
	target_items = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel		= /obj/item/rogueweapon/huntingknife/idagger/steel/triumph_classic,
		/obj/item/rogueweapon/huntingknife/idagger				= /obj/item/rogueweapon/huntingknife/idagger/triumph_classic
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_psyswords
	name = "'Slimguarded Psydonic Longsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to agnosticize the crossguard of a Psydonic Longsword or Enduring Longsword."
	target_items = list(
		/obj/item/rogueweapon/sword/long/oldpsysword		= /obj/item/rogueweapon/sword/long/oldpsysword/triumph_slim,
		/obj/item/rogueweapon/sword/long/psysword			= /obj/item/rogueweapon/sword/long/psysword/triumph_slim
		)
	result_item = null
	custom_name = TRUE

// Visually look skimpier for coverage, so making them reject artifacts for now.
/obj/item/enchantingkit/triumph_transmutekit_armorkinis
	replaces_item = TRUE
	reject_artifacts = TRUE
	name = "'Armorkini' transmutation elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to turn a set of Hide Armor, Leather Armor, Studded Leather Armor, Haubergeon, or Plate Armor into their corseted equivalents."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/hide					= /obj/item/clothing/suit/roguetown/armor/leather/hide/bikini,
		/obj/item/clothing/suit/roguetown/armor/leather							= /obj/item/clothing/suit/roguetown/armor/leather/bikini,
		/obj/item/clothing/suit/roguetown/armor/leather/studded					= /obj/item/clothing/suit/roguetown/armor/leather/studded/bikini,
		/obj/item/clothing/suit/roguetown/armor/chainmail/iron					= /obj/item/clothing/suit/roguetown/armor/chainmail/bikini,
		/obj/item/clothing/suit/roguetown/armor/chainmail						= /obj/item/clothing/suit/roguetown/armor/chainmail/bikini,
		/obj/item/clothing/suit/roguetown/armor/plate/iron						= /obj/item/clothing/suit/roguetown/armor/plate/iron/bikini,
		/obj/item/clothing/suit/roguetown/armor/plate/full/iron					= /obj/item/clothing/suit/roguetown/armor/plate/iron/bikini,
		/obj/item/clothing/suit/roguetown/armor/plate							= /obj/item/clothing/suit/roguetown/armor/plate/bikini,
		/obj/item/clothing/suit/roguetown/armor/plate/full						= /obj/item/clothing/suit/roguetown/armor/plate/full/bikini
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/weapon/triumph_weaponkit_sword
	name = "'Valorian Sword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Arming Sword, an Iron Dueling Sword, or a Maciejowski."
	target_items = list(
		/obj/item/rogueweapon/sword/iron,
		/obj/item/rogueweapon/sword/short/messer/iron/virtue,
		/obj/item/rogueweapon/sword/falchion/militia
		)
	result_item = /obj/item/rogueweapon/example/valorian_sword
	custom_name = TRUE

/obj/item/enchantingkit/weapon/triumph_weaponkit_rock
	name = "'Rockhillian Broadsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Broadsword, a Steel Broadsword, or an Executioner Sword."
	target_items = list(
		/obj/item/rogueweapon/sword/long/broadsword/steel,
		/obj/item/rogueweapon/sword/long/broadsword,
		/obj/item/rogueweapon/sword/long/exe
		)
	result_item = /obj/item/rogueweapon/example/valorian_broadsword
	custom_name = TRUE

/obj/item/enchantingkit/weapon/triumph_weaponkit_greatval
	name = "'Valorian Greatsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Greatsword, a Claymore, or a Flamberge."
	target_items = list(
		/obj/item/rogueweapon/greatsword,
		/obj/item/rogueweapon/greatsword/iron,
		/obj/item/rogueweapon/greatsword/zwei,
		/obj/item/rogueweapon/greatsword/grenz/flamberge
		)
	result_item = /obj/item/rogueweapon/example/valorian_greatsword
	custom_name = TRUE

/obj/item/enchantingkit/weapon/triumph_weaponkit_kaskara
	name = "'Kaskara' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Arming Sword, a Steel Arming Sword, or a Rapier."
	target_items = list(
		/obj/item/rogueweapon/sword/rapier,
		/obj/item/rogueweapon/sword/iron,
		/obj/item/rogueweapon/sword
		)
	result_item = /obj/item/rogueweapon/example/kaskara

/obj/item/enchantingkit/weapon/triumph_weaponkit_ida
	name = "'Ida' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Shortsword or Steel Shortsword."
	target_items = list(
		/obj/item/rogueweapon/sword/short/iron,
		/obj/item/rogueweapon/sword/short,
		)
	result_item = /obj/item/rogueweapon/example/ida

/obj/item/enchantingkit/triumph_weaponkit_khanda
	name = "'Khanda' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Arming Sword, Steel Arming Sword, Silver Arming Sword, and Bronze Arming Sword."
	target_items = list(
		/obj/item/rogueweapon/sword/silver			= /obj/item/rogueweapon/sword/silver/khanda,
		/obj/item/rogueweapon/sword/bronze				= /obj/item/rogueweapon/sword/bronze/khanda,
		/obj/item/rogueweapon/sword/iron					= /obj/item/rogueweapon/sword/iron/khanda,
		/obj/item/rogueweapon/sword						= /obj/item/rogueweapon/sword/khanda
		)
	result_item = null

/obj/item/enchantingkit/weapon/triumph_weaponkit_hwi
	name = "'Hwi' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Hunting Sword, an Iron Dueling Messer, a Steel Messer, a Steel Hunting Sword, or a Falchion."
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/short/messer/iron/virtue,
		/obj/item/rogueweapon/sword/short/messer/iron,
		/obj/item/rogueweapon/sword/short/messer/alt,
		/obj/item/rogueweapon/sword/short/messer,
		)
	result_item = /obj/item/rogueweapon/example/hwi

/obj/item/enchantingkit/weapon/triumph_weaponkit_ngombe
	name = "'Ngombe' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Iron Hunting Sword, an Iron Dueling Messer, a Steel Messer, a Steel Hunting Sword, or a Falchion."
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/short/messer/iron/virtue,
		/obj/item/rogueweapon/sword/short/messer/iron,
		/obj/item/rogueweapon/sword/short/messer/alt,
		/obj/item/rogueweapon/sword/short/messer
		)
	result_item = /obj/item/rogueweapon/example/ngombe

/obj/item/enchantingkit/weapon/triumph_weaponkit_ada
	name = "'Ada' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Sabre, a Steel Sabre, a Falx, or a Falchion."
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword/falx
		)
	result_item = /obj/item/rogueweapon/example/ada

/obj/item/enchantingkit/weapon/triumph_weaponkit_sengese
	name = "'Sengese' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Sabre, a Steel Sabre, a Falx, or a Falchion."
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword/falx
		)
	result_item = /obj/item/rogueweapon/example/sengese

/obj/item/enchantingkit/weapon/triumph_weaponkit_clericsword
	name = "'Anointed Longsword' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Steel Longsword."
	target_items = list(
		/obj/item/rogueweapon/sword/long,
		)
	result_item = /obj/item/rogueweapon/example/clericsword
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_oldhelmets
	name = "'Valorian Steel Helmet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can restore the original appearance of a Steel Sallet, a Steel Visored Sallet, a Steel Kettlehelm, or a Steel Knight's Armet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight				= /obj/item/clothing/head/roguetown/helmet/heavy/knight/old,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored			= /obj/item/clothing/head/roguetown/helmet/sallet/visored/legacy,
		/obj/item/clothing/head/roguetown/helmet/sallet						= /obj/item/clothing/head/roguetown/helmet/sallet/legacy,
		/obj/item/clothing/head/roguetown/helmet/kettle							= /obj/item/clothing/head/roguetown/helmet/kettle/legacy
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_ironoldhelmets
	name = "'Valorian Iron Helmet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can restore the original appearance of an Iron Sallet, an Iron Visored Sallet, an Iron Kettlehelm, or an Iron Knight's Armet."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/iron			= /obj/item/clothing/head/roguetown/helmet/heavy/knight/old/iron,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored/iron		= /obj/item/clothing/head/roguetown/helmet/sallet/visored/iron/legacy,
		/obj/item/clothing/head/roguetown/helmet/sallet/iron				= /obj/item/clothing/head/roguetown/helmet/sallet/iron/legacy,
		/obj/item/clothing/head/roguetown/helmet/kettle/iron					= /obj/item/clothing/head/roguetown/helmet/kettle/iron/legacy
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/craftable_armorkit_slimmedsteel
	name = "plate-slimming refitter's kit"
	desc = "A small array of plates, scripts, and tools; perfect for refitting a single set of plated armor. This can tighten the straps and \
	reduce the visible bulkines of a Steel Halfplate, a Fluted Halfplate, a set of Plate Armor, or a set of Fluted Plate Armor."
	icon_state = "metalrefittingkit"
	icon = 'icons/roguetown/items/misc.dmi'
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted			= /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer		= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass				= /obj/item/clothing/suit/roguetown/armor/plate/cuirass/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/full					= /obj/item/clothing/suit/roguetown/armor/plate/full/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate/fluted				= /obj/item/clothing/suit/roguetown/armor/plate/fluted/triumph_slim,
		/obj/item/clothing/suit/roguetown/armor/plate							= /obj/item/clothing/suit/roguetown/armor/plate/triumph_slim
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkit_classicbeakhelm
	name = "'Valorian Beak Helmet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can restore the original appearance of either a Sugarloaf Helmet, or the Justice Eagle of a Ravoxian Templar."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader		= /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader/triumph,
		/obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm			= /obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm/triumph
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_weaponkit_psymace
	name = "'Classic Psydonic Handmace' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Psydonic Handmace or Enduring Handmace."
	target_items = list(
		/obj/item/rogueweapon/mace/cudgel/psy/old						= /obj/item/rogueweapon/mace/cudgel/psy/old/triumph_classic,
		/obj/item/rogueweapon/mace/cudgel/psy								= /obj/item/rogueweapon/mace/cudgel/psy/triumph_classic
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkini_steel
	name = "'Steel Full Plate Corslet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can restore the original appearance of a Steel Cuirass, a Steel Halfplate, a set of Steel Plate Armor, or a set of Fluted Plate Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full					= /obj/item/clothing/suit/roguetown/armor/plate/full/corslet,
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE

/obj/item/enchantingkit/triumph_armorkini_iron
	name = "'Iron Full Plate Corslet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can restore the original appearance of an Iron Plate Armor."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/iron					= /obj/item/clothing/suit/roguetown/armor/plate/full/iron/corslet,
		)
	result_item = null
	custom_name = TRUE

/obj/item/enchantingkit/triumph_tomekit_enduring
	name = "'The Enduring Codex' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a lesser, greater or grand arcyne tome of any design, but not one that already has a special appearance."
	target_items = list(
		/obj/item/rogueweapon/spellbook/grand		= /obj/item/rogueweapon/spellbook/grand/enduring_codex,
		/obj/item/rogueweapon/spellbook/greater		= /obj/item/rogueweapon/spellbook/greater/enduring_codex,
		/obj/item/rogueweapon/spellbook				= /obj/item/rogueweapon/spellbook/enduring_codex
		)
	result_item = null
	exact_type = TRUE
	custom_name = TRUE
