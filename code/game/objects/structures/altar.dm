GLOBAL_DATUM_INIT(church_favor, /datum/church_favor, new)
GLOBAL_DATUM_INIT(church_election, /datum/church_election, new)
GLOBAL_LIST_EMPTY(church_altars)

#define ALTAR_FAVOR_VALUE_PER_MINUTE 100
#define ALTAR_MINIMUM_OFFERING_VALUE 30
#define TRAIT_ALTAR_DONATED "altar_donated"
#define VICAR_ELECTION_DURATION (15 MINUTES)

/datum/church_favor
	var/favor = 0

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

/datum/church_favor/proc/settle_altars()
	for(var/obj/structure/altar/altar as anything in GLOB.church_altars)
		altar.accrue_favor(world.time)

/// Spend favor only when the church can afford it. Returns whether the transaction succeeded.
/datum/church_favor/proc/spend(amount)
	if(!isnum(amount) || amount < 0 || amount > favor)
		return FALSE
	favor -= amount
	return TRUE

/datum/church_election
	var/list/candidates = list()
	var/election_ends
	var/list/votes = list()
	var/datum/mind/vicar
	var/mob/living/carbon/human/vicar_body
	var/list/granted_verbs = list()
	var/list/granted_spells = list()

/datum/church_election/proc/living_bishop()
	for(var/mob/living/carbon/human/bishop in GLOB.human_list)
		if(bishop.job == "Bishop" && bishop.mind && bishop.stat != DEAD && !QDELETED(bishop))
			return bishop
	return null

/datum/church_election/proc/eligible(mob/user)
	return ishuman(user) && user.mind && user.stat != DEAD && (user.job in list("Templar", "Acolyte", "Martyr"))
	//Only core church roles can stand for Vicar.
	//Keeper, Sexton, and Painter cannot and should not be able to participate in elections.

/datum/church_election/proc/is_vicar(mob/user)
	return eligible(user) && vicar && user == vicar_body && user.mind == vicar && vicar.current == user && !living_bishop()

/datum/church_election/proc/start(mob/living/carbon/human/user)
	update_state()
	if(!eligible(user) || living_bishop() || vicar || (user.mind in candidates))
		to_chat(user, span_warning("You cannot become Vicar now."))
		return FALSE
	var/starting_election = !length(candidates)
	candidates += user.mind
	if(starting_election)
		election_ends = world.time + VICAR_ELECTION_DURATION
		votes = list()
		START_PROCESSING(SSobj, src)
		for(var/mob/living/carbon/human/church_member in GLOB.human_list)
			if(church_member.client && eligible(church_member))
				to_chat(church_member, span_honeyyellow("The bishop is absent. An election for the Vicar has begun. Vote at the church altar within 15 minutes."))
	return TRUE

/datum/church_election/proc/cast_vote(mob/user, datum/mind/choice)
	update_state()
	if(!length(candidates) || !eligible(user) || !(choice in candidates))
		to_chat(user, span_warning("You cannot vote in this election."))
		return FALSE
	votes[user.mind] = choice
	to_chat(user, span_notice("Your vote has been recorded."))
	return TRUE

/datum/church_election/process()
	update_state()
	if(length(candidates) || vicar)
		return
	STOP_PROCESSING(SSobj, src)

/datum/church_election/proc/update_state()
	if(living_bishop())
		if(length(candidates))
			cancel_election()
		if(vicar)
			remove_vicar()
		return
	for(var/datum/mind/candidate as anything in candidates.Copy())
		if(QDELETED(candidate) || !eligible(candidate.current))
			candidates -= candidate
			for(var/datum/mind/voter as anything in votes.Copy())
				if(votes[voter] == candidate)
					votes -= voter
	if(election_ends && !length(candidates))
		cancel_election()
	if(vicar && (!eligible(vicar.current) || vicar.current != vicar_body || vicar_body.mind != vicar))
		remove_vicar()
	if(length(candidates) && world.time >= election_ends)
		finish_election()

