#define MATTHIOS_DEBT_MIN 150
#define MATTHIOS_DEBT_MAX 250

#define BAOTHA_REVIVE_DRUGS 5
#define BAOTHA_REVIVE_BOTTLE_VOLUME 60
#define BAOTHA_REVIVE_THORNS 7
#define ZIZO_REVIVE_BONE_BUNDLES 2
#define ZIZO_REVIVE_HEARTBLOOD_VIALS 6

GLOBAL_LIST_INIT(baotha_drugs, list(
	/obj/item/reagent_containers/powder/spice,
	/obj/item/reagent_containers/powder/ozium,
	/obj/item/reagent_containers/powder/moondust,
	/obj/item/reagent_containers/powder/moondust_purest,
	/obj/item/reagent_containers/powder/starsugar,
	/obj/item/reagent_containers/powder/herozium,
))

/mob/living/proc/revive_check(mob/living/user, allow_rot = FALSE) // from now on we'll center our heretic revives around this proc
	if(!check_revive(user))
		return FALSE
	var/rotting = has_status_effect(/datum/status_effect/debuff/rotted_zombie)
	if(rotting && !allow_rot)
		to_chat(user, span_warning("[src] is rotting. They can't be brought back like this!"))
		return FALSE
	var/mob/asked = get_spirit() || src // a ghosted player has no client in the corpse, so the prompt has to follow the spirit, oop
	var/question = "[user] is attempting to bring you back to life. Do you wish to return?"
	if(rotting)
		question = "[user] is attempting to raise your rotting body. You would return as a deadite. Do you wish to return?"
	var/choice = tgui_alert(asked, question, "Resurrection", list("Accept", "Decline"), timeout = 15 SECONDS)
	if(choice == "Accept")
		return TRUE
	if(choice == "Decline")
		to_chat(user, span_warning("[src] has declined the resurrection."))
		return FALSE
	to_chat(user, span_warning("[src] can still be revived, but is not responding."))
	return FALSE

/datum/action/cooldown/spell/miracle/dysanastasis
	abstract_type = /datum/action/cooldown/spell/miracle/dysanastasis
	glow_intensity = GLOW_INTENSITY_VERY_HIGH
	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT
	self_cast_possible = FALSE
	primary_resource_cost = 250
	secondary_resource_cost = SPELLCOST_MIRACLE_MAJOR
	invocation_type = INVOCATION_NONE
	charge_required = TRUE
	charge_time = 5 SECONDS
	charge_swingdelay_type = SWINGDELAY_CANCEL
	cooldown_time = 5 MINUTES
	charge_sound = 'sound/magic/chargingold.ogg'
	sound = 'sound/magic/woundheal.ogg'
	spell_flags = SPELL_PSYDON
	spell_requirements = SPELL_REQUIRES_MIND | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z | SPELL_REQUIRES_NO_MOVE
	zizo_spell = TRUE
	button_icon_state = "revival"
	/// Cross types (subtypes included) that work for this rite.
	var/list/accepted_crosses
	/// Named in the failure message when no accepted cross is near the target.
	var/cross_hint = "cross"
	var/revive_pq = PQ_GAIN_REVIVE
	/// Strength of the healing buff on the revived, 0 for none.
	var/healing_power = 14
	/// Set while we wait on the target's answer, so a second cast can't pay out twice.
	var/resolving = FALSE

/datum/action/cooldown/spell/miracle/dysanastasis/cast(atom/cast_on)
	. = ..()
	if(!isliving(cast_on) || resolving)
		return FALSE
	resolving = TRUE
	. = attempt_revive(cast_on)
	resolving = FALSE

/datum/action/cooldown/spell/miracle/dysanastasis/proc/attempt_revive(mob/living/target)
	var/mob/living/carbon/human/user = owner
	if(!meets_requirements(user, target))
		return FALSE
	if(!target.revive_check(user))
		return FALSE

	// The prompts take time, so check everything again after each one.
	if(!still_valid(user, target))
		return FALSE
	if(!choose_terms(user, target) || !still_valid(user, target))
		return FALSE

	target.adjustOxyLoss(-target.getOxyLoss())
	if(!target.revive(full_heal = FALSE))
		to_chat(user, span_warning("Nothing happens."))
		return FALSE

	target.grab_ghost(force = TRUE)
	target.emote("breathgasp")
	target.Jitter(100)
	target.update_body()
	announce_revival(target)
	if(revive_pq && !HAS_TRAIT(target, TRAIT_IWASREVIVED) && user.ckey)
		adjust_playerquality(revive_pq, user.ckey)
		ADD_TRAIT(target, TRAIT_IWASREVIVED, "[type]")
	target.mind.remove_antag_datum(/datum/antagonist/zombie)
	target.remove_status_effect(/datum/status_effect/debuff/rotted_zombie)
	target.apply_status_effect(/datum/status_effect/debuff/revived)
	if(healing_power)
		target.apply_status_effect(/datum/status_effect/buff/healing, healing_power)
	addtimer(CALLBACK(target, GLOBAL_PROC_REF(deathmark), target), DEATHMARK_GRACE_PERIOD)
	if(HAS_TRAIT(target, TRAIT_IRONMAN))
		target.apply_status_effect(/datum/status_effect/debuff/integrity_rig, 11 MINUTES)
		target.visible_message(span_danger("[target] is looking on the verge of exploding again! Their core may need an extra whack from a hammer."))

	pay_cost(user, target)
	apply_price(user, target)
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/proc/still_valid(mob/living/carbon/human/user, mob/living/target)
	if(QDELETED(src) || QDELETED(target) || QDELETED(user))
		return FALSE
	if(user.stat != CONSCIOUS || !user.Adjacent(target) || target.stat != DEAD)
		return FALSE
	return meets_requirements(user, target)

// any decision the caster has to make once the target accepts n we return FALSE to call the rite off
/datum/action/cooldown/spell/miracle/dysanastasis/proc/choose_terms(mob/living/carbon/human/user, mob/living/target)
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/proc/announce_revival(mob/living/target)
	target.visible_message(span_notice("[target] is revived by unholy power!"), span_green("I awake from the void."))

/datum/action/cooldown/spell/miracle/dysanastasis/proc/meets_requirements(mob/living/carbon/human/user, mob/living/target)
	for(var/obj/structure/fluff/psycross/cross in range(1, get_turf(target)))
		if(is_type_in_list(cross, accepted_crosses))
			return has_payment(user, target)
	to_chat(user, span_warning("I need \a [cross_hint] near [target]."))
	return FALSE

// we return TRUE if the caster can pay, otherwise tell them what is missing
/datum/action/cooldown/spell/miracle/dysanastasis/proc/has_payment(mob/living/carbon/human/user, mob/living/target)
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/proc/pay_cost(mob/living/carbon/human/user, mob/living/target)
	return

// The patron's debuff (and anything the caster gets out of it)
/datum/action/cooldown/spell/miracle/dysanastasis/proc/apply_price(mob/living/carbon/human/user, mob/living/target)
	return

