/datum/advclass/mage
	name = "Sorcerer"
	tutorial = "You are a learned mage and a scholar, having spent your life studying the arcane and its ways."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/adventurer/mage
	class_select_category = CLASS_CAT_MAGE
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT)
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE
	traits_applied = list(TRAIT_ARCYNE, TRAIT_ALCHEMY_EXPERT)
	subclass_stats = list(
		STATKEY_INT = 3,
		STATKEY_PER = 2,
		STATKEY_SPD = 1,
	)
	age_mod = /datum/class_age_mod/adv_mage
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 1, "minor" = 2, "utilities" = 8, "ward" = TRUE)
	subclass_choices = list(
		/datum/class_choice/implement,
	)
	subclass_skills = list(
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/arcyne = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/adventurer/mage/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a learned mage and a scholar, having spent your life studying the arcane and its ways."))
	head = /obj/item/clothing/head/roguetown/roguehood/mage
	shoes = /obj/item/clothing/shoes/roguetown/boots
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/mage
	belt = /obj/item/storage/belt/rogue/leather
	beltr = /obj/item/storage/magebag
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	beltl = /obj/item/rogueweapon/huntingknife
	backl = /obj/item/storage/backpack/rogue/satchel
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/wizard]
	if(H.mind)
		backpack_contents = list(
			/obj/item/rogueweapon/spellbook = 1,
			/obj/item/chalk = 1,
			/obj/item/reagent_containers/glass/bottle/rogue/manapot = 1
			)
	backpack_contents |= list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)
	H.cmode_music = 'sound/music/cmode/adventurer/combat_outlander4.ogg'
	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			H.cmode_music = 'sound/music/combat_heretic.ogg'

/datum/advclass/mage/alchemist
	name = "Alchemist"
	tutorial = "You are an alchemist of the road, traveling the world in search of rare reagents, forgotten recipes, \
	and opportunities to put your craft to the test. You trade in potions, powders, and peculiar concoctions, turning \
	the spoils of your adventures into something useful. Every monster, ruin, and strange plant might be the key \
	ingredient to your next creation. Just be careful what you mix together. Some things have a tendency to explode."
	outfit = /datum/outfit/job/roguetown/adventurer/alchemist
	traits_applied = list(TRAIT_ALCHEMY_EXPERT,TRAIT_SEEDKNOW, TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_INT = 3,
		STATKEY_PER = 3,
		STATKEY_WIL = 1
	)
	age_mod = /datum/class_age_mod/apprentice_alchemist
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 1, "minor" = 1, "utilities" = 6, "ward" = TRUE)
	subclass_choices = list(
		/datum/class_choice/implement,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/arcyne = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_MASTER,
		/datum/skill/craft/alchemy = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_NOVICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/mining = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/fishing = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/adventurer/alchemist/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are an alchemist traveling the world in search of rare reagents and new discoveries. You turn the spoils of your adventures into strange and useful concoctions."))
	head = /obj/item/clothing/head/roguetown/roguehood/mage
	shoes = /obj/item/clothing/shoes/roguetown/boots
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/mage
	belt = /obj/item/storage/belt/rogue/leather
	beltr = /obj/item/storage/magebag
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	beltl = /obj/item/rogueweapon/huntingknife
	backl = /obj/item/storage/backpack/rogue/satchel
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/wizard]
	backpack_contents = list(
			/obj/item/rogueweapon/spellbook = 1,
			/obj/item/chalk = 1,
			/obj/item/rogueweapon/scabbard/sheath = 1,
			/obj/item/reagent_containers/glass/bottle/alchemical = 3,
			/obj/item/reagent_containers/glass/mortar = 1,
			/obj/item/pestle = 1,
			/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
			/obj/item/reagent_containers/glass/bottle/alchemical/manapot = 1
			)
	H.cmode_music = 'sound/music/cmode/adventurer/combat_outlander4.ogg'
	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			H.cmode_music = 'sound/music/combat_heretic.ogg'


