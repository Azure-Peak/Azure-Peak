/datum/threat_region
	var/region_name = "Generic Region Scream At Coder"
	var/latent_ambush = 0
	var/min_ambush = 0
	var/max_ambush = 150
	var/fixed_ambush = FALSE // Some region like Underdark cannot be reduced in danger
	var/lowpop_tick = 3
	var/highpop_tick = 5
	var/last_natural_ambush_time = -AMBUSH_REGION_COOLDOWN // Pre-expired so start-of-round doesn't block ambushes
	var/last_induced_ambush_time = 0 // Time between now and the previous ambush triggered by horn
	var/list/faction_weights = list()
	var/list/notorious_faction_weights = list()
	var/list/infamous_faction_weights = list()
	var/list/ambush_faction_weights = list()
	var/tp_budget_multiplier = 1.0
	var/delivery_reward_multiplier = 1.0
	var/payout_multiplier = 1.0
	// Ambush budget percent - uses the higher one for safer region so that they can still spawn some relevant ambushes without needing to adjust the max_ambush downward
	var/ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR
	var/kill_target_floor = 2
	var/evergreen_target = 0
	var/notorious_target = 0
	var/infamous_target = 0
	// Mammons the region have stolen, for recovery
	var/banditry_hoard = 0
	var/datum/weakref/active_hoard_recovery_ref

/datum/threat_region/New(_region_name, _latent_ambush, _min_ambush, _max_ambush, _fixed_ambush, _lowpop_tick, _highpop_tick, _ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR, _faction_weights, _tp_budget_multiplier = 1.0, _kill_target_floor = 2, _evergreen_target = 0, _notorious_target = 0, _delivery_reward_multiplier = 1.0, _payout_multiplier = 1.0, _notorious_faction_weights, _infamous_target = 0, _infamous_faction_weights, _ambush_faction_weights)
	region_name = _region_name
	latent_ambush = _latent_ambush
	min_ambush = _min_ambush
	max_ambush = _max_ambush
	fixed_ambush = _fixed_ambush
	lowpop_tick = _lowpop_tick
	highpop_tick = _highpop_tick
	if(_faction_weights)
		faction_weights = _faction_weights
	if(_notorious_faction_weights)
		notorious_faction_weights = _notorious_faction_weights
	if(_infamous_faction_weights)
		infamous_faction_weights = _infamous_faction_weights
	if(_ambush_faction_weights)
		ambush_faction_weights = _ambush_faction_weights
	tp_budget_multiplier = _tp_budget_multiplier
	delivery_reward_multiplier = _delivery_reward_multiplier
	payout_multiplier = _payout_multiplier
	ambush_budget_pct = _ambush_budget_pct
	kill_target_floor = _kill_target_floor
	evergreen_target = _evergreen_target
	notorious_target = _notorious_target
	infamous_target = _infamous_target

/datum/threat_region/proc/get_blockade_reward()
	return round(BLOCKADE_SCROLL_REWARD * payout_multiplier)

/datum/threat_region/proc/has_active_blockade()
	for(var/datum/blockade/B as anything in GLOB.active_blockades)
		if(B.threat_region_name == region_name)
			return TRUE
	return FALSE

/datum/threat_region/proc/get_kill_target(pop, target_mult = 1)
	var/scaled = round(pop * QUEST_KILL_FRACTION)
	return round(clamp(scaled, kill_target_floor, kill_target_floor + QUEST_KILL_CEILING_OFFSET) * target_mult)

/datum/threat_region/proc/get_evergreen_target(target_mult = 1)
	return round(evergreen_target * target_mult)

/datum/threat_region/proc/allows_quest_type(quest_type)
	var/datum/quest/proto = GLOB.quest_prototypes[quest_type]
	return proto && (region_name in proto.eligible_regions) && proto.fits_region(src)

/datum/threat_region/proc/get_threat_weight()
	if(!max_ambush || latent_ambush <= 0)
		return 0
	return latent_ambush / max_ambush

/datum/threat_region/proc/reduce_latent_ambush(amount, relieves_blockade = FALSE)
	if(fixed_ambush)
		return
	var/was_quiet = is_quiet()
	if(latent_ambush - amount < min_ambush)
		latent_ambush = min_ambush
	else
		latent_ambush -= amount
	if(relieves_blockade && !was_quiet && is_quiet())
		SSeconomy.relieve_blockade(region_name, "Threat in [region_name] is low, blockade has been cleared")

/datum/threat_region/proc/is_quiet()
	var/level = get_danger_level()
	return level == DANGER_LEVEL_SAFE || level == DANGER_LEVEL_LOW

/datum/threat_region/proc/increase_latent_ambush(amount)
	if(fixed_ambush)
		return
	if(latent_ambush + amount > max_ambush)
		latent_ambush = max_ambush
	else
		latent_ambush += amount

/datum/threat_region/proc/get_danger_level()
	if(!max_ambush)
		return DANGER_LEVEL_SAFE
	var/pct = (latent_ambush / max_ambush) * 100
	if(pct <= DANGER_PCT_SAFE)
		return DANGER_LEVEL_SAFE
	else if(pct <= DANGER_PCT_LOW)
		return DANGER_LEVEL_LOW
	else if(pct <= DANGER_PCT_MODERATE)
		return DANGER_LEVEL_MODERATE
	else if(pct <= DANGER_PCT_DANGEROUS)
		return DANGER_LEVEL_DANGEROUS
	else
		return DANGER_LEVEL_BLEAK

/datum/threat_region/proc/get_ic_description()
	var/list/result = list()
	if(!length(faction_weights) || latent_ambush <= 0)
		return result
	var/total_bands = round(latent_ambush / THREAT_POINTS_PER_BAND)
	if(total_bands <= 0)
		return result
	var/weight_sum = 0
	for(var/id in faction_weights)
		weight_sum += faction_weights[id]
	if(!weight_sum)
		return result
	var/list/shares = list()
	for(var/id in faction_weights)
		var/datum/quest_faction/F = get_quest_faction(id)
		if(!F)
			continue
		var/bands = round(total_bands * faction_weights[id] / weight_sum)
		if(bands <= 0)
			continue
		shares[F] = bands
	sortTim(shares, /proc/cmp_numeric_dsc, associative = TRUE)
	for(var/datum/quest_faction/F as anything in shares)
		result += F.describe_group_count(shares[F])
	if(banditry_hoard > 0)
		result += "a hoard of around [banditry_hoard] mammons"
	return result

/datum/threat_region/proc/get_danger_color(level)
	switch(get_danger_level())
		if(DANGER_LEVEL_SAFE)
			return "#00FF00"
		if(DANGER_LEVEL_LOW)
			return "#FFFF00"
		if(DANGER_LEVEL_MODERATE)
			return "#FFA500"
		if(DANGER_LEVEL_DANGEROUS)
			return "#FF0000"
		if(DANGER_LEVEL_BLEAK)
			return "#800080"
		else
			return "#FFFFFF"
