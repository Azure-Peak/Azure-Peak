GLOBAL_DATUM_INIT(church_favor, /datum/church_favor, new)
GLOBAL_DATUM_INIT(church_election, /datum/church_election, new)
GLOBAL_LIST_EMPTY(church_offering_vaults)

#define ALTAR_MINIMUM_OFFERING_VALUE 30
#define ALTAR_MAMMON_PER_FAVOR 10
#define ALTAR_CONSECRATION_COOLDOWN (30 MINUTES)
#define VICAR_ELECTION_DURATION (15 MINUTES)

/datum/church_favor
	var/favor = 0
	var/next_consecration = 0

/// Add favor earned by the church. Returns FALSE for an invalid amount.
/datum/church_favor/proc/add(amount)
	if(!isnum(amount) || amount <= 0)
		return FALSE
	favor += amount
	return TRUE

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

/obj/structure/roguemachine/offering_vault
	name = "Offerings Vault"
	desc = "A magitech vault that guards the Church's consecrated offerings."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "goldvendor"
	density = TRUE
	blade_dulling = DULLING_BASH
	obj_flags = CAN_BE_HIT
	animate_dmg = TRUE
	attacked_sound = list("sound/combat/hits/onmetal/metalimpact (1).ogg", "sound/combat/hits/onmetal/metalimpact (2).ogg")
	var/list/offering_icons = list()

/obj/structure/roguemachine/offering_vault/Initialize(mapload)
	. = ..()
	GLOB.church_offering_vaults += src

/obj/structure/roguemachine/offering_vault/Destroy()
	GLOB.church_offering_vaults -= src
	var/turf/destination = get_turf(src)
	if(destination)
		for(var/obj/item/offering in contents)
			offering.forceMove(destination)
	return ..()

/obj/structure/roguemachine/offering_vault/Entered(atom/movable/arrived, atom/oldloc)
	. = ..()
	if(isitem(arrived))
		offering_icons[arrived] = icon2base64(getFlatIcon(arrived, SOUTH, no_anim = TRUE))
		SStgui.update_uis(src)

/obj/structure/roguemachine/offering_vault/Exited(atom/movable/gone, atom/newloc)
	. = ..()
	if(gone in offering_icons)
		offering_icons -= gone
		SStgui.update_uis(src)

/obj/structure/roguemachine/offering_vault/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Use an empty hand to inspect the consecrated offerings. Striking the vault with a weapon knocks out one offering and makes it cry for help.")
	. += span_info("Tennites who strike the vault suffer severe stress for robbing the Church.")

/obj/structure/roguemachine/offering_vault/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/structure/roguemachine/offering_vault/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	ui_interact(user)

/obj/structure/roguemachine/offering_vault/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "OfferingsVault", name)
		ui.open()

/obj/structure/roguemachine/offering_vault/ui_data(mob/user)
	var/list/offerings = list()
	for(var/obj/item/offering in contents)
		offerings += list(list(
			"ref" = REF(offering),
			"name" = offering.name,
			"icon" = offering_icons[offering],
		))
	return list("offerings" = offerings)

/obj/structure/roguemachine/offering_vault/attackby(obj/item/weapon, mob/living/user, params)
	. = ..()
	if(!istype(weapon, /obj/item/rogueweapon))
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	shake_on_hit()
	playsound(src, 'sound/misc/jawbankhit.ogg', 70, TRUE)
	say("HELP! THE CHURCH'S OFFERINGS ARE BEING STOLEN!")
	playsound(src, 'sound/misc/gold_license.ogg', 100, FALSE, -1)
	loud_message("Cries for help echo from the Church's offerings vault!", hearing_distance = 14)
	if(ishuman(user) && is_tennite(user))
		user.add_stress(/datum/stressevent/robbed_offering_vault)
	for(var/obj/item/offering in contents)
		offering.forceMove(get_turf(src))
		visible_message(span_warning("[src] spits out [offering]!"))
		break
	return TRUE

/datum/stressevent/robbed_offering_vault
	timer = 20 MINUTES
	stressadd = 10
	desc = span_boldred("I have robbed the Church's offerings vault! The gods frown upon me.")

/datum/stressevent/altar_consecration
	timer = 20 MINUTES
	stressadd = -10
	desc = span_boldgreen("My offering has been consecrated. The gods smile upon me.")

/datum/stressevent/altar_corruption
	timer = 20 MINUTES
	stressadd = 10
	desc = span_boldred("My offering was devoured by the Ascendants! The Ten have been defiled.")

/datum/stressevent/altar_ascendant
	timer = 20 MINUTES
	stressadd = -10
	desc = span_boldgreen("The Ascendants have devoured the offerings! Their power prevails.")

/datum/status_effect/buff/altar_divine_favor
	status_type = STATUS_EFFECT_REPLACE

/datum/status_effect/buff/altar_divine_favor/on_creation(mob/living/new_owner, blessing_duration)
	duration = blessing_duration
	return ..()

