GLOBAL_VAR_INIT(branded_livestock_herds, 0)

/// Component for storing variables important to a domestic animal, such as livestock profile, food units, and tasks
/datum/component/domestic_animal
	/// What kind of livestock profile (I.e. reproduction time, amount of tasks available)
	var/datum/livestock_profile/profile
	/// How much food unit the animal has in its belly and isn't consumed for a task yet In general, 1 grain = 1 food unit.
	var/food_unit = 0
	var/manure_progress = 0
	/// How much they can store over time. Bigger animal can store more.
	var/max_food_unit = 1
	/// When the current task end at
	var/task_ends_at = 0
	/// The first task that can be started is the one that is picked. Examples include growth (Young -> Adult), reproduction (Make an offspring, usually as a female with a male nearby. For chicken, includes eggs), produce (Milk, Wool), fatten (Growing to get more meat / butcher results as an adult) or idle (Just waiting around and eat up your food for no reasons). Tasks consume meals, and time. All cost for a task is paid up front, so if you need 3 meals to fatten you must have 3 food unit to start it.
	var/list/tasks
	/// Youngs will always only have growth as a task. And adults can have their purpose set, if eligible, by radial / tgui menu.
	var/active_task
	/// What current task they are on
	var/datum/livestock_task/current_task
	var/next_active_check = 0

	/// How long has the animal been starving / not received food for idlw, making them potential lose "finished"
	var/hungry_since = 0
	/// Whether an animal is fattened, if it is possible for them to be finished. It is the step needed for certain adult animal to yield a profitable yield of product on slaughter
	var/fattened_count = 0
	var/obj/item/udder/udder
	var/fleece = 0
	var/shearing = FALSE
	var/count = 1
	/// How many in the current herd the task was paid for when it started. This way we don't get free / unexpected birth or produce fatten etc. when herd size changes mid task. However, for simplification sake we do not track the tasks timer individually on each herd animal
	var/task_counts = 1
	var/breeding = TRUE
	var/breed_ends_at = 0
	var/breed_counts = 0
	var/next_breed_check = 0
	var/list/pet_progress
	var/list/pets_needed
	var/list/next_pet
	var/list/betrayals
	var/list/betrayal_forgiven_at
	var/herd_attack_delay = 1
	var/scattered_until = 0
	var/next_regroup = 0
	var/next_alarm = 0
	var/next_repeat_emote = 0
	var/base_name
	var/base_plural
	var/losing_animals = FALSE
	var/tried_joining = FALSE
	var/diet_ready = FALSE
	var/solo_can_buckle
	var/solo_can_saddle
	var/list/herd_visuals
	var/list/member_looks
	var/fattened_cuts_added = FALSE
	var/tended_at = 0
	var/tended_by_specialist = FALSE
	var/datum/livestock_brand/brand
	var/abandon_timer
	var/local_count = 0

/datum/component/domestic_animal/Initialize(profile_type, herd_size = 1)
	if(!isanimal(parent))
		return COMPONENT_INCOMPATIBLE
	profile = GLOB.livestock_profiles[profile_type]
	if(!profile)
		return COMPONENT_INCOMPATIBLE
	max_food_unit = profile.max_food_unit
	tasks = profile.tasks
	active_task = default_task()
	var/mob/living/simple_animal/pawn = parent
	local_count = pawn.adult_growth ? 1 : 0
	base_name = pawn.name
	base_plural = pawn.plural_name || "[base_name]s"
	if(ispath(profile.produce_output, /datum/reagent) && pawn.gender == FEMALE && !pawn.adult_growth)
		udder = new(null, profile.produce_output)
	if(herd_size > 1)
		set_herd_size(herd_size)

/datum/component/domestic_animal/Destroy(force, silent)
	set_brand(null)
	QDEL_NULL(udder)
	if(length(herd_visuals))
		var/atom/movable/pawn = parent
		pawn.vis_contents -= herd_visuals
		QDEL_LIST(herd_visuals)
	return ..()

/datum/component/domestic_animal/RegisterWithParent()
	ADD_TRAIT(parent, TRAIT_DOMESTIC_ANIMAL, TRAIT_GENERIC)
	RegisterSignal(parent, COMSIG_LIVING_LIFE, PROC_REF(on_life))
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(parent, COMSIG_PARENT_ATTACKBY, PROC_REF(on_attackby))
	RegisterSignal(parent, COMSIG_LIVING_HEALTH_UPDATE, PROC_REF(on_health_update))
	RegisterSignal(parent, COMSIG_LIVING_DEATH, PROC_REF(on_death))
	parent.AddElement(/datum/element/relay_attackers)
	RegisterSignal(parent, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_attacked))

/datum/component/domestic_animal/UnregisterFromParent()
	REMOVE_TRAIT(parent, TRAIT_DOMESTIC_ANIMAL, TRAIT_GENERIC)
	UnregisterSignal(parent, list(COMSIG_LIVING_LIFE, COMSIG_PARENT_EXAMINE, COMSIG_PARENT_ATTACKBY, COMSIG_LIVING_HEALTH_UPDATE, COMSIG_LIVING_DEATH, COMSIG_ATOM_WAS_ATTACKED))

/datum/component/domestic_animal/proc/petted_by(mob/living/user)
	var/mob/living/simple_animal/pawn = parent
	if(pawn.is_animal_friend(user))
		return
	var/key = REF(user)
	if(world.time < LAZYACCESS(next_pet, key))
		return
	LAZYSET(next_pet, key, world.time + LIVESTOCK_PET_COOLDOWN)
	if(!LAZYACCESS(pets_needed, key))
		LAZYSET(pets_needed, key, rand(LIVESTOCK_PETS_TO_BEFRIEND_MIN, LIVESTOCK_PETS_TO_BEFRIEND_MAX))
	var/pets = LAZYACCESS(pet_progress, key) + 1
	var/needed = pets_needed[key]
	if(pets >= needed)
		pawn.add_animal_friend(user)
		LAZYREMOVE(pet_progress, key)
		LAZYREMOVE(pets_needed, key)
		LAZYREMOVE(next_pet, key)
		to_chat(user, span_notice("\The [pawn] [count > 1 ? "trust" : "trusts"] me now."))
		pawn.overhead_emote("nuzzles [user]", "nuzzle [user]")
		return
	LAZYSET(pet_progress, key, pets)
	if(pets * 2 >= needed)
		to_chat(user, span_notice("\The [pawn] [count > 1 ? "are" : "is"] warming to me."))
		pawn.overhead_emote("nuzzles closer", "nuzzle closer")
	else
		to_chat(user, span_notice("\The [pawn] [count > 1 ? "are" : "is"] still wary of me."))
		pawn.overhead_emote("backs away from [user]", "back away from [user]")

