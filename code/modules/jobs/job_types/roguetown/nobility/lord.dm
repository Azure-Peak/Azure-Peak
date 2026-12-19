GLOBAL_VAR(lordsurname)
GLOBAL_LIST_EMPTY(lord_titles)

/datum/job/roguetown/lord
	title = "Grand Duke"
	f_title = "Grand Duchess"
	flag = LORD
	department_flag = NOBLEMEN
	faction = "Station"
	total_positions = 1
	spawn_positions = 1
	selection_color = JCOLOR_NOBLE
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_OOZE)
	allowed_patrons = NON_PSYDON_PATRONS
	allowed_sexes = list(MALE, FEMALE)
	advclass_cat_rolls = list(CTAG_LORD = 20)

	spells = list(
		/obj/effect/proc_holder/spell/self/grant_title,
		/obj/effect/proc_holder/spell/self/convertrole/servant,
		/obj/effect/proc_holder/spell/self/convertrole/guard,
		/obj/effect/proc_holder/spell/self/grant_nobility,
		/obj/effect/proc_holder/spell/self/convertrole/bog
	)
	outfit = /datum/outfit/job/roguetown/lord
	visuals_only_outfit = /datum/outfit/job/roguetown/lord/visuals

	display_order = JDO_LORD
	tutorial = "Elevated upon your throne through a web of intrigue and political upheaval, you are the absolute authority of these lands and at the center of every plot within it. Every man, woman and child is envious of your position and would replace you in less than a heartbeat: Show them the error of their ways."
	whitelist_req = FALSE
	min_pq = 50 //staff request
	max_pq = null
	round_contrib_points = 4
	quest_claim_barred = TRUE
	give_bank_account = 250
	cmode_music = 'sound/music/combat_noble.ogg'

	// Can't use the Throat when you can't talk properly or.. at all for that matter.
	vice_restrictions = list(/datum/charflaw/mute, /datum/charflaw/unintelligible, /datum/charflaw/wanted)

	job_subclasses = list(
		/datum/advclass/lord/warrior,
		/datum/advclass/lord/merchant,
		/datum/advclass/lord/mage,
		/datum/advclass/lord/inbred
	)
	default_subprefs = list("favorite_advclass" = null, "primcolor" = null, "seccolor" = null, "relationship" = null, "affections" = null, "heirs" = null)

/datum/outfit/job/roguetown/lord
	job_bitflag = BITFLAG_ROYALTY
	has_loadout = TRUE