// we search for items in the caster's hands, plus items on the floor around the target. Never digs into inventories, cause that'd be mental
/datum/action/cooldown/spell/miracle/dysanastasis/proc/get_offerings(mob/living/carbon/human/user, mob/living/target)
	var/list/offerings = list()
	for(var/obj/item/held in user.held_items)
		offerings += held
	for(var/turf/T in range(1, get_turf(target)))
		for(var/obj/item/I in T)
			offerings |= I
	return offerings

/datum/action/cooldown/spell/miracle/dysanastasis/proc/has_blood_flowing(mob/living/carbon/human/user, mob/living/target)
	for(var/mob/living/bleeder in range(1, get_turf(target)))
		if(bleeder != target && bleeder.stat != DEAD && bleeder.get_bleed_rate() > 0)
			return TRUE
	to_chat(user, span_warning("We need blood flowing. Someone living must be bleeding near [target]."))
	return FALSE

// MATTHIOS
/datum/action/cooldown/spell/miracle/dysanastasis/matthios
	name = "Rekindled Exchange"
	desc = "Uses primordial fyre to revive a target that is free of rot and decay, and reenact the Free God's First Transaction, putting them in a long-lasting debt to Him. The debt is periodically paid with their mammon."
	fluff_desc = "The Free God once traded fire for the betterment of mortals. Now, His servants reenact that first exchange, purchasing a soul's return from death at a price to be paid later."
	background_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	button_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	spell_color = PATRON_COLOR_MATTHIOS
	required_items = list(/obj/item/clothing/neck/roguetown/psicross)
	sound = 'sound/magic/astrata_choir.ogg' // OUR flame, komrade...
	accepted_crosses = list(/obj/structure/fluff/psycross)
	cross_hint = "holy or profane cross"
	revive_pq = 0
	healing_power = 0
	cooldown_time = 3 MINUTES
	primary_resource_cost = 125
	// "Charity" "Debt" or "Waiver" picked for the cast in progress
	var/terms

/datum/action/cooldown/spell/miracle/dysanastasis/matthios/choose_terms(mob/living/carbon/human/user, mob/living/target)
	var/list/options = list("Charity", "Debt")
	for(var/obj/structure/fluff/psycross/cross in range(1, get_turf(target)))
		if(istype(cross, /obj/structure/fluff/psycross/matthios)) // matthios cross lets you trade lux instead of money as a third option
			options += "Waiver"
		else if(istype(cross, /obj/structure/fluff/psycross/astrata)) // astrata cross forces you to only be charitable, its harder to hold an exchange under that gaze
			options = list("Charity")
		break

	terms = tgui_input_list(user, "Choose the transaction.", name, options)
	if(!terms) // closing the window must not be a free revival, fuckin borneblood
		return FALSE
	if(terms == "Waiver" && !find_waiver_lux(user) && user.has_status_effect(/datum/status_effect/debuff/devitalised))
		to_chat(user, span_warning("Your Lux is too faint to be used as a waiver right now."))
		return FALSE
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/matthios/proc/find_waiver_lux(mob/living/carbon/human/user)
	for(var/obj/item/reagent_containers/lux/lux in view(1, user))
		return lux
	for(var/obj/item/reagent_containers/lux_moss/moss in view(1, user))
		return moss

// only a waiver costs anything up front: nearby extracted Lux first, otherwise the caster's own essence
/datum/action/cooldown/spell/miracle/dysanastasis/matthios/pay_cost(mob/living/carbon/human/user, mob/living/target)
	if(terms != "Waiver")
		return
	var/obj/item/lux = find_waiver_lux(user)
	if(lux)
		qdel(lux)
		to_chat(user, span_nicegreen("The Lux is consumed for this exchange, accounting no debts with Him!"))
	else
		user.apply_status_effect(/datum/status_effect/debuff/devitalised)
		to_chat(user, span_userdanger("You waiver your very Lux for this exchange, accounting no debts with Him!"))

/datum/action/cooldown/spell/miracle/dysanastasis/matthios/apply_price(mob/living/carbon/human/user, mob/living/target)
	if(terms == "Waiver")
		to_chat(target, span_nicegreen("Warm sanctity wraps around your rekindled soul. Someone else has paid your toll."))
		return

	var/debt = rand(MATTHIOS_DEBT_MIN, MATTHIOS_DEBT_MAX)
	if(target.patron in ALL_INHUMEN_PATRONS)
		debt *= 0.5
	else if(HAS_TRAIT(target, TRAIT_NOBLE) && !HAS_TRAIT(target, TRAIT_FREEMAN))
		debt *= 3
	debt = round(debt)

	if(terms == "Charity") // we shoulder the L, all mammon here goes to matthios
		user.apply_status_effect(/datum/status_effect/debuff/matthios_debt, debt, user)
		to_chat(user, span_userdanger("You shoulder the burden of resurrection yourself. Matthios records your debt with Him."))
		to_chat(target, span_nicegreen("Warm sanctity wraps around your rekindled soul. Someone else has paid your toll."))
	else if(terms == "Debt") // they shoulder the L, part of the mammon goes to caster
		target.apply_status_effect(/datum/status_effect/debuff/matthios_debt, debt, user)
		to_chat(user, span_nicegreen("You leave the burden where it belongs. Matthios smiles upon your bargain."))
		to_chat(target, span_userdanger("Your soul returns, but it feels as if your Patron demands compensation..?"))

/datum/action/cooldown/spell/miracle/dysanastasis/matthios/announce_revival(mob/living/target)
	target.visible_message(span_astrata("[target] is revived by holy light!"), span_green("I awake from the void."))

/atom/movable/screen/alert/status_effect/debuff/matthios_debt
	name = "Hoarding Compulsion"
	desc = "I need more mammon to tithe my beloved Patron, for I owe them my lyfe! I must hoard more mammon until they are satisfied..."
	icon_state = "pom_regret"

/atom/movable/screen/alert/status_effect/debuff/matthios_debt/examine_ui(mob/user)
	var/list/inspec = list("----------------------")
	inspec += "<br><span class='notice'><b>[name]</b></span>"
	inspec += "<br>[desc]"
	var/mob/living/L = user
	if(L)
		var/datum/status_effect/debuff/matthios_debt/D = L.has_status_effect(/datum/status_effect/debuff/matthios_debt)
		if(D)
			inspec += "<br><span class='boldwarning'>Need... [D.debt_remaining] more mammon...</span>"
	inspec += "<br>----------------------"
	to_chat(user, "[inspec.Join()]")

/datum/status_effect/debuff/matthios_debt
	id = "matthios_debt"
	duration = 60 MINUTES
	tick_interval = 5 SECONDS
	effectedstats = list(STATKEY_WIL = -4, STATKEY_LCK = -2)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/matthios_debt
	var/debt_remaining = 0
	var/total_debt = 0
	var/mob/living/carbon/human/debtor
	var/mob/living/carbon/human/creditor

