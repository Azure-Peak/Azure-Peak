/datum/status_effect/buff/clash/test_dummy
	duration = 900 SECONDS

/mob/living/carbon/human/species/human/northern/guard_dummy
	MAP_LABEL("DUMMY - GUARD")
	name = "guard dummy"
	real_name = "Guard Dummy"
	faction = list(FACTION_STATION)
	ambushable = FALSE
	a_intent = INTENT_HARM
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/guard_dummy/Initialize(mapload)
	. = ..()
	set_species(/datum/species/human/northern)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/human/northern/guard_dummy/after_creation()
	..()
	job = "Guard Dummy"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/guard_dummy)
	adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_LEGENDARY, TRUE)
	adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_LEGENDARY, TRUE)
	cmode = TRUE
	apply_status_effect(/datum/status_effect/buff/clash/test_dummy)

/datum/outfit/job/roguetown/guard_dummy/pre_equip(mob/living/carbon/human/H)
	..()
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	pants = /obj/item/clothing/under/roguetown/trou
	shoes = /obj/item/clothing/shoes/roguetown/boots
	r_hand = /obj/item/rogueweapon/sword

#define EXAMINE_DUMMY_SOURCE "examine_dummy"

/**
 * Every examine moves every axis below (traits, jobs, species, antags, vices, status effects, each gear slot, wounds...) on to its next value at the same time,
 * and lends the viewer theirs for the duration of the examine. Everything is undone straight after, so the dummy looks naked between examines.
 * Viewer axes are one longer than their own counterpart, so keeping going reaches every pairing of the two.
 * Each descriptor slot moves on to its next descriptor too.
 */
/mob/living/carbon/human/species/human/northern/examine_dummy
	name = "examine dummy"
	real_name = "Examine Dummy"
	faction = list(FACTION_STATION)
	ambushable = FALSE
	var/list/descriptors_by_slot
	var/descriptor_step = 0
	var/descriptor_steps = 0
	var/list/examine_axes
	var/list/axis_report
	var/list/examine_spawned
	var/list/examine_lent_traits
	var/list/examine_saved
	var/examine_step = 0
	var/longest_axis = 0
	var/fake_stress = 0
	var/examine_busy = FALSE

/mob/living/carbon/human/species/human/northern/examine_dummy/Initialize(mapload)
	. = ..()
	set_species(/datum/species/human/northern)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

	custom_descriptors = list()
	for(var/i in 1 to CUSTOM_DESCRIPTOR_AMOUNT)
		custom_descriptors += new /datum/custom_descriptor_entry()

	descriptors_by_slot = list()
	var/list/derived_descriptors = get_extra_mob_descriptors() // Age and genitals are read from the mob, so they can't be stored in the list.
	for(var/descriptor_type in GLOB.mob_descriptors)
		var/datum/mob_descriptor/descriptor = MOB_DESCRIPTOR(descriptor_type)
		if((descriptor_type in derived_descriptors) || !descriptor.can_describe(src))
			continue
		// The base custom types are registered too, but have no entry to read.
		if(("custom_index" in descriptor.vars) && !descriptor.vars["custom_index"])
			continue
		var/slot_key = "[descriptor.slot]"
		if(!descriptors_by_slot[slot_key])
			descriptors_by_slot[slot_key] = list()
		var/list/slot_descriptors = descriptors_by_slot[slot_key]
		slot_descriptors += descriptor_type
		descriptor_steps = max(descriptor_steps, length(slot_descriptors))

/mob/living/carbon/human/species/human/northern/examine_dummy/after_creation()
	..()
	job = "Examine Dummy"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)

/mob/living/carbon/human/species/human/northern/examine_dummy/proc/next_descriptor_step()
	descriptor_step = (descriptor_step % descriptor_steps) + 1
	clear_mob_descriptors()
	for(var/slot_key in descriptors_by_slot)
		var/list/slot_descriptors = descriptors_by_slot[slot_key]
		// The examine sentence has room for four prominent descriptors and one of everything else.
		var/shown_at_once = (slot_key == "[MOB_DESCRIPTOR_SLOT_PROMINENT]") ? 4 : 1
		for(var/i in 0 to shown_at_once - 1)
			add_mob_descriptor(slot_descriptors[((descriptor_step - 1) * shown_at_once + i) % length(slot_descriptors) + 1])
	var/static/list/ages = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD)
	age = ages[(descriptor_step - 1) % length(ages) + 1]

