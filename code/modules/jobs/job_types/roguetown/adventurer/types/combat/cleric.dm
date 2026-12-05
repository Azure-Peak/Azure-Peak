/datum/advclass/cleric
	name = "Monk"
	tutorial = "You are a wandering acolyte, versed in both miracles and martial arts. You forego the hauberk that paladins wear in favor of humbling your foes through bloodless strikes. Your satchel hangs heavy, too, with ample provisions for the pilgrimage you're upon."
	allowed_sexes = list(MALE, FEMALE)

	vampcompat = FALSE
	outfit = /datum/outfit/job/roguetown/adventurer/cleric
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT)
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE
	class_select_category = CLASS_CAT_CLERIC
	traits_applied = list(TRAIT_CIVILIZEDBARBARIAN)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 2,
		STATKEY_CON = 1
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
	)
	// One of you is gonna look at me and act like I am stupid. It is a form of disguise.
	// Also because the alternative is not very clean codewise.
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass can choose from multiple disciplines. The further your chosen discipline strays from unarmed combat, however, the greater your skills in fistfighting and wrestling will atrophy. Taking a Quarterstaff provides a minor bonus to Perception, but removes the 'Dodge Expert' trait."

/datum/outfit/job/roguetown/adventurer/cleric
	allowed_patrons = ALL_PATRONS

/datum/outfit/job/roguetown/adventurer/cleric/pre_equip(mob/living/carbon/human/H)
	..()

	// Add druidic skill for Dendor followers
	if(istype(H.patron, /datum/patron/divine/dendor))
		H.adjust_skillrank(/datum/skill/magic/druidic, SKILL_LEVEL_JOURNEYMAN, TRUE)
		to_chat(H, span_notice("As a follower of Dendor, you have innate knowledge of druidic magic."))

	to_chat(H, span_warning("You are a wandering acolyte, versed in both miracles and martial arts. You forego the hauberk that paladins wear in favor of humbling your foes through bloodless strikes. Your satchel hangs heavy, too, with ample provisions for the pilgrimage you're upon."))
	head = /obj/item/clothing/head/roguetown/headband/monk
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/monk
	pants = /obj/item/clothing/under/roguetown/tights/black
	shoes = /obj/item/clothing/shoes/roguetown/footwraps/padded
	backl = /obj/item/storage/backpack/rogue/satchel
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/monk
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	beltr = /obj/item/flashlight/flare/torch/lantern
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/reagent_containers/food/snacks/rogue/meat/salami = 1,
		/obj/item/reagent_containers/food/snacks/rogue/bread = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/beer = 1, //Plays into the classic stereotype of beer-loving monks and well-stocked pilgrims.
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_1)	//Capped to T1 miracles. Better passive regeneration.
	if(H.mind)
		var/weapons = list("Penance - Unarmored","Pugilist","Katar","Knuckledusters","Quarterstaff")
		var/weapon_choice = tgui_input_list(H, "Choose your weapon.", "TAKE UP ARMS", weapons)
		switch(weapon_choice)
			if("Penance - Unarmored") // Loses Dodge Expert, gains Enduring, swaps light armor for skin armor.
				ADD_TRAIT(H, TRAIT_NOPAINSTUN, JOB_TRAIT)
				H.change_stat(STATKEY_CON, 1)
				if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
					armor = /obj/item/clothing/suit/roguetown/armor/manual/tool/needle/chest/monke //a leather armor. Sewing repair.
					shirt = /obj/item/clothing/suit/roguetown/armor/manual/tool/needle/body/monke //a gambeson.
					H.adjust_skillrank_up_to(/datum/skill/craft/sewing, SKILL_LEVEL_NOVICE, TRUE) //since enduring makes psydonic willpower redundant.
					H.adjust_skillrank_up_to(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE)
				else
					armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/monk //a leather armor. Meditation repair.
					shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/monk //a gambeson.
				H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_EXPERT, TRUE)
				H.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_EXPERT, TRUE)
				gloves = /obj/item/clothing/gloves/roguetown/bandages/weighted
			if("Pugilist")
				ADD_TRAIT(H, TRAIT_DODGEEXPERT, JOB_TRAIT)
				H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_EXPERT, TRUE)
				H.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_EXPERT, TRUE)
				gloves = /obj/item/clothing/gloves/roguetown/bandages/weighted
			if("Katar")
				ADD_TRAIT(H, TRAIT_DODGEEXPERT, JOB_TRAIT)
				beltl = /obj/item/rogueweapon/katar/bronze
				gloves = /obj/item/clothing/gloves/roguetown/bandages
			if("Knuckledusters")
				ADD_TRAIT(H, TRAIT_DODGEEXPERT, JOB_TRAIT)
				if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
					r_hand = /obj/item/clothing/gloves/roguetown/knuckles/silver/psy/old
				else
					r_hand = /obj/item/clothing/gloves/roguetown/knuckles/bronze
			if("Quarterstaff")
				H.adjust_skillrank_up_to(/datum/skill/combat/staves, SKILL_LEVEL_JOURNEYMAN, TRUE) //On par with the new Quarterstaff-centric virtue. A monk can take said-virtue if they want the best of both worlds.
				ADD_TRAIT(H, TRAIT_DODGEEXPERT, JOB_TRAIT)
				r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff/iron
				l_hand = /obj/item/rogueweapon/scabbard/gwstrap
				wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
				gloves = /obj/item/clothing/gloves/roguetown/bandages
	H.cmode_music = 'sound/music/combat_holy.ogg' // left in bc i feel like monk players want their darktide TRAIT_DODGEEXPERT
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			cloak = /obj/item/clothing/cloak/tabard/psydontabard/black
			mask = /obj/item/clothing/head/roguetown/roguehood/psydon/black
		if(/datum/patron/divine/astrata)
			mask = /obj/item/clothing/head/roguetown/roguehood/astrata
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/astrata
		if(/datum/patron/divine/noc)
			mask =	/obj/item/clothing/head/roguetown/roguehood/nochood
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/noc
		if(/datum/patron/divine/abyssor)
			mask = /obj/item/clothing/head/roguetown/roguehood/abyssor_painter
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/abyssor_painter
		if(/datum/patron/divine/dendor)
			mask = /obj/item/clothing/head/roguetown/dendormask
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/dendor
		if(/datum/patron/divine/necra)
			mask = /obj/item/clothing/head/roguetown/necrahood
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/necra
		if (/datum/patron/divine/malum)
			mask = /obj/item/clothing/head/roguetown/roguehood //placeholder
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
		if (/datum/patron/divine/eora)
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/eora
			mask = /obj/item/clothing/head/roguetown/eoramask
		if (/datum/patron/divine/xylix)
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
		if (/datum/patron/divine/undivided)
			mask = /obj/item/clothing/head/roguetown/roguehood/undividedcleric
			if(H.mind)
				var/cloaks = list("Cloak", "Tabard", "Robes")
				var/cloakchoice = tgui_input_list(H,"Choose your covering", "TAKE UP FASHION", cloaks)
				switch(cloakchoice)
					if("Cloak")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/undividedcleric, SLOT_CLOAK, TRUE)
					if("Tabard")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/templar/undividedcleric, SLOT_CLOAK, TRUE)
					if("Robes")
						H.equip_to_slot_or_del(new /obj/item/clothing/suit/roguetown/shirt/robe/undividedcleric, SLOT_CLOAK, TRUE)
		else
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe //placeholder, anyone who doesn't have cool patron drip sprites just gets generic robes
			mask = /obj/item/clothing/head/roguetown/roguehood
	neck = apply_cleric_pre_equip(H)

