GLOBAL_LIST_INIT(livestock_profiles, init_subtypes_w_path_keys(/datum/livestock_profile, list()))

/datum/livestock_profile
	var/max_food_unit = 1
	var/population_type
	var/max_herd_size = 1
	var/list/herd_offsets = LIVESTOCK_HERD_OFFSETS
	var/herd_word = "herd"
	var/grazes = FALSE
	var/list/tasks
	var/female_default_task
	var/male_default_task
	// Can be either a reagent or an item
	var/produce_output
	var/produce_amount = 0
	var/eggs_per_lay = 0
	var/specialist_trait
	var/specialist_produce_bonus = 0
	var/young_per_birth = 1
	var/list/specialist_slaughter_bonus
	var/list/fattened_butcher_bonus
	var/export_price = 0
	var/herd_rideable = FALSE
	var/manure_type

/datum/livestock_profile/New()
	. = ..()
	if(!population_type)
		population_type = type

/datum/livestock_profile/proc/task_output(task_type)
	var/list/entry = tasks[task_type]
	return length(entry) >= LIVESTOCK_TASK_OUTPUT ? entry[LIVESTOCK_TASK_OUTPUT] : produce_output

/datum/livestock_profile/proc/task_amount(task_type)
	var/list/entry = tasks[task_type]
	return length(entry) >= LIVESTOCK_TASK_AMOUNT ? entry[LIVESTOCK_TASK_AMOUNT] : produce_amount

/datum/livestock_profile/cattle
	max_food_unit = CATTLE_MAX_FOOD_UNIT
	population_type = /datum/livestock_profile/cattle
	specialist_trait = TRAIT_COWHERD
	specialist_produce_bonus = CATTLE_SPECIALIST_BONUS_MILK
	max_herd_size = CATTLE_MAX_HERD_SIZE
	herd_rideable = TRUE
	grazes = TRUE
	female_default_task = /datum/livestock_task/produce/milk
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(CATTLE_GROW_FOOD, CATTLE_GROW_TIME),
		/datum/livestock_task/reproduce = list(CATTLE_REPRODUCE_FOOD, CATTLE_REPRODUCE_TIME),
		/datum/livestock_task/produce/milk = list(CATTLE_MILK_FOOD, CATTLE_MILK_TIME),
		/datum/livestock_task/fatten = list(CATTLE_FATTEN_FOOD, CATTLE_FATTEN_TIME),
		/datum/livestock_task/idle = list(CATTLE_IDLE_FOOD, CATTLE_IDLE_TIME),
	)
	produce_output = /datum/reagent/consumable/milk
	manure_type = /obj/item/natural/poo/cow

/datum/livestock_profile/cattle/pied
	produce_amount = CATTLE_PIED_MILK_PER_PRODUCE
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = CATTLE_PIED_FATTENED_BONUS_STEAK,
		/obj/item/reagent_containers/food/snacks/fat = CATTLE_PIED_FATTENED_BONUS_FAT,
		/obj/item/alch/sinew = CATTLE_FATTENED_BONUS_SINEW,
		/obj/item/alch/viscera = CATTLE_FATTENED_BONUS_VISCERA,
		/obj/item/natural/hide = CATTLE_FATTENED_BONUS_HIDE,
	)

/datum/livestock_profile/cattle/red
	produce_amount = CATTLE_RED_MILK_PER_PRODUCE
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = CATTLE_RED_FATTENED_BONUS_STEAK,
		/obj/item/reagent_containers/food/snacks/fat = CATTLE_RED_FATTENED_BONUS_FAT,
		/obj/item/alch/sinew = CATTLE_FATTENED_BONUS_SINEW,
		/obj/item/alch/viscera = CATTLE_FATTENED_BONUS_VISCERA,
		/obj/item/natural/hide = CATTLE_FATTENED_BONUS_HIDE,
	)

