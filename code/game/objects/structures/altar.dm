GLOBAL_LIST_EMPTY(church_altars)

#define ALTAR_BASE_FAVOR_PER_MINUTE 5
#define ALTAR_FAVOR_VALUE_PER_MINUTE 100
#define ALTAR_FAVOR_PROCESS_INTERVAL (6 MINUTES)
#define ALTAR_MINIMUM_OFFERING_VALUE 30
#define TRAIT_ALTAR_DONATED "altar_donated"
#define ALTAR_THEFT_COOLDOWN (10 MINUTES)

/mob/living
	var/next_altar_theft_allowed = 0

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
	var/total_favor_per_minute = ALTAR_BASE_FAVOR_PER_MINUTE
	/// Mammon that has melted into this altar, which decides how lavish it looks.
	var/tithed_mammon = 0

SUBSYSTEM_DEF(church_altar)
	name = "Church Altar"
	wait = ALTAR_FAVOR_PROCESS_INTERVAL
	priority = FIRE_PRIORITY_WATER_LEVEL
	flags = SS_POST_FIRE_TIMING
	var/next_favor_credit

/datum/controller/subsystem/church_altar/Initialize(timeofday)
	. = ..()
	next_favor_credit = world.time + ALTAR_FAVOR_PROCESS_INTERVAL

/datum/controller/subsystem/church_altar/fire()
	if(world.time < next_favor_credit)
		return
	next_favor_credit = world.time + ALTAR_FAVOR_PROCESS_INTERVAL
	for(var/obj/structure/altar/altar as anything in GLOB.church_altars)
		GLOB.church_favor.earn(altar.total_favor_per_minute * (ALTAR_FAVOR_PROCESS_INTERVAL / (1 MINUTES)), "UNDIVIDED - ALTAR")

/obj/structure/altar/Initialize(mapload)
	. = ..()
	GLOB.church_altars += src
	update_devotion_icon()

/obj/structure/altar/Destroy()
	GLOB.church_altars -= src
	var/turf/destination = get_turf(src)
	if(destination)
		for(var/obj/item/offering as anything in offering_values.Copy())
			offering.forceMove(destination)
	return ..()

/obj/structure/altar/examine(mob/user)
	. = ..()
	switch(GLOB.church_devotion.selected_path?.id)
		if("undivided")
			. += span_notice("The Church follows the path of the Undivided, bringing closer unity with the See.")
		if("fragmented")
			. += span_notice("The Church follows the Old Ways, traditional Azurian religious practices focusing on individual gods.")
		else
			. += span_notice("The Church has yet to have its path firmly set.")
	var/list/splendour = get_splendour()
	if(splendour)
		. += span_notice(splendour[2])
		. += span_notice(splendour[3])

