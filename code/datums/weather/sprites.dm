/atom/movable/weather_sprite
	name = ""
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	plane = WEATHER_EFFECT_PLANE
	vis_flags = VIS_INHERIT_PLANE
	var/atom/movable/weather_sprite_icon/spinner

/atom/movable/weather_sprite/Destroy()
	vis_contents.Cut()
	QDEL_NULL(spinner)
	return ..()

/atom/movable/weather_sprite/proc/start_motion(datum/weather_motion/motion, width, height)
	spinner = new
	spinner.start_spin(motion)
	vis_contents += spinner

	var/column = rand(-world.icon_size / 2, width - world.icon_size / 2)
	var/sway = motion.roll_range(motion.sway) * pick(-1, 1)
	pixel_x = column - sway
	if(abs(sway) >= 1)
		var/sway_time = motion.roll_range(motion.sway_time)
		animate(src, pixel_x = column + sway, time = sway_time / 2, loop = -1, easing = SINE_EASING)
		animate(pixel_x = column - sway, time = sway_time / 2, easing = SINE_EASING)

	var/top = height + WEATHER_SPRITE_MARGIN
	var/bottom = -world.icon_size - WEATHER_SPRITE_MARGIN
	var/fall_time = ((top - bottom) / motion.roll_range(motion.speed)) SECONDS
	pixel_y = top
	animate(src, pixel_y = bottom, time = fall_time, loop = -1, delay = -rand() * fall_time, tag = "fall")

/atom/movable/weather_sprite/proc/fade_to(new_alpha)
	if(alpha == new_alpha)
		return
	animate(src, alpha = new_alpha, time = WEATHER_SPRITE_FADE_TIME, tag = "fade")

/atom/movable/weather_sprite_icon
	name = ""
	icon = WEATHER_SPRITE_ICON
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	plane = WEATHER_EFFECT_PLANE
	vis_flags = VIS_INHERIT_PLANE

/atom/movable/weather_sprite_icon/proc/start_spin(datum/weather_motion/motion)
	icon_state = pickweight(motion.icon_states)
	var/spin_time = motion.roll_range(motion.spin_time)
	var/spin_step = (motion.spin_both_ways && prob(50)) ? -120 : 120
	var/phase = rand(0, 359)
	transform = turn(matrix(), phase)
	animate(src, transform = turn(matrix(), phase + spin_step), time = spin_time / 3, loop = -1)
	animate(transform = turn(matrix(), phase + spin_step * 2), time = spin_time / 3)
	animate(transform = turn(matrix(), phase), time = spin_time / 3)

/datum/weather_motion
	var/list/icon_states
	var/list/densities
	var/list/speed
	var/list/sway
	var/list/sway_time
	var/list/spin_time
	var/spin_both_ways = FALSE

/datum/weather_motion/proc/roll_range(list/range)
	return LERP(range[1], range[2], rand())

/datum/weather_motion/proc/sprite_count(tier, list/view_size)
	return round(densities[tier] * view_size[1] * view_size[2])

/datum/weather_motion/leaves
	icon_states = WEATHER_LEAVES_STATES
	densities = WEATHER_LEAVES_DENSITIES
	speed = WEATHER_LEAVES_SPEED
	sway = WEATHER_LEAVES_SWAY
	sway_time = WEATHER_LEAVES_SWAY_TIME
	spin_time = WEATHER_LEAVES_SPIN_TIME

/datum/weather_motion/sakura
	icon_states = WEATHER_SAKURA_STATES
	densities = WEATHER_SAKURA_DENSITIES
	speed = WEATHER_SAKURA_SPEED
	sway = WEATHER_SAKURA_SWAY
	sway_time = WEATHER_SAKURA_SWAY_TIME
	spin_time = WEATHER_SAKURA_SPIN_TIME

/datum/weather_motion/snow
	icon_states = WEATHER_SNOW_STATES
	densities = WEATHER_SNOW_DENSITIES
	speed = WEATHER_SNOW_SPEED
	sway = WEATHER_SNOW_SWAY
	sway_time = WEATHER_SNOW_SWAY_TIME
	spin_time = WEATHER_SNOW_SPIN_TIME
	spin_both_ways = TRUE
