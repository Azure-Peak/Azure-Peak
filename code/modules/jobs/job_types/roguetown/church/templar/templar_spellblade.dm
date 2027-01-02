/datum/advclass/templar/noc_spellblade
	name = "Noccite Azurcaephan"
	tutorial = "You are a Noccite Azurcaephan - A devotee of the Azurean Church\
	Other templars clad themselves in heavy armor and relies on their miracles and their cone\
	But you know Noc's true teaching - he granted knowledge so we, humen, may seize upon it and uses magyck\
	to seize our own destiny. With steel in one hand, sorcery in the other, and Noc's blessing in your heart\
	None can stand against you. Protect the Church, its myriad acolytes, and further the pursuit of enlightenment, knowledge and mastery."
	outfit = /datum/outfit/job/roguetown/templar/noc_spellblade
	category_tags = list(CTAG_TEMPLAR)
	allowed_patrons = list(/datum/patron/divine/noc)
	maximum_possible_slots = 2 // The Special Snowflake And Their Friend
	subclass_languages = list(/datum/language/grenzelhoftian)
	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_ARCYNE, TRAIT_UNCONVERTIBLE)
	tempo_capable = FALSE
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_INT = 1, // Weighted 7 but a nice statblock
		STATKEY_PER = 1,
		STATKEY_CON = 1,
		STATKEY_WIL = 2,
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 8)
	subclass_skills = list(
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
	)
	subclass_choices = list(
		/datum/class_choice/noc_spellblade_helm,
		/datum/class_choice/noc_spellblade_blade_weapon,
		/datum/class_choice/noc_spellblade_phalangite_weapon,
		/datum/class_choice/noc_spellblade_macebearer_weapon,
	)

/datum/outfit/job/roguetown/templar/noc_spellblade
	has_loadout = FALSE

/datum/outfit/job/roguetown/templar/noc_spellblade/pre_equip(mob/living/carbon/human/H)
	..()

	// Equipment — medium armor templar with Noc theming
	cloak = /obj/item/clothing/cloak/tabard/devotee/noc
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/holysee
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	gloves = /obj/item/clothing/gloves/roguetown/chain
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/black
	backr = /obj/item/rogueweapon/shield/heater
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/clothing/neck/roguetown/psicross/noc
	id = /obj/item/clothing/ring/silver/cleric
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
		/obj/item/ritechalk = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/storage/keyring/acolyte = 1,
		/obj/item/rogueweapon/spellbook = 1,
	)

	var/patron_dagger = get_templar_patron_dagger(H)
	if(patron_dagger)
		backpack_contents += patron_dagger

	H.cmode_music = 'sound/music/cmode/church/combat_reckoning.ogg'

	to_chat(H, span_warning("You start with Bind Weapon. Remember to Bind your weapon so you can use your abilities and build up Arcyne Momentum."))

	var/spellblade_chant_selected = prompt_spellblade_choice(H, get_spellblade_chant_html(src, H, "noccite", "Moonlight Khopesh"))
	var/datum/spellblade_chant/chant = GLOB.spellblade_chants[spellblade_chant_selected]
	chant.apply_chant(H)
	given_class_answers = list("Chant" = spellblade_chant_selected)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)

	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_1, start_maxed = TRUE)

/datum/class_choice/noc_spellblade_helm
	name = "Helm"
	desc = "REFLECTION OF PALE LIGHT"
	slot = "head"
	options = list(
		"Strigidae Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/owl,
		"Noc Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/nochelm,
		"Noc Burgonet" = /obj/item/clothing/head/roguetown/helmet/heavy/nochelm/snouted,
	)

/datum/class_choice/noc_spellblade_blade_weapon
	name = "Blade Weapon"
	requires = list("Chant" = "blade")
	options = list(
		"Moonlight Khopesh" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/nockhopesh,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Moonlight Kriegmesser" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/noc,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/church,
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
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Steel Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel,
		),
		"Twilight Fang" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/noc_twilight,
		),
	)

/datum/class_choice/noc_spellblade_phalangite_weapon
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
		"Moonlight Spear" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/boar/noc,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Dory" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/spellblade,
		),
		"Naginata" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/naginata,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/noc_spellblade_macebearer_weapon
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
		"Umbra" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/maul/grand/noc,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Steel Flail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/flail/sflail,
		),
		"Holy See Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle/holyseeaxe,
		),
		"Steel Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)
