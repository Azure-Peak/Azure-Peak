/datum/component/artifact
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/name_color

/datum/component/artifact/Initialize(glow_color = ARTIFACT_GLOW_GOLD, extra_desc)
	if(!isobj(parent))
		return COMPONENT_INCOMPATIBLE
	name_color = glow_color
	var/obj/relic = parent
	if(extra_desc)
		relic.desc = "[relic.desc]</br>[extra_desc]"
	if(isitem(relic))
		var/obj/item/item = relic
		item.is_important = TRUE
		item.unenchantable = TRUE
	ADD_TRAIT(relic, TRAIT_RELIC, TRAIT_GENERIC)
	var/dim = "[glow_color][ARTIFACT_GLOW_DIM_ALPHA]"
	var/bright = "[glow_color][ARTIFACT_GLOW_BRIGHT_ALPHA]"
	relic.add_filter(ARTIFACT_FILTER, 2, list("type" = "outline", "color" = dim, "size" = 1))
	var/filter = relic.get_filter(ARTIFACT_FILTER)
	animate(filter, color = bright, time = ARTIFACT_GLOW_PULSE, easing = SINE_EASING, loop = -1)
	animate(color = dim, time = ARTIFACT_GLOW_PULSE, easing = SINE_EASING)
	RegisterSignal(relic, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(relic, COMSIG_ATOM_GET_EXAMINE_NAME, PROC_REF(on_examine_name))

/datum/component/artifact/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += span_info("This item is an artifact, and cannot be sold at the Navigator. <a href='?src=[REF(src)];explain_artifact=1'>{?}</a>")

/datum/component/artifact/Topic(href, list/href_list)
	. = ..()
	if(!href_list["explain_artifact"])
		return
	var/list/output = list(
		"An artifact, you can keep it for your own use, or sell or give it to one of the following factions:",
		"The Church may put it on their altar to generate divine favor.",
		"The Bathhouse may stash it somewhere to generate a large amount of income.",
		"The Keep may put it in their vault to generate a modest amount of income and reduce threat generation.",
		"The Merchant may sell it for a large amount of favor and gold for good.",
	)
	to_chat(usr, span_info(output.Join("<br>")))

/datum/component/artifact/proc/on_examine_name(datum/source, mob/user, list/override)
	SIGNAL_HANDLER
	var/obj/relic = parent
	override[EXAMINE_POSITION_NAME] = "<font color='[name_color]'>[relic.name]</font>"
	return COMPONENT_EXNAME_CHANGED

/proc/get_vault_turfs(fund_id)
	. = list()
	var/obj/structure/roguemachine/vaultbank/jawbank = SStreasury.find_jawbank_for_fund_id(fund_id)
	if(!jawbank)
		return
	for(var/turf/nearby in RANGE_TURFS(VAULT_JAWBANK_RANGE, jawbank))
		if(istype(nearby.loc, jawbank.vault_area))
			. += nearby

/proc/get_vault_artifacts(fund_id)
	. = list()
	var/list/counted_types = list()
	for(var/turf/vault_turf as anything in get_vault_turfs(fund_id))
		for(var/obj/thing in vault_turf)
			var/list/candidates = list(thing)
			if(istype(thing, /obj/structure/closet))
				candidates += thing.contents
			for(var/obj/candidate in candidates)
				if(!HAS_TRAIT(candidate, TRAIT_RELIC) || (candidate.type in counted_types))
					continue
				counted_types += candidate.type
				. += candidate

/proc/get_vault_floors(fund_id)
	. = list()
	for(var/turf/open/floor/vault_floor in get_vault_turfs(fund_id))
		if(locate(/obj/structure/roguemachine) in vault_floor)
			continue
		. += vault_floor
