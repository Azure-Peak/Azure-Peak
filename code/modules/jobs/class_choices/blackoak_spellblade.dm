/datum/class_choice/blackoak_blade_weapon
	name = "Blade Weapon"
	desc = "REMEMBER THE TWINS."
	requires = list("Chant" = "blade")
	options = list(
		"Elvish Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/elvish,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Elvish Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/elf,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Elvish Curveblade" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/elvish,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Elvish Dirk" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/elvish,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
	)

/datum/class_choice/blackoak_phalangite_weapon
	name = "Phalangite Weapon"
	desc = "REMEMBER THE TWINS."
	requires = list("Chant" = "phalangite")
	options = list(
		"Elvish Glaive" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/halberd/glaive/elvish,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/blackoak_macebearer_weapon
	name = "Macebearer Weapon"
	desc = "REMEMBER THE TWINS."
	requires = list("Chant" = "macebearer")
	options = list(
		"Steel Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/steel,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Steel Warhammer" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/warhammer/steel,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Grand Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Steel Flail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/flail/sflail,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Steel Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/blackoak_blade_weapon/pariah
	desc = "REMEMBER THE WAR."

/datum/class_choice/blackoak_phalangite_weapon/pariah
	desc = "REMEMBER THE WAR."

/datum/class_choice/blackoak_macebearer_weapon/pariah
	desc = "REMEMBER THE WAR."
