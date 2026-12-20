/datum/weather/blood_rain_gentle
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_RAIN_LARGE
	tile_icon_small = WEATHER_TILE_RAIN_SMALL
	tile_color = "#ff0000"

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/rain)
	indoor_weather_sounds = list(/datum/looping_sound/indoor_rain)

	minSeverity = 1
	maxSeverity = 15
	maxSeverityChange = 2
	severitySteps = 5
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 10
	target_trait = WEATHER_BLOODRAIN

/datum/weather/blood_rain_gentle/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_WEATHER_PROTECTED))
		return
	if(HAS_TRAIT(L, TRAIT_HORDE))
		L.add_stress(/datum/stressevent/graggarite_blood_rain)
	L.adjust_fire_stacks(-100)
	L.SoakMob(FULL_BODY)

/datum/weather/blood_rain_storm
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_RAIN_LARGE
	tile_icon_small = WEATHER_TILE_RAIN_SMALL
	tile_color = "#ff0000"

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/storm)
	indoor_weather_sounds = list(/datum/looping_sound/indoor_rain)

	minSeverity = 4
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 10
	target_trait = WEATHER_BLOODRAIN

/datum/weather/blood_rain_storm/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_HORDE))
		L.add_stress(/datum/stressevent/graggarite_blood_rain)
	L.adjust_fire_stacks(-100)
	L.SoakMob(FULL_BODY)