/datum/component/domestic_animal/proc/on_attacked(mob/living/simple_animal/victim, atom/attacker)
	SIGNAL_HANDLER
	victim.ai_controller?.PauseAi(0)
	if(!isliving(attacker))
		return
	var/broke_trust = FALSE
	if(victim.is_animal_friend(attacker))
		if(!betrayed_by(attacker))
			return
		broke_trust = TRUE
		victim.ai_controller?.insert_blackboard_key_lazylist(BB_BASIC_MOB_RETALIATE_LIST, attacker)
	if(defends_herd())
		INVOKE_ASYNC(src, PROC_REF(charge), attacker)
	else if(world.time >= next_alarm)
		next_alarm = world.time + LIVESTOCK_ALARM_COOLDOWN
		victim.visible_message(span_warning("The [victim.name] cries out in alarm!"), runechat_message = "cries out in alarm!")
	for(var/mob/living/simple_animal/defender in oview(LIVESTOCK_DEFEND_RANGE, victim))
		if(defender == attacker)
			continue
		var/datum/component/domestic_animal/other = defender.GetComponent(/datum/component/domestic_animal)
		if(!other || other.profile.population_type != profile.population_type)
			continue
		if(broke_trust)
			other.forget_friend(attacker)
		if(defender.is_animal_friend(attacker) || !other.defends_herd())
			continue
		INVOKE_ASYNC(other, PROC_REF(charge), attacker)

/datum/component/domestic_animal/proc/betrayed_by(mob/living/attacker)
	var/mob/living/simple_animal/pawn = parent
	var/key = REF(attacker)
	var/hits = 1
	if(world.time < LAZYACCESS(betrayal_forgiven_at, key))
		hits += LAZYACCESS(betrayals, key)
	LAZYSET(betrayal_forgiven_at, key, world.time + LIVESTOCK_ATTACK_FORGIVEN_AFTER)
	if(hits < LIVESTOCK_ATTACKS_TO_BREAK_TRUST)
		LAZYSET(betrayals, key, hits)
		to_chat(attacker, span_warning("The [pawn.name] shies away from me."))
		pawn.overhead_emote("shies away", "shy away")
		return FALSE
	forget_friend(attacker)
	to_chat(attacker, span_warning("The [pawn.name] no longer trusts me."))
	return TRUE

/datum/component/domestic_animal/proc/forget_friend(mob/living/who)
	var/mob/living/simple_animal/pawn = parent
	var/key = REF(who)
	pawn.remove_animal_friend(who)
	LAZYREMOVE(betrayals, key)
	LAZYREMOVE(betrayal_forgiven_at, key)
	LAZYREMOVE(pet_progress, key)
	LAZYREMOVE(pets_needed, key)

/datum/component/domestic_animal/proc/defends_herd()
	var/mob/living/simple_animal/pawn = parent
	if(pawn.stat || pawn.client || pawn.gender != MALE || pawn.adult_growth || !pawn.ai_controller)
		return FALSE
	return !!(locate(/datum/ai_planning_subtree/basic_melee_attack_subtree) in pawn.ai_controller.planning_subtrees)

/datum/component/domestic_animal/proc/charge(mob/living/attacker)
	var/mob/living/simple_animal/pawn = parent
	if(QDELETED(pawn) || QDELETED(attacker) || pawn.stat)
		return
	var/announce = world.time >= next_alarm
	next_alarm = world.time + LIVESTOCK_ALARM_COOLDOWN
	var/was_herd = count > 1
	var/herd_name = pawn.name
	var/list/chargers = list(pawn)
	while(count > 1 && length(chargers) <= LIVESTOCK_CHARGE_SPLIT_MAX)
		var/mob/living/simple_animal/single = split_one()
		if(!single)
			break
		chargers += single
	for(var/mob/living/simple_animal/charger as anything in chargers)
		charger.ai_controller?.insert_blackboard_key_lazylist(BB_BASIC_MOB_RETALIATE_LIST, attacker)
		var/datum/component/domestic_animal/animal = charger.GetComponent(/datum/component/domestic_animal)
		if(!animal)
			continue
		animal.next_alarm = next_alarm
		if(was_herd || animal.scattered_until)
			animal.scattered_until = world.time + LIVESTOCK_REGROUP_GIVE_UP
			animal.next_regroup = world.time + LIVESTOCK_REGROUP_DELAY
	if(was_herd)
		pawn.visible_message(span_danger("The [herd_name] splits up and charges [attacker]!"), runechat_message = "charges!")
	else if(announce)
		pawn.visible_message(span_danger("The [herd_name] charges [attacker]!"), runechat_message = "charges!")

/datum/component/domestic_animal/proc/regroup()
	var/mob/living/simple_animal/pawn = parent
	if(world.time > scattered_until || count >= profile.max_herd_size)
		scattered_until = 0
		return
	next_regroup = world.time + LIVESTOCK_REGROUP_RETRY
	if(pawn.ai_controller?.has_aggro())
		return
	addtimer(CALLBACK(src, PROC_REF(join_nearby_herd), LIVESTOCK_REGROUP_RANGE), 1)

/datum/component/domestic_animal/proc/wants_slaughter(mob/user)
	return istype(user.used_intent, /datum/intent/butcher)

/datum/component/domestic_animal/proc/wants_shear(obj/item/item, mob/user)
	return grows_fleece() && istype(item, /obj/item/rogueweapon/huntingknife/scissors) && istype(user.used_intent, /datum/intent/snip)

/datum/component/domestic_animal/proc/wants_milk(obj/item/item)
	return udder && istype(item, /obj/item/reagent_containers/glass)

/datum/component/domestic_animal/proc/is_husbandry_work(obj/item/item, mob/user)
	return wants_slaughter(user) || wants_shear(item, user) || wants_milk(item)

/datum/component/domestic_animal/proc/on_attackby(datum/source, obj/item/item, mob/user, params)
	SIGNAL_HANDLER
	if(wants_slaughter(user))
		INVOKE_ASYNC(src, PROC_REF(slaughter), user)
		return COMPONENT_NO_AFTERATTACK
	if(wants_shear(item, user))
		INVOKE_ASYNC(src, PROC_REF(shear), user)
		return COMPONENT_NO_AFTERATTACK
	if(!wants_milk(item))
		return
	var/pull_time = LIVESTOCK_MILK_PULL_TIME
	if(is_specialist(user))
		pull_time *= LIVESTOCK_SPECIALIST_MILK_PULL_MULT
	INVOKE_ASYNC(udder, TYPE_PROC_REF(/obj/item/udder, milkAnimal), item, user, parent, pull_time)
	return COMPONENT_NO_AFTERATTACK