/datum/job/roguetown/lord/update_subprefs_window(mob/user)
	if(!advclass_cat_rolls)
		return
	var/client/C = usr.client
	if(!C || !C.prefs)
		return
	var/list/roleprefs = get_roleprefs(C)
	var/datum/advclass/favorite = roleprefs["favorite_advclass"]
	var/favorite_name = favorite ? favorite::name : "Choose"
	var/relationship = (roleprefs["relationship"] in GLOB.ducal_relationship_choices) ? roleprefs["relationship"] : "Choose"
	var/list/affections = normalize_ducal_affection_selection(roleprefs["affections"])
	roleprefs["affections"] = affections
	var/affections_display = length(affections) ? english_list(affections) : "Choose"
	var/heirs = (roleprefs["heirs"] in GLOB.ducal_heir_choices) ? roleprefs["heirs"] : "Choose"
	var/HTML = {"
		<i>You can choose a favorite subclass here. You'll automatically select this subclass on roundstart if possible.</i><br/><br/>
		<b>Selected class:</b> <a href="?src=[REF(src)];class=1">[favorite_name]</a><br/>
		<i>You can choose your ducal colors here; this will only take effect if both are set.</i><br/>
		<b>Primary color:</b> <a href="?src=[REF(src)];primcolor=1">[roleprefs["primcolor"] || "Choose"]</a><br/>
		<b>Secondary color:</b> <a href="?src=[REF(src)];seccolor=1">[roleprefs["seccolor"] || "Choose"]</a><br/>
		<hr/><b>Your story and lineage</b><br/>
		<i>Complete these choices to skip the lineage prompt on spawn.</i><br/>
		<b>My relationship status is:</b> <a href="?src=[REF(src)];ducal_relationship=1">[relationship]</a><br/>"}
	if(relationship == DUCAL_RELATIONSHIP_MARRIED || relationship == DUCAL_RELATIONSHIP_POLYGAMOUS)
		HTML += {"<b>My affections lay with:</b> [affections_display]<br/>"}
		for(var/choice_index in 1 to length(GLOB.ducal_affection_choices))
			var/choice = GLOB.ducal_affection_choices[choice_index]
			var/checkbox = (choice in affections) ? "&#x2611;" : "&#x2610;"
			HTML += "<a href='?src=[REF(src)];ducal_affection_toggle=[choice_index]'>[checkbox] [choice]</a> "
		HTML += "<br/>"
	else
		HTML += {"<b>My affections lay with:</b> Only applicable when married or polygamous<br/>"}
	HTML += {"
		<b>The heirs to the crown are my:</b> <a href="?src=[REF(src)];ducal_heirs=1">[heirs]</a><br/>
		<center><a href="?src=[REF(src)];subprefsexit=1">EXIT</a>\t\t<a href="?src=[REF(src)];subprefsreset=1">RESET</a></center>"}
	// the fact that the window width/height will be different each time is the main reason this isn't all done in a parent proc on /datum/job
	var/datum/browser/popup = new(user, "[JOB_SUBPREFS_WINDOW_ID]", "<div align='center'>[title] Preferences</div>", 500, 500)
	popup.set_content(HTML)
	popup.open(FALSE)
	if(winexists(usr, "[JOB_SUBPREFS_WINDOW_ID]"))
		winset(usr, "[JOB_SUBPREFS_WINDOW_ID]", "focus=true")

/datum/job/roguetown/lord/Topic(href, list/href_list)
	. = ..()
	var/client/C = usr.client
	if(!C || !C.prefs)
		return
	var/list/roleprefs = get_roleprefs(C)
	if(href_list["primcolor"])
		var/choice = tgui_input_list(usr, "Choose a Primary Color", "ROYAL STANDARD", COLOR_MAP)
		if(choice)
			roleprefs["primcolor"] = choice
			update_subprefs_window(usr)
	if(href_list["seccolor"])
		var/choice = tgui_input_list(usr, "Choose a Secondary Color", "ROYAL STANDARD", COLOR_MAP)
		if(choice)
			roleprefs["seccolor"] = choice
			update_subprefs_window(usr)
	if(href_list["ducal_relationship"])
		var/list/choices = GLOB.ducal_relationship_choices + list("Unset")
		var/choice = tgui_input_list(usr, "My relationship status is...", "YOUR STORY AND LINEAGE", choices)
		if(choice in choices)
			roleprefs["relationship"] = choice == "Unset" ? null : choice
			update_subprefs_window(usr)
	if(href_list["ducal_affection_toggle"] && (roleprefs["relationship"] == DUCAL_RELATIONSHIP_MARRIED || roleprefs["relationship"] == DUCAL_RELATIONSHIP_POLYGAMOUS))
		var/choice_index = text2num(href_list["ducal_affection_toggle"])
		if(choice_index >= 1 && choice_index <= length(GLOB.ducal_affection_choices))
			var/choice = GLOB.ducal_affection_choices[choice_index]
			var/list/affections = normalize_ducal_affection_selection(roleprefs["affections"])
			if(choice in affections)
				affections -= choice
			else
				affections += choice
			roleprefs["affections"] = affections
			update_subprefs_window(usr)
	if(href_list["ducal_heirs"])
		var/list/choices = GLOB.ducal_heir_choices + list("Unset")
		var/choice = tgui_input_list(usr, "The heirs to the crown are my...", "YOUR STORY AND LINEAGE", choices)
		if(choice in choices)
			roleprefs["heirs"] = choice == "Unset" ? null : choice
			update_subprefs_window(usr)

/datum/job/roguetown/lord/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	. = ..()
	if(L)
		GLOB.lordsurname = get_lord_surname(L.real_name)
		SSticker.set_ruler_mob(L)
		var/realm = SSticker.realm_name || "Azure Peak"
		to_world("<b><span class='notice'><span class='big'>[L.real_name] is [SSticker.rulertype] of [realm].</span></span></b>")
		announce_ruling_faction(L)
		if(istype(SSticker.regentmob, /mob/living/carbon/human))
			var/mob/living/carbon/human/regentbuddy = SSticker.regentmob
			to_chat(L, span_notice("Word reached me on the approach that [regentbuddy.real_name], the [regentbuddy.job], served as regent in my absence."))
		SSticker.regentmob = null //Time for regent to give up the position.

		GLOB.ducal_heir_relationship = null
		GLOB.ducal_lineage_ruler = null
		GLOB.ducal_lineage_ruler_mind = null
		GLOB.ducal_relationship_status = null
		if(STATION_TIME_PASSED() <= 30 MINUTES)
			spawn(50){
				var/list/prefs = get_roleprefs(L.client)
				if(prefs && prefs["primcolor"] && prefs["seccolor"])
					var/prim = COLOR_MAP[prefs["primcolor"]]
					var/sec = COLOR_MAP[prefs["seccolor"]]
					GLOB.lordprimary = prim
					GLOB.lordsecondary = sec
					for(var/obj/O in GLOB.lordcolor)
						O.lordcolor(prim,sec)
					for(var/turf/T in GLOB.lordcolor)
						T.lordcolor(prim,sec)
			}

/datum/outfit/job/roguetown/lord
	neck = /obj/item/clothing/neck/roguetown/ornateamulet/noble
	belt = /obj/item/storage/belt/rogue/leather/plaquegold
	beltr = /obj/item/rogueweapon/scabbard/sword/royal
	pants = /obj/item/clothing/under/roguetown/tights/puritan
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy //DNR guarrenteed role, won't save you since your legs are unarmored by default, but it at least prevents a cheap swift-intent gutspill ending you.
	shoes = /obj/item/clothing/shoes/roguetown/rosa/nine
	id = /obj/item/scomstone/garrison

/datum/outfit/job/roguetown/lord/pre_equip(mob/living/carbon/human/H)
	..()
	if(SSroguemachine.crown == null || (QDELETED(SSroguemachine.crown)))
		SSroguemachine.crown = null
		head = /obj/item/clothing/head/roguetown/crown/serpcrown
	else
		to_chat(H, span_warning("My crown must be yet in the realm. I shall search it out."))
	if(should_wear_femme_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/shirt/dress/royal
		cloak = /obj/item/clothing/cloak/lordcloak/ladycloak
		wrists = /obj/item/clothing/wrists/roguetown/royalsleeves
	else if(should_wear_masc_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/shirt/dress/royal/prince/lord
		cloak = /obj/item/clothing/cloak/lordcloak
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes/gold
	if(H.wear_mask)
		if(istype(H.wear_mask, /obj/item/clothing/mask/rogue/eyepatch))
			qdel(H.wear_mask)
			mask = /obj/item/clothing/mask/rogue/lordmask
		if(istype(H.wear_mask, /obj/item/clothing/mask/rogue/eyepatch/left))
			qdel(H.wear_mask)
			mask = /obj/item/clothing/mask/rogue/lordmask/l
	ADD_TRAIT(H, TRAIT_NOBLE, TRAIT_GENERIC)

//	SSticker.rulermob = H
/**
	Warrior Lord subclass. An evolution from the Daring Twit. This is the original Lord Class.
*/
/datum/advclass/lord/warrior
	name = "Valiant Warrior"
	tutorial = "You're a noble warrior. You rose to your rank through your own strength and skill, whether by leading your men or by fighting alongside them. Or perhaps you are none of that, but simply a well-trained heir elevated to the position of Lord. You're trained in the usage of heavy armor, and knows swordsmanship well."
	outfit = /datum/outfit/job/roguetown/lord/warrior
	category_tags = list(CTAG_LORD)
	traits_applied = list(TRAIT_NOBLE, TRAIT_HEAVYARMOR, TRAIT_DNR)
	subclass_stats = list(
		STATKEY_LCK = 5,
		STATKEY_INT = 3,
		STATKEY_WIL = 3,
		STATKEY_PER = 2,
		STATKEY_SPD = 1,
		STATKEY_STR = 1,
	)
	age_mod = /datum/class_age_mod/grand_duke
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)

	subclass_virtues = list(
		/datum/virtue/utility/riding
	)

	subclass_stashed_items = list(
		"Ducal Caparison (Saiga)" = /obj/item/caparison/azure,
		"Fogbeast Caparison" = /obj/item/caparison/fogbeast)

/datum/outfit/job/roguetown/lord/warrior/pre_equip(mob/living/carbon/human/H)
	..()
	l_hand = /obj/item/rogueweapon/lordscepter
	//assigned per subclass to prevent duplication glitches with items
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/storage/keyring/lord = 1,
		/obj/item/storage/belt/rogue/pouch/coins/veryrich = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/decorated = 1,
		/obj/item/blueprint/mace_mushroom = 1,
		/obj/item/hunting_map/white_stag = 1,
		/obj/item/rogueweapon/scabbard/sheath/royal = 1
	)

/**
	Merchant Lord subclass. Consider this an evolution from Sheltered Aristocrat.
	Gets the same weighted 12 statspread + 5 fortune, but no strength. +2 Int, trade 2 End for 2 Perception. Keep speed. Deals gotta be quick.
	Get nice traits for seeing price, secular appraise and keen ears for spying.
	Weapon skills are worse across the board compared to the warrior lord, apprentice only.
	Has a high noble income plus a starting pouch with insane amount of money.
*/
/datum/advclass/lord/merchant
	name = "Merchant Lord"
	tutorial = "You were always talented with coins and trade. And your talents have brought you to the position of the Lord of Azure Peak. You could be a merchant who bought his way into nobility and power, or an exceptionally talented noble who were inclined to be good with coins. Fighting directly is not your forte\
	But you have plenty of wealth, keen ears, and know a good deal from a bad one."
	outfit = /datum/outfit/job/roguetown/lord/merchant
	category_tags = list(CTAG_LORD)
	noble_income = 275 // Decently high but shouldn't remove any need for economic management
	traits_applied = list(TRAIT_NOBLE, TRAIT_SEEPRICES, TRAIT_CICERONE, TRAIT_KEENEARS, TRAIT_MEDIUMARMOR, TRAIT_DNR)
	subclass_stats = list(
		STATKEY_LCK = 5,
		STATKEY_INT = 5,
		STATKEY_PER = 4,
		STATKEY_SPD = 1,
		STATKEY_WIL = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT, // Weapons suitable for defending yourself as a merchant.
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_MASTER,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
	)

	subclass_virtues = list(
		/datum/virtue/utility/riding
	)

	subclass_stashed_items = list(
		"Ducal Caparison (Saiga)" = /obj/item/caparison/azure,
		"Fogbeast Caparison" = /obj/item/caparison/fogbeast)

/datum/outfit/job/roguetown/lord/merchant/pre_equip(mob/living/carbon/human/H)
	..()
	l_hand = /obj/item/rogueweapon/lordscepter
	//assigned per subclass to prevent duplication glitches with items
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/storage/keyring/lord = 1,
		/obj/item/storage/belt/rogue/pouch/coins/veryrich = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/decorated = 1,
		/obj/item/blueprint/mace_mushroom = 1,
		/obj/item/hunting_map/white_stag = 1,
		/obj/item/rogueweapon/scabbard/sheath/royal = 1
	)
	if(H.mind)
		H.mind.AddSpell(new /obj/effect/proc_holder/spell/invoked/appraise/secular)

/**
	Mage Lord subclass. Prince mage is a thing.
	Light on skills, has some combat skills mage normally doesn't have. 18 pts so people don't complain they are better.
	Stats is better than mage associate and magic heir. +12 total.
	Mage armor and no armor training.


	King's addition: Porting this to Azure after a long time. May adjust later to compromise with other vision for the role. Also gave them a fucking satchel.
*/
/datum/advclass/lord/mage
	name = "Mage Lord"
	tutorial = "Despite spending your younger years focused on reading and the wonders of the arcyne, it came the time for you to take the throne. Now you rule not only by crown and steel, but by spell and wit, show those who doubted your time buried in books was well spent how wrong they were."
	outfit = /datum/outfit/job/roguetown/lord/mage
	category_tags = list(CTAG_LORD)
	traits_applied = list(TRAIT_NOBLE, TRAIT_ARCYNE, TRAIT_ALCHEMY_EXPERT, TRAIT_DNR)
	subclass_stats = list(
		STATKEY_LCK = 5,
		STATKEY_INT = 4,
		STATKEY_PER = 2,
		STATKEY_WIL = 1,
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 1, "minor" = 1, "utilities" = 5, "ward" = TRUE)
	subclass_skills = list(
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/arcyne = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_MASTER,
		/datum/skill/magic/arcane = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
	)

	subclass_virtues = list(
		/datum/virtue/utility/riding
	)

	subclass_stashed_items = list(
		"Ducal Caparison (Saiga)" = /obj/item/caparison/azure,
		"Fogbeast Caparison" = /obj/item/caparison/fogbeast)

/datum/outfit/job/roguetown/lord/mage/pre_equip(mob/living/carbon/human/H)
	..()
	l_hand = /obj/item/rogueweapon/lordscepter
	//assigned per subclass to prevent duplication glitches with items
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/storage/keyring/lord = 1,
		/obj/item/storage/belt/rogue/pouch/coins/veryrich = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/arcyne = 1,
		/obj/item/rogueweapon/scabbard/sheath/royal = 1,
		/obj/item/blueprint/mace_mushroom = 1,
		/obj/item/hunting_map/white_stag = 1,
		/obj/item/rogueweapon/spellbook/greater = 1
	)