/datum/advclass/mage/spellblade
	name = "Azurcaephan"
	tutorial = "You are an Azurcaephan — in common parlance, a Spellblade of the Azurean tradition. A hybrid melee warrior who channels arcyne momentum through combat. Build power with your weapon, then unleash it. Choose between three traditions: Blade (mobile swordsman with dashes and AoE), Phalangite (spear and shield — hold the line with thrusts and pushback), or Macebearer (blunt weapons — ground slams, charges, and shockwaves)."
	outfit = /datum/outfit/job/roguetown/adventurer/spellblade
	traits_applied = list(TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_INT = 1,
		STATKEY_PER = 1,
		STATKEY_CON = 1,
		STATKEY_WIL = 2,
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 5)
	subclass_choices = list(
		/datum/class_choice/spellblade_blade_weapon,
		/datum/class_choice/spellblade_phalangite_weapon,
		/datum/class_choice/spellblade_macebearer_weapon,
	)
	subclass_skills = list(
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/adventurer/spellblade
	head = /obj/item/clothing/head/roguetown/bucklehat
	shoes = /obj/item/clothing/shoes/roguetown/boots
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/angle
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather

/datum/outfit/job/roguetown/adventurer/spellblade/pre_equip(mob/living/carbon/human/H)
	..()
	backpack_contents = list(/obj/item/flashlight/flare/torch = 1, /obj/item/chalk = 1, /obj/item/rogueweapon/spellbook = 1, /obj/item/rogueweapon/huntingknife = 1, /obj/item/rogueweapon/scabbard/sheath = 1)

	to_chat(H, span_warning("You start with Bind Weapon. Remember to Bind your weapon so you can use your abilities and build up Arcyne Momentum."))

	var/spellblade_chant_selected = prompt_spellblade_choice(H, get_spellblade_chant_html(src, H, "conventional"))
	var/datum/spellblade_chant/chant = GLOB.spellblade_chants[spellblade_chant_selected]
	chant.apply_chant(H)
	given_class_answers = list("Chant" = spellblade_chant_selected)

	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	backr = /obj/item/rogueweapon/shield/wood

	H.cmode_music = 'sound/music/cmode/adventurer/combat_outlander3.ogg'
	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			H.cmode_music = 'sound/music/combat_heretic.ogg'

/datum/class_choice/spellblade_blade_weapon
	name = "Blade Weapon"
	requires = list("Chant" = "blade")
	options = list(
		"Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/long,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Rapier" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/rapier,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/sabre,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Iron Arming Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/iron,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Steel Shortsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/short,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Hwando" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/mulyeog,
			"armor" = /obj/item/clothing/suit/roguetown/armor/basiceast,
			"gloves" = /obj/item/clothing/gloves/roguetown/eastgloves1,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1,
			"head" = /obj/item/clothing/head/roguetown/mentorhat,
			"backr" = null,
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun,
		),
		"Steel Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/huntingknife/idagger/steel,
		),
	)

/datum/class_choice/spellblade_phalangite_weapon
	name = "Phalangite Weapon"
	requires = list("Chant" = "phalangite")
	options = list(
		"Spear" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Dory" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear/spellblade,
		),
		"Naginata" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear/naginata,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
			"armor" = /obj/item/clothing/suit/roguetown/armor/basiceast,
			"gloves" = /obj/item/clothing/gloves/roguetown/eastgloves1,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1,
			"head" = /obj/item/clothing/head/roguetown/mentorhat,
		),
	)

/datum/class_choice/spellblade_macebearer_weapon
	name = "Macebearer Weapon"
	requires = list("Chant" = "macebearer")
	options = list(
		"Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace,
		),
		"Warhammer" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace/warhammer,
		),
		"Goedendag" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace/goden,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Iron Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/woodcut,
		),
		"Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/greataxe,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/advclass/spellsinger
	name = "Spellsinger"
	tutorial = "You belong to a school of bards renowned for their study of both the arcane and the arts."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/adventurer/spellsinger
	class_select_category = CLASS_CAT_MAGE
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT)
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE
	traits_applied = list(TRAIT_ARCYNE, TRAIT_EMPATH, TRAIT_GOODLOVER)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_SPD = 2,
		STATKEY_WIL = 1,
	)
	subclass_choices = list(
		/datum/class_choice/spellsinger_song,
	)
	// TODO // FULL ON REWORK Bard.
	subclass_skills = list(
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/music = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
	)