/datum/church_election/proc/cancel_election()
	candidates = list()
	election_ends = null
	votes = list()
	for(var/mob/living/carbon/human/church_member in GLOB.human_list)
		if(church_member.client && eligible(church_member))
			to_chat(church_member, span_honeyyellow("The Vicar election has been cancelled."))

/datum/church_election/proc/finish_election()
	if(!length(candidates) || world.time < election_ends)
		return
	var/list/leaders = list()
	var/highest_votes = -1
	for(var/datum/mind/candidate as anything in candidates)
		var/candidate_votes = 0
		for(var/datum/mind/voter as anything in votes)
			if(votes[voter] == candidate)
				candidate_votes++
		if(candidate_votes > highest_votes)
			highest_votes = candidate_votes
			leaders = list(candidate)
		else if(candidate_votes == highest_votes)
			leaders += candidate
	var/datum/mind/winner = pick(leaders)
	candidates = list()
	election_ends = null
	votes = list()
	appoint_vicar(winner)

/datum/church_election/proc/appoint_vicar(datum/mind/winner)
	vicar = winner
	vicar_body = winner.current
	var/static/list/vicar_verbs = list(
		/mob/living/carbon/human/proc/coronate_lord,
		/mob/living/carbon/human/proc/churchannouncement,
		/mob/living/carbon/human/proc/churchexcommunicate,
		/mob/living/carbon/human/proc/churchpriestcurse,
		/mob/living/carbon/human/proc/churcheapostasy,
		/mob/living/carbon/human/proc/completesermon,
	)
	granted_verbs = list()
	for(var/verb_path in vicar_verbs)
		if(!(verb_path in vicar_body.verbs))
			granted_verbs += verb_path
	add_verb(vicar_body, granted_verbs)
	GLOB.church_devotion.grant_shepherd_verb(vicar_body)
	granted_spells = list()
	for(var/spell_type in list(/obj/effect/proc_holder/spell/self/convertrole/templar/vicar, /obj/effect/proc_holder/spell/self/convertrole/monk/vicar))
		var/obj/effect/proc_holder/spell/spell = new spell_type
		winner.AddSpell(spell)
		if(!QDELETED(spell) && (spell in winner.spell_list))
			granted_spells += spell
	priority_announce(
		"By the grace and providence of the Ten, [vicar_body.real_name] has been appointed as Vicar to oversee the affairs of the Church in the Bishop's absence. May they serve dutifully as a guiding hand to the faithful and uphold the teachings of the Holy See.",
		"The Church Announces",
		'sound/misc/bell.ogg',
	)

/datum/church_election/proc/remove_vicar()
	if(vicar_body && !QDELETED(vicar_body))
		remove_verb(vicar_body, granted_verbs)
		to_chat(vicar_body, span_honeyyellow("Your authority as Vicar has ended."))
	if(vicar && !QDELETED(vicar))
		for(var/obj/effect/proc_holder/spell/spell as anything in granted_spells)
			if(!QDELETED(spell) && (spell in vicar.spell_list))
				vicar.RemoveSpell(spell)
	vicar = null
	vicar_body = null
	granted_verbs = list()
	granted_spells = list()

/proc/has_church_head_authority(mob/user)
	return user && (user.job == "Bishop" || GLOB.church_election.is_vicar(user))

/proc/check_church_verb_authority(mob/user, verb_path)
	if(!(verb_path in user.verbs) || (GLOB.church_election.vicar_body == user && !GLOB.church_election.is_vicar(user)))
		to_chat(user, span_warning("You no longer have authority to do this."))
		return FALSE
	return TRUE

/datum/stressevent/took_altar_offering
	timer = 20 MINUTES
	stressadd = 10
	desc = span_boldred("I have stolen from the Ten's altar! The gods frown upon me.")

/obj/structure/altar
	name = "The Divine Altar of The Ten"
	icon = 'icons/obj/sacrifice_altar.dmi'
	desc = "An altar dedicated to the Ten, upon which the faithful may lay offerings of trinkets and items of value. Such gifts are gathered in reverence of the Gods, their generosity a testament to one's devotion and a prayer for divine favor."
	icon_state = "altar"
	anchored = TRUE
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF
	pixel_x = -32
	pixel_y = -32
	var/list/offering_values = list()
	var/list/offering_icons = list()
	var/list/offering_sprites = list()
	var/list/sorted_offerings = list()
	var/list/offering_rates = list()
	var/total_favor_per_minute = 0
	var/total_offering_value = 0
	var/last_favor_update