/datum/component/domestic_animal/proc/slaughter(mob/living/user)
	var/mob/living/simple_animal/pawn = parent
	if(pawn.stat == DEAD)
		pawn.butcher(user)
		return
	var/skill = user.get_skill_level(/datum/skill/labor/butchering)
	if(skill < LIVESTOCK_SLAUGHTER_MIN_SKILL)
		to_chat(user, span_warning("I don't know how to slaughter livestock quickly."))
		return
	var/slaughter_time = max(LIVESTOCK_SLAUGHTER_TIME - (skill - LIVESTOCK_SLAUGHTER_MIN_SKILL) * LIVESTOCK_SLAUGHTER_TIME_PER_SKILL, LIVESTOCK_SLAUGHTER_MIN_TIME)
	var/target_name = count > 1 ? "one of the [base_plural]" : "\the [pawn]"
	user.visible_message(span_notice("[user] begins to slaughter [target_name]."), span_notice("I begin to slaughter [target_name]."))
	if(!do_after(user, slaughter_time, target = pawn) || QDELETED(pawn) || pawn.stat == DEAD)
		return
	var/obj/structure/meathook/hook = pawn.buckled
	if(!istype(hook))
		hook = null
		for(var/obj/structure/meathook/nearby_hook in range(1, pawn))
			if(!nearby_hook.has_buckled_mobs())
				hook = nearby_hook
				break
	var/mob/living/simple_animal/carcass = pawn
	if(count > 1)
		carcass = lose_animals(1, TRUE)
	else
		pawn.death()
	if(!carcass)
		return
	if(is_specialist(user))
		for(var/bonus_path in profile.specialist_slaughter_bonus)
			if(!prob(profile.specialist_slaughter_bonus[bonus_path]))
				continue
			carcass.butcher_results[bonus_path] += 1
			carcass.perfect_butcher_results[bonus_path] += 1
	if(hook && carcass.buckled != hook)
		hook.hang(carcass)
	carcass.butcher(user, !!hook)

/datum/component/domestic_animal/proc/fatten_all()
	fattened_count = count

/datum/component/domestic_animal/proc/grows_fleece()
	return (/datum/livestock_task/produce/shear in tasks)

/datum/component/domestic_animal/proc/max_fleece()
	return profile.produce_amount * count

/datum/component/domestic_animal/proc/shear(mob/living/user)
	var/mob/living/simple_animal/pawn = parent
	if(shearing || pawn.stat == DEAD)
		return
	if(fleece <= 0)
		to_chat(user, span_warning("[pawn] has no wool to shear."))
		return
	shearing = TRUE
	var/mob/living/simple_animal/hostile/retaliate/rogue/beast = pawn
	var/holds_still = istype(beast)
	var/could_act
	if(holds_still)
		could_act = beast.can_act
		beast.can_act = FALSE
	var/specialist = is_specialist(user)
	user.visible_message(span_notice("[user] shears [pawn]."), span_notice("I shear [pawn]."))
	while(fleece > 0 && !QDELETED(pawn) && pawn.stat != DEAD)
		if(!do_after(user, specialist ? LIVESTOCK_SHEAR_TIME * LIVESTOCK_SPECIALIST_SHEAR_TIME_MULT : LIVESTOCK_SHEAR_TIME, target = pawn))
			break
		var/cut = min(fleece, profile.produce_amount)
		fleece -= cut
		drop_produce(profile.produce_output, specialist ? cut + LIVESTOCK_SPECIALIST_BONUS_WOOL : cut)
	shearing = FALSE
	if(holds_still && !QDELETED(beast))
		beast.can_act = could_act
	if(fleece <= 0)
		to_chat(user, span_notice("[pawn] is shorn."))

/datum/component/domestic_animal/proc/drop_produce(obj/item/output, amount)
	var/turf/drop_turf = get_turf(parent)
	if(!drop_turf || amount <= 0)
		return FALSE
	var/obj/item/natural/natural_output = output
	var/bundle_type = ispath(output, /obj/item/natural) ? initial(natural_output.bundletype) : null
	if(!bundle_type)
		for(var/i in 1 to amount)
			new output(drop_turf)
		return TRUE
	var/obj/item/natural/bundle/bundle_path = bundle_type
	var/bundle_max = initial(bundle_path.maxamount)
	while(amount > 0)
		var/chunk = min(amount, bundle_max)
		amount -= chunk
		if(chunk == 1)
			new output(drop_turf)
			continue
		var/obj/item/natural/bundle/bundle = new bundle_type(drop_turf)
		bundle.amount = chunk
		bundle.update_bundle()
	return TRUE

/datum/component/domestic_animal/proc/split_one()
	var/mob/living/simple_animal/pawn = parent
	var/turf/drop_turf = get_turf(pawn)
	if(count <= 1 || !drop_turf)
		return
	var/was_fattened = fattened_count > 0
	if(was_fattened)
		fattened_count--
	var/was_local = local_count >= count
	if(was_local)
		local_count--
	var/damage_share = (pawn.maxHealth - pawn.health) / count
	var/fleece_share = min(fleece, profile.produce_amount)
	fleece -= fleece_share
	count--
	task_counts = min(task_counts, count)
	breed_counts = min(breed_counts, count)
	losing_animals = TRUE
	if(damage_share > 0)
		pawn.adjustHealth(-damage_share, updating_health = FALSE, forced = TRUE)
	update_herd()
	losing_animals = FALSE
	var/mob/living/simple_animal/single = spawn_member()
	single.tame = pawn.tame
	var/datum/component/domestic_animal/single_animal = single.GetComponent(/datum/component/domestic_animal)
	if(single_animal)
		single_animal.tried_joining = TRUE
		single_animal.active_task = active_task
		single_animal.breeding = breeding
		single_animal.fattened_count = was_fattened ? 1 : 0
		single_animal.local_count = was_local ? 1 : 0
		single_animal.fleece = fleece_share
	if(damage_share > 0)
		single.adjustHealth(damage_share, forced = TRUE)
	return single