/**
	Inbred Lord subclass. A joke class, evolution of the Inbred Wastrel.
	Literally the same stat line and skills line, but with one exception - 10 Fortune.
	Why? Because it is funny, that's why. They also have heavy armor training.
	The fact that the inbred wastrel with 20 fortune and critical weakness
	can get into heavy armor and try to fight is hilarious.
*/
/datum/advclass/lord/inbred
	name = "Inbred Lord"
	tutorial = "Psydon and Astrata smiles upon you. For despite your inbred and weak body, and your family's conspiracies to remove you from succession, you have somehow become the Lord of Azure Peak. May your reign lasts a hundred years."
	outfit = /datum/outfit/job/roguetown/lord/inbred
	category_tags = list(CTAG_LORD)
	traits_applied = list(TRAIT_NOBLE, TRAIT_CRITICAL_WEAKNESS, TRAIT_NORUN, TRAIT_HEAVYARMOR, TRAIT_GOODLOVER, TRAIT_DNR)
	subclass_stats = list(
		STATKEY_LCK = 10,
		STATKEY_INT = -2,
		STATKEY_PER = -2,
		STATKEY_CON = -2,
		STATKEY_WIL = -2,
		STATKEY_STR = -2,
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/riding = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
	)

	subclass_virtues = list(
		/datum/virtue/utility/riding
	)

	subclass_stashed_items = list(
		"Ducal Caparison (Saiga)" = /obj/item/caparison/azure,
		"Fogbeast Caparison" = /obj/item/caparison/fogbeast)

