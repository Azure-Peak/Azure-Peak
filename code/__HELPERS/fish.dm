/proc/is_matching_bait(obj/item/bait, identifier)
	if(ispath(identifier)) //Just a path
		return istype(bait, identifier)
	if(!islist(identifier))
		return HAS_TRAIT(bait, identifier)
	var/list/special_identifier = identifier
	switch(special_identifier[FISH_BAIT_TYPE])
		if(FISH_BAIT_FOODTYPE)
			if(istype(bait, /obj/item/reagent_containers/food/snacks))
				var/obj/item/reagent_containers/food/snacks/food_bait = bait
				return food_bait.dish_type & special_identifier[FISH_BAIT_VALUE]
			else
				return bait.bait_flag & special_identifier[FISH_BAIT_VALUE]
		if(FISH_BAIT_REAGENT)
			return bait.reagents?.has_reagent(special_identifier[FISH_BAIT_VALUE], special_identifier[FISH_BAIT_AMOUNT], check_subtypes = TRUE)
		else
			CRASH("Unknown bait identifier in fish favourite/disliked list")

/proc/fishing_skill_prized_mult(skill_level)
	switch(skill_level)
		if(SKILL_LEVEL_EXPERT)
			return FISHING_SKILL_PRIZED_MULT_EXPERT
		if(SKILL_LEVEL_MASTER)
			return FISHING_SKILL_PRIZED_MULT_MASTER
		if(SKILL_LEVEL_LEGENDARY)
			return FISHING_SKILL_PRIZED_MULT_LEGENDARY
		if(SKILL_LEVEL_LEGENDARY + 1)
			return FISHING_SKILL_PRIZED_MULT_LEGENDARY_PLUS_ONE
		if(SKILL_LEVEL_LEGENDARY + 2)
			return FISHING_SKILL_PRIZED_MULT_LEGENDARY_PLUS_TWO
	return 1

/proc/fishing_fortune_prized_mult(fortune)
	if(fortune <= FISHING_FORTUNE_BASELINE)
		return 1
	var/below_softcap = min(fortune, FISHING_FORTUNE_SOFTCAP) - FISHING_FORTUNE_BASELINE
	var/past_softcap = max(fortune - FISHING_FORTUNE_SOFTCAP, 0)
	return 1 + (below_softcap * FISHING_FORTUNE_PRIZED_PER_POINT) + (past_softcap * FISHING_FORTUNE_PRIZED_PER_POINT_PAST_SOFTCAP)

/proc/fishing_size_level(mob/fisherman)
	if(!fisherman)
		return SKILL_LEVEL_NONE
	var/level = fisherman.get_skill_level(/datum/skill/labor/fishing)
	if(HAS_TRAIT(fisherman, TRAIT_EXPERT_FISHER))
		level += EXPERT_FISHER_SIZE_LEVEL_BONUS
	return clamp(level, SKILL_LEVEL_NONE, SKILL_LEVEL_LEGENDARY)

/proc/fishing_size_deviation(mob/fisherman)
	return FISHING_SIZE_DEVIATION_BASE + fishing_size_level(fisherman) * FISHING_SIZE_DEVIATION_PER_SKILL

/proc/fishing_clean_catch_size_mult(mob/fisherman)
	return 1 + fishing_size_level(fisherman) * FISHING_CLEAN_CATCH_SIZE_MULT_PER_SKILL

/proc/fishing_skill_dud_mult(skill_level)
	switch(skill_level)
		if(SKILL_LEVEL_JOURNEYMAN)
			return FISHING_SKILL_DUD_MULT_JOURNEYMAN
		if(SKILL_LEVEL_EXPERT)
			return FISHING_SKILL_DUD_MULT_EXPERT
		if(SKILL_LEVEL_MASTER)
			return FISHING_SKILL_DUD_MULT_MASTER
		if(SKILL_LEVEL_LEGENDARY)
			return FISHING_SKILL_DUD_MULT_LEGENDARY
	return 1