/obj/structure/altar/Initialize(mapload)
	. = ..()
	last_favor_update = world.time
	GLOB.church_altars += src
	update_devotion_icon()

/obj/structure/altar/Destroy()
	accrue_favor(world.time)
	GLOB.church_altars -= src
	STOP_PROCESSING(SSobj, src)
	var/turf/destination = get_turf(src)
	if(destination)
		for(var/obj/item/offering as anything in offering_values.Copy())
			offering.forceMove(destination)
	return ..()

/obj/structure/altar/process()
	accrue_favor(world.time)

/// Settle the elapsed time before changing the offerings, so partial intervals count.
/obj/structure/altar/proc/accrue_favor(now)
	var/elapsed = max(0, now - last_favor_update)
	last_favor_update = now
	if(!total_offering_value || !elapsed)
		return
	GLOB.church_favor.earn(total_favor_per_minute * elapsed / (1 MINUTES))

/obj/structure/altar/proc/update_devotion_icon()
	switch(GLOB.church_devotion.selected_path?.id)
		if("undivided")
			icon_state = "altar_undivided"
		if("fragmented")
			icon_state = "altar_fragmented"
		else
			icon_state = initial(icon_state)
	update_icon()

/obj/structure/altar/proc/celebrate_devotion(mob/user)
	for(var/obj/structure/altar/altar as anything in GLOB.church_altars)
		altar.update_devotion_icon()
	playsound(src, 'sound/magic/holyshield.ogg', 100, TRUE)
	for(var/mob/living/carbon/witness in viewers(src))
		to_chat(witness, span_danger("[src] emits a blinding light!"))
		log_combat(user, witness, "flashed(AOE)", src)
		if(witness.flash_act())
			witness.confused += min(5, 5 - witness.confused)

/obj/structure/altar/proc/offering_favor_per_minute(value)
	return floor(value / (ALTAR_FAVOR_VALUE_PER_MINUTE / 10)) / 10

/// Rank each item type by value so its most valuable copy gets the full rate.
/obj/structure/altar/proc/update_offering_rates()
	sorted_offerings = sortTim(offering_values.Copy(), GLOBAL_PROC_REF(cmp_numeric_dsc), associative = TRUE)
	offering_rates = list()
	total_favor_per_minute = 0
	var/list/type_multipliers = list()
	for(var/obj/item/offering as anything in sorted_offerings)
		var/multiplier = type_multipliers[offering.type]
		if(isnull(multiplier))
			multiplier = 1
		var/rate = offering_favor_per_minute(offering_values[offering]) * multiplier
		offering_rates[offering] = rate
		total_favor_per_minute += rate
		type_multipliers[offering.type] = multiplier / 2

/obj/structure/altar/update_overlays()
	. = ..()
	var/static/list/slot_x = list(50, 65, 80)
	var/slot = 0
	for(var/obj/item/offering as anything in sorted_offerings)
		if(istype(offering, /obj/item/rogueweapon))
			continue
		if(slot >= length(slot_x))
			break
		slot++
		var/mutable_appearance/preview = mutable_appearance(offering_sprites[offering])
		preview.pixel_x = slot_x[slot]
		preview.pixel_y = 25
		. += preview

/obj/structure/altar/Exited(atom/movable/gone, atom/newloc)
	. = ..()
	if(!(gone in offering_values))
		return
	accrue_favor(world.time)
	total_offering_value -= offering_values[gone]
	offering_values -= gone
	offering_icons -= gone
	offering_sprites -= gone
	update_offering_rates()
	update_icon()
	SStgui.update_uis(src)
	if(!length(offering_values))
		STOP_PROCESSING(SSobj, src)