// Examining again straight away would otherwise show examine_more and stall the cycle.
/mob/living/carbon/human/species/human/northern/examine_dummy/examine_more(mob/user)
	. = ..()
	. += examine(user)

/mob/living/carbon/human/species/human/northern/examine_dummy/get_stress_amount()
	return fake_stress

/mob/living/carbon/human/species/human/northern/examine_dummy/examine(mob/user)
	if(examine_busy) // Equipping can sleep, and a second examine in the meantime would apply over the first.
		return ..()
	examine_busy = TRUE
	if(!examine_axes)
		build_examine_axes()
	examine_step = (examine_step % longest_axis) + 1
	axis_report = list()
	examine_spawned = list()
	examine_lent_traits = list()
	try
		apply_examine_step(user)
		// After the species, which rebuilds the body.
		next_descriptor_step()
		axis_report += "descriptor set: [descriptor_step] of [descriptor_steps]"
		. = ..()
	catch(var/exception/failure)
		stack_trace("Examine dummy step [examine_step]: [failure.name] at [failure.file]:[failure.line]")
		. = list(span_danger("Step [examine_step] runtimed: [failure.name] at [failure.file]:[failure.line]"))
	try
		clear_examine_step(user)
	catch(var/exception/cleanup_failure)
		stack_trace("Examine dummy cleanup of step [examine_step]: [cleanup_failure.name] at [cleanup_failure.file]:[cleanup_failure.line]")
	examine_busy = FALSE
	.[length(.)] += "<details><summary>[span_notice("Examine step [examine_step] of [longest_axis]")]</summary>[jointext(axis_report, "<br>")]</details>"

