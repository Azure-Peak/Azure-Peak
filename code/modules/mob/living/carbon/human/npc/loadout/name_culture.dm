/datum/name_culture
	parent_type = /datum/npc_part
	abstract_type = /datum/name_culture
	var/male_name_file
	var/female_name_file
	var/list/mixed_cultures
	var/origin
	var/poser_chance = 5
	var/poser_source = TRUE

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
		if(!istype(other) || !other.poser_source || (other in own_cultures))
			continue
		var/name_file = other.get_name_file(gender)
		if(name_file)
			options += name_file
	return length(options) ? pick(options) : null

/datum/name_culture/proc/roll_name_file(gender, datum/name_culture/heritage)
	. = roll_poser_file(gender)
	if(.)
		return
	heritage ||= resolve_mix()
	return heritage?.get_name_file(gender)

/datum/name_culture/aavnr
	origin = /datum/virtue/origin/avar
	male_name_file = "strings/rt/names/human/aavnrm.txt"
	female_name_file = "strings/rt/names/human/aavnrf.txt"

/datum/name_culture/azurian
	origin = /datum/virtue/origin/azuria
	male_name_file = "strings/rt/names/human/humnorm.txt"
	female_name_file = "strings/rt/names/human/humnorf.txt"
	poser_chance = 0
	poser_source = FALSE

/datum/name_culture/celestial
	origin = /datum/virtue/origin/unselectable/skeleton
	male_name_file = "strings/rt/names/human/celestialm.txt"
	female_name_file = "strings/rt/names/human/celestialf.txt"
	poser_chance = 0
	poser_source = FALSE

/datum/name_culture/dwarven
	origin = /datum/virtue/origin/hammerhold
	male_name_file = "strings/rt/names/dwarf/dwarmm.txt"
	female_name_file = "strings/rt/names/dwarf/dwarmf.txt"
	poser_chance = 0
	poser_source = FALSE

/datum/name_culture/etrusca
	mixed_cultures = list(
		/datum/name_culture/etruscan_italian = 75,
		/datum/name_culture/etruscan_spanish = 25,
	)

/datum/name_culture/etruscan_italian
	origin = /datum/virtue/origin/etrusca
	male_name_file = "strings/rt/names/human/etruscaitalianm.txt"
	female_name_file = "strings/rt/names/human/etruscaitalianf.txt"

/datum/name_culture/etruscan_spanish
	origin = /datum/virtue/origin/etrusca
	male_name_file = "strings/rt/names/human/etruscaspanishm.txt"
	female_name_file = "strings/rt/names/human/etruscaspanishf.txt"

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
	origin = /datum/virtue/origin/grenzelhoft
	male_name_file = "strings/rt/names/human/grenzelhoftm.txt"
	female_name_file = "strings/rt/names/human/grenzelhoftf.txt"

/datum/name_culture/gronn
	origin = /datum/virtue/origin/gronn
	male_name_file = "strings/rt/names/human/vikingm.txt"
	female_name_file = "strings/rt/names/human/vikingf.txt"

/datum/name_culture/kazengun
	origin = /datum/virtue/origin/kazengun
	male_name_file = "strings/rt/names/human/kazengunm.txt"
	female_name_file = "strings/rt/names/human/kazengunf.txt"

/datum/name_culture/naledi
	origin = /datum/virtue/origin/naledi
	male_name_file = "strings/rt/names/human/naledim.txt"
	female_name_file = "strings/rt/names/human/naledif.txt"

/datum/name_culture/otava
	origin = /datum/virtue/origin/otava
	male_name_file = "strings/rt/names/human/otavam.txt"
	female_name_file = "strings/rt/names/human/otavaf.txt"

/datum/name_culture/raneshen
	mixed_cultures = list(
		/datum/name_culture/raneshen_greek = 35,
		/datum/name_culture/raneshen_ottoman = 65,
	)

/datum/name_culture/raneshen_greek
	origin = /datum/virtue/origin/raneshen
	male_name_file = "strings/rt/names/human/raneshengreekm.txt"
	female_name_file = "strings/rt/names/human/raneshengreekf.txt"

/datum/name_culture/raneshen_ottoman
	origin = /datum/virtue/origin/raneshen
	male_name_file = "strings/rt/names/human/raneshenm.txt"
	female_name_file = "strings/rt/names/human/raneshenf.txt"

/datum/name_culture/ruma
	origin = /datum/virtue/origin/lingyue
	male_name_file = "strings/rt/names/human/rumam.txt"
	female_name_file = "strings/rt/names/human/rumaf.txt"

/datum/name_culture/vaquero
	mixed_cultures = list(
		/datum/name_culture/etruscan_italian = 25,
		/datum/name_culture/etruscan_spanish = 75,
	)