/datum/livestock_profile/goat
	manure_type = /obj/item/natural/poo/horse
	specialist_trait = TRAIT_SHEPHERD
	max_food_unit = GOAT_MAX_FOOD_UNIT
	max_herd_size = GOAT_MAX_HERD_SIZE
	grazes = TRUE
	female_default_task = /datum/livestock_task/produce/shear
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(GOAT_GROW_FOOD, GOAT_GROW_TIME),
		/datum/livestock_task/reproduce = list(GOAT_REPRODUCE_FOOD, GOAT_REPRODUCE_TIME),
		/datum/livestock_task/produce/shear = list(GOAT_SHEAR_FOOD, GOAT_SHEAR_TIME),
		/datum/livestock_task/fatten = list(GOAT_FATTEN_FOOD, GOAT_FATTEN_TIME),
		/datum/livestock_task/idle = list(GOAT_IDLE_FOOD, GOAT_IDLE_TIME),
	)
	produce_output = /obj/item/natural/cloth
	produce_amount = GOAT_SHEAR_PER_PRODUCE
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = GOAT_FATTENED_BONUS_STEAK,
		/obj/item/reagent_containers/food/snacks/fat = GOAT_FATTENED_BONUS_FAT,
		/obj/item/alch/sinew = GOAT_FATTENED_BONUS_SINEW,
		/obj/item/alch/viscera = GOAT_FATTENED_BONUS_VISCERA,
		/obj/item/natural/fur/goat = GOAT_FATTENED_BONUS_FUR,
	)

/datum/livestock_profile/swine
	manure_type = /obj/item/natural/poo/horse
	specialist_trait = TRAIT_SWINEHERD
	max_food_unit = SWINE_MAX_FOOD_UNIT
	max_herd_size = SWINE_MAX_HERD_SIZE
	female_default_task = /datum/livestock_task/fatten
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(SWINE_GROW_FOOD, SWINE_GROW_TIME),
		/datum/livestock_task/reproduce = list(SWINE_REPRODUCE_FOOD, SWINE_REPRODUCE_TIME),
		/datum/livestock_task/fatten = list(SWINE_FATTEN_FOOD, SWINE_FATTEN_TIME),
		/datum/livestock_task/idle = list(SWINE_IDLE_FOOD, SWINE_IDLE_TIME),
	)
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/fatty = SWINE_FATTENED_BONUS_FATTY,
		/obj/item/reagent_containers/food/snacks/rogue/meat/ham = SWINE_FATTENED_BONUS_HAM,
		/obj/item/reagent_containers/food/snacks/rogue/meat/pork_belly = SWINE_FATTENED_BONUS_BELLY,
		/obj/item/reagent_containers/food/snacks/fat = SWINE_FATTENED_BONUS_FAT,
		/obj/item/alch/sinew = SWINE_FATTENED_BONUS_SINEW,
		/obj/item/alch/viscera = SWINE_FATTENED_BONUS_VISCERA,
	)

/datum/livestock_profile/chicken
	specialist_trait = TRAIT_POULTER
	max_food_unit = CHICKEN_MAX_FOOD_UNIT
	max_herd_size = CHICKEN_MAX_HERD_SIZE
	herd_offsets = CHICKEN_HERD_OFFSETS
	herd_word = "flock"
	female_default_task = /datum/livestock_task/reproduce/lay_eggs
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(CHICKEN_GROW_FOOD, CHICKEN_GROW_TIME),
		/datum/livestock_task/reproduce/lay_eggs = list(CHICKEN_LAY_FOOD, CHICKEN_LAY_TIME),
		/datum/livestock_task/fatten = list(CHICKEN_FATTEN_FOOD, CHICKEN_FATTEN_TIME),
		/datum/livestock_task/idle = list(CHICKEN_IDLE_FOOD, CHICKEN_IDLE_TIME),
	)
	eggs_per_lay = CHICKEN_EGGS_PER_LAY
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/poultry = CHICKEN_FATTENED_BONUS_POULTRY,
		/obj/item/reagent_containers/food/snacks/fat = CHICKEN_FATTENED_BONUS_FAT,
		/obj/item/alch/sinew = CHICKEN_FATTENED_BONUS_SINEW,
		/obj/item/alch/viscera = CHICKEN_FATTENED_BONUS_VISCERA,
	)

