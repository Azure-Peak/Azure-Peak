GLOBAL_DATUM_INIT(church_favor, /datum/church_favor, new)

#define CHURCH_FAVOR_HISTORY_MAX 50

/datum/church_favor
	var/favor = 0
	var/list/requisition_history = list()
	var/list/gain_history = list()
	var/total_earned = 0
	var/list/earned_by_source = list()

/// Add favor without applying generation bonuses, such as a refunded purchase.
/datum/church_favor/proc/add(amount, source = "???", log_gain = TRUE, count_as_earned = TRUE)
	if(!isnum(amount) || amount <= 0)
		return FALSE
	var/previous_favor = favor
	favor += amount
	favor = round(favor)
	if(log_gain)
		record_gain(amount, source)
		if(count_as_earned)
			record_earned(favor - previous_favor, source)
	return TRUE

/// Repeated gains are bundled before calculating the heartbeast generation bonus.
/datum/church_favor/proc/earn(amount, source = "???", repetitions = 1)
	if(!isnum(amount) || amount <= 0 || !isnum(repetitions) || repetitions < 1 || repetitions != round(repetitions))
		return FALSE
	var/total = amount * repetitions
	var/bonus = total * (generation_multiplier() - 1)
	var/previous_favor = favor
	add(total, source, FALSE)
	var/credited_base = favor - previous_favor
	previous_favor = favor
	if(bonus > 0)
		add(bonus, "PESTRA - HEARTBEAST BONUS", FALSE)
	var/credited_bonus = favor - previous_favor
	if(credited_base > 0)
		record_gain(credited_base, source)
		record_earned(credited_base, source)
	if(credited_bonus > 0)
		record_gain(credited_bonus, "PESTRA - HEARTBEAST BONUS")
		record_earned(credited_bonus, "PESTRA - HEARTBEAST BONUS")
	return TRUE

/datum/church_favor/proc/record_earned(amount, source)
	if(amount <= 0)
		return
	total_earned += amount
	earned_by_source[source] = (earned_by_source[source] || 0) + amount

/datum/church_favor/proc/record_gain(amount, source)
	if(round(amount) < 1) // would display as +0 which looks stupid
		return
	gain_history.Insert(1, list(list(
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

/// Spend favor only when the church can afford it. Returns whether the transaction succeeded.
/datum/church_favor/proc/spend(amount)
	if(!isnum(amount) || amount < 0 || amount > favor)
		return FALSE
	favor -= amount
	favor = round(favor)
	return TRUE

#undef CHURCH_FAVOR_HISTORY_MAX
