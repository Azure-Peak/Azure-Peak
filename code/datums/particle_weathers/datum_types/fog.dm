/obj/effect/fog_parter
	icon = 'icons/effects/light_overlays/light_288.dmi'
	icon_state = "light2"
	plane = PLANE_FOG_CUTTER
	invisibility = INVISIBILITY_LIGHTING
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	vis_flags = NONE
	///Cache of the possible light overlays, according to size.
	var/static/list/light_overlays = list(
		"32" = 'icons/effects/light_overlays/light_32.dmi',
		"64" = 'icons/effects/light_overlays/light_64.dmi',
		"96" = 'icons/effects/light_overlays/light_96.dmi',
		"128" = 'icons/effects/light_overlays/light_128.dmi',
		"160" = 'icons/effects/light_overlays/light_160.dmi',
		"192" = 'icons/effects/light_overlays/light_192.dmi',
		"224" = 'icons/effects/light_overlays/light_224.dmi',
		"256" = 'icons/effects/light_overlays/light_256.dmi',
		"288" = 'icons/effects/light_overlays/light_288.dmi',
		"320" = 'icons/effects/light_overlays/light_320.dmi',
		"352" = 'icons/effects/light_overlays/light_352.dmi',
	)

/obj/effect/fog_parter/Initialize(mapload, range = 5)
	. = ..()
	set_range(range)

/obj/effect/fog_parter/proc/set_range(range)
	if(range <= 0)
		return
	range = clamp(CEILING(range, 0.5), 1, 6)
	var/pixel_bounds = ((range - 1) * 64) + 32
	icon = light_overlays["[pixel_bounds]"]
	if(pixel_bounds == 32)
		transform = null
		return
	var/offset = (pixel_bounds - 32) * 0.5
	var/matrix/new_transform = new
	new_transform.Translate(-offset, -offset)
	transform = new_transform

/atom/movable/fog_visual
	name = ""
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	plane = WEATHER_EFFECT_PLANE
	vis_flags = VIS_INHERIT_PLANE
	alpha = 0
	var/active = FALSE
	var/list/atom/movable/fog_layer/layers

/atom/movable/fog_visual/Initialize(mapload)
	. = ..()
	var/list/view_size = getviewsize(world.view)
	pixel_x = -((view_size[1] - 1) / 2) * world.icon_size
	pixel_y = -((view_size[2] - 1) / 2) * world.icon_size
	layers = list(
		new /atom/movable/fog_layer(null, "fog1", FOG_SCROLL_TIME_NEAR),
		new /atom/movable/fog_layer(null, "fog2", FOG_SCROLL_TIME_FAR),
	)

/atom/movable/fog_visual/proc/show(color_low, color_high, max_alpha)
	var/list/low = rgb2num(color_low)
	var/list/high = rgb2num(color_high)
	color = list(
		(high[1] - low[1]) / 255, (high[2] - low[2]) / 255, (high[3] - low[3]) / 255, 0,
		low[1] / 255, low[2] / 255, low[3] / 255, 0,
		0, 0, 0, 0,
		0, 0, 0, max_alpha / 255,
		0, 0, 0, 0
	)
	active = TRUE
	vis_contents = layers
	for(var/atom/movable/fog_layer/fog_layer as anything in layers)
		fog_layer.start_scroll()
	animate(src, alpha = 255, time = FOG_FADE_IN_TIME)

/atom/movable/fog_visual/proc/fade_out()
	animate(src, alpha = 0, time = FOG_FADE_OUT_TIME)

/atom/movable/fog_visual/proc/clear()
	active = FALSE
	animate(src)
	alpha = 0
	vis_contents.Cut()

/atom/movable/fog_layer
	name = ""
	icon = 'icons/effects/weather_fog.dmi'
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	plane = WEATHER_EFFECT_PLANE
	vis_flags = VIS_INHERIT_PLANE
	var/scroll_time

/atom/movable/fog_layer/Initialize(mapload, state, scroll_time)
	. = ..()
	icon_state = state
	src.scroll_time = scroll_time
	var/mutable_appearance/wrap = mutable_appearance(icon, icon_state)
	wrap.pixel_x = FOG_TEXTURE_SIZE
	add_overlay(wrap)

