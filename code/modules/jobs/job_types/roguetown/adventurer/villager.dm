/datum/job/roguetown/villager
	title = "Towner"
	flag = VILLAGER
	department_flag = PEASANTS
	faction = "Station"
	total_positions = 75
	spawn_positions = 75
	// forbidden_races = list(RACES_DESPISED)
	tutorial = "You've lived in this shithole for effectively all your life. You are not an explorer, nor exactly a warrior in many cases. You're just some average poor bastard who thinks they'll be something someday. Respect the nobles and yeomen alike for they are your superiors - should you find yourself in trouble your Elder is your best hope."
	advclass_cat_rolls = list(CTAG_TOWNER = 20)
	outfit = null
	outfit_female = null
	bypass_jobban = FALSE
	display_order = JDO_VILLAGER
	give_bank_account = TRUE
	min_pq = -15
	max_pq = null
	round_contrib_points = 2
	wanderer_examine = FALSE
	advjob_examine = TRUE
	always_show_on_latechoices = TRUE
	same_job_respawn_delay = 0
	cmode_music = 'sound/music/cmode/towner/combat_towner.ogg'
	job_subclasses = list(
		/datum/advclass/barbersurgeon,
		/datum/advclass/blacksmith,
		/datum/advclass/cheesemaker,
		/datum/advclass/drunkard,
		/datum/advclass/fisher,
		/datum/advclass/homesteader,
		/datum/advclass/hunter,
		/datum/advclass/hunter/spear,
		/datum/advclass/miner,
		/datum/advclass/minstrel,
		/datum/advclass/peasant,
		/datum/advclass/potter,
		/datum/advclass/seamstress,
		/datum/advclass/thug/goon,
		/datum/advclass/thug/wiseguy,
		/datum/advclass/thug/bigman,
		/datum/advclass/levy,
		/datum/advclass/witch,
		/datum/advclass/woodworker
	)
	subpref_types = list(
		/datum/job_subpref/choice/subclass,
		/datum/job_subpref/choice/witch,
		/datum/job_subpref/choice/witch/form,
		/datum/job_subpref/choice/witch/skills,
	)

/datum/job_subpref/choice/witch
	key = "witch_type"
	label = "Witch Type"
	choices = list("Old Magick", "Godsblood", "Mystagogue")

/datum/job_subpref/choice/witch/is_shown(list/roleprefs)
	return roleprefs["favorite_advclass"] == /datum/advclass/witch

/datum/job_subpref/choice/witch/form
	key = "witch_form"
	label = "Second Form"
	choices = list("Zad", "Cat", "Cat (Black)", "Bat", "Lesser Volf", "Cabbit", "Small Rous", "Lesser Venard")

/datum/job_subpref/choice/witch/skills
	key = "witch_skills"
	label = "Practical Skills"
	footnote = "Herbalist tends gardens, cooks and tends to focus on their own spaces; Forager fishes, butchers, and travels through the wilds instead of being dependant on a singular location."
	choices = list("Herbalist", "Forager")
