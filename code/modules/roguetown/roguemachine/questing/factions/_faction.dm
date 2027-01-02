GLOBAL_LIST_EMPTY(quest_factions)

/datum/quest_faction
	var/id
	var/name_singular
	var/name_plural
	var/group_word
	var/faction_tag
	var/list/mob_types = list()
	var/list/boss_mob_types = list()
	var/list/notorious_beast_types
	var/list/infamous_boss_types
	var/list/infamous_support_types
	var/list/lieutenant_mob_types
	var/list/lieutenant_swaps
	var/list/backfill_mob_types
	var/boss_name_file
	var/boss_female_name_file
	var/notorious_bounty_amount = 0
	var/can_blockade = FALSE
	var/can_notorious = TRUE
	var/infamous_only = FALSE
	var/category = FACTION_CAT_HUMANOID
	var/list/crime_weights
	var/progress_noun = "malefactors"
	var/quarry_noun
	var/patron_name
	var/cmode_music = 'sound/music/cmode/antag/combat_thewall.ogg'
	var/list/variant_chances
	var/list/variant_factions
	var/cached_average_tp
	var/cached_max_tp

/datum/quest_faction/New()
	if(!id)
		CRASH("Quest faction created without id: [type]")

/datum/quest_faction/proc/build_variants()
	for(var/variant_type in variant_chances)
		var/datum/quest_faction_variant/variant = new variant_type()
		LAZYSET(variant_factions, variant_type, variant.make_faction(src))

/datum/quest_faction/proc/roll_variant()
	var/roll = rand(1, 100)
	for(var/variant_type in variant_factions)
		roll -= variant_chances[variant_type]
		if(roll <= 0)
			return variant_factions[variant_type]
	return src

/datum/quest_faction/proc/make_custom(list/goons, list/lieutenants)
	var/datum/quest_faction/custom = new type()
	if(length(goons))
		custom.mob_types = goons.Copy()
		custom.backfill_mob_types = null
	if(length(lieutenants))
		custom.lieutenant_mob_types = lieutenants.Copy()
		custom.lieutenant_swaps = null
		custom.infamous_support_types = null
	return custom

/datum/quest_faction/proc/pick_boss_mob_type()
	if(!length(boss_mob_types))
		return null
	return pickweight(boss_mob_types)

/datum/quest_faction/proc/get_playable_boss_types()
	. = playable_types_in(boss_mob_types)
	for(var/path in notorious_beast_types)
		.[path] = notorious_beast_types[path]

/datum/quest_faction/proc/get_playable_infamous_types()
	return infamous_boss_types

/datum/quest_faction/proc/get_playable_infamous_support_types()
	return infamous_support_types

// Only human bosses and listed beasts can be handed to a ghost
/datum/quest_faction/proc/playable_types_in(list/roster)
	var/list/playable = list()
	for(var/path in roster)
		if(ispath(path, /mob/living/carbon/human))
			playable[path] = roster[path]
	return playable

/datum/quest_faction/proc/get_boss_name_culture(boss_type)
	if(!ispath(boss_type, /mob/living))
		return null
	var/mob/living/boss_path = boss_type
	var/datum/npc_archetype/archetype = initial(boss_path.npc_archetype)
	if(!archetype)
		return null
	return get_npc_part(initial(archetype.name_culture))

/datum/quest_faction/proc/name_file_for(boss_type, gender)
	var/mob/living/boss_path = boss_type
	if(ispath(boss_path, /mob/living) && initial(boss_path.boss_name_file))
		return gender == FEMALE ? initial(boss_path.boss_female_name_file) : initial(boss_path.boss_name_file)
	var/datum/name_culture/culture = get_boss_name_culture(boss_type)
	culture = culture?.resolve_mix()
	if(culture?.get_name_file(MALE))
		return culture.get_name_file(gender)
	return gender == FEMALE ? boss_female_name_file : boss_name_file

/datum/quest_faction/proc/roll_boss_gender(boss_type)
	return name_file_for(boss_type, FEMALE) ? pick(MALE, FEMALE) : MALE

