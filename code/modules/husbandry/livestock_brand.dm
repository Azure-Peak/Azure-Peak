/datum/livestock_brand
	var/name
	var/list/herds = list()
	var/max_herds = LIVESTOCK_BRAND_MAX_HERDS

/datum/livestock_brand/New(brand_name)
	name = brand_name

/datum/livestock_brand/proc/is_full()
	return length(herds) >= max_herds
