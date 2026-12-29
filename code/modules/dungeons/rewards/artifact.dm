/datum/component/artifact
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/name_color
	var/deposited = FALSE
	var/artifact_tag
	var/price = ARTIFACT_SELLPRICE

/datum/component/artifact/Initialize(extra_desc)
	if(!isobj(parent))
		return COMPONENT_INCOMPATIBLE
	var/obj/relic = parent
	artifact_tag = relic.artifact_tag
	if(relic.sellprice)
		price = relic.sellprice
	var/glow_color = relic.artifact_glow || ARTIFACT_GLOW_GOLD
	name_color = glow_color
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
	examine_list += span_info("Artifact[artifact_tag ? " ([highlight(artifact_tag)])" : ""][deposited ? ", already deposited" : ""]. <a href='?src=[REF(src)];explain_artifact=1'>{?}</a>")

/datum/component/artifact/Topic(href, list/href_list)
	. = ..()
	if(!href_list["explain_artifact"])
		return
	var/list/output = list(
		"An artifact, you can keep it for your own use, or sell or give it to one of the following factions. It cannot be sold at the Navigator.",
		"The Church may put it on their altar to generate divine favor. This one counts as an offering worth [get_altar_value()] mammons.",
		"The Bathhouse may stash it somewhere to generate a large amount of income. This one pays [get_vault_payout("bathhouse", BATHHOUSE_VAULT_ARTIFACT_PAY)] mammons every [DisplayTimeText(BATHHOUSE_VAULT_PAY_INTERVAL)].",
		"The Keep may put it in their vault to generate a modest amount of income and reduce threat generation. This one pays [get_vault_payout("crown", KEEP_VAULT_ARTIFACT_PAY)] mammons every [DisplayTimeText(TREASURY_TICK_AMOUNT)].",
		"The Merchant may sell it for a large amount of favor and gold for good. This one sells for [get_shipment_payout()] mammons and [ARTIFACT_SHIPMENT_FAVOR] favor.",
	)
	if(deposited)
		output += "This artifact has already been deposited. It is worth less when resold and will not give a deposit bonus."
	else
		output += "In addition, the bathhouse and keep will both benefit from a significant lump sum. This one pays [get_vault_payout("bathhouse", BATHHOUSE_VAULT_ARTIFACT_BONUS)] mammons to the Bathhouse or [get_vault_payout("crown", KEEP_VAULT_ARTIFACT_BONUS)] to the Keep."
	if(artifact_tag in ARTIFACT_KEEP_TAGS)
		output += REGALIA_EXPLANATION
		output += highlight("Regalia pays [ARTIFACT_TAG_PAYOUT_MULT] times as much in the Keep's vault.")
	if(artifact_tag in ARTIFACT_CHURCH_TAGS)
		output += SACRED_EXPLANATION
		output += highlight("Sacred artifacts count for [ARTIFACT_TAG_PAYOUT_MULT] times as much on the altar.")
	to_chat(usr, span_info(output.Join("<br>")))

/datum/component/artifact/proc/highlight(text)
	return "<b><font color='[name_color]'>[text]</font></b>"

/datum/component/artifact/proc/get_tag_multiplier(list/wanted_tags)
	return (artifact_tag in wanted_tags) ? ARTIFACT_TAG_PAYOUT_MULT : 1

/datum/component/artifact/proc/get_price_multiplier()
	return price / ARTIFACT_SELLPRICE

/datum/component/artifact/proc/get_vault_payout(fund_id, base)
	return round(base * (fund_id == "crown" ? get_tag_multiplier(ARTIFACT_KEEP_TAGS) : get_price_multiplier()), 1)

/datum/component/artifact/proc/get_altar_value()
	return round(ARTIFACT_ALTAR_VALUE * get_tag_multiplier(ARTIFACT_CHURCH_TAGS), 1)

/datum/component/artifact/proc/get_shipment_payout()
	return round((deposited ? ARTIFACT_SHIPMENT_MAMMON_DEPOSITED : ARTIFACT_SHIPMENT_MAMMON) * get_price_multiplier(), 1)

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

/proc/get_vault_artifact_income(fund_id)
	. = 0
	var/pay = fund_id == "crown" ? KEEP_VAULT_ARTIFACT_PAY : BATHHOUSE_VAULT_ARTIFACT_PAY
	for(var/obj/artifact as anything in get_vault_artifacts(fund_id))
		var/datum/component/artifact/relic = artifact.GetComponent(/datum/component/artifact)
		. += relic ? relic.get_vault_payout(fund_id, pay) : pay

/proc/record_starting_vault_artifacts()
	for(var/fund_id in list("crown", "bathhouse"))
		for(var/obj/artifact as anything in get_vault_artifacts(fund_id))
			var/datum/component/artifact/relic = artifact.GetComponent(/datum/component/artifact)
			relic?.deposited = TRUE

/proc/pay_vault_bonus(fund_id)
	. = 0
	if(!SSticker.HasRoundStarted())
		return
	var/is_keep = fund_id == "crown"
	var/bonus = is_keep ? KEEP_VAULT_ARTIFACT_BONUS : BATHHOUSE_VAULT_ARTIFACT_BONUS
	for(var/obj/artifact as anything in get_vault_artifacts(fund_id))
		var/datum/component/artifact/relic = artifact.GetComponent(/datum/component/artifact)
		if(!relic || relic.deposited)
			continue
		relic.deposited = TRUE
		. += relic.get_vault_payout(fund_id, bonus)
		if(is_keep)
			SSregionthreat.reduce_highest_threat(KEEP_VAULT_ARTIFACT_THREAT_BANDS)
	if(!.)
		return
	if(!is_keep)
		SSBMtreasury.mint_vault_income(., "Artifact bonus", "Bonus for new artifacts")
		return
	SStreasury.mint(SStreasury.discretionary_fund, ., "Keep Vault artifact bonus", null, LEDGER_CROWN_REV_OTHER)
	record_round_statistic(STATS_KEEP_VAULT_TOTAL_REVENUE, .)

/proc/get_keep_vault_info()
	. = list()
	. += span_info("Each new artifact lowers threat in the most dangerous region at once.")
	. += span_info("Each artifact inside the Keep's Vault will reduce the amount of threat generated by [THREAT_GROWTH_ARTIFACT_CUT_PCT]%, and pay [KEEP_VAULT_ARTIFACT_PAY] mammons every [DisplayTimeText(TREASURY_TICK_AMOUNT)]. Duplicates will not count.")
	. += span_info("Regalia and sacred regalia pay [ARTIFACT_TAG_PAYOUT_MULT] times as much.")
	. += span_info("Current threat generation: [SSregionthreat.get_threat_growth_pct()]%, down to a minimum of [THREAT_GROWTH_MIN_PCT]%.")

/proc/get_vault_floors(fund_id)
	. = list()
	for(var/turf/open/floor/vault_floor in get_vault_turfs(fund_id))
		if(locate(/obj/structure/roguemachine) in vault_floor)
			continue
		. += vault_floor