/datum/outfit/job/roguetown/lord/inbred/pre_equip(mob/living/carbon/human/H)
	..()
	l_hand = /obj/item/rogueweapon/lordscepter
	//assigned per subclass to prevent duplication glitches with items
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/storage/keyring/lord = 1,
		/obj/item/storage/belt/rogue/pouch/coins/veryrich = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/decorated = 1,
		/obj/item/blueprint/mace_mushroom = 1,
		/obj/item/hunting_map/white_stag = 1,
		/obj/item/rogueweapon/scabbard/sheath/royal = 1
	)
	H.adjust_skillrank(/datum/skill/combat/crossbows, pick(0,1), TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, pick(0,0,1), TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, pick(0,1), TRUE)

/datum/outfit/job/roguetown/lord/visuals/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/crown/fakecrown //Prevents the crown of woe from happening again.

/proc/get_lord_surname(lord_name)
	if(!lord_name)
		return null
	var/list/chopped_name = splittext(lord_name, " ")
	if(length(chopped_name) > 1)
		chopped_name.Cut(1, 2)
		return jointext(chopped_name, " ")
	return "of [lord_name]"

/proc/royal_name_with_surname(current_name, surname, preserve_original = FALSE)
	if(preserve_original)
		return "[current_name] [surname]"
	var/list/chopped_name = splittext(current_name, " ")
	return "[chopped_name[1]] [surname]"