/// The highest tier reached: list(mammon needed, appearance, divine presence), or null.
/obj/structure/altar/proc/get_splendour()
	var/static/list/tiers = list(
		list(1, "A single miserable smear of melted coin dirties the stone.", "If the Ten noticed, they give no sign of it."),
		list(5, "A few threads of copper have seeped into its cracks.", "A faint warmth lingers in the stone."),
		list(15, "Its cracks are stitched shut with thin seams of metal.", "The air beside it feels a little calmer."),
		list(30, "Bright veins of coin branch across its surface.", "A soft hum can be felt by those standing close."),
		list(60, "Its corners are capped in polished bronze.", "Candle flames nearby lean gently toward it."),
		list(100, "Silver tracery winds around every carving.", "A sense of quiet welcome settles over you."),
		list(150, "The holy symbols are filled with gleaming silver.", "The symbols glimmer even where no light falls."),
		list(225, "A rim of solid silver crowns its edges.", "A scent of incense rises from it, though none burns."),
		list(325, "Gold has begun to bloom through the silver.", "Your aches seem smaller in its presence."),
		list(450, "Its face is richly gilded from end to end.", "A golden glow pools around its base."),
		list(600, "Ornate reliefs of the Ten have risen from the molten gold.", "You catch whispers, like a congregation at prayer."),
		list(800, "Delicate golden filigree cascades down its sides.", "The air shimmers with sacred heat."),
		list(1050, "Its steps and pillars shine like a royal treasury.", "Your knees ache to bend before it."),
		list(1350, "Not a speck of bare stone remains beneath the gold.", "A distant choir sings just at the edge of hearing."),
		list(1700, "The gold has been worked, as if by unseen hands, into scenes of the Ten.", "The carved eyes seem to follow you with patient regard."),
		list(2100, "Crests of gold rise from it like the rays of a sunrise.", "Light spills from it, and shadows shrink away."),
		list(2600, "It towers in splendour that would humble a duke's court.", "Your heart beats in time with its slow, deep hum."),
		list(3200, "Molten gold flows endlessly across it without ever spilling.", "Motes of holy light drift about it like falling snow."),
		list(3900, "Its gold is so pure that it mirrors your very soul.", "Every sin you carry feels plainly seen."),
		list(4700, "It gleams as though hammered from the sun itself.", "To look upon it is to feel Astrata's noon upon your face."),
		list(5700, "Its shape is nearly lost within a blaze of living gold.", "The ground trembles softly with the breath of something vast."),
		list(6900, "A halo of liquid gold turns slowly in the air above it.", "Voices older than the realm speak your name."),
		list(8300, "No mortal smith could name the radiant metal it has become.", "The veil is thin here. The Ten are watching."),
		list(10000, "It is less an altar than a piece of the heavens set upon the earth.", "The presence of the Ten is overwhelming, and tears come unbidden."),
	)
	for(var/list/tier as anything in tiers)
		if(tithed_mammon < tier[1])
			break
		. = tier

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
	total_favor_per_minute = ALTAR_BASE_FAVOR_PER_MINUTE
	var/list/type_multipliers = list()
	for(var/obj/item/offering as anything in sorted_offerings)
		var/multiplier = type_multipliers[offering.type]
		if(isnull(multiplier))
			multiplier = 1
		var/rate = offering_favor_per_minute(offering_values[offering]) * multiplier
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
	offering_values -= gone
	offering_icons -= gone
	offering_sprites -= gone
	update_offering_rates()
	update_icon()
	SStgui.update_uis(src)

/obj/structure/altar/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("The altar passively generates divine favor. Offerings increase the rate at which divine favor is gained based on their value.")
	. += span_info("Additional favor can be earned through hosting sermons, feeding the hungry blessed food, blessing crops, performing successful sunblessed revivals, giving the permanently deceased a proper burial, communing with the Pestran heartbeast, delivering prophecies, taking good care of pomegranate trees, and capturing bounties at the church's Castifico.")
	. += span_info("Coins offered to the altar become divine favor, one point for each mammon.")
	. += span_info("Faithful who donate to the altar receive the Ten's blessing and peace of mind.")
	. += span_info("The gods will frown upon tennites who steal from the altar.")
	. += span_info("In the absence of a living Bishop, the church can also use the altar to elect a Vicar to temporarily assume leadership of the clergy.")
	. += span_info("If the Vicar dies, they lose their place as Vicar and a new election can be started at the altar.")
	. += span_info("The Bishop or Vicar may choose a path of devotion and spend divine favor on upgrades for the church in line with their chosen path.")

/obj/structure/altar/proc/is_decorated_weapon(obj/item/offering)
	// Cache the accepted types so recipe subtypes are only scanned once.
	var/static/list/decorated_weapons
	if(!decorated_weapons)
		// This decorated weapon is valid even if it has no anvil recipe.
		decorated_weapons = list(
			/obj/item/rogueweapon/sword/blacksteel/decorated,
		)
		// Include weapons produced by decorated recipes, excluding scabbards.
		for(var/datum/anvil_recipe/weapons/decorated/recipe as anything in subtypesof(/datum/anvil_recipe/weapons/decorated))
			var/item_type = initial(recipe.created_item)
			if(ispath(item_type, /obj/item/rogueweapon) && !ispath(item_type, /obj/item/rogueweapon/scabbard))
				decorated_weapons |= item_type
	// Accept an offering if its type matches any of the collected weapon types.
	return is_type_in_list(offering, decorated_weapons)

