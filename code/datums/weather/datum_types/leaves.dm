/datum/weather/leaves_gentle
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_LEAVES_LARGE
	tile_icon_small = WEATHER_TILE_LEAVES_SMALL

	scale_vol_with_severity = TRUE

	minSeverity = 1
	maxSeverity = 15
	maxSeverityChange = 2
	severitySteps = 5
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 40
	target_trait = WEATHER_LEAVES

/datum/weather/leaves_storm
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_LEAVES_LARGE
	tile_icon_small = WEATHER_TILE_LEAVES_SMALL

	scale_vol_with_severity = TRUE

	minSeverity = 4
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 20
	target_trait = WEATHER_LEAVES

/datum/weather/sakura_gentle
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_SAKURA_LARGE
	tile_icon_small = WEATHER_TILE_SAKURA_SMALL

	scale_vol_with_severity = TRUE

	minSeverity = 1
	maxSeverity = 15
	maxSeverityChange = 2
	severitySteps = 5
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 0
	target_trait = WEATHER_SAKURA

/datum/weather/sakura_storm
	name = "Rain"
	desc = "Gentle Rain, la la description."
	tile_icon_large = WEATHER_TILE_SAKURA_LARGE
	tile_icon_small = WEATHER_TILE_SAKURA_SMALL

	scale_vol_with_severity = TRUE

	minSeverity = 4
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 0
	target_trait = WEATHER_SAKURA
