GLOBAL_DATUM_INIT(church_favor, /datum/church_favor, new)

/datum/church_favor
	var/favor = 0
	var/list/requisition_history = list()

/// Add favor without applying generation bonuses, such as a refunded purchase.
/datum/church_favor/proc/add(amount)
	if(!isnum(amount) || amount <= 0)
		return FALSE
	favor += amount
	return TRUE

/// Add newly generated favor, including the Heartbeast's highest unlocked bonus.
/datum/church_favor/proc/earn(amount)
	if(!isnum(amount) || amount <= 0)
		return FALSE
	return add(amount * generation_multiplier())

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
		altar.accrue_favor(world.time)

/// Spend favor only when the church can afford it. Returns whether the transaction succeeded.
/datum/church_favor/proc/spend(amount)
	if(!isnum(amount) || amount < 0 || amount > favor)
		return FALSE
	favor -= amount
	return TRUE