/datum/status_effect/buff/altar_ascendant_favor
	id = "altar_ascendant_favor"
	status_type = STATUS_EFFECT_REPLACE
	alert_type = /atom/movable/screen/alert/status_effect/buff/altar_ascendant_favor
	effectedstats = list(STATKEY_WIL = 1, STATKEY_LCK = 1)

/datum/status_effect/buff/altar_ascendant_favor/on_creation(mob/living/new_owner, blessing_duration)
	duration = blessing_duration
	return ..()

/atom/movable/screen/alert/status_effect/buff/altar_ascendant_favor
	name = "Ascendant Favor"
	desc = "The Ascendants have accepted my offering. I am blessed."
	icon_state = "stressvg"

/datum/status_effect/debuff/altar_corruption
	id = "altar_corruption"
	status_type = STATUS_EFFECT_REPLACE
	alert_type = /atom/movable/screen/alert/status_effect/debuff/altar_corruption
	effectedstats = list(STATKEY_WIL = -1, STATKEY_LCK = -1)

/datum/status_effect/debuff/altar_corruption/on_creation(mob/living/new_owner, curse_duration)
	duration = curse_duration
	return ..()

/atom/movable/screen/alert/status_effect/debuff/altar_corruption
	name = "Desecrated Offering"
	desc = "The Ascendants have devoured my offering."
	icon_state = "stressvb"

/obj/structure/altar
	name = "The Divine Altar of The Ten"
	icon = 'icons/obj/sacrifice_altar.dmi'
	desc = "An altar dedicated to the Ten, upon which the faithful may lay offerings of trinkets and items of value. Such gifts are gathered in reverence of the Gods, their generosity a testament to one's devotion and a prayer for divine favor. May the Ten look kindly upon those who give."
	icon_state = "altar"
	anchored = TRUE
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF
	pixel_x = -32
	var/list/offering_values = list()
	var/list/offering_icons = list()
	var/list/offering_donors = list()
	var/list/corrupt_offerings = list()
	var/total_offering_value = 0
	var/corruption_value = 0

/obj/structure/altar/Destroy()
	var/turf/destination = get_turf(src)
	if(destination)
		for(var/obj/item/offering as anything in offering_values.Copy())
			offering.forceMove(destination)
	return ..()

/obj/structure/altar/Exited(atom/movable/gone, atom/newloc)
	. = ..()
	if(!(gone in offering_values))
		return
	total_offering_value -= offering_values[gone]
	if(gone in corrupt_offerings)
		corruption_value -= offering_values[gone]
		corrupt_offerings -= gone
	offering_values -= gone
	offering_icons -= gone
	offering_donors -= gone
	SStgui.update_uis(src)

/obj/structure/altar/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Place valuables upon the altar to offer them to the gods.")
	. += span_info("The Bishop or Vicar may consecrate offerings, sending them to the church's vault and earning divine favor, which can be spent on upgrades for the church.")
	. += span_info("Donors receive peace and a blessing whose duration grows with the total value.")
	. += span_info("Beware that offerings cannot be removed from the altar once deposited.")
	. += span_info("In the absence of a living Bishop, the church can also use the altar to elect a Vicar to temporarily assume leadership of the clergy.")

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
	if(!ishuman(user) || !user.mind || (!is_tennite(user) && !istype(user.patron, /datum/patron/inhumen)))
		to_chat(user, span_warning("Your faith does not permit you to make an offering here."))
		return TRUE
	for(var/obj/item/item as anything in offering.GetAllContents(/obj/item))
		if(item.unmintable)
			to_chat(user, span_warning("The altar refuses town property."))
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
	offering_values[offering] = value
	offering_icons[offering] = icon2base64(getFlatIcon(offering, SOUTH, no_anim = TRUE))
	offering_donors[offering] = user.mind
	if(istype(user.patron, /datum/patron/inhumen))
		corrupt_offerings += offering
		corruption_value += value
	total_offering_value += value
	to_chat(user, span_notice("I place [offering] upon the altar as an offering."))
	SStgui.update_uis(src)
	return TRUE

