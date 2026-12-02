GLOBAL_DATUM_INIT(church_favor, /datum/church_favor, new)

#define CHURCH_FAVOR_HISTORY_MAX 50

/datum/church_favor
	var/favor = 0
	var/list/requisition_history = list()
	var/list/gain_history = list()

/// Add favor without applying generation bonuses, such as a refunded purchase.
/datum/church_favor/proc/add(amount, source = "???")
	if(!isnum(amount) || amount <= 0)
		return FALSE
	favor += amount
	favor = round(favor)
	record_gain(amount, source)
	return TRUE

/// Add newly generated favor, logging the Heartbeast's highest unlocked bonus as its own entry.
/datum/church_favor/proc/earn(amount, source = "???")
	if(!isnum(amount) || amount <= 0)
		return FALSE
	add(amount, source)
	var/bonus = amount * (generation_multiplier() - 1)
	if(bonus > 0)
		add(bonus, "PESTRA - HEARTBEAST BONUS")
	return TRUE

/datum/church_favor/proc/record_gain(amount, source)
	if(round(amount) < 1) // would display as +0 which looks stupid
		return
	gain_history.Insert(1, list(list(
		"time" = station_time_timestamp("hh:mm"),
		"source" = source,
		"amount" = amount,
	)))
	if(length(gain_history) > CHURCH_FAVOR_HISTORY_MAX)
		gain_history.Cut(CHURCH_FAVOR_HISTORY_MAX + 1)

/datum/church_favor/proc/generation_multiplier()
	if(SSchimeric_tech.get_node_status("DIVINE_FAVOR_TIER3"))
		return 2
	if(SSchimeric_tech.get_node_status("DIVINE_FAVOR_TIER2"))
		return 1.5
	if(SSchimeric_tech.get_node_status("DIVINE_FAVOR_TIER1"))
		return 1.2
	return 1

/// Credit elapsed altar production at the current rate before a multiplier changes.
/datum/church_favor/proc/settle_altars()
	for(var/obj/structure/altar/altar as anything in GLOB.church_altars)
		altar.accrue_favor(world.time, TRUE)

/// Spend favor only when the church can afford it. Returns whether the transaction succeeded.
/datum/church_favor/proc/spend(amount)
	if(!isnum(amount) || amount < 0 || amount > favor)
		return FALSE
	favor -= amount
	favor = round(favor)
	return TRUE

#undef CHURCH_FAVOR_HISTORY_MAX