/proc/give_lord_surname(mob/living/carbon/human/family_guy, preserve_original = FALSE, surname)
	if(isnull(surname))
		surname = GLOB.lordsurname
	if(!surname)
		return
	var/new_name = royal_name_with_surname(family_guy.real_name, surname, preserve_original)
	if(new_name != family_guy.real_name)
		var/old_name = family_guy.real_name
		family_guy.update_known_name(new_name)
		for(var/mob/living/carbon/human/spouse as anything in GLOB.human_list)
			if(family_guy.marriedto == spouse.real_name && spouse.marriedto == old_name)
				spouse.marriedto = new_name
		family_guy.fully_replace_character_name(old_name, new_name)
		SStreasury?.rename_account(family_guy, new_name)
	return family_guy.real_name

/obj/effect/proc_holder/spell/self/grant_title
	name = "Grant Title"
	desc = "Grant someone a title of honor... Or shame."
	overlay_state = "recruit_titlegrant"
	antimagic_allowed = TRUE
	recharge_time = 100
	/// Maximum range for title granting
	var/title_range = 3
	/// Maximum length for the title
	var/title_length = 42

/obj/effect/proc_holder/spell/self/grant_title/cast(list/targets, mob/user = usr)
	. = ..()
	var/granted_title = input(user, "What title do you wish to grant?", "[name]") as null|text
	granted_title = reject_bad_text(granted_title, title_length)
	if(!granted_title)
		return
	var/list/recruitment = list()
	for(var/mob/living/carbon/human/village_idiot in (get_hearers_in_view(title_range, user) - user))
		//not allowed
		if(!can_title(village_idiot))
			continue
		recruitment[village_idiot.name] = village_idiot
	if(!length(recruitment))
		to_chat(user, span_warning("There are no potential honoraries in range."))
		return
	var/inputty = tgui_input_list(user, "Select an honorary!", "[name]", recruitment)
	if(inputty)
		var/mob/living/carbon/human/recruit = recruitment[inputty]
		if(!QDELETED(recruit) && (recruit in get_hearers_in_view(title_range, user)))
			INVOKE_ASYNC(src, PROC_REF(village_idiotify), recruit, user, granted_title)
		else
			to_chat(user, span_warning("Honorific failed!"))
	else
		to_chat(user, span_warning("Honorific cancelled."))

