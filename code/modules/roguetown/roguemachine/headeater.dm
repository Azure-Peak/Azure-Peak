/obj/structure/roguemachine/headeater
	name = "HEADEATER"
	desc = "A machine that indulges in humenity's oldest profession; killing. The heads of Dendor's creechers, goblins, and brigands go in, and the bounty is credited \
	directly to the bearer's account - less the Crown's Headeater Levy, of course."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "headeater"
	density = FALSE
	blade_dulling = DULLING_BASH
	pixel_y = 32
	var/topay = 0

/obj/structure/roguemachine/headeater/get_mechanics_examine(mob/user)
	. = ..()
	if(!istype(src, /obj/structure/roguemachine/headeater/treasureseeker))
		. += span_info("Left-click to deposit a head into the machine. Right-click to deposit all heads in front of the machine.")
		. += span_info("The garrison and the retinue can turn in a smuggling order while carrying its drugs, for [ILLEGAL_DRUG_SEIZURE_RATE * 100]% of its pay.")

/obj/structure/roguemachine/headeater/examine()
	. = ..()
	if(!istype(src, /obj/structure/roguemachine/headeater/treasureseeker))
		. += span_smallnotice("Crown's Headeater Levy: [round(SStreasury.get_tax_rate(TAX_CATEGORY_HEADEATER_LEVY) * 100)]%")

/obj/structure/roguemachine/headeater/attackby(obj/item/H, mob/user, params)
	. = ..()
	var/obj/item/smuggling_order/paper = H
	if(!istype(paper) && !istype(H, /obj/item/natural/head) && !istype(H, /obj/item/bodypart/head) && !istype(H, /obj/item/doppel_heart))
		to_chat(user, span_danger("It seems uninterested in [H]."))
		return
	if(!SStreasury.has_account(user))
		to_chat(user, span_warning("[src] refuses [H]. You need a Meister account to collect the Crown's bounties."))
		return
	if(istype(paper))
		if(!(user.job in GLOB.garrison_positions) && !(user.job in GLOB.retinue_positions))
			to_chat(user, span_warning("Only the garrison and the retinue can turn in a smuggling order."))
			return
		paper.order?.seize(user, src)
		return
	eathead(H, user)

/obj/structure/roguemachine/headeater/proc/payout(mob/user, gross)
	if(gross <= 0)
		return 0
	var/datum/fund/account = SStreasury.get_account(user)
	if(!account)
		return 0
	SStreasury.mint(account, gross, "headeater bounty ([src.name])", null, LEDGER_CITIZEN_CONTRACTS)
	var/tax_amt = SStreasury.apply_tax(account, gross, TAX_CATEGORY_HEADEATER_LEVY, src.name)
	if(tax_amt > 0)
		record_featured_stat(FEATURED_STATS_TAX_PAYERS, user, tax_amt)
		record_round_statistic(STATS_TAXES_COLLECTED, tax_amt)
	return gross - tax_amt

/obj/structure/roguemachine/headeater/proc/eathead(obj/item/H, mob/user, supress_message = FALSE, paynow = TRUE)
	var/sellprice = 0
	if(istype(H, /obj/item/bodypart/head))
		var/obj/item/bodypart/head/E = H
		sellprice = E.sellprice
		if(E.no_head_bounty)
			sellprice = 0
	else if(istype(H, /obj/item/natural/head))
		var/obj/item/natural/head/A = H
		sellprice = A.sellprice
	else if(istype(H, /obj/item/doppel_heart))
		sellprice = H.sellprice
	else
		return
	if(sellprice <= 0)
		return
	if(paynow)
		var/net = payout(user, sellprice)
		if(!supress_message)
			var/levy = sellprice - net
			if(levy > 0)
				to_chat(user, span_danger("The [src] consumes [H]. It credits [net] mammon to your account after taking [levy] mammon for the Headeater Levy."))
			else
				to_chat(user, span_danger("The [src] consumes [H] and credits [sellprice] mammon to your account."))
	else
		topay += sellprice
	qdel(H)

/obj/structure/roguemachine/headeater/attack_right(mob/user)
	if(!SStreasury.has_account(user))
		to_chat(user, span_warning("[src] refuses to process bounties without a registered account. Visit a Meister."))
		return
	if(ishuman(user))
		for(var/obj/I in get_turf(src))
			if(istype(I, /obj/item/natural/head))
				eathead(I, user, TRUE, FALSE)
			if(istype(I, /obj/item/bodypart/head))
				eathead(I, user, TRUE, FALSE)
			if(istype(I, /obj/item/doppel_heart))
				eathead(I, user, TRUE, FALSE)
	if(topay > 0)
		var/net = payout(user, topay)
		var/levy = topay - net
		if(levy > 0)
			to_chat(user, span_danger("The [src] credits [net] mammon to your account after taking [levy] mammon for the Headeater Levy."))
		else
			to_chat(user, span_danger("The [src] credits [net] mammon to your account."))
		topay = 0