/datum/status_effect/debuff/matthios_debt/on_creation(mob/living/carbon/human/new_owner, debt_amount, mob/living/carbon/human/source)
	debtor = new_owner
	creditor = source
	debt_remaining = max(0, debt_amount)
	total_debt = debt_remaining
	..()

/datum/status_effect/debuff/matthios_debt/on_apply()
	. = ..()
	if(!ishuman(owner))
		return FALSE
	if(debt_remaining <= 0)
		return FALSE
	to_chat(owner, span_userdanger("You feel a strange compulsion to hoard... I need... [debt_remaining] mammon..."))
	return TRUE

/datum/status_effect/debuff/matthios_debt/tick()
	if(!debtor || QDELETED(debtor))
		qdel(src)
		return
	if(debt_remaining <= 0)
		qdel(src)
		return
	var/paid = remove_debt_mammon(debtor, debt_remaining)
	if(paid <= 0)
		return
	debt_remaining = max(0, debt_remaining - paid)
	if(creditor && !QDELETED(creditor))
		if(creditor != debtor)
			mint_matthios_payment(creditor, paid)
	if(debt_remaining <= 0)
		to_chat(debtor, span_nicegreen("The odd burden of compulsion lifts from your soul. You feel... free? It's a good feeling."))
		qdel(src)

/datum/status_effect/debuff/matthios_debt/proc/mint_matthios_payment(mob/living/carbon/human/H, amount)
	if(!H || amount <= 0)
		return
	if(SStreasury.has_account(H))
		SStreasury.mint(SStreasury.get_account(H), amount, "Meister reports an e3#rr@o#r?!")
		return
	for(var/obj/item/matthios_canister/firstlaw/C in H.contents)
		if(!C || QDELETED(C))
			continue
		C.stored_value += amount
		return
	var/obj/item/matthios_canister/firstlaw/C = new()
	C.stored_value = amount
	H.put_in_hands(C)

/proc/remove_debt_mammon(atom/A, amount) // tightest check i can muster for this
	if(!A || amount <= 0)
		return 0
	var/remaining = amount
	var/list/coins = list()
	collect_coins_recursive(A, coins)
	coins = sortTim(coins, /proc/cmp_coin_value_desc)
	for(var/obj/item/roguecoin/C in coins)
		if(remaining <= 0)
			break
		if(QDELETED(C))
			continue
		var/value_per = C.sellprice
		if(value_per <= 0)
			continue
		var/quantity = C.quantity
		if(quantity <= 0)
			continue
		var/stack_value = value_per * quantity
		if(stack_value <= remaining)
			remaining -= stack_value
			qdel(C)
			continue
		var/coins_to_remove = ceil(remaining / value_per)
		coins_to_remove = min(coins_to_remove, quantity)
		C.set_quantity(quantity - coins_to_remove)
		var/removed_value = coins_to_remove * value_per
		remaining -= removed_value
		if(C.quantity <= 0)
			qdel(C)
	if(remaining > 0 && ishuman(A))
		var/mob/living/carbon/human/H = A
		var/datum/fund/account = SStreasury.get_account(H)
		if(account)
			var/from_bank = min(remaining, account.balance)
			if(from_bank > 0)
				if(SStreasury.burn(account, from_bank, "Meister reports an e3#rr@o#r?!"))
					remaining -= from_bank
	return max(0, amount - remaining)

// GRAGGAR
/datum/action/cooldown/spell/miracle/dysanastasis/graggar
	name = "Blood for Graggar"
	desc = "Place GRAGGAR'S EYES upon a fallen mortal, granting them the chance to fight again... for a price. Their intelligence is drained for some time, or until they slay an orcish challenger from His realm.<br><br>Requires someone living and bleeding nearby, and costs a catalyst: an organ, limb, raw meat or whole corpse (never a player's body, head, brain or heart). Requires a vicious cross or inverted cross."
	background_icon = 'icons/mob/actions/graggarmiracles.dmi'
	button_icon = 'icons/mob/actions/graggarmiracles.dmi'
	required_items = list(/obj/item/clothing/neck/roguetown/psicross)
	accepted_crosses = list(/obj/structure/fluff/psycross/graggar, /obj/structure/fluff/psycross/zizocross)
	cross_hint = "vicious or inverted cross"
	var/needs_catalyst = TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/graggar/gnoll
	desc = "Place GRAGGAR'S EYES upon a fallen mortal, granting them the chance to fight again... for a price.<br><br>Requires someone living and bleeding nearby, and a vicious cross or inverted cross."
	needs_catalyst = FALSE

/datum/action/cooldown/spell/miracle/dysanastasis/graggar/proc/find_catalyst(mob/living/carbon/human/user, mob/living/target)
	for(var/obj/item/I as anything in get_offerings(user, target))
		if(is_raw_meat(I) || ((istype(I, /obj/item/organ) || istype(I, /obj/item/bodypart)) && !is_player_vital(I)))
			return I
	// lets not qdel player corpses lmao
	for(var/mob/living/corpse in range(1, get_turf(target)))
		if(corpse != target && corpse.stat == DEAD && !is_player_body(corpse))
			return corpse

/datum/action/cooldown/spell/miracle/dysanastasis/graggar/proc/is_player_body(mob/living/corpse)
	if(corpse.mind || corpse.ckey)
		return TRUE
	if(iscarbon(corpse))
		var/mob/living/carbon/body = corpse
		return !!body.last_mind
	return FALSE

// parts a player can't be revived without: their head, brain and heart, mostly as a coder courtesy tbh
/datum/action/cooldown/spell/miracle/dysanastasis/graggar/proc/is_player_vital(obj/item/I)
	if(istype(I, /obj/item/organ))
		var/obj/item/organ/organ = I
		return organ.from_player && (organ.slot == ORGAN_SLOT_BRAIN || organ.slot == ORGAN_SLOT_HEART)
	if(istype(I, /obj/item/bodypart/head))
		var/obj/item/bodypart/head/head = I
		return head.from_player || head.brainmob || head.brain?.brainmob
	return FALSE

/datum/action/cooldown/spell/miracle/dysanastasis/graggar/proc/is_raw_meat(obj/item/I)
	if(!istype(I, /obj/item/reagent_containers/food/snacks/rogue/meat))
		return FALSE
	// cooked and preserved cuts are often subtypes of the raw ones i think
	var/static/list/not_raw = list("/fried", "/cooked", "/smoked", "/baked", "/roast", "/seared", "/steamed", "/salami", "/coppiette", "/brothbrique", "_sliced")
	for(var/marker in not_raw)
		if(findtext("[I.type]", marker))
			return FALSE
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/graggar/has_payment(mob/living/carbon/human/user, mob/living/target)
	if(!has_blood_flowing(user, target))
		return FALSE
	if(needs_catalyst && !find_catalyst(user, target))
		to_chat(user, span_warning("I need an organ, limb, raw meat or a soulless corpse as a catalyst."))
		return FALSE
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/graggar/pay_cost(mob/living/carbon/human/user, mob/living/target)
	if(needs_catalyst)
		var/atom/movable/catalyst = find_catalyst(user, target)
		if(isliving(catalyst))
			var/mob/living/corpse = catalyst
			corpse.visible_message(span_danger("[corpse] is torn apart as Graggar takes [corpse.p_their()] flesh!"))
			if(iscarbon(corpse))
				var/mob/living/carbon/body = corpse
				body.gib(safe_gib = TRUE) // drop their gear instead of deleting it
			else
				corpse.gib()
		else
			qdel(catalyst)