/datum/component/domestic_animal/proc/mechanics_examine()
	. = list()
	var/mob/living/simple_animal/pawn = parent
	if(profile.max_herd_size > 1)
		. += span_info("A domestic animal. It forms herds of up to [profile.max_herd_size] with others of its age and sex.")
	else
		. += span_info("A domestic animal.")
	var/grazing = profile.grazes ? ", or let it graze tall grass" : ""
	. += span_info("Feed it by hand or on the ground[grazing]. It holds [max_food_unit] handfuls of feed: crops, meat and body parts count for two, grass, hay, seeds, worms, acorns, organs and rotten meat for one. It eats all the feed a task needs as soon as the task begins, and if it goes unfed for [DisplayTimeText(LIVESTOCK_STARVING_LOSE_FATTENED)] it loses its fattening.")
	if(pawn.ai_controller && (locate(/datum/ai_planning_subtree/eat_dead_body) in pawn.ai_controller.planning_subtrees))
		. += span_info("It eats bodies it finds, except dead livestock, anything on a meathook, and anything that was played by a player.")
	if(!pawn.adult_growth)
		if(profile.max_herd_size > 1)
			. += span_info("Right click to set its task, or to Gather the adults beside it into a herd.")
		else
			. += span_info("Right click to set its task.")
	else if(profile.max_herd_size > 1)
		. += span_info("Right click to Gather the young beside it into a herd.")
	. += span_info("Only branded animals will breed. Brand will be inherited by their children, following the mother's.")
	if(pawn.gender == FEMALE && length(pawn.childtype))
		. += span_info("Breeding needs a male of its kind nearby. Animals will only breed on hay or dirt indoors.")
	if(istype(pawn, /mob/living/simple_animal/hostile/retaliate/rogue/chicken))
		. += span_info("Hens lay on a nest of fibers or sticks. Eggs only hatch with a rooster nearby.")
	if(udder)
		. += span_info("Left click it with a bucket to milk it.")
	if(grows_fleece())
		. += span_info("Shear it with scissors on the Snip intent.")
	. += span_info("Petting an animal several time will befriend them, making them unlikely to attack you.")
	. += span_info("Attacking a befriended animal repeatedly will break its trust.")
	. += span_info("Attacking animals will result in nearby male aggressively attacking you.")
	if(profile.max_herd_size > 1)
		. += span_info("A herd attacks faster the larger it is.")
	if(profile.export_price)
		. += span_info("If it was bred or tamed here, it can be sold alive once branded and fattened. Put it beside the Navigator, or drag it onto the ship fulfillment crate.")
		if(profile.max_herd_size > 1)
			. += span_info("A herd can only be sold when every animal in it was bred or tamed here. Separate takes out the non-local first.")
	. += span_info("Slaughter it with a knife's Butcher intent, at [LIVESTOCK_SLAUGHTER_MIN_SKILL_NAME] Butchering or better.")

/datum/component/domestic_animal/proc/set_up_diet()
	var/mob/living/simple_animal/pawn = parent
	var/list/foods = pawn.ai_controller?.blackboard[BB_BASIC_FOODS]
	if(!foods)
		return
	foods = foods.Copy()
	if(profile.grazes)
		foods[/obj/structure/flora/roguegrass] = TRUE
		foods[/obj/structure/haybale] = TRUE
	for(var/obj/item/natural/bundle/bundle_type as anything in subtypesof(/obj/item/natural/bundle))
		if(foods[initial(bundle_type.stacktype)])
			foods[bundle_type] = TRUE
	pawn.ai_controller.set_blackboard_key(BB_BASIC_FOODS, foods)

/datum/component/domestic_animal/proc/population_full()
	return !brand || brand.is_full() || GLOB.branded_livestock_herds >= LIVESTOCK_MAX_BRANDED_HERDS

/datum/component/domestic_animal/proc/set_brand(datum/livestock_brand/new_brand)
	if(brand == new_brand)
		return
	if(abandon_timer)
		deltimer(abandon_timer)
		abandon_timer = null
	if(brand)
		brand.herds -= src
		GLOB.branded_livestock_herds--
	brand = new_brand
	if(brand)
		brand.herds += src
		GLOB.branded_livestock_herds++
	next_breed_check = 0

/datum/component/domestic_animal/proc/abandon()
	set_brand(null)
	abandon_timer = addtimer(CALLBACK(src, PROC_REF(die_abandoned)), LIVESTOCK_ABANDONED_LIFETIME, TIMER_STOPPABLE)

/datum/component/domestic_animal/proc/die_abandoned()
	abandon_timer = null
	if(brand)
		return
	var/mob/living/simple_animal/pawn = parent
	pawn.visible_message(span_warning("The abandoned [pawn.name] [count > 1 ? "die" : "dies"]."))
	pawn.death()

/datum/component/domestic_animal/proc/sale_blocker()
	var/mob/living/simple_animal/pawn = parent
	if(pawn.stat == DEAD)
		return "is dead"
	if(pawn.adult_growth)
		return "is not grown"
	if(pawn.ssaddle || pawn.bbarding || pawn.ccaparison || pawn.has_buckled_mobs())
		return "is still haltered"
	if(!brand)
		return "is unbranded"
	if(local_count < count)
		return "was not bred or tamed here"
	if(fattened_count < count)
		return "is not fattened"
	return null

/datum/component/domestic_animal/proc/task_ready()
	return task_ends_at && world.time >= task_ends_at

/datum/component/domestic_animal/proc/is_full()
	return food_unit >= max_food_unit

/datum/component/domestic_animal/proc/add_food(amount)
	var/eaten = min(amount, max_food_unit - food_unit)
	food_unit += eaten
	make_manure(eaten)
	next_breed_check = 0
	if(!task_ends_at)
		pick_task()

/datum/component/domestic_animal/proc/make_manure(eaten)
	if(!profile.manure_type)
		return
	manure_progress += eaten
	var/amount = round(manure_progress / LIVESTOCK_FEED_PER_MANURE)
	var/mob/living/simple_animal/pawn = parent
	if(!amount || !isturf(pawn.loc))
		return
	manure_progress -= amount * LIVESTOCK_FEED_PER_MANURE
	playsound(pawn, "fart", 100, TRUE)
	drop_poo(pawn.loc, profile.manure_type, amount)

/datum/component/domestic_animal/proc/feed_value(atom/food)
	var/static/list/forage = typecacheof(list(
		/obj/structure/flora/roguegrass,
		/obj/item/natural/hay,
		/obj/item/natural/worms,
		/obj/item/natural/acorn,
		/obj/item/seeds,
		/obj/item/organ,
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten,
	))
	var/food_type = food.type
	var/obj/item/natural/bundle/bundle = food
	if(istype(bundle))
		food_type = bundle.stacktype
	return forage[food_type] ? LIVESTOCK_FEED_FORAGE : LIVESTOCK_FEED_CROP

/datum/component/domestic_animal/proc/take_bites(obj/item/food, max_bites, room)
	var/obj/item/natural/bundle/bundle = food
	if(!istype(bundle))
		qdel(food)
		return 1
	var/bites = min(bundle.amount, max_bites, CEILING(room / feed_value(food), 1))
	bundle.use(bites)
	return bites

