/datum/quest/kill
	var/turf/leash_origin
	var/ground_active = FALSE
	var/ground_tick_id
	var/list/border_images = list()
	var/list/border_shown_to = list()
	var/list/severed_limbs = list()
	var/list/lost_organs = list()
	var/list/time_outside = list()
	var/list/downed_fighters = list()
	var/list/outside_warned = list()

/datum/quest/kill/proc/build_border()
	var/list/edges = list()
	var/turf/origin = leash_origin
	for(var/z in get_multiz_accessible_levels(origin.z))
		for(var/x in max(1, origin.x - NOTORIOUS_BOUNTY_LEASH_RANGE) to min(world.maxx, origin.x + NOTORIOUS_BOUNTY_LEASH_RANGE))
			for(var/y in max(1, origin.y - NOTORIOUS_BOUNTY_LEASH_RANGE) to min(world.maxy, origin.y + NOTORIOUS_BOUNTY_LEASH_RANGE))
				var/turf/T = locate(x, y, z)
				if(!in_ground(T))
					continue
				for(var/dir in GLOB.cardinals)
					var/turf/next = get_step(T, dir)
					if(next && !in_ground(next))
						edges += border_edge(T, dir)
			CHECK_TICK
			if(!ground_active)
				return
	border_images = edges
	sync_border()

/datum/quest/kill/proc/border_edge(turf/T, dir)
	var/image/edge = image('icons/effects/alphacolors.dmi', T, "white", ABOVE_LIGHTING_LAYER)
	edge.plane = ABOVE_LIGHTING_PLANE
	edge.appearance_flags = RESET_COLOR | RESET_ALPHA | RESET_TRANSFORM
	edge.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	edge.color = NOTORIOUS_BOUNTY_BORDER_COLOR
	edge.alpha = NOTORIOUS_BOUNTY_BORDER_ALPHA
	var/thin = NOTORIOUS_BOUNTY_BORDER_WIDTH / world.icon_size
	var/shift = (world.icon_size - NOTORIOUS_BOUNTY_BORDER_WIDTH) / 2
	var/matrix/strip = matrix()
	switch(dir)
		if(NORTH)
			strip.Scale(1, thin)
			edge.pixel_y = shift
		if(SOUTH)
			strip.Scale(1, thin)
			edge.pixel_y = -shift
		if(EAST)
			strip.Scale(thin, 1)
			edge.pixel_x = shift
		if(WEST)
			strip.Scale(thin, 1)
			edge.pixel_x = -shift
	edge.transform = strip
	return edge

/datum/quest/kill/proc/get_border_viewers()
	return list()

/datum/quest/kill/proc/sync_border()
	if(!length(border_images))
		return
	var/list/viewers = get_border_viewers()
	for(var/client/C as anything in border_shown_to - viewers)
		if(C)
			C.images -= border_images
	for(var/client/C as anything in viewers - border_shown_to)
		C.images += border_images
	border_shown_to = viewers

/datum/quest/kill/proc/clear_border()
	for(var/client/C as anything in border_shown_to)
		if(C)
			C.images -= border_images
	border_shown_to = list()
	border_images = list()

/datum/quest/kill/proc/on_hunter_lost_limb(mob/living/carbon/hunter, obj/item/bodypart/lost_limb, special)
	SIGNAL_HANDLER
	if(special || lost_limb.body_zone == BODY_ZONE_HEAD)
		return
	var/datum/weakref/W = WEAKREF(hunter)
	var/list/lost = severed_limbs[W]
	if(!lost)
		lost = list()
		severed_limbs[W] = lost
	lost[lost_limb.body_zone] = WEAKREF(lost_limb)

/datum/quest/kill/proc/on_hunter_lost_organ(mob/living/carbon/hunter, obj/item/organ/lost_organ, special)
	SIGNAL_HANDLER
	if(special || lost_organ.slot == ORGAN_SLOT_BRAIN)
		return
	var/datum/weakref/W = WEAKREF(hunter)
	var/list/lost = lost_organs[W]
	if(!lost)
		lost = list()
		lost_organs[W] = lost
	lost[lost_organ.slot] = WEAKREF(lost_organ)

/datum/quest/kill/proc/counts_as_down(mob/living/fighter, awake)
	var/datum/weakref/fighter_ref = WEAKREF(fighter)
	if(!awake)
		downed_fighters[fighter_ref] = 0
		return TRUE
	if(!(fighter_ref in downed_fighters))
		return FALSE
	if(!downed_fighters[fighter_ref])
		downed_fighters[fighter_ref] = world.time
	if(world.time - downed_fighters[fighter_ref] < NOTORIOUS_BOUNTY_RECOVERY_TIME)
		return TRUE
	downed_fighters -= fighter_ref
	return FALSE

/datum/quest/kill/proc/tick_outside(mob/living/M)
	var/datum/weakref/W = WEAKREF(M)
	var/turf/T = get_turf(M)
	if(!T || in_ground(T))
		outside_warned -= W
		M.remove_status_effect(/datum/status_effect/debuff/notorious_fleeing)
		if(time_outside[W])
			time_outside[W] = max(time_outside[W] - NOTORIOUS_BOUNTY_GROUND_TICK * NOTORIOUS_BOUNTY_FLEE_REFILL_RATE, 0)
		return FALSE
	if(M.stat >= UNCONSCIOUS || M.pulledby)
		return FALSE
	var/time_left = NOTORIOUS_BOUNTY_FLEE_TIME - time_outside[W]
	var/distance = max(abs(T.x - leash_origin.x), abs(T.y - leash_origin.y))
	var/direction = get_precise_direction_between(T, leash_origin) || "unknown direction"
	var/datum/status_effect/debuff/notorious_fleeing/clock = M.has_status_effect(/datum/status_effect/debuff/notorious_fleeing) || M.apply_status_effect(/datum/status_effect/debuff/notorious_fleeing)
	clock?.update_clock(time_left, distance, direction)
	var/warn_step = CEILING(max(time_left, 0), NOTORIOUS_BOUNTY_FLEE_WARN_STEP)
	if(!(W in outside_warned) || warn_step < outside_warned[W])
		outside_warned[W] = warn_step
		warn_outside(M, distance, direction, time_left)
	if(time_left <= 0)
		return TRUE
	time_outside[W] += NOTORIOUS_BOUNTY_GROUND_TICK
	return FALSE

/datum/quest/kill/proc/warn_outside(mob/living/M, distance, direction, time_left)
	to_chat(M, span_danger("You are too far away from the center of the fight, which is [distance] tiles [direction] away. You have [max(time_left, 0) / (1 SECONDS)] seconds left before you count as having fled. [NOTORIOUS_BOUNTY_FLEE_REFILL_LINE]"))

/datum/quest/kill/proc/in_ground(atom/A)
	var/turf/T = get_turf(A)
	if(!T || !leash_origin || !is_in_zweb(T.z, leash_origin.z) || max(abs(T.x - leash_origin.x), abs(T.y - leash_origin.y)) > NOTORIOUS_BOUNTY_LEASH_RANGE)
		return FALSE
	return !is_dungeon_turf(T) || is_dungeon_turf(leash_origin)

/datum/quest/kill/proc/is_dungeon_turf(turf/T)
	var/area/rogue/A = T.loc
	return istype(A) && A.dungeon_area