/datum/outfit/job/roguetown/adventurer/spellsinger/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You belong to a school of bards renowned for their study of both the arcane and the arts."))
	head = /obj/item/clothing/head/roguetown/spellcasterhat
	shoes = /obj/item/clothing/shoes/roguetown/boots
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/dark
	gloves = /obj/item/clothing/gloves/roguetown/angle
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/gorget/steel
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/spellcasterrobe
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	backpack_contents = list(/obj/item/flashlight/flare/torch = 1, /obj/item/chalk = 1, /obj/item/rogueweapon/spellbook = 1, /obj/item/rogueweapon/huntingknife = 1, /obj/item/rogueweapon/scabbard/sheath = 1)
	var/datum/inspiration/I = new /datum/inspiration(H)
	I.grant_inspiration(H, bard_tier = BARD_T1)
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/arcyne_forge)

	H.cmode_music = 'sound/music/cmode/adventurer/combat_outlander3.ogg'
	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			H.cmode_music = 'sound/music/combat_heretic.ogg'

/datum/class_choice/spellsinger_song
	name = "Song"
	desc = "Which song do you sing?"
	options = list(
		"Song of Sword and Magick" = list(
			"traits" = list(TRAIT_ARCYNE),
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"spells" = list(/datum/action/cooldown/spell/conjure_instrument),
			"r_hand" = /obj/item/rogueweapon/sword/sabre,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"desc" = "Two minor aspects of your choice, except Autowardry and Aegiscraft, and 8 Utility Points.",
		),
		"Song of Magick and Melody" = list(
			"traits" = list(TRAIT_ARCYNE),
			"skills" = list(/datum/skill/combat/arcyne = SKILL_LEVEL_JOURNEYMAN),
			"spells" = list(
				/datum/action/cooldown/spell/conjure_instrument/greater,
				/datum/action/cooldown/spell/projectile/arcyne_bolt/arcyne_note,
			),
			"desc" = "Your Greater Instrument will parry well but is not a very useful melee weapon. And you gain Arcyne Note, which allows you to perform ranged magickal attack or support. Your minor aspects are always locked to Allowardry and Augmentation. You have 8 Utility Points.",
		),
	)

/datum/class_choice/spellsinger_song/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(!H.mind)
		return
	switch(option)
		if("Song of Sword and Magick")
			H.mind.setup_mage_aspects(list("mastery" = FALSE, "major" = 0, "minor" = 2, "utilities" = 8, "ward" = TRUE, "allowed_minors" = list(
				/datum/magic_aspect/artifice,
				/datum/magic_aspect/illusion,
				/datum/magic_aspect/allowardry,
				/datum/magic_aspect/battlewardry,
				/datum/magic_aspect/augmentation,
				/datum/magic_aspect/hearthcraft,
				/datum/magic_aspect/hex,
			)))
		if("Song of Magick and Melody")
			H.mind.setup_mage_aspects(list("mastery" = FALSE, "major" = 0, "minor" = 2, "utilities" = 8, "ward" = TRUE, "locked_aspects" = list(/datum/magic_aspect/allowardry, /datum/magic_aspect/augmentation)))

