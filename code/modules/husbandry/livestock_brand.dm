/datum/livestock_brand
	var/name
	var/herds = 0
	var/max_herds = LIVESTOCK_BRAND_MAX_HERDS

/datum/livestock_brand/New(brand_name)
	name = brand_name

/datum/livestock_brand/proc/is_full()
	return herds >= max_herds
