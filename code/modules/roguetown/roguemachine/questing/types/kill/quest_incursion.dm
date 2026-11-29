/datum/quest/kill/incursion
	quest_type = QUEST_INCURSION
	chronicle_order = QUEST_CHRONICLE_ORDER_INCURSION
	quest_difficulty = QUEST_DIFFICULTY_INCURSION
	pool_kind = QUEST_POOL_KILL
	pool_weight = QUEST_POOL_WEIGHT_INCURSION
	rumor_cost = RUMOR_COST_INCURSION
	defense_cost = BURGHER_PLEDGE_COST_INCURSION
	eligible_regions = list(
		THREAT_REGION_AZURE_GROVE,
		THREAT_REGION_TERRORBOG,
		THREAT_REGION_AZUREAN_COAST,
		THREAT_REGION_MOUNT_DECAP,
		THREAT_REGION_UNDERDARK,
	)
	tp_budget = QUEST_TP_BUDGET_INCURSION
	threat_bands_cleared = QUEST_BANDS_INCURSION
	required_fellowship_size = QUEST_INCURSION_FELLOWSHIP_REQUIREMENT
	fellowship_threat_rate = QUEST_FELLOWSHIP_THREAT_PER_EXTRA_INCURSION
	fellowship_reward_rate = QUEST_FELLOWSHIP_REWARD_PER_EXTRA
	objective_verb = "Rout"
	streams = TRUE
	stream_noun = "incursion"

/datum/quest/kill/incursion/get_title()
	if(title)
		return title
	if(!faction)
		return "Break an incursion"
	return "Break an incursion of [faction.name_plural]"

/datum/quest/kill/incursion/get_objective_text()
	var/who = faction ? faction.name_plural : "raiders"
	if(final_wave_started)
		return "Kill [final_boss_name || "their leader"] to break the incursion."
	if(fight_started)
		return "Hold against the [who]. Their leader will come."
	return "Break the incursion of [who]. More will come until [band_leader_name || "their leader"] takes the field."

/datum/quest/kill/incursion/on_arrival(obj/effect/landmark/quest_spawner/landmark)
	settle_fellowship_arrival(landmark)
	start_stream(landmark)