/datum/action/cooldown/spell/miracle/dysanastasis/graggar/apply_price(mob/living/carbon/human/user, mob/living/target)
	target.apply_status_effect(/datum/status_effect/debuff/graggar_challenge)

/obj/structure/primal_rift
	name = "primal rift"
	desc = "A jagged tear in reality smelling of blood."
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "graggarportal"
	anchored = TRUE
	density = FALSE
	max_integrity = 600

	/// Who is our cowardice target
	var/mob/living/target
	var/orc_count = 0
	/// Orcs to spawn, let's keep this at one because carbon orcs are wicked.
	var/max_orcs = 1
	/// When has our cowardice target been out of range for too long?
	var/out_of_range_since = 0
	var/lifetime = 15 MINUTES

/obj/structure/primal_rift/Initialize(mapload)
	. = ..()
	spawn_orcs()
	set_light(3, 2, 20, l_color = "#c03030")
	playsound(loc, 'sound/misc/portalopen.ogg', 100, FALSE, pressure_affected = FALSE)
	new /obj/effect/temp_visual/kinetic_blast(get_turf(src))

	// Auto-delete after 15 minutes
	addtimer(CALLBACK(src, PROC_REF(expire)), lifetime)
	START_PROCESSING(SSobj, src)

/obj/structure/primal_rift/process()
	if(!target || QDELETED(target) || target.stat == DEAD)
		return
	var/dist = get_dist(src, target)
	if(dist > 7)
		// First time crossing the line? Log it and warn once.
		if(!out_of_range_since)
			out_of_range_since = world.time
			to_chat(target, span_userdanger("The rift pulses angrily! Return to the challenge immediately or face the consequences!"))
			return

		// Has it been 5 seconds since that first warning?
		if(world.time >= out_of_range_since + 5 SECONDS)
			trigger_consequences()
	else
		// They are back in range. Reset the tracking.
		out_of_range_since = 0

/obj/structure/primal_rift/proc/spawn_orcs()
	var/turf/T = get_turf(src)
	for(var/i in 1 to max_orcs)
		var/mob/living/carbon/human/species/orc/npc/O = new(T)
		O.visible_message(span_danger("[O] step out of the rift, axes drawn!"))
		O.AddComponent(/datum/component/rift_bound, src)
		orc_count++

/datum/component/rift_bound
	var/obj/structure/primal_rift/linked_portal

/datum/component/rift_bound/Initialize(obj/structure/primal_rift/rift)
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE

	linked_portal = rift
	RegisterSignal(parent, COMSIG_LIVING_DEATH, PROC_REF(on_death))

/datum/component/rift_bound/proc/on_death()
	SIGNAL_HANDLER
	if(linked_portal)
		linked_portal.orc_died()
	qdel(src)

/obj/structure/primal_rift/proc/orc_died()
	orc_count--
	if(orc_count <= 0)
		visible_message(span_notice("With its champions defeated, the primal rift collapses."))
		target?.remove_status_effect(/datum/status_effect/debuff/graggar_challenge)
		qdel(src)

/obj/structure/primal_rift/proc/expire()
	visible_message(span_warning("The primal rift destabilizes and vanishes into nothingness."))
	qdel(src)

/obj/structure/primal_rift/proc/trigger_consequences()
	to_chat(target, span_boldannounce("Graggar punishes your cowardice!"))
	var/datum/status_effect/debuff/graggar_challenge/G = target.has_status_effect(/datum/status_effect/debuff/graggar_challenge)
	if(G)
		G.trigger_failure_consequences(target)
		target.remove_status_effect(/datum/status_effect/debuff/graggar_challenge)
	qdel(src)

/obj/structure/primal_rift/Destroy()
	STOP_PROCESSING(SSobj, src)
	return ..()

/atom/movable/screen/alert/status_effect/graggar_challenge
	name = "Blood Debt"
	desc = "Graggar demands blood be spilt in exchange for his mercy! Summon the rift! Prove yourself! Cowardice is not an option!"
	icon_state = "pom_regret"

/datum/status_effect/debuff/graggar_challenge
	id = "graggar_challenge"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/graggar_challenge
	var/creation_time
	var/failure_time = 15 MINUTES

	effectedstats = list(
		STATKEY_INT = -10 // Graggar values brawn over brain
	)

/datum/status_effect/debuff/graggar_challenge/on_apply()
	. = ..()
	creation_time = world.time
	to_chat(owner, span_userdanger("Your mind feels clouded by a primal bloodlust. Graggar demands a challenge! Summon the rift before your time runs out!"))

	// Grant the summoning spell
	owner.mind?.AddSpell(new /datum/action/cooldown/spell/summon_rift)

/datum/status_effect/debuff/graggar_challenge/on_remove()
	// If the duration ran out naturally (didn't get cleared by the rift)
	if(world.time >= (creation_time + failure_time - 5))
		to_chat(owner, span_userdanger("You failed to prove your worth to Graggar!"))
		trigger_failure_consequences(owner)

	// Cleanup the spell if they still have it
	owner.mind?.RemoveSpell(/datum/action/cooldown/spell/summon_rift)
	. = ..()

