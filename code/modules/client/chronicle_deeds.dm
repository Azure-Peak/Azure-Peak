/datum/chronicle/proc/toll_group(label, color, list/buckets)
	var/list/rows = list()
	var/total = 0
	for(var/bucket_name in buckets)
		var/count = GLOB.azure_round_stats[buckets[bucket_name]] || 0
		total += count
		rows += list(list("label" = bucket_name, "value" = count))
	return list("label" = label, "color" = color, "total" = total, "rows" = rows)

/datum/chronicle/proc/build_blood_toll_snapshot()
	var/list/foes = list(
		toll_group("Humen", "#c4a47a", list("Highwaymen" = STATS_KILLED_HIGHWAYMEN, "Bogmen" = STATS_KILLED_BOGMEN, "Drow" = STATS_KILLED_DROWS)),
		toll_group("Graggarites", "#7aa46a", list("Orcs" = STATS_KILLED_ORCS, "Gronnmen" = STATS_KILLED_GRONNMEN, "Goblins" = STATS_KILLED_GOBLINS)),
		toll_group("Deadite", "#9a6abc", list("Deadites" = STATS_KILLED_DEADITES)),
		toll_group("Summons", "#bd5a8a", list("Infernals" = STATS_KILLED_INFERNALS, "Elementals" = STATS_KILLED_ELEMENTALS, "Fae" = STATS_KILLED_FAE)),
	)
	var/list/wilds = toll_group("Wilds & Wonders", "#e6c060", list(
		"Trolls & Minotaurs" = STATS_KILLED_TROLLMINOTAUR,
		"Drakkyn" = STATS_KILLED_DRAKKYN,
		"Greater Beasts" = STATS_KILLED_GREATER_BEASTS,
		"Lesser Beasts" = STATS_KILLED_LESSER_BEASTS,
	))
	var/list/notorious = list(
		toll_group("Outlaws Slain", "#c87a3a", list("Taken Over" = STATS_KILLED_NOTORIOUS_OUTLAW_PC, "NPC" = STATS_KILLED_NOTORIOUS_OUTLAW_NPC)),
		toll_group("Lieutenants Slain", "#c87a3a", list("Taken Over" = STATS_KILLED_NOTORIOUS_LIEUTENANT_PC, "NPC" = STATS_KILLED_NOTORIOUS_LIEUTENANT_NPC)),
	)

	var/grand_total = wilds["total"]
	for(var/list/group as anything in foes)
		grand_total += group["total"]
	var/capita = count_blood_toll_capita()
	var/per_capita = capita > 0 ? (grand_total / capita) : 0

	var/list/plays = list()
	var/total_plays = 0
	for(var/player in GLOB.notorious_plays)
		plays += GLOB.notorious_plays[player]
		total_plays += GLOB.notorious_plays[player]
	sortTim(plays, GLOBAL_PROC_REF(cmp_numeric_dsc))

	return list(
		"grade" = blood_toll_score_grade(per_capita),
		"grand_total" = grand_total,
		"capita" = capita,
		"per_capita" = round(per_capita, 0.01),
		"foes" = foes,
		"wilds" = wilds,
		"notorious" = notorious,
		"notorious_plays" = plays,
		"notorious_average" = length(plays) ? round(total_plays / length(plays), 0.01) : 0,
		"livestock" = GLOB.azure_round_stats[STATS_KILLED_LIVESTOCK] || 0,
	)

/datum/chronicle/proc/build_church_snapshot()
	var/datum/church_devotion/devotion = GLOB.church_devotion
	var/datum/church_favor/favor = GLOB.church_favor

	var/list/groups = list()
	for(var/group_id in devotion.selected_path?.groups)
		groups += devotion.selected_path.groups[group_id]

	var/list/purchases = list()
	for(var/list/purchase as anything in devotion.purchase_history)
		purchases += list(list(
			"name" = purchase["name"],
			"group" = purchase["group"],
			"branch" = purchase["branch"] || "Other Upgrades",
			"time" = time2text(purchase["time"], "hh:mm:ss", 0),
		))

	var/list/elections = list()
	for(var/list/result as anything in GLOB.church_election.election_history)
		var/list/candidates = list()
		for(var/list/candidate as anything in result["candidates"])
			candidates += list(list(
				"name" = candidate["name"],
				"votes" = candidate["votes"],
				"withdrawn" = !!candidate["withdrawn"],
			))
		elections += list(list(
			"started" = time2text(result["started"], "hh:mm:ss", 0),
			"status" = result["status"],
			"winner" = result["winner"],
			"tie" = !!result["tie"],
			"candidates" = candidates,
		))

	var/list/sources = list()
	for(var/source in favor.earned_by_source)
		sources += list(list("label" = source, "value" = favor.earned_by_source[source]))

	return list(
		"path" = devotion.selected_path?.name,
		"groups" = groups,
		"purchases" = purchases,
		"elections" = elections,
		"favor_total" = favor.total_earned,
		"favor_sources" = sources,
	)