/datum/advclass/cleric/paladin
	name = "Paladin"
	tutorial = "You are a holy knight, clad in maille and armed with steel. Where others of the clergy may have spent their free time studying scriptures, you devoted yourself towards fighting Psydonia's evils - a longsword in one hand, and a clenched psycross in the other."
	outfit = /datum/outfit/job/roguetown/adventurer/paladin
	traits_applied = list(TRAIT_MEDIUMARMOR)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass can choose to take one of two bonus kits to take along: a potion of lifeblood, unique needle, and Novice skills in Medicine; or a blessed longsword that gives Journeyman skills in Swordsmanship."

/datum/outfit/job/roguetown/adventurer/paladin/pre_equip(mob/living/carbon/human/H)
	// This list exists here so it can be overwritten later.
	var/helmets = list(
		"Pigface Bascinet"	= /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Guard Helmet"		= /obj/item/clothing/head/roguetown/helmet/heavy/guard,
		"Barred Helmet"		= /obj/item/clothing/head/roguetown/helmet/heavy/sheriff,
		"Bucket Helmet"		= /obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		"Sugarloaf Helmet"		= /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader,
		"Knight's Armet"		= /obj/item/clothing/head/roguetown/helmet/heavy/knight,
		"Knight's Helmet"		= /obj/item/clothing/head/roguetown/helmet/heavy/knight/old,
		"Knight's Greatplumed Armet"		= /obj/item/clothing/head/roguetown/helmet/heavy/knight/greatplume,
		"Visored Sallet"	= /obj/item/clothing/head/roguetown/helmet/sallet/visored,
		"Snouted Visored Sallet"	= /obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		"Armet"				= /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		"Snouted Armet"				= /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted,
		"Hounskull Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		"Klappvisier Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan,
		"Slitted Kettle" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle,
		"Great Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/great,
		"Snouted Burgonet" = /obj/item/clothing/head/roguetown/helmet/heavy/burgonet,
		"Volfskulle Bascinet"		= /obj/item/clothing/head/roguetown/helmet/heavy/volfplate,
		"None"
	)

	to_chat(H, span_warning("You are a holy knight, clad in maille and armed with steel. Where others of the clergy may have spent their free time studying scriptures, you devoted yourself towards fighting Psydonia's evils - a longsword in one hand, and a clenched psycross in the other."))
	belt = /obj/item/storage/belt/rogue/leather
	backl = /obj/item/storage/backpack/rogue/satchel
	backr = /obj/item/rogueweapon/shield/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	gloves = /obj/item/clothing/gloves/roguetown/chain
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/metal = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)
	H.cmode_music = 'sound/music/cmode/church/combat_reckoning.ogg'

	//Armor varients here
	var/armors = list("Hauberk")
	if(H.patron?.type != /datum/patron/old_god)
		armors += list("Cuirass")
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	if(H.patron?.type == /datum/patron/old_god)
		armors += list("Psydonic Cuirass")
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq/cleric

	var/armor_choice = tgui_input_list(H, "Choose your MAILLE.", "STAND BEFORE THE DARKNESS.", armors)
	switch(armor_choice)
		if("Hauberk")
			armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
		if("Cuirass")
			armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted
		if("Psydonic Cuirass")
			armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate

	//helmets and cloaks here
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			cloak = /obj/item/clothing/cloak/tabard/psydontabard/black
			helmets += list(
				"Psydonic Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/armet,
				"Psydonic Bucket Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/bucket,
				"Psydonic Volfskulle Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/volfhelm,
				"Greatplumed Psydonic Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/knight/greatplume)
		if(/datum/patron/divine/astrata)
			cloak = /obj/item/clothing/cloak/templar/astratancleric
			helmets += list(
				"Old Astratan Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/astratahelm,
				"Astratan Plumed Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/astratahelm/cleric
				)
		if(/datum/patron/divine/noc)
			cloak = /obj/item/clothing/cloak/tabard/devotee/noc
		if(/datum/patron/divine/abyssor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/abyssor
		if(/datum/patron/divine/dendor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/dendor
		if(/datum/patron/divine/necra)
			cloak = /obj/item/clothing/cloak/templar/necrancleric
			helmets += list("Old Necran Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/necrahelm)
		if (/datum/patron/divine/malum)
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
		if (/datum/patron/divine/eora)
			cloak = /obj/item/clothing/cloak/tabard/devotee/eora
			helmets += list("Old Eoran Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/eoran)
		if (/datum/patron/divine/ravox)
			cloak = /obj/item/clothing/cloak/templar/ravoxcleric
			helmets += list("Ravox Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm/cleric)
		if (/datum/patron/divine/xylix)
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
		if (/datum/patron/divine/pestra)
			cloak = /obj/item/clothing/cloak/tabard/devotee/pestra
		else
			cloak = /obj/item/clothing/cloak/tabard/stabard/crusader/undivided
			helmets += list("Decorated Sugarloaf Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader/gold/cleric)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_1)	//Capped to T1 miracles.
	if(H.mind)
		// HELM CHOICE.
		var/helmchoice = tgui_input_list(H, "Choose your Helm.", "TAKE UP HELMS", helmets)
		if(helmchoice != "None")
			head = helmets[helmchoice]
		// WEAPON CHOICE.
		var/weapons = list("Arming Sword","Longsword","Broadsword","Mace","Flail","Flail, Studded","Whip","Spear","Axe")
		var/weapon_choice = tgui_input_list(H, "Choose your WEAPON.", "TAKE UP YOUR GOD'S ARMS.", weapons)
		switch(weapon_choice)
			if("Arming Sword")
				beltr = /obj/item/rogueweapon/sword
				r_hand = /obj/item/rogueweapon/scabbard/sword
				H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_JOURNEYMAN, TRUE)
			if("Longsword")
				if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
					beltr = /obj/item/rogueweapon/sword/long/oldpsysword
				else
					beltr = /obj/item/rogueweapon/sword/long
				r_hand = /obj/item/rogueweapon/scabbard/sword
				H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_JOURNEYMAN, TRUE)
			if("Broadsword")
				H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_JOURNEYMAN, TRUE)
				r_hand = /obj/item/rogueweapon/scabbard/sword
				beltr = /obj/item/rogueweapon/sword/long/broadsword
			if("Mace")
				H.adjust_skillrank_up_to(/datum/skill/combat/maces, SKILL_LEVEL_JOURNEYMAN, TRUE)
				if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
					beltr = /obj/item/rogueweapon/mace/cudgel/psy/old
				else
					beltr = /obj/item/rogueweapon/mace
			if("Flail")
				H.adjust_skillrank_up_to(/datum/skill/combat/whipsflails, SKILL_LEVEL_JOURNEYMAN, TRUE)
				beltr = /obj/item/rogueweapon/flail
			if("Flail, Studded")
				H.adjust_skillrank_up_to(/datum/skill/combat/whipsflails, SKILL_LEVEL_JOURNEYMAN, TRUE)
				beltr = /obj/item/rogueweapon/flail/alt
			if("Whip")
				H.adjust_skillrank_up_to(/datum/skill/combat/whipsflails, SKILL_LEVEL_JOURNEYMAN, TRUE)
				beltr = /obj/item/rogueweapon/whip
			if("Spear")
				H.adjust_skillrank_up_to(/datum/skill/combat/polearms, SKILL_LEVEL_JOURNEYMAN, TRUE)
				backr = /obj/item/rogueweapon/scabbard/gwstrap
				if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
					r_hand = /obj/item/rogueweapon/spear/silver/psy/old
				else
					r_hand = /obj/item/rogueweapon/spear
			if("Axe")
				H.adjust_skillrank_up_to(/datum/skill/combat/axes, SKILL_LEVEL_JOURNEYMAN, TRUE)
				r_hand = /obj/item/rogueweapon/stoneaxe/woodcut
		var/oaths = list("Cleric - Medicine Training + Supplies","Crusader - Anointed Weapon","None")
		var/oath_choice = tgui_input_list(H, "Choose your OATH.", "PROFESS YOUR BLESSINGS.", oaths)
		switch(oath_choice)
			if("Cleric - Medicine Training + Supplies")
				H.adjust_skillrank_up_to(/datum/skill/misc/medicine, SKILL_LEVEL_APPRENTICE, TRUE)
				l_hand = /obj/item/needle/thorn/cleric //Unique to the Cleric. Far worse than a traditional iron needle, but better than a regular thorn needle - with 10 uses, instead of 5 (or 20, in the former's case).
				beltl = /obj/item/reagent_containers/glass/bottle/rogue/healthpot //No cloth, but a basic potion of lifeblood - similar to the Sorcerer's manna potion. Take the 'Physician's Apprentice' virtue for that, uncapped skills, and more.
			if("Crusader - Anointed Weapon")
				var/silver = list("Anointed Dagger","Anointed Longsword","Anointed Mace","Anointed Morningstar","Anointed Whip","Anointed War Axe","Anointed Spear")
				var/silver_choice = tgui_input_list(H, "Choose your ARM.", "STAND AGAINST PERDITION.", silver) //Trimmed down from the exorcist's usual list, only one option of each weapon-type.
				switch(silver_choice)
					if("Anointed Dagger")
						H.adjust_skillrank_up_to(/datum/skill/combat/knives, SKILL_LEVEL_JOURNEYMAN, TRUE)
						l_hand = /obj/item/rogueweapon/huntingknife/idagger/cleric
					if("Anointed Longsword")
						H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_JOURNEYMAN, TRUE)
						l_hand = /obj/item/rogueweapon/sword/long/cleric
					if("Anointed Mace")
						H.adjust_skillrank_up_to(/datum/skill/combat/maces, SKILL_LEVEL_JOURNEYMAN, TRUE)
						l_hand = /obj/item/rogueweapon/mace/cleric
					if("Anointed Morningstar")
						H.adjust_skillrank_up_to(/datum/skill/combat/whipsflails, SKILL_LEVEL_JOURNEYMAN, TRUE)
						l_hand = /obj/item/rogueweapon/flail/cleric
					if("Anointed Whip")
						H.adjust_skillrank_up_to(/datum/skill/combat/whipsflails, SKILL_LEVEL_JOURNEYMAN, TRUE)
						l_hand = /obj/item/rogueweapon/whip/cleric
					if("Anointed War Axe")
						H.adjust_skillrank_up_to(/datum/skill/combat/axes, SKILL_LEVEL_JOURNEYMAN, TRUE)
						l_hand = /obj/item/rogueweapon/stoneaxe/woodcut/cleric
					if("Anointed Spear")
						H.adjust_skillrank_up_to(/datum/skill/combat/polearms, SKILL_LEVEL_JOURNEYMAN, TRUE)
						l_hand = /obj/item/rogueweapon/spear/cleric
			if("None")
				id = /obj/item/clothing/ring/silver/cleric //Minor restoration of the old silver ring that Clerics could get. Worth less than the other two alternatives, but offers a choice for those who want to remain unspecialized.

	H.set_blindness(0)
	wrists = apply_cleric_pre_equip(H)

/datum/advclass/cleric/cantor
	name = "Cantor"
	tutorial = "You were a bard once - but you've found a new calling. Your eyes have been opened to the divine, now you wander from city to city singing songs and telling tales of your patron's greatness."
	outfit = /datum/outfit/job/roguetown/adventurer/cantor
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_EMPATH)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_WIL = 1,
		STATKEY_SPD = 2,
	)
	subclass_skills = list(
		/datum/skill/misc/music = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass has two choice: You can choose T2 miracles or Bardic Inspirations. Taking songs lower your miracles to T1."

/datum/outfit/job/roguetown/adventurer/cantor/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You were a bard once - but you've found a new calling. Your eyes have been opened to the divine, now you wander from city to city singing songs and telling tales of your patron's greatness."))
	head = /obj/item/clothing/head/roguetown/bardhat
	armor = /obj/item/clothing/suit/roguetown/armor/leather/vest
	backl = /obj/item/storage/backpack/rogue/satchel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/iron
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/special
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	var/is_bard = FALSE
	if(H.mind)
		var/callings = list("Devotion","Inspiration")
		var/calling_choice = tgui_input_list(H, "Devote yourself wholly to your patron, or take up the bard's songs? You cannot walk both paths.", "YOUR CALLING", callings)
		is_bard = (calling_choice == "Inspiration")
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	if(is_bard)
		C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_1)
		var/datum/inspiration/I = new /datum/inspiration(H)
		I.grant_inspiration(H, bard_tier = BARD_T1)
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/vicious_mockery)
	else
		C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_2)
		if (istype (H.patron, /datum/patron/inhumen/zizo))
			if(H.mind)
				H.mind.AddSpell(new /datum/action/cooldown/spell/minion_order)
				H.mind.AddSpell(new /datum/action/cooldown/spell/minion_mark)
	backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)
	H.cmode_music = 'sound/music/cmode/church/combat_reckoning.ogg'
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			if(H.mind)
				var/cloaks = list("Robe", "Tabard")
				var/cloakchoice = tgui_input_list(H,"Choose your covering", "DON THY VESTAMENTS", cloaks)
				switch(cloakchoice)
					if("Robe")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/absolutionistrobe/black, SLOT_CLOAK, TRUE)
					if("Tabard")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/tabard/psydontabard/black, SLOT_CLOAK, TRUE)
		if(/datum/patron/divine/astrata)
			cloak = /obj/item/clothing/cloak/templar/astratancleric
		if(/datum/patron/divine/noc)
			cloak = /obj/item/clothing/cloak/tabard/devotee/noc
		if(/datum/patron/divine/abyssor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/abyssor
		if(/datum/patron/divine/dendor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/dendor
		if(/datum/patron/divine/necra)
			cloak = /obj/item/clothing/cloak/templar/necrancleric
		if (/datum/patron/divine/malum)
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
		if (/datum/patron/divine/eora)
			cloak = /obj/item/clothing/cloak/tabard/devotee/eora
		if (/datum/patron/divine/ravox)
			cloak = /obj/item/clothing/cloak/templar/ravoxcleric
		if (/datum/patron/divine/xylix)
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
		if (/datum/patron/divine/pestra)
			cloak = /obj/item/clothing/cloak/tabard/devotee/pestra
		if (/datum/patron/divine/undivided)
			if(H.mind)
				var/cloaks = list("Cloak", "Tabard")
				var/cloakchoice = tgui_input_list(H,"Choose your covering", "TAKE UP FASHION", cloaks)
				switch(cloakchoice)
					if("Cloak")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/undividedcleric, SLOT_CLOAK, TRUE)
					if("Tabard")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/templar/undividedcleric, SLOT_CLOAK, TRUE)
		else
			cloak = /obj/item/clothing/cloak/cape/crusader
	H.set_blindness(0)
	if(H.mind)
		var/instruments = list("Harp","Lute","Accordion","Guitar","Hurdy-Gurdy","Viola","Vocal Talisman", "Psyaltery", "Flute", "Drum", "Shamisen")
		var/instrument_choice = tgui_input_list(H, "Choose your instrument.", "TAKE UP ARMS", instruments)
		switch(instrument_choice)
			if("Harp")
				backr = /obj/item/rogue/instrument/harp
			if("Lute")
				backr = /obj/item/rogue/instrument/lute
			if("Accordion")
				backr = /obj/item/rogue/instrument/accord
			if("Guitar")
				backr = /obj/item/rogue/instrument/guitar
			if("Hurdy-Gurdy")
				backr = /obj/item/rogue/instrument/hurdygurdy
			if("Viola")
				backr = /obj/item/rogue/instrument/viola
			if("Vocal Talisman")
				backr = /obj/item/rogue/instrument/vocals
			if("Psyaltery")
				backr = /obj/item/rogue/instrument/psyaltery
			if("Flute")
				backr = /obj/item/rogue/instrument/flute
			if("Drum")
				backr = /obj/item/rogue/instrument/drum
			if("Shamisen")
				backr = /obj/item/rogue/instrument/shamisen
	neck = apply_cleric_pre_equip(H)

