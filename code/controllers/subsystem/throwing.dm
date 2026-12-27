#define ITEM_THROW_SPIN_TAG "item_throw_spin"
#define MAX_THROWING_DIST 1280 // 5 z-levels on default width
#define MAX_TICKS_TO_MAKE_UP 3 //how many missed ticks will we attempt to make up for this run.

SUBSYSTEM_DEF(throwing)
	name = "Throwing"
	priority = FIRE_PRIORITY_THROWING
	wait = 1
	flags = SS_NO_INIT|SS_KEEP_TIMING|SS_TICKER
	runlevels = RUNLEVEL_GAME | RUNLEVEL_POSTGAME

	var/list/currentrun
	var/list/processing = list()

/datum/controller/subsystem/throwing/stat_entry()
	return ..("P:[processing.len]")


/datum/controller/subsystem/throwing/fire(resumed = 0)
	if (!resumed)
		src.currentrun = processing.Copy()

	//cache for sanic speed (lists are references anyways)
	var/list/currentrun = src.currentrun

	while(length(currentrun))
		var/atom/movable/AM = currentrun[currentrun.len]
		var/datum/thrownthing/TT = currentrun[AM]
		currentrun.len--
		if (QDELETED(AM) || QDELETED(TT))
			processing -= AM
			if (MC_TICK_CHECK)
				return
			continue

		TT.tick()

		if (MC_TICK_CHECK)
			return

	currentrun = null

/datum/thrownthing
	var/atom/movable/thrownthing
	var/atom/target
	var/turf/target_turf
	var/target_zone
	var/init_dir
	var/maxrange
	var/speed
	var/mob/thrower
	var/diagonals_first
	var/dist_travelled = 0
	var/start_time
	var/dist_x
	var/dist_y
	var/dx
	var/dy
	var/force = MOVE_FORCE_DEFAULT
	var/pure_diagonal
	var/diagonal_error
	var/datum/callback/callback
	var/paused = FALSE
	var/delayed_time = 0
	var/last_move = 0
	var/extra = FALSE
	var/item_spinning = FALSE
	var/item_landing_angle

/datum/thrownthing/New(thrownthing, target, target_turf, init_dir, maxrange, speed, thrower, diagonals_first, force, callback, target_zone, extra)
	. = ..()
	src.thrownthing = thrownthing
	RegisterSignal(thrownthing, COMSIG_PARENT_QDELETING, PROC_REF(on_thrownthing_qdel))
	src.target = target
	src.target_turf = target_turf
	src.init_dir = init_dir
	src.maxrange = maxrange
	src.speed = speed
	src.thrower = thrower
	src.diagonals_first = diagonals_first
	src.force = force
	src.callback = callback
	src.target_zone = target_zone
	src.extra = extra

/datum/thrownthing/Destroy()
	end_item_spin()
	SSthrowing.processing -= thrownthing
	thrownthing.throwing = null
	thrownthing = null
	target = null
	thrower = null
	if(callback)
		QDEL_NULL(callback) //It stores a reference to the thrownthing, its source. Let's clean that.
	return ..()

/datum/thrownthing/proc/launch(spin)
	if(spin && isitem(thrownthing))
		var/obj/item/thrown_item = thrownthing
		if(thrown_item.tumbles_when_thrown)
			start_item_spin()
	SEND_SIGNAL(thrownthing, COMSIG_MOVABLE_POST_THROW, src, spin)
	SSthrowing.processing[thrownthing] = src
	if (SSthrowing.state == SS_PAUSED && length(SSthrowing.currentrun))
		SSthrowing.currentrun[thrownthing] = src
	if(!item_spinning)
		tick()

/datum/thrownthing/proc/zcross_rise(turf/opening, spin)
	if(target_turf.z != opening.z)
		target_turf = locate(target_turf.x, target_turf.y, opening.z)
	RegisterSignal(thrownthing, COMSIG_PARENT_QDELETING, PROC_REF(on_thrownthing_qdel), override = TRUE)
	thrownthing.moveToNullspace()
	new /obj/effect/temp_visual/telegraph/zcross(target_turf)
	new /obj/effect/temp_visual/telegraph/zcross(opening, thrownthing)
	playsound(opening, "whiz", 100, FALSE)
	opening.visible_message(span_warning("[thrownthing] comes arcing up from below!"))
	addtimer(CALLBACK(src, PROC_REF(zcross_emerge), opening, spin), ZCROSS_STRIKE_DELAY)

