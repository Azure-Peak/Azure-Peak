/datum/quest/kill/notorious_bounty/purge
	quest_type = QUEST_PURGE
	chronicle_order = QUEST_CHRONICLE_ORDER_PURGE
	pool_weight = 0
	rumor_cost = 0
	defense_cost = 0
	hunt_duration = PURGE_HUNT_TIMER
	hunt_overtime_max = QUEST_KILL_HUNT_OVERTIME_MAX
	hunt_warn_text = "before the heretic escapes"
	hunt_timeout_text = "<b>The heretic has escaped.</b> The scroll crumbles to ash."
	quarry_noun = "heretic"
	target_title = "Purge Bounty Target"
	revive_text = "The power of the Allfather heals your wounds miraculously."
	stabilise_text = "The power of the Allfather heals your wounds miraculously."
	staunch_text = "The power of the Allfather heals your wounds miraculously."
	blood_marques_npc = PURGE_BLOOD_MARQUES_NPC
	blood_marques_played = PURGE_BLOOD_MARQUES_PLAYED
	dust_boss_corpse = TRUE
	lieutenant_slot_tp = PURGE_LIEUTENANT_SLOT_TP
	lieutenant_mode_allowed = FALSE
	strong_goons = FALSE
	takeover_bonus_mult = 0
	writ_type = WRIT_TYPE_PURGE
	levy_exempt = TRUE
	guild_cut_rate = 0
	var/list/cult_factions = list(
		QUEST_FACTION_ZIZITE_CULT,
		QUEST_FACTION_GRAGGARITE_CULT,
		QUEST_FACTION_BAOTHAN_CULT,
		QUEST_FACTION_MATTHIOSITE_CULT,
	)

/datum/quest/kill/notorious_bounty/purge/pick_region_faction_for(datum/threat_region/TR)
	return get_quest_faction(pick(cult_factions))

/datum/quest/kill/notorious_bounty/purge/calculate_reward(turf/origin_turf, turf/target_turf)
	return 0

/datum/quest/kill/notorious_bounty/purge/mark_complete()
	..()
	SSquestpool.refund_closed_posting(src, QUEST_ISSUE_STATUS_COMPLETED, PURGE_SUCCESS_REFUND, "Purge success refund", "succeeded")

/datum/quest/kill/notorious_bounty/purge/get_extra_explanation()
	. = list()
	. += list(list("text" = "Purge contracts are a variant on the normal Notorious contracts, with more difficult opponents that assumes you are facing them with the full might of the Inquisition. To scale difficulty properly, invite fellow members of the Inquisition and mercenaries and adventurers to your entourage."))
	. += list(list("text" = "It will spawn in heretic NPCs who are powerful and can be possessed by ghost. Their blood is worth [PURGE_BLOOD_MARQUES_NPC] marques if they are not taken over by a ghost, and [PURGE_BLOOD_MARQUES_PLAYED] otherwise."))
	. += list(list("text" = "Purge contracts do not give mammon rewards, except for a [PURGE_POSTING_COST]m refund if you succeed."))
	. += list(list("text" = "The selection of heretic you get is random, and currently only a Zizite cult, Graggarite cult, Baothan cult and Matthiosite cult are supported as heretic variants."))
	. += list(list("text" = "Like normal Notorious contract, a moderate heal is applied to all participants whether it is won or lost."))
	. += list(list("text" = "You are not immune to being escalated on or attacked for any valid reasons when you go out for a Purge contract as members of the Inquisition."))
	. += list(list("text" = "PVE Only mode do not offer the heretics to ghost, but still expect a proper challenge from the NPCs."))
	. += parley_explanation()
	. += fleeing_explanation()
	. += interference_explanation()