/datum/status_effect/debuff/graggar_challenge/proc/trigger_failure_consequences(mob/living/carbon/human/H)
	if(!istype(H))
		return

	to_chat(H, span_boldannounce("Your bones snap under the weight of your own cowardice!"))
	playsound(H, 'sound/combat/fracture/fracturedry (1).ogg', 100, TRUE)

	// Apply fractures to arms. I'd break legs too but we have to account for player error. (like summoning the rift whilst you're in the rimboe)
	var/list/limbs = list(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
	for(var/zone in limbs)
		var/obj/item/bodypart/BP = H.get_bodypart(zone)
		if(BP)
			BP.add_wound(/datum/wound/fracture/no_bleed)

// Helper spell
/datum/action/cooldown/spell/summon_rift
	name = "Summon Primal Rift"
	desc = "Challenge the rift-born to clear your blood-debt. Must be cast on a nearby floor. Make sure to kill all foes, Graggar will not tolerate further acts of mercy."
	background_icon = 'icons/mob/actions/graggarmiracles.dmi'
	button_icon = 'icons/mob/actions/graggarmiracles.dmi'
	button_icon_state = "revival"
	click_to_activate = TRUE
	// Let's make it hard to cheese this with a death trap box or something
	cast_range = 2
	primary_resource_type = SPELL_COST_NONE
	charge_required = FALSE
	cooldown_time = 5 SECONDS
	invocation_type = INVOCATION_SHOUT
	invocations = list("GRAGGAR, WITNESS ME!")
	associated_stat = null
	spell_requirements = SPELL_REQUIRES_SAME_Z
	var/summoned = FALSE

/datum/action/cooldown/spell/summon_rift/cast(atom/cast_on)
	. = ..()
	if(summoned)
		to_chat(owner, span_warning("The rift was already summoned!"))
		return FALSE

	var/turf/T = get_turf(cast_on)
	if(!T || T.density)
		to_chat(owner, span_warning("The rift needs solid ground to tear open!"))
		return FALSE

	owner.visible_message(span_warning("[owner] slams their fist into the ground, tearing a crimson hole in reality!"))
	var/obj/structure/primal_rift/R = new(T)
	R.target = owner
	summoned = TRUE
	return TRUE

// BAOTHA
/datum/action/cooldown/spell/miracle/dysanastasis/baotha
	name = "Drive the Thorns Deep"
	desc = "Revives the target as a hollow, endgame addict. Numb and fortuneless until enough drugs or drink have passed through them.<br><br>Costs either seven thorns, or five doses of drugs and a full bottle of Lover's Ruin (the bottle is drained, not consumed). Any cross will do."
	background_icon = 'icons/mob/actions/baothamiracles.dmi'
	button_icon = 'icons/mob/actions/baothamiracles.dmi'
	accepted_crosses = list(/obj/structure/fluff/psycross)

/datum/action/cooldown/spell/miracle/dysanastasis/baotha/proc/find_drugs(list/offerings)
	var/list/drugs = list()
	for(var/obj/item/I as anything in offerings)
		if(is_type_in_list(I, GLOB.baotha_drugs))
			drugs += I
			if(length(drugs) >= BAOTHA_REVIVE_DRUGS)
				break
	return drugs

/datum/action/cooldown/spell/miracle/dysanastasis/baotha/proc/find_bottle(list/offerings)
	for(var/obj/item/reagent_containers/glass/bottle/bottle in offerings)
		if(bottle.reagents?.get_reagent_amount(/datum/reagent/consumable/ethanol/loversruin) >= BAOTHA_REVIVE_BOTTLE_VOLUME)
			return bottle

// returns the thorns to consume, or an empty list if there aren't enough
/datum/action/cooldown/spell/miracle/dysanastasis/baotha/proc/find_thorns(list/offerings)
	var/list/thorns = list()
	for(var/obj/item/natural/thorn/thorn in offerings)
		thorns += thorn
		if(length(thorns) >= BAOTHA_REVIVE_THORNS)
			return thorns
	return list()

/datum/action/cooldown/spell/miracle/dysanastasis/baotha/has_payment(mob/living/carbon/human/user, mob/living/target)
	var/list/offerings = get_offerings(user, target)
	if(length(find_thorns(offerings)))
		return TRUE
	if(length(find_drugs(offerings)) >= BAOTHA_REVIVE_DRUGS && find_bottle(offerings))
		return TRUE
	to_chat(user, span_warning("I need [BAOTHA_REVIVE_THORNS] thorns, or [BAOTHA_REVIVE_DRUGS] doses of drugs and a full bottle of Lover's Ruin."))
	return FALSE

/datum/action/cooldown/spell/miracle/dysanastasis/baotha/pay_cost(mob/living/carbon/human/user, mob/living/target)
	var/list/offerings = get_offerings(user, target)
	// thorns are the cheaper offering, so they go first
	var/list/thorns = find_thorns(offerings)
	if(length(thorns))
		for(var/obj/item/thorn as anything in thorns)
			qdel(thorn)
		return
	var/obj/item/reagent_containers/glass/bottle/bottle = find_bottle(offerings)
	bottle.reagents.remove_reagent(/datum/reagent/consumable/ethanol/loversruin, BAOTHA_REVIVE_BOTTLE_VOLUME)
	bottle.update_icon()
	for(var/obj/item/drug as anything in find_drugs(offerings))
		qdel(drug)

/datum/action/cooldown/spell/miracle/dysanastasis/baotha/apply_price(mob/living/carbon/human/user, mob/living/target)
	target.apply_status_effect(/datum/status_effect/debuff/baotha_addiction)

#define BAOTHA_FIX_REDUCTION (3 MINUTES)
#define BAOTHA_FIX_COOLDOWN (1 MINUTES)
#define BAOTHA_DRUNKENNESS 100
#define BAOTHA_TRAIT_SOURCE "baotha_addiction"

/datum/status_effect/debuff/baotha_addiction
	id = "baotha_addiction"
	duration = 15 MINUTES
	tick_interval = 1 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/baotha_addiction
	effectedstats = list(
		STATKEY_WIL = -20, // this will FUUUUUCK you
		STATKEY_LCK = -5,
	)
	var/next_fix = 0
	var/message_cooldown = 2 MINUTES
	var/next_message = 0
	var/list/regret_msgs = list(
		span_italics("The face of someone you failed drifts through your vision, their expression frozen in disappointment."),
		span_warning("A sudden, cold weight settles in your chest as you remember a door you should never have opened."),
		span_userdanger("The air tastes like copper and old dust. You can almost hear the screams from that day again."),
		span_italics("You feel a phantom touch on your shoulder... A hand that belonged to someone, long since gone."),
		span_warning("A memory of a choice made in haste burns in your mind like a hot coal."),
		span_italics("A voice that sounds like a dying fire whispers... You don't understand it.")
	)

/datum/status_effect/debuff/baotha_addiction/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_NOMOOD, BAOTHA_TRAIT_SOURCE)
	ADD_TRAIT(owner, TRAIT_NOPAIN, BAOTHA_TRAIT_SOURCE)
	ADD_TRAIT(owner, TRAIT_CRACKHEAD, BAOTHA_TRAIT_SOURCE)
	if(iscarbon(owner))
		var/mob/living/carbon/C = owner
		C.drunkenness = BAOTHA_DRUNKENNESS
	next_message = world.time + message_cooldown
	to_chat(owner, span_userdanger("Nothing matters. Nothing ever did. There is only the next dose."))

/datum/status_effect/debuff/baotha_addiction/tick()
	var/mob/living/carbon/human/H = owner
	if(!istype(H) || H.stat == DEAD)
		return
	H.drunkenness = BAOTHA_DRUNKENNESS
	if(H.stat != CONSCIOUS)
		return

	if(world.time >= next_message)
		to_chat(H, pick(regret_msgs))
		next_message = world.time + message_cooldown

	var/snorted = snort_held_drugs(H)
	var/drank = locate(/datum/reagent/consumable/ethanol) in H.reagents?.reagent_list
	if(!snorted && !drank)
		return
	H.reagents?.clear_reagents()
	if(world.time < next_fix)
		return
	next_fix = world.time + BAOTHA_FIX_COOLDOWN
	duration -= BAOTHA_FIX_REDUCTION
	to_chat(H, span_nicegreen("It burns through you and leaves nothing behind. The hunger loosens its grip, a little."))