/obj/effect/proc_holder/spell/self/grant_title/proc/can_title(mob/living/carbon/human/recruit)
	//wtf
	if(QDELETED(recruit))
		return FALSE
	//need a mind
	if(!recruit.mind)
		return FALSE
	//need to see their damn face
	if(!recruit.get_face_name(null))
		return FALSE
	return TRUE

/obj/effect/proc_holder/spell/self/grant_title/proc/village_idiotify(mob/living/carbon/human/recruit, mob/living/carbon/human/recruiter, granted_title)
	if(QDELETED(recruit) || QDELETED(recruiter) || !granted_title)
		return FALSE
	if(GLOB.lord_titles[recruit.real_name])
		recruiter.say("I HEREBY STRIP YOU, [uppertext(recruit.name)], OF THE TITLE OF [uppertext(GLOB.lord_titles[recruit.real_name])]!")
		GLOB.lord_titles -= recruit.real_name
		return FALSE
	recruiter.say("I HEREBY GRANT YOU, [uppertext(recruit.name)], THE TITLE OF [uppertext(granted_title)]!")
	GLOB.lord_titles[recruit.real_name] = granted_title
	return TRUE

/obj/effect/proc_holder/spell/self/grant_nobility
	name = "Grant Nobility"
	desc = "Make someone a noble, or strip them of their nobility."
	overlay_state = "recruit_titlegrant"
	antimagic_allowed = TRUE
	recharge_time = 100
	/// Maximum range for nobility granting
	var/nobility_range = 3

/obj/effect/proc_holder/spell/self/grant_nobility/cast(list/targets, mob/user = usr)
	. = ..()
	var/list/recruitment = list()
	for(var/mob/living/carbon/human/village_idiot in (get_hearers_in_view(nobility_range, user) - user))
		//not allowed
		if(!can_nobility(village_idiot))
			continue
		recruitment[village_idiot.name] = village_idiot
	if(!length(recruitment))
		to_chat(user, span_warning("There are no potential honoraries in range."))
		return
	var/inputty = tgui_input_list(user, "Select an honorary!", "[name]", recruitment)
	if(inputty)
		var/mob/living/carbon/human/recruit = recruitment[inputty]
		if(!QDELETED(recruit) && (recruit in get_hearers_in_view(nobility_range, user)))
			INVOKE_ASYNC(src, PROC_REF(grant_nobility), recruit, user)
		else
			to_chat(user, span_warning("Honorific failed!"))
	else
		to_chat(user, span_warning("Honorific cancelled."))

