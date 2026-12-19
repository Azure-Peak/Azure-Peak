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