/datum/thrownthing/proc/zcross_emerge(turf/opening, spin)
	thrownthing.forceMove(opening)
	start_time = world.time
	launch(spin)

/datum/thrownthing/proc/zcross_drop()
	if(!isitem(thrownthing) || !thrower)
		return FALSE
	var/turf/from = get_turf(thrownthing)
	var/turf/landing = from
	while(istype(landing, /turf/open/transparent/openspace) && GET_TURF_BELOW(landing) && landing.can_zFall(thrownthing, 1, GET_TURF_BELOW(landing)))
		landing = GET_TURF_BELOW(landing)
	if(landing == from)
		return FALSE
	SSthrowing.processing -= thrownthing
	RegisterSignal(thrownthing, COMSIG_PARENT_QDELETING, PROC_REF(on_thrownthing_qdel), override = TRUE)
	thrownthing.moveToNullspace()
	new /obj/effect/temp_visual/telegraph/zcross(landing, thrownthing)
	playsound(landing, "whiz", 100, FALSE)
	landing.visible_message(span_warning("[thrownthing] comes arcing down from above!"))
	addtimer(CALLBACK(src, PROC_REF(zcross_land), landing), ZCROSS_STRIKE_DELAY)
	return TRUE

/datum/thrownthing/proc/zcross_land(turf/landing)
	thrownthing.forceMove(landing)
	if(!hitcheck())
		finalize()

/datum/thrownthing/proc/start_item_spin()
	var/turf/origin = get_turf(thrownthing)
	if(!origin || !target_turf)
		return
	var/distance = min(get_dist(origin, target_turf), maxrange)
	if(distance <= 0)
		return

	var/direction = get_dir(origin, target_turf)
	var/angle = 120 + pick(-1, 1) * rand(10, 50)
	if(direction & WEST || direction == NORTH)
		angle = -angle

	var/obj/item/thrown_item = thrownthing
	item_landing_angle = (thrown_item.throw_landing_angle + angle * 3) % 360
	if(distance < 3)
		return

	var/matrix/resting_transform = matrix(thrown_item.transform)
	var/matrix/first_turn = matrix(resting_transform).Turn(angle)
	var/matrix/second_turn = matrix(resting_transform).Turn(angle * 2)
	var/matrix/last_turn = matrix(resting_transform).Turn(angle * 3)
	var/segment_time = max(world.tick_lag, (distance * 2) / (speed * 3))

	item_spinning = TRUE
	animate(thrownthing, transform = first_turn, time = segment_time, loop = 1, flags = ANIMATION_PARALLEL, tag = ITEM_THROW_SPIN_TAG)
	animate(transform = second_turn, time = segment_time)
	animate(transform = last_turn, time = segment_time)

/datum/thrownthing/proc/end_item_spin()
	if(item_spinning && !QDELETED(thrownthing))
		animate(thrownthing, tag = ITEM_THROW_SPIN_TAG)
	item_spinning = FALSE

///Defines the datum behavior on the thrownthing's qdeletion event.
/datum/thrownthing/proc/on_thrownthing_qdel(atom/movable/source, force)
	SIGNAL_HANDLER
	qdel(src)