/datum/advclass/mage/spellfist
	name = "Spellfist"
	tutorial = "You are a Spellfist, an unarmed warrior who combines martial prowess with arcyne magyck. Your art descends from the Pontifexes of Naledi, warrior-monks who first learned to channel arcyne power through their fists, though the technique has since spread across the world — especially to Lingyuese Psydonites in the east. You eschew most weapons in favor of using magyck to accelerate and strengthen your own body, striking enemies with blows from afar and storms of fists up close."
	outfit = /datum/outfit/job/roguetown/adventurer/spellfist
	traits_applied = list(TRAIT_CIVILIZEDBARBARIAN, TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 1,
		STATKEY_CON = 2
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 5, ward = TRUE)
	subclass_choices = list(
		/datum/class_choice/spellfist_origin,
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/arcyne = SKILL_LEVEL_JOURNEYMAN, // Bare-handed abilities no weapon and read AA. Match unarmed.
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/adventurer/spellfist
	var/sidearm_selected

/datum/outfit/job/roguetown/adventurer/spellfist/Topic(href, href_list)
	. = ..()
	if(href_list["sidearm"])
		sidearm_selected = href_list["sidearm"]

/datum/outfit/job/roguetown/adventurer/spellfist/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/headband/monk
	shoes = /obj/item/clothing/shoes/roguetown/boots
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt =	/obj/item/clothing/suit/roguetown/armor/gambeson
	armor =	/obj/item/clothing/suit/roguetown/armor/leather/heavy
	gloves = /obj/item/clothing/gloves/roguetown/angle
	neck = /obj/item/clothing/neck/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/monk
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	beltr = /obj/item/rogueweapon/huntingknife
	var/naledi_book = pick(/obj/item/book/rogue/naledi1, /obj/item/book/rogue/naledi2, /obj/item/book/rogue/naledi3, /obj/item/book/rogue/naledi4)
	backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		(naledi_book) = 1,
		/obj/item/rogueweapon/spellbook = 1,
		/obj/item/chalk = 1,
	)

	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/fist_of_psydon)
		H.mind.AddSpell(new /datum/action/cooldown/spell/grasp_of_psydon)
		H.mind.AddSpell(new /datum/action/cooldown/spell/blink/shadowstep)
		H.mind.AddSpell(new /datum/action/cooldown/spell/storm_of_psydon)
		H.mind.AddSpell(new /datum/action/cooldown/spell/empower_weapon)
		H.mind.AddSpell(new /datum/action/cooldown/spell/mending)

	var/datum/status_effect/buff/arcyne_momentum/momentum = H.apply_status_effect(/datum/status_effect/buff/arcyne_momentum)
	if(momentum)
		momentum.set_chant("unarmed")

	sidearm_selected = null
	var/chant_html = get_spellfist_chant_html(src, H)
	H << browse(chant_html, "window=spellfist_tutorial;size=650x700")
	onclose(H, "spellfist_tutorial", src)

	var/open_time = world.time
	while(!sidearm_selected && world.time - open_time < 5 MINUTES)
		stoplag(1)
	H << browse(null, "window=spellfist_tutorial")

	if(!sidearm_selected)
		sidearm_selected = "katar"

	switch(sidearm_selected)
		if("katar")
			H.put_in_hands(new /obj/item/rogueweapon/katar/bronze(H))
		if("knuckledusters")
			H.put_in_hands(new /obj/item/clothing/gloves/roguetown/knuckles/bronze(H))

	H.cmode_music = 'sound/music/cmode/adventurer/combat_outlander3.ogg'

/datum/class_choice/spellfist_origin
	name = "Origin"
	desc = "Did you study under the Naledi Yogis?"
	options = list(
		"Yes" = list(
			"head" = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/black,
			"armor" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/civilian,
		),
		"No",
	)

/datum/advclass/mage/spellthief
	name = "Arcyne Trickster"
	tutorial = "You are an Arcyne Trickster, a thief and hooligan gifted in the arcyne arts."
	outfit = /datum/outfit/job/roguetown/adventurer/spellthief
	subclass_languages = list(/datum/language/thievescant)
	cmode_music = 'sound/music/cmode/antag/combat_cutpurse.ogg'
	traits_applied = list(TRAIT_ARCYNE)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 2, "utilities" = 8)
	subclass_choices = list(
		/datum/class_choice/spellthief_origin,
	)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_SPD = 2,
		STATKEY_WIL = 1,
	)
	subclass_skills = list(
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/traps = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/adventurer/spellthief/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are an Arcyne Trickster, a thief and hooligan gifted in the arcyne arts."))
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	backl = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	beltl = /obj/item/rogueweapon/scabbard/sheath
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel
	backpack_contents = list(/obj/item/flashlight/flare/torch = 1, /obj/item/chalk = 1, /obj/item/rogueweapon/spellbook = 1)

	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/blink)

/datum/class_choice/spellthief_origin
	name = "Origin"
	options = list( // This just changes your starting cantrips and if you wear snazzy blue or edgy black.
		"Arcyne Thief" = list(
			"head" = /obj/item/clothing/head/roguetown/headband/monk/barbarian,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/cloth/gladiator,
			"cloak" = /obj/item/clothing/cloak/raincloak/mortus,
			"spells" = list(/datum/action/cooldown/spell/aetherknife, /datum/action/cooldown/spell/lesser_knock),
		),
		"Magos Hooligan" = list(
			"head" = /obj/item/clothing/head/roguetown/witchhat/mageblue,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/leather,
			"cloak" = /obj/item/clothing/cloak/raincloak/mageblue,
			"spells" = list(/datum/action/cooldown/spell/magicians_brick, /datum/action/cooldown/spell/projectile/waterbolt),
		),
	)