/mob/living/carbon/human/species/human/northern/examine_dummy/proc/build_examine_axes()
	examine_axes = list()
	var/list/trait_groups = list(
		"standing" = list(TRAIT_NOBLE, TRAIT_DEFILED_NOBLE, TRAIT_OUTLAW, TRAIT_RESIDENT, TRAIT_WELLKNOWN, TRAIT_AGENT_MERCHANT, TRAIT_AGENT_BATHHOUSE, TRAIT_AGENT_CHURCH, TRAIT_ARREARS, TRAIT_EXCOMMUNICATED, TRAIT_KNOWNCRIMINAL),
		"debt" = list(list(TRAIT_DEBTOR, TRAIT_DEBTOR_CHURCH), list(TRAIT_DEBTOR, TRAIT_DEBTOR_MERCHANT), list(TRAIT_DEBTOR, TRAIT_DEBTOR_BATHHOUSE), list(TRAIT_DEBTOR, TRAIT_DEBTOR_CROWN)),
		"mystic" = list(TRAIT_WITCH, TRAIT_FEYBOUND, TRAIT_FEYTOUCHED, TRAIT_ANCIENT_HAG, TRAIT_ASTRATAN_AFFINITY, TRAIT_XYLIX),
		"heresy" = list(TRAIT_FREEMAN, TRAIT_CABAL, TRAIT_HORDE, TRAIT_DEPRAVED, TRAIT_DUSTRUNNER, TRAIT_HERETIC_SEER),
		"inquisition" = list(TRAIT_INQUISITION, TRAIT_PURITAN, TRAIT_MANORKEEPER),
		"clergy" = list(TRAIT_CLERGY, TRAIT_CHOSEN),
		"looks" = list(TRAIT_BEAUTIFUL, TRAIT_BEAUTIFUL_UNCANNY, TRAIT_UNSEEMLY, TRAIT_LEPROSY, TRAIT_DETACHED, TRAIT_PERMAMUTE),
		"nature" = list(TRAIT_DEADITE, TRAIT_ZOMBIE_IMMUNE, TRAIT_DEATHLESS, TRAIT_SILVER_BLESSED, TRAIT_COMBAT_AWARE, TRAIT_CRITICAL_WEAKNESS, TRAIT_NOPAIN, TRAIT_DECEIVING_MEEKNESS, TRAIT_FAKEDEATH, TRAIT_NPC_EXAMINE),
	)
	for(var/group in trait_groups)
		add_paired_axis("trait [group]", list(null) + trait_groups[group])
	examine_axes["viewer trait senses"] = list(null, TRAIT_PROSOPAGNOSIA, TRAIT_JESTERPHOBIA, TRAIT_JUSTICARSIGHT, TRAIT_EMPATH, TRAIT_MATTHIOS_EYES, TRAIT_GILDED_SIGHT, TRAIT_ROYALSERVANT, TRAIT_INTELLECTUAL, TRAIT_EXTEROCEPTION, TRAIT_INK_AFFINITY, TRAIT_DEATHSIGHT, TRAIT_ASSASSIN, TRAIT_MEDIUMARMOR, TRAIT_HEAVYARMOR)

	var/list/job_titles = list(null, "Lunatic")
	for(var/datum/job/job_datum as anything in SSjob.occupations)
		job_titles += job_datum.title
	add_paired_axis("job", job_titles)
	add_paired_axis("flaw", list(null) + subtypesof(/datum/charflaw))
	add_paired_axis("antag", list(null) + subtypesof(/datum/antagonist))

	// Goblin species icons call procs that only exist on their own mob types, and those mobs are the only way to get them in game.
	examine_axes["species"] = list(null) + subtypesof(/datum/species) - typesof(/datum/species/goblin) - typesof(/datum/species/hobgoblin)
	examine_axes["migrant role"] = list(null) + subtypesof(/datum/migrant_role)
	examine_axes["special role"] = list(null, "Bandit")
	examine_axes["advclass"] = list(null, "TODO")
	examine_axes["pronouns"] = list(HE_HIM, SHE_HER, THEY_THEM, IT_ITS)
	examine_axes["name"] = list(null, "Unknown", "Unknown Man", "Unknown Woman", "TODO")
	examine_axes["ruler"] = list(null, "ruler", "regent")
	examine_axes["name list"] = list(null, "excommunicated", "outlawed", "court agent", "lord title")
	examine_axes["bounty"] = list(null, TRUE)
	examine_axes["schism"] = list(null, "allied", "opposed")
	examine_axes["mindless"] = list(null, null, TRUE)
	examine_axes["dnr"] = list(null, "plain", "graggar")
	examine_axes["stat"] = list(CONSCIOUS, SOFT_CRIT, UNCONSCIOUS, DEAD)
	examine_axes["asleep"] = list(null, TRUE)
	examine_axes["eyes closed"] = list(null, TRUE)
	examine_axes["ssd"] = list(null, TRUE)
	examine_axes["flavor"] = list(null, TRUE)
	examine_axes["rumours"] = list(null, TRUE)
	examine_axes["grabbed"] = list(null, TRUE)
	examine_axes["stun absorption"] = list(null, TRUE)
	examine_axes["bloody hands"] = list(null, TRUE)
	examine_axes["lipstick"] = list(null, "red", "purple", "lime", "black")
	examine_axes["ward"] = list(null, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed)
	examine_axes["handcuffs"] = list(null, /obj/item/rope, /obj/item/rope/chain)
	examine_axes["legcuffs"] = list(null, /obj/item/restraints/legcuffs/beartrap)
	examine_axes["embedded"] = list(null, /obj/item/ammo_casing/caseless/rogue/arrow)
	examine_axes["missing limbs"] = list(null, BODY_ZONE_R_ARM, BODY_ZONE_L_ARM, BODY_ZONE_R_LEG, BODY_ZONE_L_LEG, BODY_ZONE_HEAD, list(BODY_ZONE_R_ARM, BODY_ZONE_L_ARM), list(BODY_ZONE_R_ARM, BODY_ZONE_L_ARM, BODY_ZONE_R_LEG, BODY_ZONE_L_LEG))
	examine_axes["ruined neck"] = list(null, TRUE)

	examine_axes["limb damage"] = list(0, 0.1, 0.3, 0.6, 0.95)
	examine_axes["bleeding"] = list(0, 0.5, 2, 5, 10, 20)
	examine_axes["blood"] = list(BLOOD_VOLUME_NORMAL, BLOOD_VOLUME_SAFE - 1, BLOOD_VOLUME_OKAY - 1, BLOOD_VOLUME_BAD - 1, BLOOD_VOLUME_SURVIVE - 1)
	examine_axes["nutrition"] = list(NUTRITION_LEVEL_FED + 50, NUTRITION_LEVEL_FED - 1, NUTRITION_LEVEL_HUNGRY - 1, NUTRITION_LEVEL_STARVING - 1, NUTRITION_LEVEL_STARVING - 51)
	examine_axes["hydration"] = list(HYDRATION_LEVEL_FULL, HYDRATION_LEVEL_SMALLTHIRST - 1, HYDRATION_LEVEL_THIRSTY - 1, 0)
	examine_axes["disgust"] = list(0, DISGUST_LEVEL_SLIGHTLYGROSS, DISGUST_LEVEL_GROSS, DISGUST_LEVEL_VERYGROSS, DISGUST_LEVEL_DISGUSTED)
	examine_axes["drunkenness"] = list(0, 15, 30, 45, 55, 75, 95)
	examine_axes["jitteriness"] = list(0, 150, 250, 350)
	examine_axes["stress"] = list(0, 5, 15, 25, -5, -15, -25)
	examine_axes["strength"] = list(10, 1, 7, 9, 11, 13, 20)
	examine_axes["constitution"] = list(10, 20, 12, 11, 9, 7, 1)
	examine_axes["intelligence"] = list(10, 20, 13, 9, 7, 1)
	examine_axes["viewer intelligence"] = list(10, 1, 20)
	examine_axes["viewer perception"] = list(10, 1, 20, 14)
	examine_axes["viewer full examine"] = list(null, TRUE)
	examine_axes["viewer top examine"] = list(null, null, TRUE)
	examine_axes["item integrity"] = list(1, 0.8, 0.6, 0.3, 0.05, 0)

	var/list/status_types = list(null, /datum/status_effect/fire_handler, /datum/status_effect/fire_handler/wet_stacks, /datum/status_effect/debuff/sleepytime)
	for(var/datum/status_effect/status_type as anything in subtypesof(/datum/status_effect))
		if(initial(status_type.examine_text))
			status_types += status_type
	examine_axes["status effect"] = status_types

	var/list/gear_slots = list(
		list("head", SLOT_HEAD, ITEM_SLOT_HEAD),
		list("mask", SLOT_WEAR_MASK, ITEM_SLOT_MASK),
		list("mouth", SLOT_MOUTH, ITEM_SLOT_MOUTH),
		list("neck", SLOT_NECK, ITEM_SLOT_NECK),
		list("cloak", SLOT_CLOAK, ITEM_SLOT_CLOAK),
		list("armor", SLOT_ARMOR, ITEM_SLOT_ARMOR),
		list("shirt", SLOT_SHIRT, ITEM_SLOT_SHIRT),
		list("wrists", SLOT_WRISTS, ITEM_SLOT_WRISTS),
		list("gloves", SLOT_GLOVES, ITEM_SLOT_GLOVES),
		list("ring", SLOT_RING, ITEM_SLOT_RING),
		list("belt", SLOT_BELT, ITEM_SLOT_BELT),
		list("right hip", SLOT_BELT_R, ITEM_SLOT_HIP),
		list("left hip", SLOT_BELT_L, ITEM_SLOT_HIP),
		list("right back", SLOT_BACK_R, ITEM_SLOT_BACK_R),
		list("left back", SLOT_BACK_L, ITEM_SLOT_BACK_L),
		list("pants", SLOT_PANTS, ITEM_SLOT_PANTS),
		list("shoes", SLOT_SHOES, ITEM_SLOT_SHOES),
	)
	for(var/list/gear_slot as anything in gear_slots)
		var/list/slot_items = list(null)
		for(var/obj/item/item_type as anything in subtypesof(/obj/item))
			if(initial(item_type.slot_flags) & gear_slot[3])
				slot_items += item_type
		examine_axes["gear [gear_slot[1]]"] = slot_items
	examine_saved = list("gear slots" = gear_slots)
	examine_axes["held item"] = list(null) + subtypesof(/obj/item/rogueweapon)

	for(var/axis in examine_axes)
		var/list/values = examine_axes[axis]
		longest_axis = max(longest_axis, length(values))