/datum/quest_faction/proc/pick_boss_name(gender, boss_type)
	var/datum/name_culture/culture = get_boss_name_culture(boss_type)
	var/name_file = culture?.roll_poser_file(gender)
	if(!name_file && gender == FEMALE)
		name_file = name_file_for(boss_type, FEMALE)
	if(!name_file)
		name_file = name_file_for(boss_type, MALE)
	if(!name_file)
		return null
	var/list/names = world.file2list(name_file)
	if(!length(names))
		return null
	return pick(names)

/datum/quest_faction/proc/generate_boss_name(boss_type, gender)
	var/list/templates = get_boss_class_titles(boss_type, gender)
	if(!length(templates))
		templates = get_boss_class_titles(pick_boss_mob_type(), gender)
	var/template = length(templates) ? pick(templates) : "%N"
	var/name = pick_boss_name(gender, boss_type)
	if(!name)
		return "a notorious [name_singular]"
	return replacetext(template, "%N", name)

/datum/quest_faction/proc/describe_group_count(n)
	if(n <= 0)
		return "no [name_plural]"
	return "[n] [group_word][n == 1 ? "" : "s"] of [name_plural]"

/datum/quest_faction/proc/pick_mob_type()
	if(!length(mob_types))
		return null
	return pickweight(mob_types)

/datum/quest_faction/proc/average_threat_point()
	if(!isnull(cached_average_tp))
		return cached_average_tp
	var/total_weight = 0
	var/weighted_tp = 0
	for(var/mob_path in mob_types)
		var/weight = mob_types[mob_path]
		total_weight += weight
		weighted_tp += weight * initial_threat_point(mob_path)
	cached_average_tp = (total_weight > 0 && weighted_tp > 0) ? weighted_tp / total_weight : 0
	return cached_average_tp

/datum/quest_faction/proc/max_threat_point()
	if(isnull(cached_max_tp))
		cached_max_tp = 0
		for(var/mob_path in mob_types)
			cached_max_tp = max(cached_max_tp, initial_threat_point(mob_path))
	return cached_max_tp

/datum/quest_faction/proc/pick_crimes(count = 3)
	if(!length(crime_weights) || count <= 0)
		return list()
	var/list/picked = list()
	var/list/pool = crime_weights.Copy()
	var/list/serious_pool = list()
	for(var/id in pool)
		var/datum/quest_crime/C = get_quest_crime(id)
		if(C && C.tier >= CRIME_TIER_COMMON)
			serious_pool[id] = pool[id]
	if(length(serious_pool))
		var/serious_id = pickweight(serious_pool)
		if(serious_id)
			picked += serious_id
			pool -= serious_id
	while(length(picked) < count && length(pool))
		var/id = pickweight(pool)
		if(!id)
			break
		picked += id
		pool -= id
	return picked

/datum/quest_faction/proc/render_crimes(list/ids)
	var/list/out = list()
	for(var/id in ids)
		var/datum/quest_crime/C = get_quest_crime(id)
		if(!C)
			continue
		var/phrase = C.render()
		if(phrase)
			out += phrase
	return out

/datum/quest_faction/proc/crimes_invoke_tens(list/ids)
	for(var/id in ids)
		var/datum/quest_crime/C = get_quest_crime(id)
		if(!C)
			continue
		if(C.tier >= CRIME_TIER_SACRAL)
			return TRUE
	return FALSE

/datum/quest_faction/proc/crimes_invoke_oath(list/ids)
	for(var/id in ids)
		var/datum/quest_crime/C = get_quest_crime(id)
		if(!C)
			continue
		if(C.tier == CRIME_TIER_OATH)
			return TRUE
	return FALSE

/proc/init_quest_factions()
	init_quest_crimes()
	init_writ_circumstances()
	GLOB.quest_factions = list()
	for(var/path in subtypesof(/datum/quest_faction))
		var/datum/quest_faction/F = new path()
		if(GLOB.quest_factions[F.id])
			CRASH("Duplicate quest_faction id: [F.id]")
		GLOB.quest_factions[F.id] = F
		F.build_variants()

/proc/get_quest_faction(id)
	return GLOB.quest_factions[id]