/// An unseen force shoves a refused offering off the altar, onto the ground beside the giver.
/obj/structure/altar/proc/reject_offering(obj/item/offering, mob/living/user)
	if(!user.dropItemToGround(offering))
		return
	user.visible_message(span_danger("An unseen force shoves [offering] off [src], sending it clattering to the ground!"), span_danger("An unseen force shoves [offering] from my grasp, off [src] and onto the ground!"))
	playsound(src, 'sound/magic/holyshield.ogg', 60, TRUE)
	offering.throw_at(get_step(user, get_dir(src, user)), 1, 1)

/obj/structure/altar/attackby(obj/item/offering, mob/living/user, params)
	if(istype(offering, /obj/item/clothing/neck/roguetown/psicross/inhumen))
		to_chat(user, span_warning("THE ALTAR REJECTS SYMBOLS OF THE FALSE GODS. BEGONE!"))
		reject_offering(offering, user)
		return TRUE
	if(HAS_TRAIT(offering, TRAIT_CHURCH_IMPORTED))
		to_chat(user, span_warning("The altar refuses items imported by the Church."))
		reject_offering(offering, user)
		return TRUE
	for(var/obj/item/item as anything in offering.GetAllContents(/obj/item))
		if(item.unmintable)
			to_chat(user, span_warning("The altar refuses stolen goods and town property."))
			reject_offering(offering, user)
			return TRUE
	if(istype(offering, /obj/item/roguecoin))
		offer_mammon(offering, user)
		return TRUE
	var/is_precious_metal_weapon = istype(offering, /obj/item/rogueweapon) && (offering.is_silver || offering.smeltresult == /obj/item/ingot/gold)
	var/category = get_derived_category(offering.type)
	var/is_fine_garment = category == ITEM_CAT_GARMENT_FINE
	if((!is_type_in_list(offering, GLOB.offering_treasure_types) && !is_decorated_weapon(offering) && !is_precious_metal_weapon && !is_fine_garment) || istype(offering, /obj/item/ingot))
		to_chat(user, span_warning("The altar only accepts valuables, coin tithes and artisan goods - not raw ingots/materials, armors, or ordinary weapons."))
		reject_offering(offering, user)
		return TRUE
	var/value = offering.get_real_price()
	if(value < ALTAR_MINIMUM_OFFERING_VALUE)
		to_chat(user, span_warning("[offering] must be worth at least [ALTAR_MINIMUM_OFFERING_VALUE] mammon to offer."))
		reject_offering(offering, user)
		return TRUE
	if(!user.transferItemToLoc(offering, src))
		to_chat(user, span_warning("[offering] is stuck to your hand!"))
		return TRUE
	if(QDELETED(offering) || offering.loc != src)
		to_chat(user, span_warning("The offering could not be placed on the altar."))
		return TRUE
	// Reoffering the same item cannot renew the temporary blessing.
	var/previously_donated = HAS_TRAIT(offering, TRAIT_ALTAR_DONATED)
	ADD_TRAIT(offering, TRAIT_ALTAR_DONATED, TRAIT_GENERIC)

	offering_values[offering] = value
	var/icon/preview = getFlatIcon(offering, SOUTH, no_anim = TRUE)
	offering_icons[offering] = icon2base64(preview)
	if(!istype(offering, /obj/item/rogueweapon))
		preview.Scale(16, 16)
		offering_sprites[offering] = preview
	update_offering_rates()
	update_icon()
	user.visible_message(span_notice("[user] places [offering] upon [src] as an offering."), span_notice("I place [offering] upon the altar as an offering."))
	user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)

	if(ishuman(user) && is_tennite(user) && !has_church_head_authority(user))
		if(!previously_donated)
			user.add_stress(/datum/stressevent/gave_altar_offering)
			user.apply_status_effect(/datum/status_effect/buff/altar_divine_favor)
		else
			to_chat(user, span_notice("This offering has already been donated and cannot renew the Ten's blessing."))

	SStgui.update_uis(src)
	return TRUE