/obj/effect/proc_holder/spell/self/grant_nobility/proc/can_nobility(mob/living/carbon/human/recruit)
	//wtf
	if(QDELETED(recruit))
		return FALSE
	//need a mind
	if(!recruit.mind)
		return FALSE
	//need to see their damn face
	if(!recruit.get_face_name(null))
		return FALSE
	if(HAS_TRAIT(recruit, TRAIT_DEFILED_NOBLE)) // Their lux was tainted by evil matthios rite. They are utterly fucked.
		return FALSE
	return TRUE

/obj/effect/proc_holder/spell/self/grant_nobility/proc/grant_nobility(mob/living/carbon/human/recruit, mob/living/carbon/human/recruiter)
	if(QDELETED(recruit) || QDELETED(recruiter))
		return FALSE
	if(HAS_TRAIT(recruit, TRAIT_NOBLE))
		if(!(recruit.job in GLOB.foreign_positions))
			recruiter.say("I HEREBY STRIP YOU, [uppertext(recruit.name)], OF NOBILITY!!")
			REMOVE_TRAIT(recruit, TRAIT_NOBLE, TRAIT_GENERIC)
			REMOVE_TRAIT(recruit, TRAIT_NOBLE, TRAIT_VIRTUE)
			return FALSE
		else
			to_chat(recruiter, span_warning("Their nobility is not mine to strip!"))
			return FALSE
	recruiter.say("I HEREBY GRANT YOU, [uppertext(recruit.name)], NOBILITY!")
	ADD_TRAIT(recruit, TRAIT_NOBLE, TRAIT_GENERIC)
	return TRUE

/obj/effect/proc_holder/spell/self/convertrole
	name = "Recruit Beggar"
	desc = "Recruit someone to your cause."
	overlay_state = "recruit_bog"
	antimagic_allowed = TRUE
	recharge_time = 100
	/// Role given if recruitment is accepted
	var/new_role = "Beggar"
	/// Faction shown to the user in the recruitment prompt
	var/recruitment_faction = "Beggars"
	/// Message the recruiter gives
	var/recruitment_message = "Serve the beggars, %RECRUIT!"
	/// Range to search for potential recruits
	var/recruitment_range = 3
	/// Say message when the recruit accepts
	var/accept_message = "I will serve!"
	/// Say message when the recruit refuses
	var/refuse_message = "I refuse."
	ignore_los = 1 // this needs to ignore normal "range", it looks like
	range = 3
	/// traits to apply on recruitment - currently only used to let new maids use the vomitorium to cook
	/// since that's an administrative thing not an innate trait
	var/applied_traits = list()

/obj/effect/proc_holder/spell/self/convertrole/cast(list/targets,mob/user = usr)
	. = ..()
	var/list/recruitment = list()
	for(var/mob/living/carbon/human/recruit in (get_hearers_in_view(recruitment_range, user) - user))
		//not allowed
		if(!can_convert(recruit))
			continue
		recruitment[recruit.name] = recruit
	if(!length(recruitment))
		to_chat(user, span_warning("There are no potential recruits in range."))
		return
	var/inputty = tgui_input_list(user, "Select a potential recruit!", "[name]", recruitment)
	if(inputty)
		var/mob/living/carbon/human/recruit = recruitment[inputty]
		if(!QDELETED(recruit) && (recruit in get_hearers_in_view(recruitment_range, user)))
			INVOKE_ASYNC(src, PROC_REF(convert), recruit, user)
		else
			to_chat(user, span_warning("Recruitment failed!"))
	else
		to_chat(user, span_warning("Recruitment cancelled."))