/atom/movable/fog_layer/proc/start_scroll()
	transform = null
	var/matrix/shifted = matrix()
	shifted.Translate(-FOG_TEXTURE_SIZE, 0)
	animate(src, transform = shifted, time = scroll_time, loop = -1)
	animate(transform = null, time = 0)

/datum/particle_weather/fog
	name = "Fog"
	desc = "Gentle fog, la la description."

	scale_vol_with_severity = TRUE
	//weather_sounds = list(/datum/looping_sound/rain)
	//indoor_weather_sounds = list(/datum/looping_sound/indoor_rain)
	weather_messages = null

	weather_duration_upper = 10 MINUTES
	minSeverity = 5
	maxSeverity = 15
	maxSeverityChange = 2
	severitySteps = 5
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 30
	target_trait = PARTICLEWEATHER_RAIN

	var/color_low = "#a1a1a1"
	var/color_high = "#e2dcd8"
	var/fog_alpha = 227
	var/old_plane

/datum/particle_weather/fog/start()
	if(running)
		return
	. = ..()
	for(var/area/area as anything in GLOB.areas)
		if(area.outdoors)
			if(!old_plane)
				old_plane = area.plane
			area.icon = 'icons/effects/weather_overlay.dmi'
			area.icon_state = "weather_overlay"
			area.plane = WEATHER_OVERLAY_PLANE
			area.blend_mode = BLEND_OVERLAY
			area.invisibility = INVISIBILITY_LIGHTING
	SSParticleWeather.show_fog(color_low, color_high, fog_alpha)

/datum/particle_weather/fog/wind_down()
	. = ..()
	SSParticleWeather.fade_fog()
	addtimer(CALLBACK(src, PROC_REF(end)), FOG_FADE_OUT_TIME)

/datum/particle_weather/fog/end()
	. = ..()
	for(var/area/area as anything in GLOB.areas)
		if(area.outdoors)
			area.icon = initial(area.icon)
			area.icon_state = ""
			area.plane = old_plane
			area.blend_mode = initial(area.blend_mode)
			area.invisibility = initial(area.invisibility)
	old_plane = null

/datum/particle_weather/fog/necra
	name = "Necra Fog"
	weather_duration_upper = 5 HOURS
	color_low = "#7c9b98"
	color_high = "#5ea9b6"
	fog_alpha = 255

/datum/particle_weather/fog/necra/end()
	. = ..()
	if(SSevent_scheduler.fog_active)
		SSevent_scheduler.fog_ended()

/datum/particle_weather/fog/swamp
	name = "Swamp Fog"
	color_low = "#3f5e0f"
	color_high = "#158832"
	probability = 10

/datum/particle_weather/fog/darkness
	name = "Omen of Darkness Fog"
	color_high = "#a1a1a1"
	probability = 1

/datum/particle_weather/fog/blood
	name = "Omen of Blood Feat Fog"
	color_low = "#5e0101"
	color_high = "#230000"
	fog_alpha = 255
	probability = 1

/datum/particle_weather/fog/zizo
	name = "Omen of Zizo Defilment Fog"
	color_low = "#7c9b88"
	color_high = "#7ead93"
	fog_alpha = 255
	weather_duration_upper = 15 MINUTES //long as Zizo's defilement lasts

/datum/particle_weather/fog/zizo/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_WEATHER_PROTECTED))
		return
	if(HAS_TRAIT(L, TRAIT_CABAL)) //zizites see this as slightly good omen
		L.add_stress(/datum/stressevent/zizo_fog)

/datum/particle_weather/fog/zizo_short
	name = "Omen of Zizo Fog"
	color_low = "#7c9b88"
	color_high = "#7ead93"
	fog_alpha = 255
	//shorter duration, used for pet cemetary

/datum/particle_weather/fog/zizo_short/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_WEATHER_PROTECTED))
		return
	if(HAS_TRAIT(L, TRAIT_CABAL)) //zizites see this as slightly good omen
		L.add_stress(/datum/stressevent/zizo_fog)
