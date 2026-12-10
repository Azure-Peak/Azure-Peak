/*
 * ========== Enchanting Rituals ==========
 *
 * Each enchantment is aligned with a realm. The material cost is exactly
 * one mob's worth of same-tier realm drops:
 *	T1: 4x T1 realm mat + cinnabar + vial
 *	T2: 2x T2 realm mat + cinnabar + vial
 *	T3: 1x T3 realm mat + cinnabar + vial + leyline shard
 *	T4: 1x T4 realm mat + cinnabar + vial + leyline shard
 *
 *
 * Rune requirements:
 *	Imbuement Array — T1 through T3 enchantments.
 *	Greater Imbuement Array — all enchantments (T1 through T4).
 */

/datum/runeritual/enchanting
	name = "Enchanting"
	desc = "Parent enchanting."
	category = "Enchanting"
	abstract_type = /datum/runeritual/enchanting
	blacklisted = TRUE

// ----- T1 Enchantments (4x T1 realm mat + cinnabar + scroll) -----

/datum/runeritual/enchanting/woodcut
	name = "Woodcutting"
	desc = "Good for cutting wood."
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/elemental/mote = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/woodcut)

/datum/runeritual/enchanting/mining
	name = "Mining"
	desc = "Good for mining rock."
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/elemental/mote = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/mining)

/datum/runeritual/enchanting/plenty
	name = "Plenty"
	desc = "Bottoms up!"
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/elemental/mote = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/plenty)

/datum/runeritual/enchanting/xylix
	name = "Xylix's Grace"
	desc = "How fortunate!"
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/fairydust = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/xylix)

/datum/runeritual/enchanting/fairseeming
	name = "Fair Seeming"
	desc = "Become Spotless!"
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/fairydust = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/fairseeming)

/datum/runeritual/enchanting/revealinglight
	name = "Revealing Light"
	desc = "Provides light!"
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/infernal/ash = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/revealinglight)

/datum/runeritual/enchanting/magnifiedlight
	name = "Magnified Light"
	desc = "Doubles brightness!"
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/infernal/ash = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/magnifiedlight)

// Dust, cuz fae trickery
/datum/runeritual/enchanting/storage
	name = "Compact Storage"
	desc = "Increases storage capacity!"
	blacklisted = FALSE
	tier = 1
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/fairydust = 4)
	result_atoms = list(/obj/item/enchantmentscroll/basic/holding)

// ----- T2 Enchantments (2x T2 realm mat + cinnabar + scroll) -----

/datum/runeritual/enchanting/nightvision
	name = "Dark Vision"
	desc = "Provides dark sight!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/iridescentscale = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/nightvision)

/datum/runeritual/enchanting/featherstep
	name = "Feather Step"
	desc = "Makes your step lighter and speedier!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/iridescentscale = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/featherstep)

/datum/runeritual/enchanting/climbing
	name = "Spider movements"
	desc = "Better climbing!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/iridescentscale = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/climbing)

/datum/runeritual/enchanting/lockpicking
	name = "Lockpicking"
	desc = "Better lockpicking!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/infernal/fang = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/lockpicking)

/datum/runeritual/enchanting/smithing
	name = "Smithing"
	desc = "Better smithing."
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/elemental/shard = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/smithing)

/datum/runeritual/enchanting/steadyfooting
	name = "Steady Footing"
	desc = "Makes you harder to tumble!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/elemental/shard = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/steadyfooting)

/datum/runeritual/enchanting/acrobat
	name = "Acrobatic"
	desc = "Better jumping and landing!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/iridescentscale = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/acrobat)

/datum/runeritual/enchanting/greed
	name = "Greed"
	desc = "Greedfull eyes!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/infernal/fang = 2)
	result_atoms = list(/obj/item/enchantmentscroll/superior/greed)

/datum/runeritual/enchanting/mending
	name = "Mending"
	desc = "Repairing Item!"
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/voidstone = 1)
	result_atoms = list(/obj/item/enchantmentscroll/superior/mending)