/datum/thrownthing/proc/tick()
	var/atom/movable/AM = thrownthing
	if (!isturf(AM.loc) || !AM.throwing)
		finalize()
		return

	if(paused)
		delayed_time += world.time - last_move
		return

	if (dist_travelled && hitcheck()) //to catch sneaky things moving on our tile while we slept
		finalize()
		return

	var/atom/step

	last_move = world.time

	//calculate how many tiles to move, making up for any missed ticks.
	var/tilestomove = CEILING(min(((((world.time+world.tick_lag) - start_time + delayed_time) * speed) - (dist_travelled ? dist_travelled : -1)), speed*MAX_TICKS_TO_MAKE_UP) * (world.tick_lag * SSthrowing.wait), 1)
	while (tilestomove-- > 0)
		if ((dist_travelled >= maxrange || AM.loc == target_turf))
			finalize()
			return

		if (dist_travelled <= max(dist_x, dist_y)) //if we haven't reached the target yet we home in on it, otherwise we use the initial direction
			step = get_step(AM, get_dir(AM, target_turf))
		else
			step = get_step(AM, init_dir)

		if (!pure_diagonal && !diagonals_first) // not a purely diagonal trajectory and we don't want all diagonal moves to be done first
			if (diagonal_error >= 0 && max(dist_x,dist_y) - dist_travelled != 1) //we do a step forward unless we're right before the target
				step = get_step(AM, dx)
			diagonal_error += (diagonal_error < 0) ? dist_x/2 : -dist_y

		if (!step) // going off the edge of the map makes get_step return null, don't let things go off the edge
			finalize()
			return

		if (step.GetComponent(/datum/component/active_evade))
			finalize()
			return

		AM.Move(step, get_dir(AM, step), DELAY_TO_GLIDE_SIZE(1 / speed))

		if (!AM.throwing) // we hit something during our move
			finalize(hit = TRUE)
			return

		dist_travelled++

		if (dist_travelled > MAX_THROWING_DIST)
			finalize()
			return

/datum/thrownthing/proc/finalize(hit = FALSE, target=null)
	set waitfor = FALSE
	//done throwing, either because it hit something or it finished moving
	if(!thrownthing)
		return
	if(!hit && zcross_drop())
		return
	end_item_spin()
	var/landing_angle = item_landing_angle
	item_landing_angle = null
	thrownthing.throwing = null
	if (!hit)
		for (var/thing in get_turf(thrownthing)) //looking for our target on the turf we land on.
			var/atom/A = thing
			if (A == target)
				hit = TRUE
				thrownthing.throw_impact(A, src)
				if(QDELETED(thrownthing)) //throw_impact can delete things, such as glasses smashing
					return //deletion should already be handled by on_thrownthing_qdel()
				break
		if (!hit)
			thrownthing.throw_impact(get_turf(thrownthing), src)	// we haven't hit something yet and we still must, let's hit the ground.
			if(QDELETED(thrownthing)) //throw_impact can delete things, such as glasses smashing
				return //deletion should already be handled by on_thrownthing_qdel()

	if(target)
		thrownthing.throw_impact(target, src)
		if(QDELETED(thrownthing)) //throw_impact can delete things, such as glasses smashing
			return //deletion should already be handled by on_thrownthing_qdel()

	if(!isnull(landing_angle) && !QDELETED(thrownthing) && isturf(thrownthing.loc) && !thrownthing.throwing)
		var/obj/item/thrown_item = thrownthing
		thrown_item.throw_landing_angle = landing_angle
		thrown_item.update_transform()

	if (callback)
		callback.Invoke()

	if(extra)
		thrownthing.throw_at(get_step(thrownthing, thrownthing.dir), 1, 1, thrownthing, spin = FALSE)

	if(!thrownthing.zfalling) // I don't think you can zfall while thrown but hey, just in case.
		var/turf/T = get_turf(thrownthing)
		if(T)
			T.zFall(thrownthing)

	qdel(src)

/datum/thrownthing/proc/hit_atom(atom/A)
	finalize(hit=TRUE, target=A)

/datum/thrownthing/proc/hitcheck()
	for (var/thing in get_turf(thrownthing))
		var/atom/movable/AM = thing
		if (AM == thrownthing || (AM == thrower && !ismob(thrownthing)))
			continue
		if (AM.density && !(AM.pass_flags & LETPASSTHROW) && !(AM.flags_1 & ON_BORDER_1))
			finalize(hit=TRUE, target=AM)
			return TRUE

#undef ITEM_THROW_SPIN_TAG
#undef MAX_THROWING_DIST
#undef MAX_TICKS_TO_MAKE_UP
