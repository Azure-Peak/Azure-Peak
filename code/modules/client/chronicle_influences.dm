/datum/chronicle/proc/influence_row(label, count, influence)
	return list("label" = label, "count" = count, "influence" = round(influence, 0.1))

/datum/chronicle/proc/faith_block(name, color, datum/faith/faith_type)
	var/datum/dominant_faith_tracker/tracker = GLOB.dominant_faith_tracker
	var/followers = tracker.influence_followers[faith_type] || 0
	var/list/rows = list()
	rows += list(influence_row("Total followers:", followers / tracker.weights[faith_type], followers))
	if(faith_type != /datum/faith/old_god)
		var/converts = tracker.influence_conversion[faith_type] || 0
		var/lost = tracker.influence_conversion_neg[faith_type] || 0
		rows += list(influence_row("New converts:", converts / tracker.conversion_bonus, converts))
		rows += list(influence_row("Followers lost to PSYDON:", abs(lost) / tracker.conversion_penalty, lost))
	return list(
		"name" = name,
		"color" = color,
		"total" = tracker.totals[faith_type] || 0,
		"rows" = rows,
	)

/datum/chronicle/proc/build_psydon_rows()
	var/followers = GLOB.patron_follower_counts["Psydon"] || 0
	var/largest_faith = followers > 0
	for(var/patron in GLOB.patron_follower_counts)
		if(patron != "Psydon" && GLOB.patron_follower_counts[patron] >= followers)
			largest_faith = FALSE
			break
	var/psydonite_monarch = GLOB.azure_round_stats[STATS_MONARCH_PATRON] == "Psydon"
	var/golgatha_intact = GLOB.azure_round_stats[STATS_PSYCENSER_EXPLODE] < 1
	var/apostates = GLOB.patron_follower_counts["Godless"] || 0
	var/confessions = length(GLOB.confessors)
	var/psycross_users = GLOB.azure_round_stats[STATS_PSYCROSS_USERS] || 0
	var/unrevivable = GLOB.azure_round_stats[STATS_DNR_KILLED] || 0
	var/inquisition = GLOB.azure_round_stats[STATS_ALIVE_INQUIS] || 0
	var/tears = GLOB.azure_round_stats[STATS_TIMES_WEPT] || 0
	var/humen_deaths = GLOB.azure_round_stats[STATS_HUMEN_DEATHS] || 0
	var/lux_harvested = GLOB.azure_round_stats[STATS_LUX_HARVESTED] || 0

	var/list/rows = list()
	rows += list(influence_row("Number of followers:", followers, followers * 20))
	rows += list(influence_row("People wearing psycross:", psycross_users, psycross_users * 10))
	rows += list(influence_row("Number of confessions:", confessions, confessions * 20))
	rows += list(influence_row("Largest faith:", largest_faith ? "YES" : "NO", largest_faith ? 500 : -250))
	rows += list(influence_row("Psydonite monarch:", psydonite_monarch ? "YES" : "NO", psydonite_monarch ? 500 : -250))
	rows += list(influence_row("Unrevivable deaths:", unrevivable, unrevivable * -5))
	rows += list(influence_row("Number of Inquisition:", inquisition, inquisition * 8))
	rows += list(influence_row("Number of apostates:", apostates, apostates * -20))
	rows += list(influence_row("Tears wept:", tears, tears))
	rows += list(influence_row("Humen deaths:", humen_deaths, humen_deaths * -10))
	rows += list(influence_row("Lux harvested:", lux_harvested, lux_harvested * -50))
	rows += list(influence_row("Golgatha intact:", golgatha_intact ? "YES" : "NO", golgatha_intact ? 500 : -2500))
	return rows

/datum/chronicle/proc/god_influence_blocks(list/god_types)
	var/list/blocks = list()
	for(var/god_type in god_types)
		var/datum/storyteller/god = SSgamemode.storytellers[god_type]
		if(!god)
			continue
		var/list/rows = list()
		rows += list(influence_row("Number of followers:", GLOB.patron_follower_counts[god.name] || 0, SSgamemode.get_follower_influence(god_type)))
		for(var/stat in god.influence_factors)
			var/list/factor = god.influence_factors[stat]
			rows += list(influence_row(factor["name"], round(GLOB.azure_round_stats[stat] || 0), SSgamemode.calculate_specific_influence(god_type, stat)))
		blocks += list(list(
			"name" = god.name,
			"rows" = rows,
			"bonus" = round(god.bonus_points),
			"total" = round(SSgamemode.calculate_storyteller_influence(god_type), 0.1),
		))
	return blocks

/datum/chronicle/proc/build_influences_snapshot()
	var/static/list/the_ten = list(
		/datum/storyteller/astrata,
		/datum/storyteller/dendor,
		/datum/storyteller/ravox,
		/datum/storyteller/eora,
		/datum/storyteller/necra,
		/datum/storyteller/noc,
		/datum/storyteller/abyssor,
		/datum/storyteller/malum,
		/datum/storyteller/xylix,
		/datum/storyteller/pestra,
	)
	var/static/list/the_inhumen = list(
		/datum/storyteller/matthios,
		/datum/storyteller/baotha,
		/datum/storyteller/graggar,
		/datum/storyteller/zizo,
	)
	var/static/list/faith_colors = list(
		/datum/faith/divine = "#28908C",
		/datum/faith/inhumen = "#46254a",
		/datum/faith/old_god = "#47636d",
	)
	var/dominant_faith = GLOB.dominant_faith_tracker.dominant_faith
	var/datum/faith/reigning_faith = GLOB.faithlist[dominant_faith]
	var/list/faiths = list()
	faiths += list(faith_block("Tennite influence", "#28908C", /datum/faith/divine))
	faiths += list(faith_block("Inhumen influence", "#9a5aa3", /datum/faith/inhumen))
	faiths += list(faith_block("Psydonite influence", "#7fa6b3", /datum/faith/old_god))
	return list(
		"dominant_faith" = reigning_faith?.name || "None",
		"dominant_color" = faith_colors[dominant_faith],
		"faiths" = faiths,
		"psydon" = build_psydon_rows(),
		"ten" = god_influence_blocks(the_ten),
		"inhumen" = god_influence_blocks(the_inhumen),
	)

/datum/chronicle/proc/psydon_lives_for(mob/user)
	var/mob/living/viewer = user
	return istype(viewer) && istype(viewer.patron, /datum/patron/old_god)
