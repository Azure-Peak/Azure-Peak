/datum/job/roguetown/gnoll
	title = "Gnoll"
	flag = GNOLL
	department_flag = ANTAGONIST
	antag_job = TRUE // whoever wrote this, I'm- gghrhhah!
	faction = "Station"
	total_positions = 0
	spawn_positions = 0
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	tutorial = "You have proven yourself worthy to Graggar, and he's granted you his blessing most divine. Now you hunt for worthy opponents, seeking out those strong enough to make you bleed."
	outfit = null
	outfit_female = null
	display_order = JDO_GNOLL
	show_in_credits = TRUE
	min_pq = 10
	max_pq = null
	allowed_patrons = list(/datum/patron/inhumen/graggar)

	obfuscated_job = TRUE

	advclass_cat_rolls = list(CTAG_GNOLL = 20)
	job_traits = list(TRAIT_OUTLAW)
	preview_species = /datum/species/gnoll
	PQ_boost_divider = 10
	round_contrib_points = 2

	announce_latejoin = FALSE
	wanderer_examine = TRUE
	advjob_examine = TRUE
	always_show_on_latechoices = TRUE
	job_reopens_slots_on_death = FALSE
	same_job_respawn_delay = 1 MINUTES
	virtue_restrictions = list(
		/datum/virtue/utility/noble,
		/datum/virtue/combat/dualwielder, //Claws are too powerful, abusable
		/datum/virtue/combat/combat_virtue, //They do not need shield skills or anything in here
		/datum/virtue/utility/notable, //No resident (????) or free-money-stash gnolls
		/datum/virtue/utility/bronzelimbs, //They should feel pain in their limbs given their state
		/datum/virtue/movement/acrobatic, //This should be given to them when they are actually after a Hunted
		/datum/virtue/utility/woodwalker, //This should be given to them when they are actually after a Hunted
		/datum/virtue/combat/devotee, // Nope, give Blood Rush at T0 which is pretty powerful
		/datum/virtue/combat/second_chance,
		/datum/virtue/utility/prowler,
		/datum/virtue/utility/drover, // No raising chicken you powergamer
		/datum/virtue/utility/riding, // Illegal, sire
		/datum/virtue/items/arsonist,
		/datum/virtue/thief/drug_runner,
		)
	quirk_restrictions = list(/datum/quirk/noble)
	job_subclasses = list(
		/datum/advclass/gnoll/generic,
		/datum/advclass/gnoll/champion,
		/datum/advclass/gnoll/shaman,
	)
	vice_restrictions = list(/datum/charflaw/hunted, /datum/charflaw/targeted)

/datum/advclass/gnoll
	tempo_capable = FALSE
	subclass_choices = list(
		/datum/class_choice/gnoll_pelt,
	)

/datum/job/roguetown/gnoll/special_job_check(mob/dead/new_player/player)
	if(is_storyteller_soft_antag_blocked())
		return FALSE
	return ..()

/datum/job/roguetown/gnoll/special_check_latejoin(client/C)
	if(is_storyteller_soft_antag_blocked())
		return FALSE
	return ..()

/datum/job/roguetown/gnoll/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	..()
	if(L)
		var/mob/living/carbon/human/H = L
		// Assign wretch antagonist datum so wretches appear in antag list
		if(H.mind && !H.mind.has_antag_datum(/datum/antagonist/gnoll))
			var/datum/antagonist/new_antag = new /datum/antagonist/gnoll()
			H.mind.add_antag_datum(new_antag)
			add_verb(H, /mob/living/carbon/human/proc/gnoll_inspect_skin)

/datum/outfit/job/roguetown/gnoll
	var/head_pelt_type
	var/torso_pelt_type
	var/arm_pelt_type
	var/leg_pelt_type
	var/underhide_type

/datum/outfit/job/roguetown/gnoll/pre_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	if(visualsOnly)
		return
	H.set_species(/datum/species/gnoll)
	H.equip_gnoll_pelts(head_pelt_type, torso_pelt_type, arm_pelt_type, leg_pelt_type, underhide_type)
	backr = /obj/item/storage/backpack/rogue/satchel/gnoll
	backpack_contents = list(/obj/item/storage/belt/rogue/pouch/healing = 1)
	don_pelt(H)