/mob/living/carbon/human/species/human/northern/examine_dummy/proc/add_paired_axis(axis, list/values)
	examine_axes["own [axis]"] = values
	var/list/viewer_values = values.Copy()
	viewer_values.len++
	examine_axes["viewer [axis]"] = viewer_values

/mob/living/carbon/human/species/human/northern/examine_dummy/proc/examine_axis(axis)
	var/list/values = examine_axes[axis]
	. = values[(examine_step - 1) % length(values) + 1]
	if(!isnull(.))
		axis_report += "[axis]: [islist(.) ? jointext(., ", ") : .]"

/mob/living/carbon/human/species/human/northern/examine_dummy/proc/spawn_worn_item(item_type, slot)
	if(!item_type)
		return
	try
		var/obj/item/item = new item_type(src)
		examine_spawned += item
		if(QDELETED(item) || !item.name) // Nameless ones are abstract bases, like /obj/item/rogueweapon/example.
			return
		var/integrity = examine_axis("item integrity")
		item.obj_integrity = item.max_integrity * integrity
		item.obj_broken = !integrity
		if(istype(item, /obj/item/clothing/ring/active))
			var/obj/item/clothing/ring/active/ring = item
			ring.cooldowny = world.time - (examine_step % 2) * ring.cdtime
		if(slot)
			equip_to_slot_or_del(item, slot)
		else
			put_in_hands(item, TRUE)
	catch(var/exception/failure)
		axis_report += span_danger("[item_type] runtimed: [failure.name]")