/obj/structure/altar/proc/offer_mammon(obj/item/roguecoin/coins, mob/living/user)
	if(user.job in GLOB.church_positions)
		to_chat(user, span_warning("The altar will not take coin from the clergy. My service is my tithe."))
		reject_offering(coins, user)
		return
	var/mammon = floor(coins.get_real_price())
	if(mammon < 1)
		to_chat(user, span_warning("The altar has no use for worthless coin."))
		reject_offering(coins, user)
		return
	user.visible_message(span_notice("[user] lays coin upon [src]. It softens, melts and melds into the altar, leaving it gleaming all the richer."), span_notice("My coin softens beneath my fingers, melting and melding into the altar. It gleams all the richer for my gift."))
	playsound(src, 'sound/foley/coins1.ogg', 100, TRUE)
	qdel(coins)
	tithed_mammon += mammon
	GLOB.church_favor.earn(mammon, "UNDIVIDED - ALTAR TITHE")
	SStgui.update_uis(src)

/obj/structure/altar/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	ui_interact(user)

/obj/structure/altar/proc/altar_smite(mob/living/user)
	var/list/whole_limbs = list()
	for(var/zone in list(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG))
		var/obj/item/bodypart/limb = user.get_bodypart(zone)
		if(limb && !limb.has_wound(/datum/wound/fracture))
			whole_limbs += limb
	if(!length(whole_limbs))
		to_chat(user, span_warning("The altar holds fast against my greed."))
		return
	var/obj/item/bodypart/target = pick(whole_limbs)
	user.visible_message(span_danger("Divine wrath shatters [user]'s [parse_zone(target.body_zone)]!"), span_userdanger("The Ten shatter my [parse_zone(target.body_zone)] for my greed!"))
	target.add_wound(/datum/wound/fracture/no_bleed)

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
	for(var/obj/item/offering as anything in sorted_offerings)
		var/value = offering_values[offering]
		offerings += list(list(
			"ref" = REF(offering),
			"name" = offering.name,
			"icon" = offering_icons[offering],
			"value" = value,
		))

	return list(
		"divine_favor" = floor(GLOB.church_favor.favor * 10) / 10,
		"favor_history" = GLOB.church_favor.gain_history,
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
		var/is_thief = !has_church_head_authority(user)
		var/is_church = (user.job in GLOB.church_positions)
		if(is_thief && !is_church && world.time < user.next_altar_theft_allowed)
			altar_smite(user)
			return TRUE
		var/offering_name = html_encode(offering.name)
		user.put_in_hands(offering)
		if(!QDELETED(offering) && offering.loc == src)
			to_chat(user, span_warning("The offering could not be removed from the altar."))
			return FALSE
		if(is_thief && GLOB.church_devotion.has_undivided_upgrade("voice_heavens"))
			if(is_church)
				GLOB.church_devotion.notify_clergy("An ethereal voice rings through your head: [html_encode(user.real_name)], of the Church, is removing [offering_name] from the altar.")
			else
				GLOB.church_devotion.notify_clergy("An ethereal voice rings through your head: [offering_name] has been stolen from the altar.")
		if(is_thief)
			user.next_altar_theft_allowed = world.time + ALTAR_THEFT_COOLDOWN
			user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor)
			user.remove_stress(/datum/stressevent/gave_altar_offering)
			if(ishuman(user) && is_tennite(user))
				user.add_stress(/datum/stressevent/took_altar_offering)
		user.visible_message(span_warning("[user] takes [offering] from [src]."), span_warning("I take [offering] from the altar."))
		return TRUE

#undef ALTAR_BASE_FAVOR_PER_MINUTE
#undef ALTAR_FAVOR_VALUE_PER_MINUTE
#undef ALTAR_FAVOR_PROCESS_INTERVAL
#undef ALTAR_MINIMUM_OFFERING_VALUE
#undef TRAIT_ALTAR_DONATED
#undef ALTAR_THEFT_COOLDOWN
