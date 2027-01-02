/obj/effect/temp_visual/telegraph
	icon = 'icons/effects/telegraph.dmi'
	icon_state = "warning"
	layer = HUD_LAYER
	plane = ABOVE_LIGHTING_PLANE
	randomdir = FALSE
	light_outer_range = 2
	duration = 3 SECONDS
	var/fade_in = FALSE

/obj/effect/temp_visual/telegraph/CanPass(atom/movable/mover, turf/target)
	. = ..()
	if(. && isliving(mover))
		var/mob/living/walker = mover
		if(walker.npc_shuns_telegraph())
			return FALSE

/obj/effect/temp_visual/telegraph/Initialize(mapload, custom_duration)
	if(custom_duration)
		duration = custom_duration
	if(light_color && icon_state == "warning")
		icon_state = "warning_grey"
		color = light_color
	. = ..()
	for(var/mob/living/standing in loc)
		SEND_SIGNAL(standing, COMSIG_LIVING_TELEGRAPH_UNDER, src)
	if(fade_in)
		var/target_alpha = alpha
		alpha = 0
		animate(src, alpha = target_alpha, time = duration)

/obj/effect/temp_visual/telegraph/zcross
	duration = ZCROSS_STRIKE_DELAY

/obj/effect/temp_visual/telegraph/zcross/Initialize(mapload, atom/movable/incoming, incoming_angle = 0, custom_duration)
	. = ..(mapload, custom_duration)
	if(!incoming)
		return
	icon_state = "warning_hollow"
	var/mutable_appearance/shown = new(incoming)
	shown.plane = FLOAT_PLANE
	shown.layer = FLOAT_LAYER
	shown.pixel_x = 0
	shown.pixel_y = 0
	var/matrix/pointing = matrix()
	pointing.Turn(incoming_angle)
	shown.transform = pointing
	add_overlay(shown)