/mob/living/carbon/human/species/human/northern/examine_dummy/proc/apply_examine_step(mob/user)
	var/mob/living/living_user = isliving(user) ? user : null
	var/list/gear_slots = examine_saved["gear slots"]
	if(!mind) // Before saving, so that clearing restores this mind instead of making a new one every step.
		mind_initialize()
	examine_saved = list(
		"gear slots" = gear_slots,
		"mind" = mind,
		"job" = job,
		"name" = name,
		"stat" = stat,
		"pronouns" = pronouns,
		"gender" = gender,
		"strength" = STASTR,
		"constitution" = STACON,
		"intelligence" = STAINT,
		"ruler" = SSticker.rulermob,
		"regent" = SSticker.regentmob,
		"viewer job" = user.job,
		"viewer intelligence" = living_user?.STAINT,
		"viewer perception" = living_user?.STAPER,
		"viewer grab state" = living_user?.grab_state,
		"viewer full examine" = user.client?.prefs?.full_examine,
		"viewer top examine" = user.client?.prefs?.top_examine,
	)

	// Species first: it rebuilds the body, and everything below goes onto that body.
	var/species_type = examine_axis("species")
	if(species_type)
		try
			set_species(species_type)
		catch(var/exception/failure)
			axis_report += span_danger("[species_type] runtimed: [failure.name] at [failure.file]:[failure.line]")

	for(var/axis in examine_axes)
		var/mob/target = findtext(axis, "own trait ") == 1 ? src : (findtext(axis, "viewer trait ") == 1 ? user : null)
		if(!target)
			continue
		var/value = examine_axis(axis)
		if(!value)
			continue
		for(var/trait in islist(value) ? value : list(value))
			ADD_TRAIT(target, trait, EXAMINE_DUMMY_SOURCE)
			examine_lent_traits += list(list(target, trait))
	var/dnr = examine_axis("dnr")
	if(dnr)
		ADD_TRAIT(src, TRAIT_DNR, dnr == "graggar" ? GRAGGAR_ASSASSINATED : EXAMINE_DUMMY_SOURCE)

	job = examine_axis("own job")
	mind.assigned_role = job
	mind.special_role = examine_axis("special role")
	user.job = examine_axis("viewer job")
	advjob = examine_axis("advclass")
	migrant_type = examine_axis("migrant role")

	var/own_flaw = examine_axis("own flaw")
	if(own_flaw)
		var/datum/charflaw/flaw = new own_flaw()
		examine_spawned += flaw
		charflaws += flaw
	var/viewer_flaw = examine_axis("viewer flaw")
	if(viewer_flaw && ishuman(user))
		var/mob/living/carbon/human/human_user = user
		var/datum/charflaw/flaw = new viewer_flaw()
		examine_spawned += flaw
		human_user.charflaws += flaw

	// Added by hand: add_antag_datum would run on_gain, which transforms and announces. Examine only reads the list.
	var/own_antag = examine_axis("own antag")
	if(own_antag)
		var/datum/antagonist/antag = new own_antag()
		examine_spawned += antag
		antag.owner = mind
		LAZYADD(mind.antag_datums, antag)
	var/viewer_antag = examine_axis("viewer antag")
	if(viewer_antag && user.mind)
		var/datum/antagonist/antag = new viewer_antag()
		examine_spawned += antag
		antag.owner = user.mind
		LAZYADD(user.mind.antag_datums, antag)

	var/pronoun_choice = examine_axis("pronouns")
	pronouns = pronoun_choice
	switch(pronoun_choice)
		if(HE_HIM)
			gender = MALE
		if(SHE_HER)
			gender = FEMALE
		if(THEY_THEM)
			gender = PLURAL
		if(IT_ITS)
			gender = NEUTER
	name = examine_axis("name") || real_name

	switch(examine_axis("ruler"))
		if("ruler")
			SSticker.rulermob = src
		if("regent")
			SSticker.regentmob = src
	switch(examine_axis("name list"))
		if("excommunicated")
			GLOB.excommunicated_players += name
		if("outlawed")
			GLOB.outlawed_players += name
		if("court agent")
			GLOB.court_agents += name
		if("lord title")
			GLOB.lord_titles[name] = "TODO"
	if(examine_axis("bounty"))
		var/datum/bounty/bounty = new()
		bounty.target = real_name
		bounty.amount = 1
		bounty.reason = "TODO"
		bounty.employer = "TODO"
		examine_spawned += bounty
		GLOB.head_bounties += bounty
	var/schism_side = examine_axis("schism")
	if(schism_side && !length(GLOB.tennite_schisms)) // A real schism takes priority, examine only reads the first.
		var/datum/tennite_schism/schism = new(GLOB.patronlist[/datum/patron/divine/noc])
		examine_spawned += schism
		schism.supporters_astrata += WEAKREF(src)
		if(schism_side == "allied")
			schism.supporters_astrata += WEAKREF(user)
		else
			schism.supporters_challenger += WEAKREF(user)

	for(var/list/gear_slot as anything in gear_slots)
		spawn_worn_item(examine_axis("gear [gear_slot[1]]"), gear_slot[2])
	spawn_worn_item(examine_axis("held item"))

	var/ward_type = examine_axis("ward")
	if(ward_type)
		skin_armor = new ward_type(src)
		examine_spawned += skin_armor
		if(istype(skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed))
			var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/bestowed_ward = skin_armor
			bestowed_ward.expires_at = world.time + 90 SECONDS
	var/handcuff_type = examine_axis("handcuffs")
	if(handcuff_type)
		handcuffed = new handcuff_type(src)
		examine_spawned += handcuffed
	var/legcuff_type = examine_axis("legcuffs")
	if(legcuff_type)
		legcuffed = new legcuff_type(src)
		examine_spawned += legcuffed

	var/status_type = examine_axis("status effect")
	if(status_type)
		try
			apply_status_effect(status_type)
		catch(var/exception/failure)
			axis_report += span_danger("[status_type] runtimed: [failure.name] at [failure.file]:[failure.line]")

	var/damage_fraction = examine_axis("limb damage")
	var/bleeding_amount = examine_axis("bleeding")
	var/obj/item/bodypart/chest = get_bodypart(BODY_ZONE_CHEST)
	if(chest)
		chest.brute_dam = chest.max_damage * damage_fraction
		chest.bleeding = bleeding_amount
		var/embedded_type = examine_axis("embedded")
		if(embedded_type)
			var/obj/item/embedded = new embedded_type(src)
			examine_spawned += embedded
			chest.add_embedded_object(embedded, TRUE)
	if(examine_axis("ruined neck"))
		var/obj/item/bodypart/neck = get_bodypart(BODY_ZONE_HEAD)
		neck?.grievously_wounded = TRUE
	var/missing = examine_axis("missing limbs")
	if(missing) // get_bodypart(null) returns the chest.
		for(var/zone in islist(missing) ? missing : list(missing))
			qdel(get_bodypart(zone))

	blood_volume = examine_axis("blood")
	nutrition = examine_axis("nutrition")
	hydration = examine_axis("hydration")
	disgust = examine_axis("disgust")
	drunkenness = examine_axis("drunkenness")
	jitteriness = examine_axis("jitteriness")
	fake_stress = examine_axis("stress")
	STASTR = examine_axis("strength")
	STACON = examine_axis("constitution")
	STAINT = examine_axis("intelligence")
	eyesclosed = examine_axis("eyes closed") ? TRUE : FALSE
	last_logout_time = examine_axis("ssd") ? world.time - 1 MINUTES : 0
	if(examine_axis("asleep"))
		SetSleeping(10 SECONDS, FALSE)
	if(examine_axis("bloody hands"))
		add_mob_blood(src)
	if(examine_axis("stun absorption"))
		stun_absorption = list("examine_dummy" = list("end_time" = world.time + 1 MINUTES, "examine_message" = " TODO"))
	var/lipstick = examine_axis("lipstick")
	lip_style = lipstick ? "lipstick" : null
	lip_color = lipstick || initial(lip_color)
	if(examine_axis("flavor"))
		flavortext = "TODO"
		ooc_notes = "TODO"
		pose_text = "TODO"
	if(examine_axis("rumours"))
		rumour_cached = "TODO"
		noble_gossip_cached = "TODO"

	var/stat_choice = examine_axis("stat")
	stat = stat_choice
	if(stat_choice == SOFT_CRIT)
		health = crit_threshold
	if(examine_axis("mindless"))
		mind = null

	if(living_user)
		living_user.STAINT = examine_axis("viewer intelligence")
		living_user.STAPER = examine_axis("viewer perception")
		if(examine_axis("grabbed"))
			pulledby = living_user
			living_user.grab_state = GRAB_AGGRESSIVE
	if(user.client?.prefs)
		user.client.prefs.full_examine = examine_axis("viewer full examine") ? TRUE : FALSE
		user.client.prefs.top_examine = examine_axis("viewer top examine") ? TRUE : FALSE