/obj/structure/altar/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Valuables placed upon the altar passively generate divine favor based on their worth, a resource which the clergy can use to gain divine boons.")
	. += span_info("A marked burial for a player who cannot be revived grants 50 favor. Feeding the hungry blessed food grants 1 favor, once per food item.")
	. += span_info("Faithful who donate to the altar receive the Ten's blessing and peace of mind.")
	. += span_info("Taking an offering without the Bishop's or Vicar's authority removes the blessing and peace gained from donating.")
	. += span_info("In the absence of a living Bishop, the church can also use the altar to elect a Vicar to temporarily assume leadership of the clergy.")
	. += span_info("The Bishop or Vicar may permanently choose a path of devotion and spend divine favor on upgrades for the church in line with their chosen path.")

/obj/structure/altar/proc/is_decorated_weapon(obj/item/offering)
	var/static/list/decorated_weapons
	if(!decorated_weapons)
		decorated_weapons = list(
			/obj/item/rogueweapon/sword/blacksteel/decorated,
			/obj/item/rogueweapon/huntingknife/idagger/steel/matthios,
			/obj/item/rogueweapon/flail/peasantwarflail/matthios,
		)
		for(var/datum/anvil_recipe/weapons/decorated/recipe as anything in subtypesof(/datum/anvil_recipe/weapons/decorated))
			var/item_type = initial(recipe.created_item)
			if(ispath(item_type, /obj/item/rogueweapon) && !ispath(item_type, /obj/item/rogueweapon/scabbard))
				decorated_weapons |= item_type
	return is_type_in_list(offering, decorated_weapons)

/obj/structure/altar/attackby(obj/item/offering, mob/living/user, params)
	for(var/obj/item/item as anything in offering.GetAllContents(/obj/item))
		if(item.unmintable)
			to_chat(user, span_warning("The altar refuses stolen goods and town property."))
			return TRUE
	if((!is_type_in_list(offering, GLOB.offering_treasure_types) && !is_decorated_weapon(offering)) || istype(offering, /obj/item/roguecoin) || istype(offering, /obj/item/ingot))
		to_chat(user, span_warning("The altar accepts valuables, not coins or raw ingots/materials."))
		return ..()
	var/value = offering.get_real_price()
	if(value < ALTAR_MINIMUM_OFFERING_VALUE)
		to_chat(user, span_warning("[offering] must be worth at least [ALTAR_MINIMUM_OFFERING_VALUE] mammon to offer."))
		return TRUE
	if(!user.transferItemToLoc(offering, src))
		to_chat(user, span_warning("[offering] is stuck to your hand!"))
		return TRUE
	if(QDELETED(offering) || offering.loc != src)
		to_chat(user, span_warning("The offering could not be placed on the altar."))
		return TRUE
	var/previously_donated = HAS_TRAIT(offering, TRAIT_ALTAR_DONATED)
	ADD_TRAIT(offering, TRAIT_ALTAR_DONATED, TRAIT_GENERIC)
	accrue_favor(world.time)
	offering_values[offering] = value
	var/icon/preview = getFlatIcon(offering, SOUTH, no_anim = TRUE)
	offering_icons[offering] = icon2base64(preview)
	if(!istype(offering, /obj/item/rogueweapon))
		preview.Scale(16, 16)
		offering_sprites[offering] = preview
	total_offering_value += value
	update_offering_rates()
	START_PROCESSING(SSobj, src)
	update_icon()
	user.visible_message(span_notice("[user] places [offering] upon [src] as an offering."), span_notice("I place [offering] upon the altar as an offering."))
	user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)
	if(ishuman(user) && is_tennite(user) && !has_church_head_authority(user))
		user.add_stress(/datum/stressevent/gave_altar_offering)
		if(!previously_donated)
			user.apply_status_effect(/datum/status_effect/buff/altar_divine_favor)
		else
			to_chat(user, span_notice("This offering has already been donated and cannot renew the Ten's blessing."))
	SStgui.update_uis(src)
	return TRUE

/obj/structure/altar/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	ui_interact(user)

/obj/structure/altar/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ChurchAltar", name)
		ui.open()

