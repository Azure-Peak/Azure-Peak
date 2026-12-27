/datum/name_culture
	parent_type = /datum/npc_part
	abstract_type = /datum/name_culture
	var/male_name_file
	var/female_name_file
	var/list/mixed_cultures
	var/poser_chance = 5

/datum/name_culture/proc/resolve_mix()
	if(!length(mixed_cultures))
		return src
	var/datum/name_culture/picked = get_npc_part(resolve_npc_pick(mixed_cultures))
	return picked?.resolve_mix()

/datum/name_culture/proc/get_name_file(gender)
	return gender == FEMALE ? female_name_file : male_name_file

/datum/name_culture/proc/get_member_cultures()
	. = list(src)
	for(var/member_type in mixed_cultures)
		var/datum/name_culture/member = get_npc_part(member_type)
		if(member)
			. |= member.get_member_cultures()

/datum/name_culture/proc/roll_poser_file(gender)
	if(!prob(poser_chance))
		return null
	var/list/own_cultures = get_member_cultures()
	var/list/options = list()
	for(var/part_type in GLOB.npc_parts)
		var/datum/name_culture/other = GLOB.npc_parts[part_type]
		if(!istype(other) || (other in own_cultures))
			continue
		var/name_file = other.get_name_file(gender)
		if(name_file)
			options += name_file
	return length(options) ? pick(options) : null

/datum/name_culture/aavnr

/datum/name_culture/etrusca
	mixed_cultures = list(
		/datum/name_culture/etruscan_italian = 75,
		/datum/name_culture/etruscan_spanish = 25,
	)

/datum/name_culture/etruscan_italian

/datum/name_culture/etruscan_spanish

/datum/name_culture/forlorn_hope
	mixed_cultures = list(
		/datum/name_culture/raneshen = 60,
		/datum/name_culture/naledi = 10,
		/datum/name_culture/aavnr = 10,
		/datum/name_culture/etrusca = 5,
		/datum/name_culture/grenzelhoft = 5,
		/datum/name_culture/gronn = 5,
		/datum/name_culture/otava = 5,
	)

/datum/name_culture/grenzelhoft

/datum/name_culture/gronn
	male_name_file = "strings/rt/names/human/vikingm.txt"
	female_name_file = "strings/rt/names/human/vikingf.txt"

/datum/name_culture/kazengun

/datum/name_culture/naledi

/datum/name_culture/otava

/datum/name_culture/raneshen

/datum/name_culture/ruma

/datum/name_culture/vaquero
	mixed_cultures = list(
		/datum/name_culture/etruscan_italian = 25,
		/datum/name_culture/etruscan_spanish = 75,
	)