/datum/component/domestic_animal/proc/hand_feed(obj/item/food, mob/user)
	var/value = feed_value(food)
	if(HAS_TRAIT(user, TRAIT_HERDSMAN))
		tended_at = world.time
	add_food(take_bites(food, INFINITY, max_food_unit - food_unit) * value)

/datum/component/domestic_animal/proc/eat_from_ground(atom/target)
	var/room = max_food_unit - food_unit
	var/turf/center = get_turf(target)
	var/bites = 0
	var/units = 0
	if(istype(target, /obj/structure/flora/roguegrass))
		var/obj/structure/flora/roguegrass/grass = target
		if(grass.graze())
			bites++
			units += LIVESTOCK_FEED_FORAGE
		if(center)
			for(var/obj/structure/flora/roguegrass/other_grass in range(1, center))
				if(bites >= count || units >= room)
					break
				if(other_grass.graze())
					bites++
					units += LIVESTOCK_FEED_FORAGE
	else if(istype(target, /obj/structure/haybale))
		var/obj/structure/haybale/bale = target
		units = bale.take_feed(min(count, CEILING(room / LIVESTOCK_FEED_FORAGE, 1))) * LIVESTOCK_FEED_FORAGE
	else
		var/mob/living/simple_animal/pawn = parent
		var/list/foods = pawn.ai_controller?.blackboard[BB_BASIC_FOODS]
		var/list/meal = list(target)
		if(center && foods)
			for(var/obj/item/other_food in center)
				if(other_food != target && foods[other_food.type] && !other_food.refused_as_feed())
					meal += other_food
		for(var/obj/item/food as anything in meal)
			if(bites >= count || units >= room)
				break
			var/value = feed_value(food)
			var/taken = take_bites(food, count - bites, room - units)
			bites += taken
			units += taken * value
	if(units)
		add_food(units)

/datum/component/domestic_animal/proc/task_food(datum/livestock_task/task)
	return tasks[task.type][LIVESTOCK_TASK_FOOD]

/datum/component/domestic_animal/proc/task_time(datum/livestock_task/task)
	return tasks[task.type][LIVESTOCK_TASK_TIME]

/datum/component/domestic_animal/proc/task_output(datum/livestock_task/task)
	return profile.task_output(task.type)

/datum/component/domestic_animal/proc/task_amount(datum/livestock_task/task)
	return profile.task_amount(task.type)

/datum/component/domestic_animal/proc/on_life(datum/source, seconds, times_fired)
	SIGNAL_HANDLER
	var/mob/living/simple_animal/pawn = parent
	if(pawn.stat == DEAD)
		return
	if(!diet_ready)
		diet_ready = TRUE
		set_up_diet()
	if(!tried_joining && isturf(pawn.loc))
		tried_joining = TRUE
		addtimer(CALLBACK(src, PROC_REF(join_nearby_herd)), 1)
	if(scattered_until && world.time >= next_regroup)
		regroup()
	process_task()
	if(!QDELETED(src) && !QDELETED(parent))
		process_breeding()

/datum/component/domestic_animal/proc/process_task()
	if(task_ends_at)
		if(world.time >= task_ends_at)
			complete_task()
		else if(istype(current_task, /datum/livestock_task/idle) && world.time >= next_active_check)
			next_active_check = world.time + LIVESTOCK_IDLE_ACTIVE_RECHECK
			if(active_task_ready())
				task_ends_at = 0
				pick_task()
		return
	if(!current_task)
		if(world.time < next_active_check)
			return
		next_active_check = world.time + LIVESTOCK_IDLE_ACTIVE_RECHECK
		pick_task()
		if(!current_task)
			return
	if(!start_task())
		starve()

/datum/component/domestic_animal/proc/breed_task()
	if(!(/datum/livestock_task/reproduce in tasks))
		return null
	var/datum/livestock_task/reproduce/task = GLOB.livestock_tasks[/datum/livestock_task/reproduce]
	return task.is_eligible(src) ? task : null

/datum/component/domestic_animal/proc/process_breeding()
	var/datum/livestock_task/reproduce/task = breed_task()
	if(!task)
		return
	if(breed_ends_at)
		if(world.time >= breed_ends_at)
			breed_ends_at = 0
			task.complete(src)
			breed_counts = 0
		return
	if(!breeding || world.time < next_breed_check)
		return
	if(current_task && !task_ends_at)
		return
	next_breed_check = world.time + LIVESTOCK_IDLE_ACTIVE_RECHECK
	var/cost = task_food(task) * count
	if(food_unit < cost || !task.can_start(src))
		return
	food_unit -= cost
	breed_counts = count
	var/time = task_time(task)
	var/tending = tending_level()
	if(tending)
		time *= 1 - LIVESTOCK_HERDSMAN_SPEEDUP - (tending == LIVESTOCK_TENDED_BY_SPECIALIST ? LIVESTOCK_SPECIALIST_SPEEDUP : 0)
		tended_at = world.time
	breed_ends_at = world.time + time
	hungry_since = 0
	var/mob/living/simple_animal/pawn = parent
	pawn.overhead_emote(task.start_emote, task.start_emote_herd)

/datum/component/domestic_animal/proc/breed_examine()
	var/datum/livestock_task/reproduce/task = breed_task()
	if(!task)
		return null
	if(breed_ends_at)
		var/time_left = breed_ends_at - world.time
		if(time_left <= 0)
			return "[theyre()] [task.doing_text]."
		return "[theyre()] [task.doing_text], [task.finish_text] [DisplayTimeText(time_left, 1)]."
	if(!breeding)
		return "[theyre()] not breeding."
	var/text = count > 1 ? task.active_text_herd : task.active_text
	var/blocked = task.blocked_text(src)
	if(blocked)
		return "[theyre()] [text], but [blocked]."
	var/cost = task_food(task) * count
	if(food_unit < cost)
		var/remaining = cost - food_unit
		return span_warning("[they_verb("need")] [remaining] more handful[remaining == 1 ? "" : "s"] of feed to breed ([food_unit]/[cost]).")
	return "[theyre()] [text]."

/datum/component/domestic_animal/proc/pick_task()
	current_task = null
	for(var/task_type in list(/datum/livestock_task/grow, active_task, /datum/livestock_task/idle))
		if(!(task_type in tasks) || task_type == /datum/livestock_task/reproduce)
			continue
		var/datum/livestock_task/task = GLOB.livestock_tasks[task_type]
		if(task.can_start(src))
			current_task = task
			return

/datum/component/domestic_animal/proc/active_task_ready()
	if(!(active_task in tasks))
		return FALSE
	var/datum/livestock_task/task = GLOB.livestock_tasks[active_task]
	return task.can_start(src)

