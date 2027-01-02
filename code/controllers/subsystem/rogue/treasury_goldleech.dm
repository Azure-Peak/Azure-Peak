/datum/controller/subsystem/treasury/proc/can_goldleech_draw(mob/living/victim)
	var/cooldown_checked_at = victim.stat == DEAD ? victim.timeofdeath : world.time
	if(cooldown_checked_at < goldleech_draw_until[victim])
		return FALSE
	if(HAS_TRAIT(victim, TRAIT_OUTLAW) && !has_account(victim))
		return FALSE
	return get_balance(victim) >= 1 || goldleech_debts[victim] < GOLDLEECH_DEBT_CAP

/datum/controller/subsystem/treasury/proc/goldleech_draw(mob/living/victim)
	if(!can_goldleech_draw(victim))
		return null
	var/balance = get_balance(victim)
	var/due = whole_mammon(CLAMP(balance * GOLDLEECH_DRAW_BALANCE, GOLDLEECH_DRAW_MIN, GOLDLEECH_DRAW_MAX))
	var/taken = min(due, FLOOR(balance, 1))
	if(taken > 0 && !burn(get_account(victim), taken, "Goldleech draw", LEDGER_CITIZEN_COIN_OUT))
		return null
	var/owed = goldleech_debts[victim] || 0
	var/borrowed = min(due - taken, max(GOLDLEECH_DEBT_CAP - owed, 0))
	if(borrowed > 0)
		goldleech_debts[victim] = owed + borrowed
	goldleech_draw_until[victim] = world.time + GOLDLEECH_DRAW_COOLDOWN
	return list(taken, borrowed)

/datum/controller/subsystem/treasury/proc/restart_goldleech_cooldown(mob/living/victim)
	if(victim.timeofdeath < goldleech_draw_until[victim])
		goldleech_draw_until[victim] = world.time + GOLDLEECH_DRAW_COOLDOWN

/datum/controller/subsystem/treasury/proc/collect_goldleech_debt(mob/living/owner)
	if(QDELETED(owner))
		return 0
	var/owed = goldleech_debts[owner] || 0
	if(owed <= 0)
		return 0
	var/datum/fund/account = get_account(owner)
	if(!account || account.balance <= GOLDLEECH_PROTECTED_BALANCE)
		return 0
	var/paid = mammon_round(min(owed, account.balance - GOLDLEECH_PROTECTED_BALANCE))
	if(!burn(account, paid, "Goldleech debt", LEDGER_CITIZEN_COIN_OUT))
		return 0
	var/remaining = mammon_round(owed - paid)
	if(remaining > 0)
		goldleech_debts[owner] = remaining
		to_chat(owner, span_danger("<b>GOLDLEECH:</b> [format_mammon(paid)]m taken from your account. You still owe [format_mammon(remaining)]m."))
	else
		goldleech_debts -= owner
		to_chat(owner, span_notice("<b>GOLDLEECH:</b> [format_mammon(paid)]m taken from your account. Your debt is settled."))
	log_game("GOLDLEECH: [key_name(owner)] paid [paid]m, [remaining]m remaining")
	return paid

/datum/controller/subsystem/treasury/proc/tick_goldleech_debts()
	for(var/mob/living/owner as anything in goldleech_debts.Copy())
		collect_goldleech_debt(owner)