/datum/livestock_profile/saiga
	manure_type = /obj/item/natural/poo/horse
	max_food_unit = SAIGA_MAX_FOOD_UNIT
	max_herd_size = SAIGA_MAX_HERD_SIZE
	specialist_trait = TRAIT_STUDMASTER
	export_price = SAIGA_EXPORT_PRICE
	herd_rideable = TRUE
	grazes = TRUE
	female_default_task = /datum/livestock_task/fatten
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(SAIGA_GROW_FOOD, SAIGA_GROW_TIME),
		/datum/livestock_task/reproduce = list(SAIGA_REPRODUCE_FOOD, SAIGA_REPRODUCE_TIME),
		/datum/livestock_task/fatten = list(SAIGA_FATTEN_FOOD, SAIGA_FATTEN_TIME),
	)
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = SAIGA_FATTENED_BONUS_STEAK,
		/obj/item/reagent_containers/food/snacks/fat = SAIGA_FATTENED_BONUS_FAT,
	)

/datum/livestock_profile/camel
	manure_type = /obj/item/natural/poo/horse
	max_food_unit = CAMEL_MAX_FOOD_UNIT
	max_herd_size = CAMEL_MAX_HERD_SIZE
	specialist_trait = TRAIT_STUDMASTER
	export_price = CAMEL_EXPORT_PRICE
	herd_rideable = TRUE
	grazes = TRUE
	female_default_task = /datum/livestock_task/fatten
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(CAMEL_GROW_FOOD, CAMEL_GROW_TIME),
		/datum/livestock_task/reproduce = list(CAMEL_REPRODUCE_FOOD, CAMEL_REPRODUCE_TIME),
		/datum/livestock_task/fatten = list(CAMEL_FATTEN_FOOD, CAMEL_FATTEN_TIME),
	)
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = CAMEL_FATTENED_BONUS_STEAK,
		/obj/item/reagent_containers/food/snacks/fat = CAMEL_FATTENED_BONUS_FAT,
	)

/datum/livestock_profile/fogbeast
	manure_type = /obj/item/natural/poo/horse
	max_food_unit = FOGBEAST_MAX_FOOD_UNIT
	max_herd_size = FOGBEAST_MAX_HERD_SIZE
	specialist_trait = TRAIT_STUDMASTER
	export_price = FOGBEAST_EXPORT_PRICE
	herd_rideable = TRUE
	female_default_task = /datum/livestock_task/fatten
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(FOGBEAST_GROW_FOOD, FOGBEAST_GROW_TIME),
		/datum/livestock_task/reproduce = list(FOGBEAST_REPRODUCE_FOOD, FOGBEAST_REPRODUCE_TIME),
		/datum/livestock_task/fatten = list(FOGBEAST_FATTEN_FOOD, FOGBEAST_FATTEN_TIME),
	)
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = FOGBEAST_FATTENED_BONUS_STEAK,
		/obj/item/reagent_containers/food/snacks/fat = FOGBEAST_FATTENED_BONUS_FAT,
	)