/obj/effect/proc_holder/spell/self/convertrole/proc/can_convert(mob/living/carbon/human/recruit)
	//wtf
	if(QDELETED(recruit))
		return FALSE
	//need a mind
	if(!recruit.mind)
		return FALSE
	//only migrants and peasants
	if(!(recruit.job in GLOB.peasant_positions) && \
		!(recruit.job in GLOB.burgher_positions) && \
		!(recruit.job in GLOB.wanderer_positions) && \
		//unique case to re-allow deserters to recruit wretches but technically applies to all-antags + convert verbs.
		//Its actually kinda lowkey cool and lets antagonists actually pull some genuine espionage.
		//Think vlord maid getting hired into the keep, bandit somehow convincing nobles to make them a watchman, etc.
		!(recruit.job in GLOB.antagonist_positions))
		return FALSE
	if(recruit.cmode) //We probably don't want to accidentally flashbang this mid-fight.
		return FALSE
	//need to see their damn face
	if(!recruit.get_face_name(null))
		return FALSE
	return TRUE

/obj/effect/proc_holder/spell/self/convertrole/proc/convert(mob/living/carbon/human/recruit, mob/living/carbon/human/recruiter)
	if(QDELETED(recruit) || QDELETED(recruiter))
		return FALSE
	if(!can_finish_recruitment(recruiter))
		to_chat(recruiter, span_warning("You no longer have authority to recruit."))
		return FALSE
	recruiter.say(replacetext(recruitment_message, "%RECRUIT", "[recruit]"), forced = "[name]")
	var/prompt = alert(recruit, "Do you wish to become a [new_role]?", "[recruitment_faction] Recruitment", "Yes", "No")
	if(QDELETED(recruit) || QDELETED(recruiter) || !(recruiter in get_hearers_in_view(recruitment_range, recruit)))
		return FALSE
	if(!can_finish_recruitment(recruiter))
		to_chat(recruiter, span_warning("You no longer have authority to recruit."))
		return FALSE
	if(prompt != "Yes") //If they deny, we forcesay here.
		if(refuse_message)
			recruit.say(refuse_message, forced = "[name]")
		return FALSE
	if(accept_message) //If they accept, we forcesay here.
		recruit.say(accept_message, forced = "[name]")
	if(new_role) //We assign our role here. + log it.
		recruit.job = new_role
		recruit.override_advclass_examine = TRUE // makes your servants display as 'servant' instead of like. 'witch' or w/e
		for(var/trait in applied_traits)
			ADD_TRAIT(recruit, trait, JOB_TRAIT)
		SEND_SIGNAL(SSdcs, COMSIG_GLOB_ROLE_CONVERTED, recruiter, recruit, new_role)
		message_admins("ROLE RECRUITMENT: [recruiter.real_name] ([recruiter.ckey]) has converted [recruit.real_name] ([recruit.ckey]) to [new_role]")
		log_game("ROLE RECRUITMENT: [recruiter.real_name] ([recruiter.ckey]) has converted [recruit.real_name] ([recruit.ckey]) to [new_role]")
	return TRUE

/obj/effect/proc_holder/spell/self/convertrole/proc/can_finish_recruitment(mob/living/carbon/human/recruiter)
	return TRUE

/obj/effect/proc_holder/spell/self/convertrole/guard
	name = "Recruit Guardsmen"
	new_role = "Watchman"
	overlay_state = "recruit_guard"
	recruitment_faction = "Watchman"
	recruitment_message = "Serve the town guard, %RECRUIT!"
	accept_message = "FOR THE CROWN!"
	refuse_message = "I refuse."

/obj/effect/proc_holder/spell/self/convertrole/guard/convert(mob/living/carbon/human/recruit, mob/living/carbon/human/recruiter)
	. = ..()
	if(!.)
		return
	add_verb(recruit, /mob/proc/haltyell)

/obj/effect/proc_holder/spell/self/convertrole/servant
	name = "Recruit Servant"
	new_role = "Servant"
	overlay_state = "recruit_servant"
	recruitment_faction = "Servants"
	recruitment_message = "Serve the crown, %RECRUIT!"
	accept_message = "FOR THE CROWN!"
	refuse_message = "I refuse."
	recharge_time = 100
	applied_traits = list(TRAIT_ROYAL_SUBSIDY)

/obj/effect/proc_holder/spell/self/convertrole/bog
	name = "Recruit Warden"
	new_role = "Warden"
	recruitment_faction = "Bog Guard"
	recruitment_message = "Serve the Wardens, %RECRUIT!"
	accept_message = "FOR THE GROVE!"
	refuse_message = "I refuse."