/obj/structure/altar/ui_data(mob/user)
	GLOB.church_election.update_state()
	var/datum/church_election/election = GLOB.church_election
	var/list/candidates = list()
	for(var/datum/mind/candidate as anything in election.candidates)
		var/mob/living/carbon/human/candidate_body = candidate.current
		var/candidate_votes = 0
		for(var/datum/mind/voter as anything in election.votes)
			if(election.votes[voter] == candidate)
				candidate_votes++
		candidates += list(list(
			"ref" = REF(candidate),
			"name" = candidate_body.real_name,
			"role" = candidate_body.job,
			"patron" = candidate_body.patron?.name,
			"votes" = candidate_votes,
		))
	var/list/offerings = list()
	var/favor_multiplier = GLOB.church_favor.generation_multiplier()
	for(var/obj/item/offering as anything in sorted_offerings)
		var/value = offering_values[offering]
		offerings += list(list(
			"ref" = REF(offering),
			"name" = offering.name,
			"icon" = offering_icons[offering],
			"value" = value,
			"favor_per_minute" = offering_rates[offering] * favor_multiplier,
		))
	return list(
		"divine_favor" = floor(GLOB.church_favor.favor * 10) / 10,
		"favor_per_minute" = total_favor_per_minute * favor_multiplier,
		"offerings" = offerings,
		"can_manage_devotion" = has_church_head_authority(user),
		"devotion" = GLOB.church_devotion.get_ui_data(),
		"bishop_present" = !!election.living_bishop(),
		"vicar_name" = election.vicar_body?.real_name,
		"candidates" = candidates,
		"election_remaining" = max(0, election.election_ends - world.time),
		"eligible_voter" = election.eligible(user),
		"is_candidate" = (user?.mind in election.candidates),
		"vote" = election.votes[user?.mind] ? REF(election.votes[user.mind]) : null,
	)

/obj/structure/altar/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(. || !ui || ui.status != UI_INTERACTIVE || ui_status(ui.user, state) != UI_INTERACTIVE)
		return
	if(action == "select_devotion_path" || action == "purchase_devotion_upgrade")
		GLOB.church_election.update_state()
		if(!has_church_head_authority(ui.user))
			to_chat(ui.user, span_warning("Only the Bishop or Vicar may manage the Church's devotion."))
			return FALSE
		if(action == "select_devotion_path")
			if(!GLOB.church_devotion.select_path(params["path"], ui.user))
				return FALSE
			celebrate_devotion(ui.user)
			return TRUE
		return GLOB.church_devotion.purchase(params["upgrade"], ui.user)
	if(action == "start_vicar_election")
		return GLOB.church_election.start(ui.user)
	if(action == "vote_vicar")
		var/datum/mind/choice = locate(params["candidate"]) in GLOB.church_election.candidates
		return GLOB.church_election.cast_vote(ui.user, choice)
	if(action == "remove_offering")
		var/obj/item/offering = locate(params["ref"]) in offering_values
		if(!offering || offering.loc != src)
			to_chat(ui.user, span_warning("That offering is no longer on the altar."))
			return FALSE
		var/mob/living/user = ui.user
		if(!istype(user))
			return FALSE
		var/offering_name = html_encode(offering.name)
		user.put_in_hands(offering)
		if(!QDELETED(offering) && offering.loc == src)
			to_chat(user, span_warning("The offering could not be removed from the altar."))
			return FALSE
		if(!has_church_head_authority(user))
			if(GLOB.church_devotion.has_undivided_upgrade("voice_heavens"))
				GLOB.church_devotion.notify_clergy("An ethereal voice rings through your head: [offering_name] has been stolen from the altar.")
			user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor)
			user.remove_stress(/datum/stressevent/gave_altar_offering)
			if(ishuman(user) && is_tennite(user))
				user.add_stress(/datum/stressevent/took_altar_offering)
		user.visible_message(span_warning("[user] takes [offering] from [src]."), span_warning("I take [offering] from the altar."))
		return TRUE

#undef ALTAR_FAVOR_VALUE_PER_MINUTE
#undef ALTAR_MINIMUM_OFFERING_VALUE
#undef TRAIT_ALTAR_DONATED
#undef VICAR_ELECTION_DURATION