/datum/livestock_profile/beespider
	specialist_trait = TRAIT_SPIDERWARD
	specialist_produce_bonus = BEESPIDER_SPECIALIST_BONUS_HONEY
	max_food_unit = BEESPIDER_MAX_FOOD_UNIT
	max_herd_size = BEESPIDER_MAX_HERD_SIZE
	female_default_task = /datum/livestock_task/produce/honey
	male_default_task = /datum/livestock_task/produce/honey
	tasks = list(
		/datum/livestock_task/grow = list(BEESPIDER_GROW_FOOD, BEESPIDER_GROW_TIME),
		/datum/livestock_task/reproduce = list(BEESPIDER_REPRODUCE_FOOD, BEESPIDER_REPRODUCE_TIME),
		/datum/livestock_task/produce/honey = list(BEESPIDER_HONEY_FOOD, BEESPIDER_HONEY_TIME, /obj/item/reagent_containers/food/snacks/rogue/honey/spider, BEESPIDER_HONEY_PER_PRODUCE),
		/datum/livestock_task/produce/silk = list(BEESPIDER_SILK_FOOD, BEESPIDER_SILK_TIME, /obj/item/natural/silk, BEESPIDER_SILK_PER_PRODUCE),
		/datum/livestock_task/idle = list(BEESPIDER_IDLE_FOOD, BEESPIDER_IDLE_TIME),
	)

/datum/livestock_profile/fox
	specialist_trait = TRAIT_FURRIER
	specialist_slaughter_bonus = list(/obj/item/natural/fur/fox = FOX_SPECIALIST_FUR_CHANCE)
	young_per_birth = FOX_KITS_PER_BIRTH
	max_food_unit = FOX_MAX_FOOD_UNIT
	max_herd_size = FOX_MAX_HERD_SIZE
	herd_word = "skulk"
	female_default_task = /datum/livestock_task/fatten
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(FOX_GROW_FOOD, FOX_GROW_TIME),
		/datum/livestock_task/reproduce = list(FOX_REPRODUCE_FOOD, FOX_REPRODUCE_TIME),
		/datum/livestock_task/fatten = list(FOX_FATTEN_FOOD, FOX_FATTEN_TIME),
		/datum/livestock_task/idle = list(FOX_IDLE_FOOD, FOX_IDLE_TIME),
	)
	fattened_butcher_bonus = list(
		/obj/item/natural/fur/fox = FOX_FATTENED_BONUS_FUR,
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = FOX_FATTENED_BONUS_STEAK,
		/obj/item/alch/sinew = FOX_FATTENED_BONUS_SINEW,
		/obj/item/alch/viscera = FOX_FATTENED_BONUS_VISCERA,
	)

/datum/livestock_profile/cabbit
	specialist_trait = TRAIT_WARRENER
	young_per_birth = CABBIT_KITS_PER_BIRTH
	specialist_slaughter_bonus = list(
		/obj/item/natural/fur/rabbit = CABBIT_SPECIALIST_FUR_CHANCE,
		/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = CABBIT_SPECIALIST_MEAT_CHANCE,
	)
	max_food_unit = CABBIT_MAX_FOOD_UNIT
	max_herd_size = CABBIT_MAX_HERD_SIZE
	herd_offsets = CABBIT_HERD_OFFSETS
	herd_word = "colony"
	grazes = TRUE
	female_default_task = /datum/livestock_task/fatten
	male_default_task = /datum/livestock_task/fatten
	tasks = list(
		/datum/livestock_task/grow = list(CABBIT_GROW_FOOD, CABBIT_GROW_TIME),
		/datum/livestock_task/reproduce = list(CABBIT_REPRODUCE_FOOD, CABBIT_REPRODUCE_TIME),
		/datum/livestock_task/fatten = list(CABBIT_FATTEN_FOOD, CABBIT_FATTEN_TIME),
		/datum/livestock_task/idle = list(CABBIT_IDLE_FOOD, CABBIT_IDLE_TIME),
	)
	fattened_butcher_bonus = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = CABBIT_FATTENED_BONUS_RABBIT,
		/obj/item/reagent_containers/food/snacks/fat = CABBIT_FATTENED_BONUS_FAT,
		/obj/item/alch/sinew = CABBIT_FATTENED_BONUS_SINEW,
		/obj/item/alch/viscera = CABBIT_FATTENED_BONUS_VISCERA,
	)
