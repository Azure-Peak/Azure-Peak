/datum/weather/snow_gentle
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_SNOW_LARGE
	tile_icon_small = WEATHER_TILE_SNOW_SMALL
	tile_color = "#ffffff"

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/snow)

	minSeverity = 5
	maxSeverity = 20
	maxSeverityChange = 5
	severitySteps = 5
	immunity_type = TRAIT_SNOWSTORM_IMMUNE
	probability = 15
	target_trait = WEATHER_SNOW

//Makes you a little chilly
/datum/weather/snow_gentle/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_WEATHER_PROTECTED))
		L.add_stress(/datum/stressevent/parasol_snow)
		return


/datum/weather/snow_storm
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_SNOW_LARGE
	tile_icon_small = WEATHER_TILE_SNOW_SMALL
	tile_color = "#ffffff"

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/snow)

	minSeverity = 40
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_SNOWSTORM_IMMUNE
	probability = 10
	target_trait = WEATHER_SNOW