/obj/structure/altar/proc/consecrate(mob/living/user)
	if(!has_church_head_authority(user))
		to_chat(user, span_warning("Only the Bishop or Vicar may consecrate offerings."))
		return FALSE
	if(world.time < GLOB.church_favor.next_consecration)
		to_chat(user, span_warning("The altar is not ready to be consecrated again."))
		return FALSE
	if(!length(offering_values))
		to_chat(user, span_warning("There are no offerings to consecrate."))
		return FALSE
	var/obj/structure/roguemachine/offering_vault/vault
	for(var/obj/structure/roguemachine/offering_vault/candidate as anything in GLOB.church_offering_vaults)
		if(!QDELETED(candidate) && get_turf(candidate))
			if(vault)
				to_chat(user, span_warning("There is more than one church offering vault; the offerings cannot be consecrated."))
				return FALSE
			vault = candidate
	if(!vault)
		to_chat(user, span_warning("The church offering vault is missing; the offerings cannot be consecrated."))
		return FALSE
	var/total = total_offering_value
	var/corrupted = corruption_value > 0 && corruption_value >= total - corruption_value
	var/effect_duration = 5 MINUTES + (15 MINUTES * CLAMP((total - 100) / 900, 0, 1))
	var/list/regular_donors = list()
	var/list/ascendant_donors = list()
	for(var/obj/item/offering as anything in offering_values)
		var/datum/mind/donor = offering_donors[offering]
		if(offering in corrupt_offerings)
			ascendant_donors |= donor
		else
			regular_donors |= donor
	GLOB.church_favor.next_consecration = world.time + ALTAR_CONSECRATION_COOLDOWN
	visible_message(span_notice("[src] shines with a brilliant, blinding light!"))
	for(var/mob/living/carbon/viewer in viewers(src))
		flash_carbon(viewer, user, power = 5, targeted = FALSE)
	icon_state = corrupted ? "altar_corrupted" : "altar_combined"
	addtimer(CALLBACK(src, PROC_REF(reset_consecration_appearance)), ALTAR_CONSECRATION_COOLDOWN, TIMER_UNIQUE | TIMER_OVERRIDE | TIMER_NO_HASH_WAIT)
	for(var/obj/item/offering as anything in offering_values.Copy())
		if(corrupted)
			qdel(offering)
		else
			for(var/obj/item/item as anything in offering.GetAllContents(/obj/item))
				item.unmintable = TRUE
			offering.forceMove(vault)
	if(!corrupted)
		GLOB.church_favor.add(total / ALTAR_MAMMON_PER_FAVOR)
	for(var/datum/mind/donor as anything in regular_donors)
		var/mob/living/carbon/human/recipient = donor.current
		if(!istype(recipient) || QDELETED(recipient))
			continue
		if(corrupted)
			recipient.add_stress(/datum/stressevent/altar_corruption)
			recipient.apply_status_effect(/datum/status_effect/debuff/altar_corruption, effect_duration)
		else
			recipient.add_stress(/datum/stressevent/altar_consecration)
			recipient.apply_status_effect(/datum/status_effect/buff/altar_divine_favor, effect_duration)
	for(var/datum/mind/donor as anything in ascendant_donors)
		var/mob/living/carbon/human/recipient = donor.current
		if(!istype(recipient) || QDELETED(recipient))
			continue
		if(corrupted)
			recipient.add_stress(/datum/stressevent/altar_ascendant)
			recipient.apply_status_effect(/datum/status_effect/buff/altar_ascendant_favor, effect_duration)
		else
			recipient.add_stress(/datum/stressevent/altar_consecration)
			recipient.apply_status_effect(/datum/status_effect/buff/altar_divine_favor, effect_duration)
	if(corrupted)
		visible_message(span_danger("The altar erupts in a mass of oozing red tendrils! Followers of the wretched four have tainted this offering..."))
	else
		user.visible_message(span_notice("[user] consecrates the offerings upon [src]."))
	SStgui.update_uis(src)
	return TRUE

/obj/structure/altar/proc/reset_consecration_appearance()
	var/remaining = GLOB.church_favor.next_consecration - world.time
	if(remaining > 0)
		addtimer(CALLBACK(src, PROC_REF(reset_consecration_appearance)), remaining, TIMER_UNIQUE | TIMER_OVERRIDE | TIMER_NO_HASH_WAIT)
		return
	if(icon_state == "altar_combined")
		visible_message(span_notice("The fire goes out. The altar is ready for use again"))
	else if(icon_state == "altar_corrupted")
		visible_message(span_notice("The tendrils regress. The altar is ready for use again."))
	else
		return
	icon_state = "altar"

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
	for(var/obj/item/offering as anything in offering_values)
		var/value = offering_values[offering]
		offerings += list(list(
			"ref" = REF(offering),
			"name" = offering.name,
			"icon" = offering_icons[offering],
			"favor" = floor(value / ALTAR_MAMMON_PER_FAVOR),
		))
	return list(
		"divine_favor" = floor(GLOB.church_favor.favor),
		"offering_favor" = floor(total_offering_value / ALTAR_MAMMON_PER_FAVOR),
		"consecration_remaining" = max(0, GLOB.church_favor.next_consecration - world.time),
		"can_consecrate" = has_church_head_authority(user),
		"offerings" = offerings,
		"can_manage_devotion" = has_church_head_authority(user),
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
	if(action == "start_vicar_election")
		return GLOB.church_election.start(ui.user)
	if(action == "vote_vicar")
		var/datum/mind/choice = locate(params["candidate"]) in GLOB.church_election.candidates
		return GLOB.church_election.cast_vote(ui.user, choice)
	if(action == "consecrate")
		return consecrate(ui.user)
#undef ALTAR_MINIMUM_OFFERING_VALUE
#undef ALTAR_MAMMON_PER_FAVOR
#undef ALTAR_CONSECRATION_COOLDOWN
#undef VICAR_ELECTION_DURATION