/datum/component/domestic_animal/proc/default_task()
	var/mob/living/simple_animal/pawn = parent
	var/task_type = pawn.gender == FEMALE ? profile.female_default_task : profile.male_default_task
	if(!(task_type in tasks))
		return null
	var/datum/livestock_task/task = GLOB.livestock_tasks[task_type]
	return task.is_eligible(src) ? task_type : null

/datum/component/domestic_animal/proc/available_active_tasks()
	. = list()
	for(var/task_type in tasks)
		var/datum/livestock_task/task = GLOB.livestock_tasks[task_type]
		if(task.is_active && task.is_eligible(src))
			. += task

/datum/component/domestic_animal/proc/open_menu(mob/user)
	var/mob/living/simple_animal/pawn = parent
	pawn.hold_still()
	var/list/options = available_active_tasks()
	var/can_gather = length(gatherable_nearby())
	var/datum/livestock_task/reproduce/breed = breed_task()
	var/can_separate = count > 1 && !pawn.stat
	if(!length(options) && !can_gather && !breed && !can_separate)
		return FALSE
	var/list/choices = list()
	var/list/task_choices = list()
	for(var/datum/livestock_task/task as anything in options)
		var/stopping = task.type == active_task
		var/task_choice = stopping ? "No [task.name]" : task.name
		task_choices[task_choice] = task
		choices[task_choice] = label_menu_image(task.menu_image(src), task_choice, stopping ? "#ff6b6b" : task.label_color)
	var/breed_choice = breeding ? "Stop Breeding" : "Breed"
	if(breed)
		choices[breed_choice] = label_menu_image(breed.menu_image(src), breeding ? "No Breed" : breed_choice, breeding ? "#ff6b6b" : breed.label_color)
	if(can_gather)
		choices["Gather"] = herd_menu_image("Gather", "#7fd4ff")
	if(can_separate)
		choices["Separate"] = herd_menu_image("Separate", "#c9a0ff")
	var/choice = show_radial_menu(user, parent, choices, radius = 44, require_near = TRUE, tooltips = TRUE)
	if(!choice || QDELETED(parent))
		return TRUE
	if(choice == "Gather")
		gather(user)
		return TRUE
	if(choice == "Separate")
		separate(user)
		return TRUE
	if(breed && choice == breed_choice)
		breeding = !breeding
		next_breed_check = 0
		to_chat(user, span_notice("\The [parent] will [breeding ? "now" : "no longer"] breed."))
		return TRUE
	var/datum/livestock_task/chosen = task_choices[choice]
	if(!chosen)
		return TRUE
	var/stopping = chosen.type == active_task
	set_active_task(stopping ? null : chosen.type)
	to_chat(user, span_notice("\The [parent] [count > 1 ? "are" : "is"] [stopping ? "no longer" : "now"] [count > 1 ? chosen.active_text_herd : chosen.active_text]."))
	return TRUE

/datum/component/domestic_animal/proc/theyre()
	var/mob/living/simple_animal/pawn = parent
	return pawn.p_theyre(TRUE, count > 1 ? PLURAL : null)

/datum/component/domestic_animal/proc/their()
	var/mob/living/simple_animal/pawn = parent
	return pawn.p_their(FALSE, count > 1 ? PLURAL : null)

/datum/component/domestic_animal/proc/udder_examine()
	var/mob/living/simple_animal/pawn = parent
	var/fill = udder.reagents.total_volume / udder.reagents.maximum_volume
	var/state = "dry"
	if(fill >= 1)
		state = "full"
	else if(fill >= LIVESTOCK_NEARLY_FULL)
		state = "nearly full"
	else if(fill >= LIVESTOCK_HALF_FULL)
		state = "half full"
	else if(fill > 0)
		state = "nearly dry"
	return "[pawn.p_their(TRUE, count > 1 ? PLURAL : null)] udder[count > 1 ? "s are" : " is"] [state]."

/datum/component/domestic_animal/proc/fleece_examine()
	var/mob/living/simple_animal/pawn = parent
	var/fill = fleece / max_fleece()
	var/state = "shorn"
	if(fill >= 1)
		state = "full"
	else if(fill >= LIVESTOCK_NEARLY_FULL)
		state = "nearly full"
	else if(fill >= LIVESTOCK_HALF_FULL)
		state = "half grown"
	else if(fill > 0)
		state = "short"
	return "[pawn.p_their(TRUE, count > 1 ? PLURAL : null)] fleece[count > 1 ? "s are" : " is"] [state]."

/datum/component/domestic_animal/proc/they_verb(verb)
	var/mob/living/simple_animal/pawn = parent
	var/herd_gender = count > 1 ? PLURAL : null
	return "[pawn.p_they(TRUE, herd_gender)] [verb][pawn.p_s(herd_gender)]"

/datum/component/domestic_animal/proc/can_gather_with(datum/component/domestic_animal/other)
	if(other == src || other.profile != profile || other.brand != brand || count + other.count > profile.max_herd_size)
		return FALSE
	var/mob/living/simple_animal/pawn = parent
	var/mob/living/simple_animal/other_pawn = other.parent
	if(other_pawn.gender != pawn.gender || other_pawn.adult_growth != pawn.adult_growth || other_pawn.stat || other_pawn.client)
		return FALSE
	return !other_pawn.buckled && !other_pawn.has_buckled_mobs() && !other_pawn.ssaddle && !other_pawn.bbarding && !other_pawn.ccaparison

/datum/component/domestic_animal/proc/can_lead_herd()
	var/mob/living/simple_animal/pawn = parent
	if(profile.max_herd_size <= 1 || pawn.stat || pawn.client)
		return FALSE
	return !pawn.has_buckled_mobs() && !pawn.ssaddle && !pawn.bbarding && !pawn.ccaparison

/datum/component/domestic_animal/proc/gatherable_nearby()
	. = list()
	if(!can_lead_herd())
		return
	for(var/mob/living/simple_animal/other_pawn in range(1, parent))
		var/datum/component/domestic_animal/other = other_pawn.GetComponent(/datum/component/domestic_animal)
		if(other && can_gather_with(other))
			. += other

/datum/component/domestic_animal/proc/join_nearby_herd(join_range = LIVESTOCK_HERD_JOIN_RANGE)
	if(QDELETED(parent))
		return
	var/datum/component/domestic_animal/best
	for(var/mob/living/simple_animal/other_pawn in view(join_range, parent))
		var/datum/component/domestic_animal/other = other_pawn.GetComponent(/datum/component/domestic_animal)
		if(!other || !other.can_lead_herd() || !other.can_gather_with(src))
			continue
		if(!best || other.count > best.count)
			best = other
	if(!best)
		return
	var/mob/living/simple_animal/pawn = parent
	var/mob/living/simple_animal/best_pawn = best.parent
	best_pawn.overhead_emote("\a [pawn.name] joins")
	best.absorb(src)

