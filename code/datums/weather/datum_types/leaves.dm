/datum/weather/leaves_gentle
	name = "Rain"
	desc = "Gentle Rain, la la description."
	sprite_motion = /datum/weather_motion/leaves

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
	sprite_motion = /datum/weather_motion/leaves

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
	sprite_motion = /datum/weather_motion/sakura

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
	sprite_motion = /datum/weather_motion/sakura

	scale_vol_with_severity = TRUE

	minSeverity = 4
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 0
	target_trait = WEATHER_SAKURA
