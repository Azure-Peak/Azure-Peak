GLOBAL_LIST_EMPTY(livestock_counts)

/// Component for storing variables important to a domestic animal, such as livestock profile, food units, and jobs
/datum/component/domestic_animal
	/// What kind of livestock profile (I.e. reproduction time, amount of jobs available)
	var/datum/livestock_profile/profile
	/// How much food unit the animal has in its belly and isn't consumed for a job yet In general, 1 grain = 1 food unit.
	var/food_unit = 0
	/// How much they can store over time. Bigger animal can store more.
	var/max_food_unit = 1
	/// When the current job end at
	var/job_ends_at = 0
	/// The first job that can be started is the one that is picked. Examples include growth (Young -> Adult), reproduction (Make an offspring, usually as a female with a male nearby. For chicken, includes eggs), produce (Milk, Wool), fatten (Growing to get more meat / butcher results as an adult) or idle (Just waiting around and eat up your food for no reasons). Jobs consume meals, and time. All cost for a job is paid up front, so if you need 3 meals to fatten you must have 3 food unit to start it.
	var/list/jobs
	/// Youngs will always only have growth as a job. And adults can have their purpose set, if eligible, by radial / tgui menu.
	var/active_job
	/// What current job they are on
	var/datum/livestock_job/current_job
	var/next_active_check = 0

	/// How long has the animal been starving / not received food for idlw, making them potential lose "finished"
	var/hungry_since = 0
	/// Whether an animal is fattened, if it is possible for them to be finished. It is the step needed for certain adult animal to yield a profitable yield of product on slaughter
	var/fattened = FALSE
	var/obj/item/udder/udder

/datum/component/domestic_animal/Initialize(profile_type)
	if(!isanimal(parent))
		return COMPONENT_INCOMPATIBLE
	profile = GLOB.livestock_profiles[profile_type]
	if(!profile)
		return COMPONENT_INCOMPATIBLE
	GLOB.livestock_counts[profile.type]++
	max_food_unit = profile.max_food_unit
	jobs = profile.jobs
	active_job = default_job()
	var/mob/living/simple_animal/hostile/retaliate/rogue/rogue_pawn = parent
	if(istype(rogue_pawn) && rogue_pawn.milkies && ispath(profile.produce_output, /datum/reagent))
		udder = new(null, profile.produce_output)

/datum/component/domestic_animal/Destroy(force, silent)
	if(profile)
		GLOB.livestock_counts[profile.type] = max(GLOB.livestock_counts[profile.type] - 1, 0)
	QDEL_NULL(udder)
	return ..()

/datum/component/domestic_animal/RegisterWithParent()
	ADD_TRAIT(parent, TRAIT_DOMESTIC_ANIMAL, TRAIT_GENERIC)
	RegisterSignal(parent, COMSIG_LIVING_LIFE, PROC_REF(on_life))
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(parent, COMSIG_PARENT_ATTACKBY, PROC_REF(on_attackby))

/datum/component/domestic_animal/UnregisterFromParent()
	REMOVE_TRAIT(parent, TRAIT_DOMESTIC_ANIMAL, TRAIT_GENERIC)
	UnregisterSignal(parent, list(COMSIG_LIVING_LIFE, COMSIG_PARENT_EXAMINE, COMSIG_PARENT_ATTACKBY))

/datum/component/domestic_animal/proc/on_attackby(datum/source, obj/item/item, mob/user, params)
	SIGNAL_HANDLER
	if(!udder || !istype(item, /obj/item/reagent_containers/glass))
		return
	INVOKE_ASYNC(udder, TYPE_PROC_REF(/obj/item/udder, milkAnimal), item, user)
	return COMPONENT_NO_AFTERATTACK

/datum/component/domestic_animal/proc/population_full()
	return GLOB.livestock_counts[profile.type] >= profile.max_population

/datum/component/domestic_animal/proc/job_ready()
	return job_ends_at && world.time >= job_ends_at

/datum/component/domestic_animal/proc/is_full()
	return food_unit >= max_food_unit

/datum/component/domestic_animal/proc/add_food(amount)
	food_unit = min(food_unit + amount, max_food_unit)
	if(!job_ends_at)
		pick_job()

/datum/component/domestic_animal/proc/job_food(datum/livestock_job/job)
	return jobs[job.type][LIVESTOCK_JOB_FOOD]

/datum/component/domestic_animal/proc/job_time(datum/livestock_job/job)
	return jobs[job.type][LIVESTOCK_JOB_TIME]