/datum/status_effect/debuff/baotha_addiction/proc/snort_held_drugs(mob/living/carbon/human/H)
	. = FALSE
	for(var/obj/item/I in H.held_items)
		if(!is_type_in_list(I, GLOB.baotha_drugs))
			continue
		H.visible_message(span_warning("[H] snorts [I] in a sudden burst of mania!"), span_userdanger("I can't stop myself. I NEED IT!"))
		playsound(H, 'sound/items/sniff.ogg', 100, FALSE)
		record_round_statistic(STATS_DRUGS_SNORTED)
		SEND_SIGNAL(H, COMSIG_DRUG_SNIFFED, H)
		qdel(I)
		. = TRUE

/datum/status_effect/debuff/baotha_addiction/on_remove()
	REMOVE_TRAIT(owner, TRAIT_NOMOOD, BAOTHA_TRAIT_SOURCE)
	REMOVE_TRAIT(owner, TRAIT_NOPAIN, BAOTHA_TRAIT_SOURCE)
	REMOVE_TRAIT(owner, TRAIT_CRACKHEAD, BAOTHA_TRAIT_SOURCE)
	if(iscarbon(owner))
		var/mob/living/carbon/C = owner
		C.drunkenness = 0
		C.remove_status_effect(/datum/status_effect/buff/drunk)
		C.remove_stress(/datum/stressevent/drunk)
	to_chat(owner, span_nicegreen("The fog lifts. You can feel things again."))
	. = ..()

/atom/movable/screen/alert/status_effect/baotha_addiction
	name = "Addiction of Nihil"
	desc = "Numbness and nothing... Am I not alive yet? I need to feel something... anything. Drugs or drink may be the only way through."

#undef BAOTHA_FIX_REDUCTION
#undef BAOTHA_FIX_COOLDOWN
#undef BAOTHA_DRUNKENNESS
#undef BAOTHA_TRAIT_SOURCE

// ZIZO
/datum/action/cooldown/spell/miracle/dysanastasis/zizo
	name = "Hollow Rebirth"
	desc = "Revive a fallen subject while siphoning their potential. You gain their strength, whilst they gain a second chance as a starving, half-dead thing. Eating speeds their regrowth. If they die, you lose the stolen strength. A rotting body is instead raised as a deadite, with no tithe and no debuffs. Whoever you raise can never attack you.<br><br>Requires someone living and bleeding nearby, and costs one of: a Lux (pure or not), six full heartblood vials, or two full bundles of bones. Requires an inverted cross or Psydonic crucifix."
	background_icon = 'icons/mob/actions/zizomiracles.dmi'
	button_icon = 'icons/mob/actions/zizomiracles.dmi'
	required_items = list(/obj/item/clothing/neck/roguetown/psicross)
	accepted_crosses = list(/obj/structure/fluff/psycross/zizocross, /obj/structure/fluff/psycross/psycrucifix)
	cross_hint = "inverted cross or Psydonic crucifix"

// returns the items to consume, or an empty list if the caster can't pay.
/datum/action/cooldown/spell/miracle/dysanastasis/zizo/proc/find_material(mob/living/carbon/human/user, mob/living/target)
	var/list/vials = list()
	var/list/bundles = list()
	var/obj/item/pure_lux
	for(var/obj/item/I as anything in get_offerings(user, target))
		// any lux will do, so spend a lesser one before a pure one
		if(istype(I, /obj/item/reagent_containers/lux_impure) || istype(I, /obj/item/reagent_containers/lux_moss))
			return list(I)
		if(istype(I, /obj/item/reagent_containers/lux))
			pure_lux = I
		else if(istype(I, /obj/item/heart_blood_vial/filled))
			if(length(vials) < ZIZO_REVIVE_HEARTBLOOD_VIALS)
				vials += I
		else if(istype(I, /obj/item/natural/bundle/bone))
			var/obj/item/natural/bundle/bone/bones = I
			if(bones.amount >= bones.maxamount && length(bundles) < ZIZO_REVIVE_BONE_BUNDLES)
				bundles += bones
	if(pure_lux)
		return list(pure_lux)
	if(length(vials) >= ZIZO_REVIVE_HEARTBLOOD_VIALS)
		return vials
	if(length(bundles) >= ZIZO_REVIVE_BONE_BUNDLES)
		return bundles
	return list()

/datum/action/cooldown/spell/miracle/dysanastasis/zizo/has_payment(mob/living/carbon/human/user, mob/living/target)
	if(!has_blood_flowing(user, target))
		return FALSE
	if(!length(find_material(user, target)))
		to_chat(user, span_warning("I need a Lux, [ZIZO_REVIVE_HEARTBLOOD_VIALS] full heartblood vials, or [ZIZO_REVIVE_BONE_BUNDLES] full bundles of bones."))
		return FALSE
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/zizo/pay_cost(mob/living/carbon/human/user, mob/living/target)
	for(var/obj/item/material as anything in find_material(user, target))
		qdel(material)

// rotting bodies are only reanimated: no sickness, no tithe, no regrowth. Everyone raised by Zizo is bound to the caster for as long as 5 minutes go, after 5 minutes they die again
/datum/action/cooldown/spell/miracle/dysanastasis/zizo/attempt_revive(mob/living/carbon/human/target)
	var/mob/living/carbon/human/user = owner
	if(!target.has_status_effect(/datum/status_effect/debuff/rotted_zombie))
		. = ..()
		if(.)
			target.apply_status_effect(/datum/status_effect/buff/zizo_bond, user)
		return

	// Every refusal has to happen before the cost is paid.
	if(!meets_requirements(user, target) || !can_raise(user, target))
		return FALSE
	if(!target.revive_check(user, allow_rot = TRUE))
		return FALSE
	// The prompt sleeps, so anything may have changed while we waited.
	if(QDELETED(user) || QDELETED(target) || user.incapacitated() || !user.Adjacent(target) || target.stat != DEAD)
		return FALSE
	if(!meets_requirements(user, target) || !can_raise(user, target))
		return FALSE

	target.grab_ghost(force = TRUE)
	var/datum/antagonist/zombie/deadite = target.mind.has_antag_datum(/datum/antagonist/zombie)
	if(!deadite)
		target.zombie_check_can_convert()
		deadite = target.mind.has_antag_datum(/datum/antagonist/zombie)
	if(!deadite)
		to_chat(user, span_warning("Nothing happens."))
		return FALSE

	pay_cost(user, target)
	target.blood_volume = BLOOD_VOLUME_NORMAL
	target.setOxyLoss(0, updating_health = FALSE, forced = TRUE)
	target.setToxLoss(0, updating_health = FALSE, forced = TRUE)
	target.adjustBruteLoss(-INFINITY, updating_health = FALSE, forced = TRUE)
	target.adjustFireLoss(-INFINITY, updating_health = FALSE, forced = TRUE)
	target.heal_wounds(INFINITY)
	target.apply_status_effect(/datum/status_effect/buff/zizo_bond, user)
	target.visible_message(span_danger("[target]'s rotting body jerks as [user] drags it back into unlyfe!"))
	// Turning into a deadite takes a few seconds, don't hold up the cast for it.
	INVOKE_ASYNC(deadite, TYPE_PROC_REF(/datum/antagonist/zombie, wake_zombie), TRUE)
	return TRUE

