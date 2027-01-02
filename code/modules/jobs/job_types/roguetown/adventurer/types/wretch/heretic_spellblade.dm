// Heretic Spellblade — wretch spellblade variant open to Noc and Zizo.
// Medium armor + T1 caster (healing/profane) instead of dodge expert.
// Your miracle is MEANT to suck - your main ability is having
// Medium armor + better stats than regular Slade + Spellblade abilities
// And lesser heal is a bonus on top
// Keep it thematically consistent - Only Patron lock Noc / Zizo
// Don't let any other patrons have it
/datum/advclass/wretch/heretic_spellblade
	name = "Heretic Azurcaephan"
	tutorial = "Branded a heretic for your unorthodox beliefs, you turned to an ancient art native to Azurea — the way of the Azurcaephan, a Spellblade. You combined your patron's gifts with martial discipline, forging yourself into a warrior-mage unlike any other. Unlike other spellblades, you know how to wield such terrifying power together with armor. The Church brands you a heretic, the Necromancers call you a fool, the Oaks see only deviation. Let them. One cut at a time, you shall carve your mark upon this world."
	allowed_sexes = list(MALE, FEMALE)

	allowed_patrons = list(/datum/patron/inhumen/zizo, /datum/patron/divine/noc)
	outfit = /datum/outfit/job/roguetown/wretch/heretic_spellblade
	maximum_possible_slots = 2 // Team rocket!!!
	class_select_category = CLASS_CAT_BATTLEMAGE
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_INT = 1, // Weighted 7. But a very nice statblock
		STATKEY_PER = 1,
		STATKEY_CON = 1,
		STATKEY_WIL = 2, // With 2 Wil they should not be struggling
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 8) // Mama Zizo said you get 2 more points on Utility!!!
	subclass_skills = list(
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/magic/holy = SKILL_LEVEL_NOVICE, // Welcome to bad holy skills scaling
	)
	subclass_stashed_items = list(
		"Armor Plates" = /obj/item/repair_kit/metal,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/wretchpile,
	)
	subclass_choices = list(
		/datum/class_choice/heretic_spellblade_blade_weapon,
		/datum/class_choice/heretic_spellblade_phalangite_weapon,
		/datum/class_choice/heretic_spellblade_macebearer_weapon,
		/datum/class_choice/heretic_spellblade_armor,
		/datum/class_choice/heretic_spellblade_helm,
	)

/datum/outfit/job/roguetown/wretch/heretic_spellblade

/datum/outfit/job/roguetown/wretch/heretic_spellblade/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/roguehood
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/chain
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	backpack_contents = list(/obj/item/flashlight/flare/torch = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/chalk = 1,
		/obj/item/rogueweapon/spellbook = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
	)

	to_chat(H, span_warning("You start with Bind Weapon. Remember to Bind your weapon so you can use your abilities and build up Arcyne Momentum."))

	// Determine faction and patron-specific weapon for chant display
	var/chant_faction = "zizite"
	var/extra_blade_weapon
	if(istype(H.patron, /datum/patron/inhumen/zizo))
		extra_blade_weapon = "Avantyne Arming Sword"
	else if(istype(H.patron, /datum/patron/divine/noc))
		chant_faction = "noccite"
	var/spellblade_chant_selected = prompt_spellblade_choice(H, get_spellblade_chant_html(src, H, chant_faction, extra_blade_weapon))
	var/datum/spellblade_chant/chant = GLOB.spellblade_chants[spellblade_chant_selected]
	chant.apply_chant(H)
	given_class_answers = list("Chant" = spellblade_chant_selected)

	backr = /obj/item/rogueweapon/shield/heater

	// Patron-specific bonuses
	H.cmode_music = 'sound/music/combat_heretic.ogg'
	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			H.grant_language(/datum/language/undead)
			ADD_TRAIT(H, TRAIT_GRAVEROBBER, TRAIT_GENERIC)
			H.equip_to_slot_or_del(new /obj/item/book/rogue/bibble/zizo,SLOT_IN_BACKPACK, TRUE)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/inhumen/iron, SLOT_RING, TRUE)
		if(/datum/patron/divine/noc)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/noc(H), SLOT_RING, TRUE)

	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_1, start_maxed = TRUE)
	//Minor regen, T1 only. Cannot progress beyond that (hah). Mostly for self healing.
	if(H.mind)
		wanted_bounty = new /datum/wanted_bounty/wretch(H)

/datum/class_choice/heretic_spellblade_blade_weapon
	name = "Blade Weapon"
	requires = list("Chant" = "blade")
	options = list(
		"Avantyne Arming Sword" = list(
			"patron" = /datum/patron/inhumen/zizo,
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/zizo,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Kriegmesser" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Rapier" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/rapier,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Steel Arming Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Steel Greatsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Steel Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/huntingknife/idagger/steel,
		),
	)

/datum/class_choice/heretic_spellblade_phalangite_weapon
	name = "Phalangite Weapon"
	requires = list("Chant" = "phalangite")
	options = list(
		"Halberd" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/halberd,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Bardiche" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/halberd/bardiche,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Boar Spear" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/boar,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Dory" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/spellblade,
			"backr" = /obj/item/rogueweapon/shield/heater,
		),
		"Naginata" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/naginata,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/heretic_spellblade_macebearer_weapon
	name = "Macebearer Weapon"
	requires = list("Chant" = "macebearer")
	options = list(
		"Steel Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/steel,
		),
		"Steel Warhammer" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/warhammer/steel,
		),
		"Grand Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Steel Flail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/flail/sflail,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Steel Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

// Armor choice: Discretion (light, like adventurer) vs Progress (medium armor set with helmet)
/datum/class_choice/heretic_spellblade_armor
	name = "Armor"
	options = list(
		"Discretion" = list(
			"head" = /obj/item/clothing/head/roguetown/roguehood,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat,
			"desc" = "Spellblade disguise",
		),
		"Confrontation" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/armor/iron,
			"cloak" = /obj/item/clothing/cloak/tabard/black,
			"desc" = "Medium armor",
		),
	)

/datum/class_choice/heretic_spellblade_armor/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(option == "Discretion" && outfit.class_answers["Phalangite Weapon"] == "Naginata")
		outfit.armor = /obj/item/clothing/suit/roguetown/armor/basiceast

/datum/class_choice/heretic_spellblade_helm
	name = "Helm"
	slot = "head"
	requires = list("Armor" = "Confrontation")
	options = list(
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Steel Savoyard" = /obj/item/clothing/head/roguetown/helmet/heavy/guard,
		"Bucket Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		"Knight Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight,
		"Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		"Snouted Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted,
		"Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored,
		"Snouted Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		"Klappvisier Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan,
		"Hounskull Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		"Slitted Kettle" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle,
		"Volfskulle Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate,
		"Greatplumed Owl Armet" = list("patron" = /datum/patron/divine/noc, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/owl),
		"None",
	)