/datum/outfit/job/roguetown/gnoll/proc/don_pelt(mob/living/carbon/human/H)
	H.set_blindness(0)
	H.AddComponent(/datum/component/gnoll_combat_tracker)
	if(!H.client)
		return
	var/mode = SSgnoll_scaling.get_gnoll_scaling()
	if(mode == GNOLL_SCALING_DYNAMIC)
		to_chat(H, span_bignotice("I can expect to be joined by my pack this week. I should wait for them and group up."))
	else
		to_chat(H, span_bignotice("Isolated from my pack, I am likely a lone soul this week. I should especially avoid getting killed, and look for my pack next week."))
	to_chat(H, span_bignotice("Graggar is patient, and values good strategy. I mustn't be hasty, especially if my marks prove difficult to isolate.\n Perhaps there is merit in forging alliances, or setting up camp."))

/datum/class_choice/gnoll_pelt
	name = "Pelt"
	desc = "SPILL THEIR ENTRAILS."
	options = list(
		"Fire Pelt" = "firepelt",
		"Rot Pelt" = "rotpelt",
		"White Pelt" = "whitepelt",
		"Blood Pelt" = "bloodpelt",
		"Night Pelt" = "nightpelt",
		"Dark Pelt" = "darkpelt",
	)

/datum/class_choice/gnoll_pelt/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	if(!isgnoll(H))
		return
	var/pelt = options[option]
	H.icon_state = pelt
	H.dna.species.custom_base_icon = pelt
	H.regenerate_icons()

/// Population-scaled gnoll count for a scaling mode, capped at the mode's maximum (DYNAMIC 3, FLAT 2, SINGLE 1,
/// NONE 0). Scales with population like wretch slots (+1 per 10 players above 40), just clamped lower.
/proc/gnoll_scaled_slots(mode)
	var/max_slots = 0
	switch(mode)
		if(GNOLL_SCALING_DYNAMIC)
			max_slots = 3
		if(GNOLL_SCALING_FLAT)
			max_slots = 2
		if(GNOLL_SCALING_SINGLE)
			max_slots = 1
	if(max_slots <= 0)
		return 0
	return SSgamemode.storyteller_scale_slots(max_slots)

/proc/gnollslot_calc()
	var/list/result = list()
	if(is_storyteller_soft_antag_blocked())
		result["final_slots"] = 0
		return result
	if(SSgamemode.current_storyteller?.preferred_gnoll_mode == GNOLL_SCALING_NONE)
		result["final_slots"] = 0
		return result
	var/mode = SSgnoll_scaling ? SSgnoll_scaling.get_gnoll_scaling() : GNOLL_SCALING_SINGLE
	result["final_slots"] = gnoll_scaled_slots(mode)
	return result

/proc/gnollslot_update()
	var/datum/job/gnoll_job = SSjob.GetJob("Gnoll")
	if(!gnoll_job)
		return
	if(gnoll_job.admin_slot_override)
		return
	var/admin_slot = !SSgamemode.allow_vote ? SSgamemode.admin_slots["Gnoll"] : null
	if(!isnull(admin_slot))
		gnoll_job.total_positions = max(gnoll_job.current_positions, max(0, admin_slot))
		gnoll_job.spawn_positions = max(gnoll_job.current_positions, max(0, admin_slot))
		return
	var/list/scaling = gnollslot_calc()
	var/slots = max(0, scaling["final_slots"])
	gnoll_job.total_positions = max(gnoll_job.current_positions, slots)
	gnoll_job.spawn_positions = max(gnoll_job.current_positions, slots)

/mob/living/carbon/human/proc/gnoll_inspect_skin()
	set name = "Inspect Pelt"
	set category = "RoleUnique.Gnoll"
	set desc = "Examine your gnoll skin armor"
	var/found = FALSE
	for(var/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/pelt as anything in get_gnoll_pelts())
		pelt.Topic(null, list("inspect" = "1"), src)
		found = TRUE
	if(!found)
		to_chat(src, span_warning("You don't have any gnoll skin armor to inspect!"))

/mob/living/carbon/human/proc/equip_gnoll_pelts(head_pelt_type, torso_pelt_type, arm_pelt_type, leg_pelt_type, underhide_type)
	skin_armor = new head_pelt_type(src)
	equip_to_slot(new torso_pelt_type(src), SLOT_ARMOR, TRUE)
	equip_to_slot(new arm_pelt_type(src), SLOT_CLOAK, TRUE)
	equip_to_slot(new leg_pelt_type(src), SLOT_PANTS, TRUE)
	equip_to_slot(new underhide_type(src), SLOT_SHIRT, TRUE)

/mob/living/carbon/human/proc/get_gnoll_pelts()
	var/list/pelts = list()
	for(var/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/pelt in list(skin_armor, wear_armor, cloak, wear_pants, wear_shirt))
		pelts += pelt
	return pelts
