/datum/job/roguetown/vagabond
	title = "Vagabond"
	vice_restrictions = list()
	flag = VAGABOND
	department_flag = SIDEFOLK
	faction = "Station"
	total_positions = 12
	spawn_positions = 12
	townie_contract_gate_exempt = TRUE

	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD)


	outfit = null
	outfit_female = null
	wanderer_examine = TRUE
	advjob_examine = FALSE
	always_show_on_latechoices = TRUE
	job_reopens_slots_on_death = TRUE
	same_job_respawn_delay = 10 SECONDS
	announce_latejoin = FALSE

	advclass_cat_rolls = list(CTAG_VAGABOND = 20)

	tutorial = "Dozens of people end up down on their luck in the kingdom of Psydonia every day. They sometimes make something of themselves but much more often die in the streets."

	outfit = /datum/outfit/job/roguetown/vagabond
	display_order = JDO_VAGABOND
	show_in_credits = FALSE
	min_pq = -30
	max_pq = null
	round_contrib_points = 2

	give_bank_account = TRUE

	cmode_music = 'sound/music/combat_bum.ogg'
	job_subclasses = list(
		/datum/advclass/vagabond_original,
		/datum/advclass/vagabond_beggar,
		/datum/advclass/vagabond_courier,
		/datum/advclass/vagabond_excommunicated,
		/datum/advclass/vagabond_goatherd,
		/datum/advclass/vagabond_mage,
		/datum/advclass/vagabond_runner,
		/datum/advclass/vagabond_scholar,
		/datum/advclass/vagabond_wanted,
		/datum/advclass/vagabond_unraveled,
		/datum/advclass/vagabond_thrall,
		/datum/advclass/vagabond_accursed
	)
	has_subprefs = TRUE
	subpref_types = list(
		/datum/job_subpref/choice/subclass,
		/datum/job_subpref/choice/bounty_poster/vagabond,
		/datum/job_subpref/choice/bounty_severity/vagabond,
		/datum/job_subpref/text/bounty_crime,
	)

/datum/job_subpref/choice/bounty_poster/vagabond
	note = "Set your Vagabond-specific bounty here. Only applies to the Wanted subclass. If a global bounty is set, this will override it. Any fields set here will not prompt you at roundstart."

/datum/job_subpref/choice/bounty_severity/vagabond/get_choices(datum/job/job)
	return get_bounty_choices(GLOB.vagabond_severities)

/datum/job/roguetown/vagabond/New()
	. = ..()
	peopleknowme = list()

/datum/outfit/job/roguetown/vagabond/pre_equip(mob/living/carbon/human/H)
	..()
	//every vagabond inherets this

	belt = /obj/item/storage/belt/rogue/leather/rope
	pants = /obj/item/clothing/under/roguetown/tights/vagrant
	if(prob(50))
		pants = /obj/item/clothing/under/roguetown/tights/vagrant/l
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/vagrant
	if(prob(50))
		shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/vagrant/l
	if(prob(33))
		cloak = /obj/item/clothing/cloak/half/brown
		gloves = /obj/item/clothing/gloves/roguetown/fingerless

/proc/vagabond_select_bounty(mob/living/carbon/human/H)
	var/datum/wanted_bounty/bounty = new /datum/wanted_bounty/vagabond(H)
	bounty.ask(H)
