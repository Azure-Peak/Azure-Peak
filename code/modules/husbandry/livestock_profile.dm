GLOBAL_LIST_INIT(livestock_profiles, init_subtypes_w_path_keys(/datum/livestock_profile, list()))

/datum/livestock_profile
	var/max_food_unit = 1
	var/list/jobs
	var/female_default_job
	var/male_default_job
	// Can be either a reagent or an item
	var/produce_output
	var/produce_amount = 0
	var/list/fattened_butcher_bonus

/datum/livestock_profile/cattle
	max_food_unit = CATTLE_MAX_FOOD_UNIT
	female_default_job = /datum/livestock_job/reproduce
	male_default_job = /datum/livestock_job/fatten
	jobs = list(
		/datum/livestock_job/grow = list(CATTLE_GROW_FOOD, CATTLE_GROW_TIME),
		/datum/livestock_job/reproduce = list(CATTLE_REPRODUCE_FOOD, CATTLE_REPRODUCE_TIME),
		/datum/livestock_job/produce/milk = list(CATTLE_MILK_FOOD, CATTLE_MILK_TIME),
		/datum/livestock_job/fatten = list(CATTLE_FATTEN_FOOD, CATTLE_FATTEN_TIME),
		/datum/livestock_job/idle = list(CATTLE_IDLE_FOOD, CATTLE_IDLE_TIME),
	)
	produce_output = /datum/reagent/consumable/milk
	produce_amount = CATTLE_MILK_PER_PRODUCE
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = CATTLE_FATTENED_BONUS_STEAK,
	)