// whether a rotting body can become a deadite at all.
/datum/action/cooldown/spell/miracle/dysanastasis/zizo/proc/can_raise(mob/living/carbon/human/user, mob/living/carbon/human/target)
	var/datum/mind/target_mind = target.mind
	if(!target_mind || HAS_TRAIT(target, TRAIT_ZOMBIE_IMMUNE) || HAS_TRAIT(target, TRAIT_DNR))
		to_chat(user, span_warning("This rot will not resonate with your attempts. They can not be risen as is."))
		return FALSE
	for(var/antag_type in list(/datum/antagonist/vampire, /datum/antagonist/werewolf, /datum/antagonist/skeleton, /datum/antagonist/gnoll, /datum/antagonist/hag))
		if(target_mind.has_antag_datum(antag_type))
			to_chat(user, span_warning("This rot will not resonate with your attempts. They can not be risen as is."))
			return FALSE
	var/datum/antagonist/zombie/deadite = target_mind.has_antag_datum(/datum/antagonist/zombie)
	if(deadite?.has_turned)
		to_chat(user, span_warning("They have already walked as a deadite. Their rot can not be raised again."))
		return FALSE
	var/turf/T = get_turf(target)
	if(istype(target.loc, /obj/structure/closet/dirthole) || istype(target.loc, /obj/structure/closet/crate/coffin) || (locate(/obj/structure/bed/rogue/sanctuary/pestra) in T))
		to_chat(user, span_warning("Something holds them to their rest. Move the body elsewhere."))
		return FALSE
	return TRUE

/datum/action/cooldown/spell/miracle/dysanastasis/zizo/apply_price(mob/living/carbon/human/user, mob/living/target)
	var/list/stat_pool = list(STATKEY_STR, STATKEY_SPD, STATKEY_CON, STATKEY_WIL, STATKEY_INT, STATKEY_PER, STATKEY_LCK)
	var/list/tithe = list()
	for(var/S in stat_pool)
		tithe[S] = 0
	// Distribute 7 points - max 2 per stat
	var/budget = 7
	while(budget > 0 && length(stat_pool))
		var/picked = pick(stat_pool)
		tithe[picked]++
		budget--
		if(tithe[picked] >= 2)
			stat_pool -= picked

	user.apply_status_effect(/datum/status_effect/buff/zizo_tithe, tithe, target)
	target.apply_status_effect(/datum/status_effect/debuff/zizo_drain, tithe)

	if(target.has_status_effect(/datum/status_effect/debuff/zizo_temp_undeath) && HAS_TRAIT(target, TRAIT_SILVER_BLESSED))
		playsound(user, 'sound/misc/smelter_sound.ogg', 50, FALSE)
		to_chat(target, span_userdanger("Your fading Lux collapses inward far too soon. Flesh sloughs from bone as undeath tightens its grip upon you."))
		target.apply_status_effect(/datum/status_effect/debuff/devitalised)
	else
		target.apply_status_effect(/datum/status_effect/debuff/zizo_temp_undeath)
		to_chat(target, span_userdanger("You feel your rekindled Lux torn from within, leaving you hollowed as undeath threatens to gnaw at your fading soul."))

	to_chat(user, span_nicegreen("You wrench the victim's rekindled Lux into yourself, leaving them hollowed and starving for life."))

/atom/movable/screen/alert/status_effect/debuff/zizo_temp_undeath
	name = "Embrace of Zizo"
	desc = "You feel your very essence struggling against the hold of Undeath... Your mind is beseeched by dark, evil thoughts, and all you feel is hunger..."

/datum/status_effect/debuff/zizo_temp_undeath
	id = "zizo_temp_undeath"
	duration = 15 MINUTES
	tick_interval = 1 MINUTES // every minute, starve, if you manage to fill your belly, duration is reduced by 5 minutes
	alert_type = /atom/movable/screen/alert/status_effect/debuff/zizo_temp_undeath
	// Food eaten towards the next chunk of regrowth.
	var/regrowth = 0

/datum/status_effect/debuff/zizo_temp_undeath/on_creation()
	. = ..()
	to_chat(owner, span_warning("Hungry... Hungry... HUNGRY. I AM STARVING. I NEED TO EAT. I NEED TO EAT!"))
	ADD_TRAIT(owner, TRAIT_ROTMAN, "zizo_temp_undeath")
	ADD_TRAIT(owner, TRAIT_NASTY_EATER, "zizo_temp_undeath")
	ADD_TRAIT(owner, TRAIT_STRONGBITE, "zizo_temp_undeath")
	to_chat(owner, span_necrosis("My limbs... I am rotten under my skin. Anything can remove them-- Anything can reattach them...?"))
	ADD_TRAIT(owner, TRAIT_EASYDISMEMBER, "zizo_temp_undeath")
	ADD_TRAIT(owner, TRAIT_LIMBATTACHMENT, "zizo_temp_undeath")
	ADD_TRAIT(owner, TRAIT_SILVER_WEAK, "zizo_temp_undeath")
	ADD_TRAIT(owner, TRAIT_DEATHLESS, "zizo_temp_undeath")
	ADD_TRAIT(owner, TRAIT_ZOMBIE_IMMUNE, "zizo_temp_undeath")
	to_chat(owner, span_boldred("THIS WORLD IS WRONG. EVERYTHING IS WRONG. WE LIVE IN A CORPSE. THE DECAYING CORPSE OF A DEAD GOD!"))
	ADD_TRAIT(owner, TRAIT_PSYCHOSIS, "zizo_temp_undeath")
	ADD_TRAIT(owner, TRAIT_NOMOOD, "zizo_temp_undeath")
	owner.nutrition = 0 // only food eaten from here on counts

/datum/status_effect/debuff/zizo_temp_undeath/tick()
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return
	if(H.stat == DEAD)
		return
	var/very_hongry = pick("HUNGRY...", "Hungry...", "Hungry! Hungry!",	"I NEED TO EAT!", "I'm STARVING!!", "Need to eat... anything... I'll eat anything. I'm so hungry.")
	regrowth += H.nutrition
	H.nutrition = 0
	var/recovered = FALSE
	while(regrowth >= NUTRITION_LEVEL_FED)
		regrowth -= NUTRITION_LEVEL_FED
		recovered = TRUE
		duration -= 5 MINUTES
		var/datum/status_effect/drain = H.has_status_effect(/datum/status_effect/debuff/zizo_drain)
		if(drain)
			drain.duration -= 5 MINUTES
	if(recovered)
		to_chat(H, span_green("My flesh knits itself back together. I am recovering faster..."))

	to_chat(H, span_warning(very_hongry))