/datum/component/domestic_animal/proc/gather(mob/user)
	var/mob/living/simple_animal/pawn = parent
	var/gathered = FALSE
	for(var/datum/component/domestic_animal/other as anything in gatherable_nearby())
		if(QDELETED(other) || !can_gather_with(other))
			continue
		absorb(other)
		gathered = TRUE
	if(gathered)
		playsound(pawn, "plantcross", 60, TRUE)
		user.visible_message(span_notice("[user] gathers the animals into \the [pawn]."), span_notice("I gather the animals into \the [pawn]."))

/datum/component/domestic_animal/proc/herd_menu_image(label, label_color)
	var/mob/living/simple_animal/pawn = parent
	return label_menu_image(image(icon = pawn.icon, icon_state = pawn.icon_living), label, label_color)

/datum/component/domestic_animal/proc/label_menu_image(image/menu_image, label, label_color = "#ffffff")
	if(!istype(menu_image))
		return menu_image
	menu_image.maptext = MAPTEXT("<span style='text-align: center; color: [label_color]; -dm-text-outline: 1px black'>[uppertext(label)]</span>")
	menu_image.maptext_width = 96
	menu_image.maptext_x = -32
	menu_image.maptext_y = -12
	return menu_image

/datum/component/domestic_animal/proc/separate(mob/user)
	var/mob/living/simple_animal/pawn = parent
	if(count <= 1 || pawn.stat)
		return
	var/mob/living/simple_animal/single = split_one()
	if(!single)
		return
	single.inherit_friends(pawn)
	playsound(pawn, "plantcross", 60, TRUE)
	user.visible_message(span_notice("[user] separates \a [single.name] from \the [pawn]."), span_notice("I separate \a [single.name] from \the [pawn]."))

/datum/component/domestic_animal/proc/absorb(datum/component/domestic_animal/other)
	var/mob/living/simple_animal/pawn = parent
	var/mob/living/simple_animal/other_pawn = other.parent
	var/damage_taken = other_pawn.maxHealth - other_pawn.health
	pawn.inherit_friends(other_pawn)
	count += other.count
	food_unit += other.food_unit
	fattened_count += other.fattened_count
	local_count += other.local_count
	fleece += other.fleece
	LAZYADD(member_looks, list(list(other_pawn.icon_living, other_pawn.icon_dead)))
	if(other.member_looks)
		member_looks += other.member_looks
	update_herd()
	if(udder && other.udder)
		other.udder.reagents.trans_to(udder, other.udder.reagents.total_volume)
	if(damage_taken > 0)
		pawn.adjustHealth(damage_taken, forced = TRUE)
	qdel(other_pawn)

/datum/component/domestic_animal/proc/set_herd_size(amount)
	amount = clamp(amount, 1, profile.max_herd_size)
	if(amount == count)
		return
	local_count = local_count >= count ? amount : min(local_count, amount)
	count = amount
	task_counts = min(task_counts, count)
	breed_counts = min(breed_counts, count)
	fattened_count = min(fattened_count, count)
	tried_joining = TRUE
	update_herd()

/datum/component/domestic_animal/proc/update_herd()
	var/mob/living/simple_animal/pawn = parent
	max_food_unit = profile.max_food_unit * count
	food_unit = min(food_unit, max_food_unit)
	fleece = min(fleece, max_fleece())
	pawn.maxHealth = initial(pawn.maxHealth) * count
	pawn.updatehealth()
	var/attack_delay = 1 / (1 + LIVESTOCK_HERD_ATTACK_SPEED_PER_DOUBLING * log(2, count))
	pawn.next_move_modifier *= attack_delay / herd_attack_delay
	herd_attack_delay = attack_delay
	if(udder)
		udder.reagents.maximum_volume = LIVESTOCK_UDDER_VOLUME * count
	if(count > 1)
		pawn.name = "[profile.herd_word] of [count] [base_plural]"
		if(isnull(solo_can_buckle))
			solo_can_buckle = pawn.can_buckle
			solo_can_saddle = pawn.can_saddle
		pawn.can_buckle = profile.herd_rideable ? solo_can_buckle : FALSE
		pawn.can_saddle = FALSE
	else
		pawn.name = base_name
		if(!isnull(solo_can_buckle))
			pawn.can_buckle = solo_can_buckle
			pawn.can_saddle = solo_can_saddle
			solo_can_buckle = null
			solo_can_saddle = null
	update_herd_visuals()

/datum/component/domestic_animal/proc/on_health_update(datum/source)
	SIGNAL_HANDLER
	var/mob/living/simple_animal/pawn = parent
	if(count <= 1 || losing_animals || pawn.stat == DEAD)
		return
	var/per_animal = initial(pawn.maxHealth)
	var/lost = 0
	while(count - lost > 1 && pawn.health <= per_animal * (count - lost - 1))
		lost++
	if(lost)
		INVOKE_ASYNC(src, PROC_REF(lose_animals), lost)

/datum/component/domestic_animal/proc/on_death(datum/source, gibbed)
	SIGNAL_HANDLER
	set_brand(null)
	if(count > 1 && !losing_animals)
		INVOKE_ASYNC(src, PROC_REF(lose_animals), count - 1)

/datum/component/domestic_animal/proc/lose_animals(amount, silent = FALSE)
	var/mob/living/simple_animal/pawn = parent
	var/mob/living/simple_animal/corpse
	losing_animals = TRUE
	for(var/i in 1 to amount)
		var/was_fattened = fattened_count > 0
		if(was_fattened)
			fattened_count--
		if(local_count >= count)
			local_count--
		count--
		corpse = drop_corpse(was_fattened)
	task_counts = min(task_counts, count)
	breed_counts = min(breed_counts, count)
	if(pawn.stat != DEAD)
		pawn.adjustHealth(-initial(pawn.maxHealth) * amount, updating_health = FALSE, forced = TRUE)
	update_herd()
	losing_animals = FALSE
	if(!silent)
		pawn.visible_message(span_warning(amount > 1 ? "[amount] of the [base_plural] fall dead!" : "One of the [base_plural] falls dead!"))
	return corpse

/datum/component/domestic_animal/proc/spawn_member()
	var/mob/living/simple_animal/pawn = parent
	var/list/look = LAZYLEN(member_looks) ? pop(member_looks) : null
	var/turf/drop_turf = get_turf(pawn)
	if(!drop_turf)
		return
	var/mob/living/simple_animal/member = new pawn.type(drop_turf)
	member.gender = pawn.gender
	member.adult_growth = pawn.adult_growth
	member.inherit_friends(pawn)
	var/datum/component/domestic_animal/member_animal = member.GetComponent(/datum/component/domestic_animal)
	member_animal?.set_brand(brand)
	if(look)
		member.icon_living = look[1]
		member.icon_state = look[1]
		member.icon_dead = look[2]
	return member

