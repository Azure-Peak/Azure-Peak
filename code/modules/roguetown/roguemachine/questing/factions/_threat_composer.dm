/proc/compose_threat_picks(list/candidates, budget, max_count, min_count = 0)
	var/list/picks = list()
	if(!length(candidates))
		return picks
	var/first_pick = pickweight(candidates)
	picks += first_pick
	budget -= max(initial_threat_point(first_pick), 1)
	while(budget > 0 && length(picks) < max_count)
		var/picked = pickweight(candidates)
		if(!picked)
			break
		var/cost = max(initial_threat_point(picked), 1)
		if(cost > budget)
			picked = pickweight(candidates)
			cost = max(initial_threat_point(picked), 1)
			if(cost > budget)
				break
		picks += picked
		budget -= cost
	if(budget > 0 && length(picks) >= max_count)
		upgrade_threat_picks(picks, candidates, budget)
	while(length(picks) < min_count && length(picks) < max_count)
		var/picked = pickweight(candidates)
		if(!picked)
			break
		picks += picked
	return picks

/proc/upgrade_threat_picks(list/picks, list/candidates, budget)
	while(budget > 0)
		var/cheapest_index = 0
		var/cheapest_cost = INFINITY
		for(var/i in 1 to length(picks))
			var/cost = initial_threat_point(picks[i])
			if(cost < cheapest_cost)
				cheapest_cost = cost
				cheapest_index = i
		var/list/upgrades = list()
		for(var/path in candidates)
			if(is_caster_mob_type(path) || is_ranged_mob_type(path))
				continue
			var/cost = initial_threat_point(path)
			if(cost > cheapest_cost && cost - cheapest_cost <= budget)
				upgrades[path] = candidates[path]
		if(!length(upgrades))
			return
		var/picked = pickweight(upgrades)
		budget -= initial_threat_point(picked) - cheapest_cost
		picks[cheapest_index] = picked