/datum/component/domestic_animal/proc/on_life(datum/source, seconds, times_fired)
	SIGNAL_HANDLER
	var/mob/living/simple_animal/pawn = parent
	if(pawn.stat == DEAD)
		return
	if(job_ends_at)
		if(world.time >= job_ends_at)
			complete_job()
		else if(istype(current_job, /datum/livestock_job/idle) && world.time >= next_active_check)
			next_active_check = world.time + LIVESTOCK_IDLE_ACTIVE_RECHECK
			if(active_job_ready())
				job_ends_at = 0
				pick_job()
		return
	if(!current_job)
		if(world.time < next_active_check)
			return
		next_active_check = world.time + LIVESTOCK_IDLE_ACTIVE_RECHECK
		pick_job()
		if(!current_job)
			return
	if(!start_job())
		starve()

/datum/component/domestic_animal/proc/pick_job()
	current_job = null
	for(var/job_type in list(/datum/livestock_job/grow, active_job, /datum/livestock_job/idle))
		if(!(job_type in jobs))
			continue
		var/datum/livestock_job/job = GLOB.livestock_jobs[job_type]
		if(job.can_start(src))
			current_job = job
			return

/datum/component/domestic_animal/proc/active_job_ready()
	if(!(active_job in jobs))
		return FALSE
	var/datum/livestock_job/job = GLOB.livestock_jobs[active_job]
	return job.can_start(src)

/datum/component/domestic_animal/proc/default_job()
	var/mob/living/simple_animal/pawn = parent
	var/job_type = pawn.gender == FEMALE ? profile.female_default_job : profile.male_default_job
	if(!(job_type in jobs))
		return null
	var/datum/livestock_job/job = GLOB.livestock_jobs[job_type]
	return job.is_eligible(src) ? job_type : null

/datum/component/domestic_animal/proc/available_active_jobs()
	. = list()
	for(var/job_type in jobs)
		var/datum/livestock_job/job = GLOB.livestock_jobs[job_type]
		if(job.is_active && job.is_eligible(src))
			. += job

/datum/component/domestic_animal/proc/choose_active_job(mob/user)
	var/list/options = available_active_jobs()
	if(!length(options))
		return FALSE
	var/list/choices = list()
	for(var/datum/livestock_job/job as anything in options)
		choices[job.name] = job.menu_image(src)
	var/choice = show_radial_menu(user, parent, choices, require_near = TRUE, tooltips = TRUE)
	if(!choice || QDELETED(parent))
		return TRUE
	for(var/datum/livestock_job/job as anything in options)
		if(job.name != choice)
			continue
		set_active_job(job.type)
		to_chat(user, span_notice("\The [parent] is now [job.active_text]."))
		break
	return TRUE

/datum/component/domestic_animal/proc/set_active_job(job_type)
	active_job = job_type
	if(!job_ends_at || istype(current_job, /datum/livestock_job/idle))
		job_ends_at = 0
		pick_job()

/datum/component/domestic_animal/proc/start_job()
	var/cost = job_food(current_job)
	if(food_unit < cost)
		return FALSE
	food_unit -= cost
	job_ends_at = world.time + job_time(current_job)
	hungry_since = 0
	return TRUE

/datum/component/domestic_animal/proc/complete_job()
	if(!current_job.complete(src) || QDELETED(parent))
		return
	job_ends_at = 0
	pick_job()

/datum/component/domestic_animal/proc/starve()
	if(!hungry_since)
		hungry_since = world.time
		return
	if(world.time - hungry_since >= LIVESTOCK_STARVING_LOSE_FATTENED)
		fattened = FALSE

/datum/component/domestic_animal/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/mob/living/simple_animal/pawn = parent
	if(fattened)
		examine_list += span_info("[pawn.p_theyre(TRUE)] well fattened.")
	if(pawn.stat == DEAD)
		return
	if(active_job in jobs)
		var/datum/livestock_job/job = GLOB.livestock_jobs[active_job]
		var/active_line = job.active_examine(src)
		if(active_line)
			examine_list += span_info(active_line)
	if(!hungry_since)
		return
	if(world.time - hungry_since >= LIVESTOCK_STARVING_AFTER)
		examine_list += span_warning("[pawn.p_theyre(TRUE)] starving.")
	else
		examine_list += span_warning("[pawn.p_theyre(TRUE)] hungry.")