/datum/status_effect/debuff/zizo_temp_undeath/on_remove()
	. = ..()
	to_chat(owner, span_boldgreen("...You feel the corroded part of your Lux finally recover, giving you some well-deserved clarity back. What the hell was that?"))
	REMOVE_TRAIT(owner, TRAIT_ROTMAN, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_NASTY_EATER, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_STRONGBITE, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_EASYDISMEMBER, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_LIMBATTACHMENT, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_SILVER_WEAK, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_DEATHLESS, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_ZOMBIE_IMMUNE, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_PSYCHOSIS, "zizo_temp_undeath")
	REMOVE_TRAIT(owner, TRAIT_NOMOOD, "zizo_temp_undeath")

/atom/movable/screen/alert/status_effect/debuff/zizo_drain
	name = "Syphoned Lux"
	desc = "Half of your very rekindled Lux has been syphoned away and the leftovers profaned..."

/atom/movable/screen/alert/status_effect/buff/zizo_tithe
	name = "Lux Syphon"
	desc = "You are invigorated with the rekindled Lux of another. A thousand more, and perhaps you will reach Her first step to Ascension."

// THE BOON - Caster
/datum/status_effect/buff/zizo_tithe
	id = "zizo_tithe"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/zizo_tithe
	var/mob/living/carbon/human/victim

/datum/status_effect/buff/zizo_tithe/on_creation(mob/living/new_owner, list/distribution, mob/living/carbon/human/H)
	for(var/S in distribution)
		effectedstats[S] = distribution[S]
	victim = H
	RegisterSignal(victim, COMSIG_LIVING_DEATH, PROC_REF(cancel_early))
	return ..()

/datum/status_effect/buff/zizo_tithe/on_remove()
	if(victim)
		UnregisterSignal(victim, COMSIG_LIVING_DEATH)
	. = ..()

/datum/status_effect/buff/zizo_tithe/proc/cancel_early()
	SIGNAL_HANDLER

	var/mob/living/carbon/human/caster = owner
	var/mob/living/carbon/human/target = victim

	if(caster)
		caster.remove_status_effect(/datum/status_effect/buff/zizo_tithe)

	if(target)
		target.remove_status_effect(/datum/status_effect/debuff/zizo_drain)
		target.remove_status_effect(/datum/status_effect/debuff/zizo_temp_undeath)

// THE DRAIN - Victim
/datum/status_effect/debuff/zizo_drain
	id = "zizo_drain"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/debuff/zizo_drain

/datum/status_effect/debuff/zizo_drain/on_creation(mob/living/new_owner, list/distribution)
	for(var/S in distribution)
		effectedstats[S] = -distribution[S]
	return ..()

// TRUE if this mob was raised by the target and is therefore unable to attack them.
/mob/living/proc/is_sworn_to(mob/target)
	var/datum/status_effect/buff/zizo_bond/bond = has_status_effect(/datum/status_effect/buff/zizo_bond)
	return bond && bond.master == target

/atom/movable/screen/alert/status_effect/buff/zizo_bond
	name = "Bond of Unlyfe"
	desc = "The one who dragged me back holds my strings. I cannot bring myself to harm them."
	icon_state = "buff"

/// Sits on the resurrected, and listens on the resurrector for anything they throw at them.
/datum/status_effect/buff/zizo_bond
	id = "zizo_bond"
	duration = -1
	status_type = STATUS_EFFECT_REPLACE
	needs_processing = FALSE
	alert_type = /atom/movable/screen/alert/status_effect/buff/zizo_bond
	var/mob/living/master

/datum/status_effect/buff/zizo_bond/on_creation(mob/living/new_owner, mob/living/new_master)
	master = new_master
	return ..()

/datum/status_effect/buff/zizo_bond/on_apply()
	. = ..()
	if(!master || master == owner)
		return FALSE
	RegisterSignal(master, COMSIG_MOB_ITEM_BEING_ATTACKED, PROC_REF(block_item))
	RegisterSignal(master, COMSIG_MOB_ATTACKED_BY_HAND, PROC_REF(block_hand))
	RegisterSignal(master, COMSIG_MOB_ATTACKED_BY_BITE, PROC_REF(block_bite))
	RegisterSignal(master, COMSIG_LIVING_IMPACT_ZONE, PROC_REF(block_throw))
	RegisterSignal(master, COMSIG_ATOM_BULLET_ACT, PROC_REF(block_projectile))

/datum/status_effect/buff/zizo_bond/on_remove()
	if(master)
		UnregisterSignal(master, list(COMSIG_MOB_ITEM_BEING_ATTACKED, COMSIG_MOB_ATTACKED_BY_HAND, COMSIG_MOB_ATTACKED_BY_BITE, COMSIG_LIVING_IMPACT_ZONE, COMSIG_ATOM_BULLET_ACT))
		master = null
	return ..()

/datum/status_effect/buff/zizo_bond/proc/refuse()
	to_chat(owner, span_warning("My body refuses. I cannot harm the one who raised me!"))

/datum/status_effect/buff/zizo_bond/proc/block_item(datum/source, mob/target, mob/user, obj/item/weapon)
	SIGNAL_HANDLER
	if(user != owner || !weapon?.force)
		return
	refuse()
	return COMPONENT_ITEM_NO_ATTACK

/datum/status_effect/buff/zizo_bond/proc/block_hand(datum/source, mob/living/user)
	SIGNAL_HANDLER
	if(user != owner || user.used_intent?.type == INTENT_HELP)
		return
	refuse()
	return COMPONENT_HAND_NO_ATTACK

/datum/status_effect/buff/zizo_bond/proc/block_bite(datum/source, mob/living/user)
	SIGNAL_HANDLER
	if(user != owner)
		return
	refuse()
	return COMPONENT_HAND_NO_ATTACK

/datum/status_effect/buff/zizo_bond/proc/block_throw(datum/source, obj/item/thrown_item)
	SIGNAL_HANDLER
	if(thrown_item?.thrownby != owner)
		return
	refuse()
	return COMPONENT_CANCEL_THROW

/datum/status_effect/buff/zizo_bond/proc/block_projectile(datum/source, obj/projectile/P)
	SIGNAL_HANDLER
	if(P?.firer != owner || !P.damage)
		return
	refuse()
	return COMPONENT_ATOM_BLOCK_BULLET

#undef MATTHIOS_DEBT_MIN
#undef MATTHIOS_DEBT_MAX
#undef BAOTHA_REVIVE_DRUGS
#undef BAOTHA_REVIVE_BOTTLE_VOLUME
#undef BAOTHA_REVIVE_THORNS
#undef ZIZO_REVIVE_BONE_BUNDLES
#undef ZIZO_REVIVE_HEARTBLOOD_VIALS