/datum/component/domestic_animal/proc/drop_corpse(fattened)
	var/mob/living/simple_animal/corpse = spawn_member()
	if(!corpse)
		return
	if(fattened)
		var/datum/component/domestic_animal/corpse_animal = corpse.GetComponent(/datum/component/domestic_animal)
		if(corpse_animal)
			corpse_animal.fattened_count = 1
	corpse.death()
	return corpse

/datum/component/domestic_animal/proc/update_herd_visuals()
	var/atom/movable/pawn = parent
	if(length(herd_visuals))
		pawn.vis_contents -= herd_visuals
		QDEL_LIST(herd_visuals)
	var/shown = min(count - 1, length(profile.herd_offsets))
	if(shown <= 0)
		return
	herd_visuals = list()
	for(var/i in 1 to shown)
		var/list/offset = profile.herd_offsets[i]
		var/obj/effect/overlay/vis/member = new
		member.vis_flags = VIS_INHERIT_ICON | VIS_INHERIT_DIR | VIS_INHERIT_ID | VIS_INHERIT_PLANE | VIS_INHERIT_LAYER
		if(offset[2] > 0)
			member.vis_flags |= VIS_UNDERLAY
		var/list/look = LAZYACCESS(member_looks, i)
		if(look)
			member.icon_state = look[1]
		else
			member.vis_flags |= VIS_INHERIT_ICON_STATE
		member.pixel_x = offset[1]
		member.pixel_y = offset[2]
		herd_visuals += member
	sortTim(herd_visuals, GLOBAL_PROC_REF(cmp_atom_pixel_y_dsc))
	pawn.vis_contents += herd_visuals

/datum/component/domestic_animal/proc/set_active_task(task_type)
	active_task = task_type
	if(!task_ends_at || istype(current_task, /datum/livestock_task/idle))
		task_ends_at = 0
		pick_task()

/datum/component/domestic_animal/proc/start_task()
	var/working = current_task.count_for(src)
	var/cost = task_food(current_task) * working
	if(food_unit < cost)
		return FALSE
	food_unit -= cost
	task_counts = working
	var/time = task_time(current_task)
	var/tending = tending_level()
	if(tending)
		time *= 1 - LIVESTOCK_HERDSMAN_SPEEDUP - (tending == LIVESTOCK_TENDED_BY_SPECIALIST ? LIVESTOCK_SPECIALIST_SPEEDUP : 0)
		tended_at = world.time
	tended_by_specialist = tending == LIVESTOCK_TENDED_BY_SPECIALIST
	task_ends_at = world.time + time
	hungry_since = 0
	return TRUE

/datum/component/domestic_animal/proc/complete_task()
	var/datum/livestock_task/finished = current_task
	if(!finished.complete(src) || QDELETED(parent))
		return
	var/mob/living/simple_animal/pawn = parent
	pawn.overhead_emote(finished.done_emote, finished.done_emote_herd)
	task_ends_at = 0
	pick_task()

/datum/component/domestic_animal/proc/repeat_emote(text, herd_text)
	if(world.time < next_repeat_emote)
		return
	next_repeat_emote = world.time + LIVESTOCK_EMOTE_REPEAT_TIME
	var/mob/living/simple_animal/pawn = parent
	pawn.overhead_emote(text, herd_text)

/datum/component/domestic_animal/proc/starve()
	repeat_emote("looks around for food", "look around for food")
	if(!hungry_since)
		hungry_since = world.time
		return
	var/lose_after = LIVESTOCK_STARVING_LOSE_FATTENED
	if(tended_at && world.time - tended_at < LIVESTOCK_TENDED_CARE_TIME)
		lose_after *= LIVESTOCK_TENDED_STARVE_MULT
	if(world.time - hungry_since >= lose_after)
		fattened_count = 0

/datum/component/domestic_animal/proc/is_specialist(mob/user)
	return profile.specialist_trait && HAS_TRAIT(user, profile.specialist_trait)

/datum/component/domestic_animal/proc/tending_level()
	. = 0
	for(var/mob/living/carbon/human/herder in view(LIVESTOCK_TENDING_RANGE, parent))
		if(herder.stat != CONSCIOUS || !HAS_TRAIT(herder, TRAIT_HERDSMAN))
			continue
		if(is_specialist(herder))
			return LIVESTOCK_TENDED_BY_SPECIALIST
		. = LIVESTOCK_TENDED_BY_HERDSMAN

/datum/component/domestic_animal/proc/brand_examine(mob/living/carbon/human/user)
	if(!brand)
		var/mob/living/simple_animal/pawn = parent
		return "[theyre()] unbranded. [pawn.p_they(TRUE, count > 1 ? PLURAL : null)] will not breed."
	if(istype(user) && user.livestock_brand == brand)
		return "[theyre()] branded as mine. [length(brand.herds)] out of [brand.max_herds]."
	return "[theyre()] branded as [brand.name]'s."

/datum/component/domestic_animal/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/mob/living/simple_animal/pawn = parent
	var/list/status = list()
	if(fattened_count >= count)
		status += "[theyre()] fattened."
	else if(fattened_count)
		status += "[fattened_count] of them [fattened_count > 1 ? "are" : "is"] fattened."
	if(local_count && local_count < count)
		var/outsiders = count - local_count
		status += "[outsiders] of them [outsiders > 1 ? "were" : "was"] not bred or tamed here."
	if(pawn.stat != DEAD)
		status += brand_examine(user)
		if(active_task in tasks)
			var/datum/livestock_task/task = GLOB.livestock_tasks[active_task]
			var/active_line = task.active_examine(src)
			if(active_line)
				status += active_line
		if(current_task)
			var/doing_line = current_task.doing_examine(src)
			if(doing_line)
				status += task_ends_at ? doing_line : span_warning(doing_line)
		var/breed_line = breed_examine()
		if(breed_line)
			status += breed_line
		if(udder)
			status += udder_examine()
		if(grows_fleece() && !pawn.adult_growth)
			status += fleece_examine()
		if(is_full())
			status += "[they_verb("look")] well fed."
		else if(food_unit > 0)
			status += "[they_verb("look")] peckish."
		else
			status += "[they_verb("look")] unfed."
		if(hungry_since && world.time - hungry_since >= LIVESTOCK_STARVING_AFTER)
			status += span_warning("[theyre()] starving.")
	if(length(status))
		examine_list += span_info(status.Join(" "))
