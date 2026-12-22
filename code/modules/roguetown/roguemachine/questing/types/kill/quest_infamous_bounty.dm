/datum/quest/kill/notorious_bounty/infamous
	quest_type = QUEST_INFAMOUS_BOUNTY
	chronicle_order = QUEST_CHRONICLE_ORDER_INFAMOUS_BOUNTY
	pool_kind = QUEST_POOL_INFAMOUS
	pool_weight = QUEST_POOL_WEIGHT_INFAMOUS_BOUNTY
	defense_cost = BURGHER_PLEDGE_COST_INCURSION
	quest_difficulty = QUEST_DIFFICULTY_INFAMOUS
	reward_bonus_mult = INFAMOUS_BOUNTY_REWARD_MULT
	ghost_bonus_mult = INFAMOUS_BOUNTY_GHOST_BONUS_MULT
	target_title = "Infamous Bounty Target"
	proclamation_allowed = FALSE
	interference_tp = INFAMOUS_BOUNTY_INTERFERENCE_TP
	interference_draws_supports = TRUE
	gang_steel_kit = TRUE
	lieutenant_mode_allowed = FALSE

/datum/quest/kill/notorious_bounty/infamous/boss_pool_of(datum/quest_faction/F)
	return F.get_playable_infamous_types()

/datum/quest/kill/notorious_bounty/infamous/region_faction_weights(datum/threat_region/TR)
	. = ..()
	for(var/id in TR.infamous_faction_weights)
		.[id] = TR.infamous_faction_weights[id]

/datum/quest/kill/notorious_bounty/infamous/pick_lieutenant_type(list/pool)
	var/list/supports = faction.get_playable_infamous_support_types()
	if(length(supports) && prob(INFAMOUS_BOUNTY_SUPPORT_CHANCE))
		return pickweight(supports)
	return ..()