/mob/living/carbon/human/species/human/northern/examine_dummy/proc/clear_examine_step(mob/user)
	var/mob/living/living_user = isliving(user) ? user : null
	mind = examine_saved["mind"]
	stat = examine_saved["stat"]
	pulledby = null
	if(living_user)
		living_user.STAINT = examine_saved["viewer intelligence"]
		living_user.STAPER = examine_saved["viewer perception"]
		living_user.grab_state = examine_saved["viewer grab state"]
	if(user.client?.prefs)
		user.client.prefs.full_examine = examine_saved["viewer full examine"]
		user.client.prefs.top_examine = examine_saved["viewer top examine"]
	user.job = examine_saved["viewer job"]
	for(var/list/lent_trait as anything in examine_lent_traits)
		var/mob/trait_holder = lent_trait[1]
		REMOVE_TRAIT(trait_holder, lent_trait[2], EXAMINE_DUMMY_SOURCE)
	REMOVE_TRAIT(src, TRAIT_DNR, EXAMINE_DUMMY_SOURCE)
	REMOVE_TRAIT(src, TRAIT_DNR, GRAGGAR_ASSASSINATED)

	GLOB.excommunicated_players -= name
	GLOB.outlawed_players -= name
	GLOB.court_agents -= name
	GLOB.lord_titles -= name
	SSticker.rulermob = examine_saved["ruler"]
	SSticker.regentmob = examine_saved["regent"]

	// What was lent to the viewer or put in global lists goes first, so a failure in the body reset below can't leave it behind.
	for(var/datum/thing as anything in examine_spawned)
		if(istype(thing, /datum/charflaw))
			charflaws -= thing
			if(ishuman(user))
				var/mob/living/carbon/human/human_user = user
				human_user.charflaws -= thing
		if(istype(thing, /datum/bounty))
			GLOB.head_bounties -= thing
	for(var/datum/thing as anything in examine_spawned)
		if(QDELETED(thing))
			continue
		try
			qdel(thing)
		catch(var/exception/qdel_failure)
			stack_trace("Examine dummy could not delete [thing.type]: [qdel_failure.name] at [qdel_failure.file]:[qdel_failure.line]")

	for(var/datum/status_effect/effect as anything in status_effects?.Copy())
		qdel(effect)
	handcuffed = null
	legcuffed = null
	skin_armor = null
	stun_absorption = null
	qdel(GetComponent(/datum/component/forensics))
	for(var/obj/item/bodypart/part as anything in bodyparts)
		part.bleeding = 0
		part.grievously_wounded = FALSE
	set_species(/datum/species/human/northern)
	fully_heal(TRUE, TRUE) // Regrows missing limbs and resets blood, hunger, thirst, disgust, drink and jitters.

	job = examine_saved["job"]
	name = examine_saved["name"]
	pronouns = examine_saved["pronouns"]
	gender = examine_saved["gender"]
	STASTR = examine_saved["strength"]
	STACON = examine_saved["constitution"]
	STAINT = examine_saved["intelligence"]
	mind.assigned_role = null
	mind.special_role = null
	advjob = null
	migrant_type = null
	fake_stress = 0
	eyesclosed = FALSE
	last_logout_time = 0
	lip_style = null
	lip_color = initial(lip_color)
	flavortext = null
	ooc_notes = null
	pose_text = null
	rumour_cached = null
	noble_gossip_cached = null

#undef EXAMINE_DUMMY_SOURCE
