GLOBAL_LIST_EMPTY(miracle_registry)
GLOBAL_LIST_EMPTY(ritual_registry)

/proc/build_miracle_registry()
	if(length(GLOB.miracle_registry))
		return
	for(var/patron_type in subtypesof(/datum/patron))
		var/datum/patron/P = new patron_type()
		if(!length(P.miracles))
			qdel(P)
			continue
		for(var/spell_path in P.miracles)
			var/tier = P.miracles[spell_path]
			var/path_key = "[spell_path]"
			if(!GLOB.miracle_registry[path_key])
				GLOB.miracle_registry[path_key] = list()
			GLOB.miracle_registry[path_key] += list(list("patron" = P.name, "tier" = tier))
		qdel(P)

/proc/build_ritual_registry()
	if(length(GLOB.ritual_registry))
		return
	for(var/patron_type in subtypesof(/datum/patron))
		var/datum/patron/P = new patron_type()
		if(!length(P.rituals))
			qdel(P)
			continue
		for(var/ritual_path in P.rituals)
			var/tier = P.rituals[ritual_path]
			var/path_key = "[ritual_path]"
			if(!GLOB.ritual_registry[path_key])
				GLOB.ritual_registry[path_key] = list()
			GLOB.ritual_registry[path_key] += list(list("patron" = P.name, "tier" = tier))
		qdel(P)

/proc/generate_miracle_granted_html(spell_path)
	var/path_key = "[spell_path]"
	var/list/patrons = GLOB.miracle_registry[path_key]
	if(!length(patrons))
		return ""

	var/html = {"
		<h3>Granted By</h3>
		<table>
			<tr><th>Patron</th><th>Tier</th></tr>
	"}
	var/list/sorted_patrons = sortTim(patrons, GLOBAL_PROC_REF(cmp_miracle_patron_tier))
	for(var/list/entry in sorted_patrons)
		var/tier_label = cleric_tier_to_string(entry["tier"])
		html += "<tr><td>[entry["patron"]]</td><td>[tier_label]</td></tr>"
	html += "</table>"
	return html

/proc/generate_miracle_full_description_html(spell_path)
	var/full_description
	if(ispath(spell_path, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/action_miracle = spell_path
		full_description = initial(action_miracle.mechanics_desc)
	else if(ispath(spell_path, /obj/effect/proc_holder/spell))
		var/obj/effect/proc_holder/spell/legacy_miracle = spell_path
		full_description = initial(legacy_miracle.mechanics_desc)
	else
		return ""

	if(!full_description)
		return ""

	return "<details><summary>Full Description</summary><br>[full_description]</details>"

/proc/cmp_miracle_patron_tier(list/a, list/b)
	if(a["tier"] != b["tier"])
		return a["tier"] - b["tier"]
	return sorttext(b["patron"], a["patron"])

/proc/cleric_tier_to_string(tier_val)
	switch(tier_val)
		if(-1)
			return "Orison"
		if(0)
			return "Tier 0"
		if(1)
			return "Tier 1"
		if(2)
			return "Tier 2"
		if(3)
			return "Tier 3"
		if(4)
			return "Tier 4"
	return "Unknown"

/proc/cleric_tier_to_short(tier_val)
	switch(tier_val)
		if(-1)
			return "Ori"
		if(0)
			return "T0"
		if(1)
			return "T1"
		if(2)
			return "T2"
		if(3)
			return "T3"
		if(4)
			return "T4"
	return "?"

/proc/generate_ritual_granted_html(ritual_path)
	var/path_key = "[ritual_path]"
	var/list/patrons = GLOB.ritual_registry[path_key]
	if(!length(patrons))
		return ""

	var/html = {"
		<h3>Granted By</h3>
		<table>
			<tr><th>Patron</th><th>Tier</th></tr>
	"}
	var/list/sorted_patrons = sortTim(patrons, GLOBAL_PROC_REF(cmp_miracle_patron_tier))
	for(var/list/entry in sorted_patrons)
		var/tier_label = cleric_tier_to_string(entry["tier"])
		html += "<tr><td>[entry["patron"]]</td><td>[tier_label]</td></tr>"
	html += "</table>"
	return html

/proc/generate_ritual_full_description_html(ritual_path)
	if(!ispath(ritual_path, /datum/runeritual))
		return ""

	var/datum/runeritual/temp_ritual = new ritual_path()
	var/full_description = temp_ritual.generate_html(null)
	qdel(temp_ritual)

	if(!full_description)
		return ""

	return "<details><summary>Full Description</summary><br>[full_description]</details>"