// ----- T3 Enchantments (1x T3 realm mat + cinnabar + scroll + leyline shard) -----

/datum/runeritual/enchanting/lifesteal
	name = "Lyfestealing"
	desc = "Steals health from foes."
	blacklisted = FALSE
	tier = 3
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/infernal/core = 1)
	result_atoms = list(/obj/item/enchantmentscroll/greater/lifesteal)

/datum/runeritual/enchanting/frostveil
	name = "Lesser Freezing"
	desc = "Chills foes."
	blacklisted = FALSE
	tier = 3
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/elemental/fragment = 1)
	result_atoms = list(/obj/item/enchantmentscroll/greater/frostveil)

/datum/runeritual/enchanting/returningweapon
	name = "Returning Weapon"
	desc = "Summons weapons."
	blacklisted = FALSE
	tier = 3
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/fae/heartwoodcore = 1)
	result_atoms = list(/obj/item/enchantmentscroll/greater/returningweapon)

/datum/runeritual/enchanting/archery
	name = "Archery"
	desc = "Of bowmanship."
	blacklisted = FALSE
	tier = 3
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/infernal/core = 1)
	result_atoms = list(/obj/item/enchantmentscroll/greater/archery)

// ----- T4 Enchantments (1x T4 realm mat + cinnabar + scroll + leyline shard) -----

/datum/runeritual/enchanting/briars
	name = "Briar's Curse"
	desc = "Harder hitting weapons at a cost."
	blacklisted = FALSE
	tier = 4
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/fae/sylvanessence = 1)
	result_atoms = list(/obj/item/enchantmentscroll/mythic/briars)

/datum/runeritual/enchanting/infernalflame
	name = "Infernal Flame"
	desc = "Sets foes aflame."
	blacklisted = FALSE
	tier = 4
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/infernal/flame = 1)
	result_atoms = list(/obj/item/enchantmentscroll/mythic/infernalflame)

/datum/runeritual/enchanting/freeze
	name = "Greater Freezing"
	desc = "Heavily chills foes."
	blacklisted = FALSE
	tier = 4
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/elemental/relic = 1)
	result_atoms = list(/obj/item/enchantmentscroll/mythic/freeze)

/datum/runeritual/enchanting/rewind
	name = "Temporal Rewind"
	desc = "Rewinds time."
	blacklisted = FALSE
	tier = 4
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/leyline = 1, /obj/item/magic/fae/sylvanessence = 1)
	result_atoms = list(/obj/item/enchantmentscroll/mythic/rewind)

// ----- Implement Tinctures (1x realm mat + cinnabar + vial) -----

/datum/runeritual/enchanting/implement_greater
	name = "Greater Focus (Infernal)"
	desc = "Improves the focus of a lesser implement into a greater one."
	blacklisted = FALSE
	tier = 2
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/infernal/fang = 1)
	result_atoms = list(/obj/item/enchantmentscroll/implement/greater)

/datum/runeritual/enchanting/implement_greater/fae
	name = "Greater Focus (Fae)"
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/iridescentscale = 1)

/datum/runeritual/enchanting/implement_greater/elemental
	name = "Greater Focus (Elemental)"
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/elemental/shard = 1)

/datum/runeritual/enchanting/implement_grand
	name = "Grand Focus (Infernal)"
	desc = "Improves the focus of a greater implement into a grand one."
	blacklisted = FALSE
	tier = 3
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/infernal/core = 1)
	result_atoms = list(/obj/item/enchantmentscroll/implement/grand)

/datum/runeritual/enchanting/implement_grand/fae
	name = "Grand Focus (Fae)"
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/fae/heartwoodcore = 1)

/datum/runeritual/enchanting/implement_grand/elemental
	name = "Grand Focus (Elemental)"
	required_atoms = list(/obj/item/rogueore/cinnabar = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/magic/elemental/fragment = 1)