/datum/advclass/cleric/missionary
	name = "Missionary"
	tutorial = "You are a devout worshipper of the divine with a strong connection to your patron god. You've spent years studying scriptures and serving your deity - now you wander into foreign lands, spreading the word of your faith."
	outfit = /datum/outfit/job/roguetown/adventurer/missionary
	traits_applied = list(TRAIT_HOMESTEAD_EXPERT)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_PER = 2,
		STATKEY_WIL = 1,
		STATKEY_SPD = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN, //always better than cleric oathed paladin
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass has access to T3 miracles, but is weak in martial combat."

/datum/outfit/job/roguetown/adventurer/missionary/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a devout worshipper of the divine with a strong connection to your patron god. You've spent years studying scriptures and serving your deity - now you wander into foreign lands, spreading the word of your faith."))
	backl = /obj/item/storage/backpack/rogue/satchel
	pants = /obj/item/clothing/under/roguetown/trou/leather
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/needle/thorn/cleric = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		)
	beltl = /obj/item/rogueweapon/huntingknife
	H.cmode_music = 'sound/music/cmode/church/combat_acolyte.ogg' // our cleric pre_equip handles cmode music
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			head = /obj/item/clothing/head/roguetown/roguehood/psydon/black
			shoes = /obj/item/clothing/shoes/roguetown/sandals/toga
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			if(H.mind)
				var/cloaks = list("Robe + Tabard", "Robe", "Tabard")
				var/cloakchoice = tgui_input_list(H,"Choose your covering", "DON THY VESTAMENTS", cloaks)
				switch(cloakchoice)
					if("Robe + Tabard")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/absolutionistrobe/black, SLOT_CLOAK, TRUE)
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/tabard/psydontabard/black, SLOT_ARMOR, TRUE) //it looks nicer layered this way and stands out from cantor more
					if("Robe")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/absolutionistrobe/black, SLOT_CLOAK, TRUE) //OG choice
					if("Tabard")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/tabard/psydontabard/black, SLOT_CLOAK, TRUE) //OG choice
		if(/datum/patron/divine/undivided)
			head = /obj/item/clothing/head/roguetown/roguehood/undividedcleric
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/undividedcleric //Only exclusion cause it looks bad without the cloak over it
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			if(H.mind)
				var/cloaks = list("Cloak", "Tabard")
				var/cloakchoice = tgui_input_list(H,"Choose your covering", "TAKE UP FASHION", cloaks)
				switch(cloakchoice)
					if("Cloak")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/undividedcleric, SLOT_CLOAK, TRUE)
					if("Tabard")
						H.equip_to_slot_or_del(new /obj/item/clothing/cloak/templar/undividedcleric, SLOT_CLOAK, TRUE)
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)
		if(/datum/patron/divine/astrata)
			head = /obj/item/clothing/head/roguetown/roguehood/astrata
			cloak = /obj/item/clothing/cloak/templar/astratancleric
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
		if(/datum/patron/divine/noc)
			head = /obj/item/clothing/head/roguetown/roguehood/white
			mask = /obj/item/clothing/mask/rogue/facemask/steel/visor/cleric //trust the plan, see the reference, know the vision.
			cloak = /obj/item/clothing/cloak/tabard/devotee/noc
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/lunar
			wrists = /obj/item/clothing/wrists/roguetown/nocwrappings
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			H.adjust_skillrank(/datum/skill/misc/reading, SKILL_LEVEL_JOURNEYMAN, TRUE) // Really good at reading... does this really do anything? No. BUT it's soulful.
			H.adjust_skillrank(/datum/skill/craft/alchemy, SKILL_LEVEL_APPRENTICE, TRUE)
			ADD_TRAIT(H, TRAIT_ALCHEMY_EXPERT, TRAIT_GENERIC) // we keep this one since adventuring cleric doesnt get it like the regular acolyte.
			H.adjust_skillrank(/datum/skill/magic/arcane, SKILL_LEVEL_APPRENTICE, TRUE) // for their arcane spells, very little CDR and cast speed.
			if(H.mind)
				H.mind.AddSpell(new /datum/action/cooldown/spell/touch/prestidigitation)
			ADD_TRAIT(H, TRAIT_ARCYNE, TRAIT_GENERIC) // So that they can take arcyne potential and not break.
		if(/datum/patron/divine/abyssor)
			head = /obj/item/clothing/head/roguetown/roguehood/abyssor_painter
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/abyssor_painter
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			l_hand = /obj/item/abyssal_marker/tidal
			H.adjust_skillrank(/datum/skill/labor/fishing, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank(/datum/skill/misc/swimming, SKILL_LEVEL_JOURNEYMAN, TRUE)
			ADD_TRAIT(H, TRAIT_WATERBREATHING, TRAIT_GENERIC)
			H.grant_language(/datum/language/abyssal)
		if(/datum/patron/divine/dendor)
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/dendor
			wrists = /obj/item/clothing/wrists/roguetown/wrappings
			shoes = /obj/item/clothing/shoes/roguetown/sandals //So you can't grief them with shards at spawn
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			H.adjust_skillrank(/datum/skill/labor/farming, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/misc/climbing, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank(/datum/skill/misc/hunting, SKILL_LEVEL_NOVICE, TRUE)
			ADD_TRAIT(H, TRAIT_EXPERT_HUNTER, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_OUTDOORSMAN, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_SEEDKNOW, TRAIT_GENERIC) //no free woodwalker, no.

			var/helms = list("Briar Mask (Classic)","Saiga Skull","Antler Hood")
			var/helm_choice = tgui_input_list(H, "Choose your HEADWEAR.", "DENDOR. FATHER. SPIRIT-GUIDE.", helms)
			switch(helm_choice)
				if("Briar Mask (Classic)")
					head = /obj/item/clothing/head/roguetown/dendormask
				if("Saiga Skull")
					head = /obj/item/clothing/head/roguetown/helmet/leather/saiga/druid
				if("Antler Hood")
					head = /obj/item/clothing/head/roguetown/antlerhood

		if(/datum/patron/divine/necra)
			head = /obj/item/clothing/head/roguetown/necrahood
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/necra
			cloak = /obj/item/clothing/cloak/raincloak/mortus //cheaper look than the flowy cloak and robes of the See's Necrans
			shoes = /obj/item/clothing/shoes/roguetown/boots
			shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light/dark //looks better
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_SOUL_EXAMINE, TRAIT_GENERIC)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_APPRENTICE, TRUE) // digging graves and carrying bodies builds muscles probably.
			backpack_contents += list(
		/obj/item/burial_shroud = 1,
		)
			var/list/necra_tools = list("Shovel", "Scythe")
			var/tool_choice = tgui_input_list(H, "A reaper, or a digger?", "HOW WILL YOU APPEASE THE UNDERMAIDEN?", necra_tools)
			switch(tool_choice) // choose wisely... larp or effectiveness?
				if("Shovel")
					l_hand = /obj/item/rogueweapon/shovel
				if("Scythe") // o lawd we farmin
					backr = /obj/item/rogueweapon/scabbard/gwstrap
					l_hand = /obj/item/rogueweapon/scythe
		if (/datum/patron/divine/malum)
			head = /obj/item/clothing/head/roguetown/roguehood //placeholder
			wrists = /obj/item/clothing/wrists/roguetown/wrappings
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			ADD_TRAIT(H, TRAIT_SMITHING_EXPERT, TRAIT_GENERIC)
			H.adjust_skillrank(/datum/skill/craft/blacksmithing, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/armorsmithing, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/weaponsmithing, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/smelting, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/labor/lumberjacking, SKILL_LEVEL_APPRENTICE, TRUE)
		if (/datum/patron/divine/eora)
			backpack_contents[/obj/item/clothing/head/roguetown/eoramask] = 1
			backpack_contents[/obj/item/reagent_containers/eoran_seed] = 1
			l_hand = /obj/item/rogueweapon/huntingknife/scissors
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			ADD_TRAIT(H, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_EMPATH, TRAIT_GENERIC)
			// 90% of eorans i see are farming to tend to their tree and/or cooking. they also get sewing -- arts and crafts.
			H.adjust_skillrank(/datum/skill/craft/sewing, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/labor/farming, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/cooking, SKILL_LEVEL_APPRENTICE, TRUE)
			var/robes = list("Modest","Exposed")
			var/robe_choice = tgui_input_list(H, "Choose your ROBES.", "TAKE UP ROBES.", robes)
			switch(robe_choice) // This feels wrong to do but I am unsure how else to do it
				if("Modest")
					cloak = /obj/item/clothing/suit/roguetown/shirt/robe/eora
				if("Exposed")
					cloak = /obj/item/clothing/suit/roguetown/shirt/robe/eora/alt
		if (/datum/patron/divine/xylix) //we need more Xylix stuff for advs, this fit is horrible
			head = /obj/item/clothing/head/roguetown/roguehood/white
			mask = /obj/item/clothing/mask/rogue/xylixmask
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/white
			wrists = /obj/item/clothing/wrists/roguetown/wrappings
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.adjust_skillrank_up_to(/datum/skill/misc/climbing, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank(/datum/skill/misc/lockpicking, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/misc/music, SKILL_LEVEL_EXPERT, TRUE)
			H.cmode_music = 'sound/music/combat_jester.ogg'
			var/datum/inspiration/I = new /datum/inspiration(H)
			I.grant_inspiration(H, bard_tier = BARD_T2) //(NGL Xylix needs better high-end miracles vs clutching off this system, until then, untouched)
			if(H.mind)
				var/instruments = list("Harp","Lute","Accordion","Guitar","Hurdy-Gurdy","Viola","Vocal Talisman", "Psyaltery", "Flute", "Drum", "Shamisen")
				var/instrument_choice = tgui_input_list(H, "Choose your instrument.", "TAKE UP ARMS", instruments)
				H.set_blindness(0)
				switch(instrument_choice)
					if("Harp")
						l_hand = /obj/item/rogue/instrument/harp
					if("Lute")
						l_hand = /obj/item/rogue/instrument/lute
					if("Accordion")
						l_hand = /obj/item/rogue/instrument/accord
					if("Guitar")
						l_hand = /obj/item/rogue/instrument/guitar
					if("Hurdy-Gurdy")
						l_hand = /obj/item/rogue/instrument/hurdygurdy
					if("Viola")
						l_hand = /obj/item/rogue/instrument/viola
					if("Vocal Talisman")
						l_hand = /obj/item/rogue/instrument/vocals
					if("Psyaltery")
						l_hand = /obj/item/rogue/instrument/psyaltery
					if("Flute")
						l_hand = /obj/item/rogue/instrument/flute
					if("Drum")
						l_hand = /obj/item/rogue/instrument/drum
					if("Shamisen")
						l_hand = /obj/item/rogue/instrument/shamisen
		if (/datum/patron/divine/pestra)
			head = /obj/item/clothing/head/roguetown/roguehood/black
			cloak = /obj/item/clothing/cloak/tabard/devotee/pestra
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/phys
			gloves = /obj/item/clothing/gloves/roguetown/angle/phys/cleric
			shoes = /obj/item/clothing/shoes/roguetown/boots
			belt = /obj/item/storage/belt/rogue/leather/black
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.adjust_skillrank_up_to(/datum/skill/misc/medicine, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/craft/alchemy, SKILL_LEVEL_JOURNEYMAN, TRUE)
			ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
		if (/datum/patron/divine/ravox)
			head = /obj/item/clothing/head/roguetown/roguehood/ravox
			cloak = /obj/item/clothing/cloak/templar/ravoxcleric
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shoes = /obj/item/clothing/shoes/roguetown/gladiator //ARE YOU NOT ENTERTAINED?!!
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_JOURNEYMAN, TRUE)
			ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)
		if(/datum/patron/inhumen/zizo)
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/black //evil ass cultist mage look
			head = /obj/item/clothing/head/roguetown/roguehood/black
			shoes = /obj/item/clothing/shoes/roguetown/boots
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.mind?.AddSpell(new /datum/action/cooldown/spell/minion_order)
			H.mind?.AddSpell(new /datum/action/cooldown/spell/minion_mark)
		if(/datum/patron/inhumen/graggar)
			shoes = /obj/item/clothing/shoes/roguetown/boots/furlinedboots //tribal-esc shaman look
			gloves = /obj/item/clothing/gloves/roguetown/angle/gronnfur/cleric //role-unique
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown

			var/helms = list("Skull Mask + Hood (Classic)","Saiga Skull","Antler Hood")
			var/helm_choice = tgui_input_list(H, "Choose your HEADWEAR.", "SHATTER YOUR BINDS.", helms)
			switch(helm_choice) //like dendor, consider these as "lesser trophies" and asimilar of a shaman
				if("Skull Mask + Hood (Classic)")
					head = /obj/item/clothing/head/roguetown/roguehood/black
					mask = /obj/item/clothing/mask/rogue/skullmask
				if("Saiga Skull")
					head = /obj/item/clothing/head/roguetown/helmet/leather/saiga/druid
				if("Antler Hood")
					head = /obj/item/clothing/head/roguetown/antlerhood
		else
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			armor = /obj/item/clothing/suit/roguetown/shirt/robe //placeholder, anyone who doesn't have cool patron drip sprites just gets generic robes
			head = /obj/item/clothing/head/roguetown/roguehood
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T3, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_3)	//Minor regen, capped to T3, parity with other Holy and/or Arcyne caster - no others spend 15 minutes idling only to unlock their entire potencial.
	if(H.mind)
		var/weapons = list("Woodstaff", "Quarterstaff")
		if(HAS_TRAIT(H, TRAIT_INK_AFFINITY)) // only painter-path abyssorites get this on missionary
			weapons |= list("Healing Paintbrush", "Offensive Paintbrush")
		var/weapon_choice = tgui_input_list(H, "Choose your weapon.", "TAKE UP ARMS", weapons)
		switch(weapon_choice)
			if("Woodstaff")
				r_hand = /obj/item/rogueweapon/woodstaff
			if("Quarterstaff")
				r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff/iron
			if("Healing Paintbrush")
				r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff/steel/paint_heal
			if("Offensive Paintbrush")
				r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff/steel/paint
	if(istype(H.patron, /datum/patron/divine))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
	if(istype(H.patron, /datum/patron/inhumen))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast/inhumen)
	if(istype(H.patron, /datum/patron/old_god))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/psydon/enduring_blast) //99% rock chance, 1% boulder, hilarious.
	neck = apply_cleric_pre_equip(H)
	if(istype(H.patron, /datum/patron/divine/dendor)) // ONLY missionary gets this, its meant to be a limited language.
		H.grant_language (/datum/language/beast)
	if(HAS_TRAIT(H, TRAIT_INK_AFFINITY)) // TEMPORARY because doing this any other way would make this conflict with #10334 CHANGE THIS BEFORE FULLMERGE
		H.mind?.RemoveSpell(/datum/action/cooldown/spell/projectile/divine_blast) // given on local
		H.mind?.RemoveSpell(/datum/action/cooldown/spell/projectile/divine_bolt) // given on live as of current tm
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_bolt/painter) // and finally, the replacement

	beltr = /obj/item/flashlight/flare/torch/lantern //post-belt application we put this onto your hip
