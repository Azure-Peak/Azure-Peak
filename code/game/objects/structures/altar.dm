GLOBAL_LIST_EMPTY(church_altars)

#define ALTAR_BASE_FAVOR_PER_MINUTE 5
#define ALTAR_FAVOR_VALUE_PER_MINUTE 100
#define ALTAR_FAVOR_PROCESS_INTERVAL (6 MINUTES)
#define ALTAR_MINIMUM_OFFERING_VALUE 30
#define TRAIT_ALTAR_DONATED "altar_donated"
#define ALTAR_THEFT_WINDOW (10 MINUTES)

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
	var/list/offering_rates = list() // favor per minute of all offerings
	var/total_favor_per_minute = ALTAR_BASE_FAVOR_PER_MINUTE
	var/tithed_mammon = 0 // progression system records here!!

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
	update_splendour_desc()

/obj/structure/altar/Destroy()
	GLOB.church_altars -= src
	var/turf/destination = get_turf(src)
	if(destination)
		for(var/obj/item/offering as anything in offering_values.Copy())
			offering.forceMove(destination)
	return ..()

/obj/structure/altar/examine(mob/user)
	. = ..()
	var/list/splendour = get_splendour()
	if(splendour)
		var/list/tones = get_splendour_colors(splendour[1])
		var/edge = tones[2]
		var/outline = "text-shadow: -1.5px -1.5px 0 [edge], 0 -1.5px 0 [edge], 1.5px -1.5px 0 [edge], -1.5px 0 0 [edge], 1.5px 0 0 [edge], -1.5px 1.5px 0 [edge], 0 1.5px 0 [edge], 1.5px 1.5px 0 [edge];"
		if(tones[1])
			. += "<span style='color:[tones[1]]; [outline]'>[splendour[3]]</span>"
		else
			. += span_astrata("<span style='[outline]'>[splendour[3]]</span>")
	. += span_warning("<font color='#ffd700'>Tithes offered in coin: [tithed_mammon] mammon.<br>")
	switch(GLOB.church_devotion.selected_path?.id)
		if("undivided")
			. += span_notice("The Church follows the path of the Undivided, bringing closer unity with the See.")
		if("fragmented")
			. += span_notice("The Church follows the Old Ways, traditional Azurian religious practices focusing on individual gods.")
		else
			. += span_notice("The Church has yet to have its path firmly set.")

/obj/structure/altar/proc/update_splendour_desc()
	var/list/splendour = get_splendour()
	desc = "[initial(desc)]<br><br><i>[splendour[2]]</i><br>"

/obj/structure/altar/proc/get_splendour_colors(threshold) // i just found this new SHINY TITHE FONT please dont steal
	switch(threshold)
		if(0)
			return list("#9e9e9e", "#000000") // sad gray
		if(1 to 30)
			return list("#c8724a", "#000000") // copper
		if(60)
			return list("#a8823e", "#000000") // bronze
		if(100 to 225)
			return list("#bcc6d0", "#4e4e4e") // silver
		if(325)
			return list("#d8c790", "#4e4e4e") // silver turning gold
		if(450 to 1350)
			return list("#d4af37", "#9b9b9b") // gold
		if(1700 to 8300)
			return list("#ffd700", "#9b9b9b") // radiant gold
	return list(null, "#ffe679") // top tier

/obj/structure/altar/proc/get_splendour() //list(mammon needed, appearance, divine presence)
	var/static/list/tiers = list(
		list(0, "A bare stone altar, with nothing to distinguish it. Perhaps the Ten await a reason to adorn it.", "It is quiet. No sign of divine favour can be felt here."),
		list(1, "A small copper offering rests at its foot, the first mark of devotion.", "A faint warmth lingers around the offering."),
		list(5, "Thin copper lines have appeared along the edges of its carvings.", "The stone feels ever so slightly warmer."),
		list(15, "Small copper symbols of the Ten have been miraculously engraved along its sides.", "A faint sense of approval settles over the altar."),
		list(30, "Copper ornaments now decorate its corners, bearing the first marks of sacred craftsmanship.", "A soft, distant hum resonates from its stone."),
		list(60, "Polished bronze candleholders have been added to its sides, their bases adorned with holy motifs.", "Nearby candle flames burn a little steadier."),
		list(100, "Silver inlays now trace the holy symbols carved upon its surface.", "The altar carries an air of quiet welcome."),
		list(150, "Small silver runes of the Ten have been created among its ornaments.", "The effigies glimmer faintly, even without light."),
		list(225, "An ornate silver relief depicting the Ten's divine order adorns its front.", "A pleasant scent of incense lingers around it."),
		list(325, "Golden accents have begun appearing among the silver, forming intricate divine patterns.", "A gentle warmth spreads from the altar."),
		list(450, "Gold now adorns its edges and carvings, with delicate depictions of the Ten's deeds.", "A soft golden radiance gathers around its base."),
		list(600, "Elaborate golden reliefs of the Ten have been added to its sides, each depicting their divine works.", "You can almost hear the distant murmur of a congregation in prayer."),
		list(800, "Golden filigree winds around its ornaments, joining the various holy symbols into a single work of art.", "The air shimmers faintly with sacred warmth."),
		list(1050, "Small statues of the Ten now stand upon its corners, each crafted with remarkable detail.", "A feeling of reverence comes naturally to those who approach."),
		list(1350, "Its sides are adorned with elaborate scenes of divine creation, each one worked in gold and silver.", "A distant choir seems to accompany the silence."),
		list(1700, "Intricate depictions of the Ten's miracles now surround the altar, their figures sculpted with impossible precision.", "The carved figures seem almost alive beneath your gaze."),
		list(2100, "A magnificent golden crest bearing the symbols of the Ten has been added above the altar.", "A gentle radiance spills across the surrounding ground."),
		list(2600, "The altar is now accompanied by exquisite statues and ornaments, worthy of a royal cathedral.", "A deep, soothing hum resonates through the stone."),
		list(3200, "Delicate golden sculptures have appeared throughout its decorations, depicting the Ten's divine works in astonishing detail.", "Tiny motes of golden light drift lazily around its ornaments."),
		list(3900, "Every carving and ornament has become a masterpiece, depicting the Ten's glory in metals beyond mortal craftsmanship.", "Standing before it feels like having one's soul laid bare."),
		list(4700, "A magnificent crown of golden craftsmanship now rests above it, shaped in the likeness of Astrata's radiant sun.", "Its golden ornaments shine with the warmth of the noon sun."),
		list(5700, "The altar's decorations have become almost impossibly intricate, with sacred figures and symbols seemingly brought to life.", "The ground hums softly beneath your feet."),
		list(6900, "A great halo of sculpted gold now hangs above the altar, adorned with the sacred emblems of the Ten.", "Whispers of ancient prayers seem to echo around it."),
		list(8300, "No mortal artisan could recreate the divine craftsmanship now adorning the altar. Every ornament seems touched by a higher hand.", "The air feels sacred, as though the Ten themselves have drawn near."),
		list(10000, "The altar remains, yet its every surface bears an overwhelming display of divine artistry, a testament to the generosity of the faithful and the favour of the Ten.", "The presence of the Ten is overwhelming. Their approval seems to radiate from every sacred ornament."),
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
	offering_rates = list()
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

/obj/structure/altar/proc/reject_offering(obj/item/offering, mob/living/user) // force push...!
	if(!user.dropItemToGround(offering))
		return
	user.visible_message(span_danger("An unseen force shoves [offering] off [src], sending it to the ground!"), span_danger("An unseen force shoves [offering] from my grasp, off [src] and onto the ground!"))
	playsound(src, 'sound/magic/repulse.ogg', 60, TRUE)
	offering.throw_at(get_step(user, get_dir(src, user)), 1, 1)

/obj/structure/altar/attackby(obj/item/offering, mob/living/user, params)
	if(istype(offering, /obj/item/clothing/neck/roguetown/psicross/inhumen) || user.has_status_effect(/datum/status_effect/debuff/altar_thief))
		to_chat(user, span_warning("The altar rejects both you and your \"offering\" tenfold, heretic!"))
		var/turf/target_turf = get_turf(user)
		new /obj/effect/temp_visual/thunderstrike_actual(target_turf)
		playsound(target_turf, 'sound/magic/lightning.ogg', 50)
		user.emote("painscream") // PANTHEON BLAST!!!
		user.adjustFireLoss(10) // astrata
		user.adjustFireLoss(10) // noc
		user.adjustFireLoss(10) // malum
		user.adjustBruteLoss(10) // dendor
		user.adjustBruteLoss(10) // ravox
		user.adjustToxLoss(10) // pestra
		user.adjustOxyLoss(10) // abyssor
		user.adjustOxyLoss(10) // necra
		user.adjustToxLoss(10) // eora
		if(prob(50)) // xylix
			user.adjustBruteLoss(10)
		else
			user.adjustToxLoss(10)
		reject_offering(offering, user)
		return TRUE
	if(HAS_TRAIT(offering, TRAIT_CHURCH_IMPORTED))
		to_chat(user, span_warning("This item is already anointed by the Ten. A small force politely repels it from the altar, rejecting it."))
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
	if(!offering.altar_donor)
		offering.altar_donor = user.real_name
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
		return
	var/mammon = floor(coins.get_real_price())
	if(mammon < 1)
		to_chat(user, span_warning("The altar has no use for worthless coin."))
		reject_offering(coins, user)
		return
	user.visible_message(span_notice("[user] lays coin upon [src]. It slowly evaporates, coalescing into a resplendant mist that melds into the altar, leaving it gleaming all the richer."), span_notice("My coin softens beneath my fingers, melting and melding into the altar. It gleams all the richer for my gift."))
	playsound(src, 'sound/foley/coins1.ogg', 100, TRUE)
	user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)
	qdel(coins)
	tithed_mammon += mammon
	update_splendour_desc()
	GLOB.church_favor.earn(mammon, "UNDIVIDED - ALTAR TITHE")
	SStgui.update_uis(src)

/obj/structure/altar/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	ui_interact(user)

/// thief esc goes here, first we do nothing thus letting any stealing within 10 mins happen scot-free (sans any upgrades that would announce thievery), then if you commit and take another, a public alarm ('red-handed thief'), then if that doesn't stop you, the thief's true name is displayed on the clergy upgrade, n they're given a mark for 45 mins, thing returns TRUE if the theft goes unnoticed.
/obj/structure/altar/proc/handle_theft(mob/living/user, offering_name)

	user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor) // this is warranted, filthy backstabber
	user.remove_stress(/datum/stressevent/gave_altar_offering)
	if(ishuman(user) && is_tennite(user)) // tennites always feel it, noticed or not
		user.add_stress(/datum/stressevent/took_altar_offering)

	if(world.time >= user.altar_theft_window_end) // we count 10 mins from the first theft, further ones don't extend the window, mostly to not discourage TOO much
		user.altar_theft_count = 0
		user.altar_theft_window_end = world.time + ALTAR_THEFT_WINDOW
	user.altar_theft_count++
	if(user.altar_theft_count == 1)
		if(GLOB.church_devotion.has_undivided_upgrade("voice_heavens")) // first one happens as per normal, but happens without causing a commotion aside this upgrade, the soul of this is that you can get away with it if you steal 1 at a time every 10 minutes, or if you drive-by swat and book it, cause at least it was 'just' 1, get it?
			GLOB.church_devotion.notify_clergy("An ethereal voice rings through your head: Someone has stolen [offering_name] from the altar.")
		return TRUE

	var/visible_name = user.get_visible_name()
	var/reported_name = visible_name
	var/role_is = user.get_role_title()
	if(user.altar_theft_count >= 3)
		reported_name = user.real_name
		user.apply_status_effect(/datum/status_effect/debuff/altar_thief) // ser, you have passed the stealing speed limit, ser! you're going to crash into big titty mommy templar, ser! you spammed her like 20 times with your deeds, ser!!! she's reaching ser! you're FUCKED ser!! she wants you PREGNANT!

	playsound(user, pick('sound/effects/thief_alert1.ogg', 'sound/effects/thief_alert2.ogg'), 100, TRUE)
	user.visible_message(span_alert("A THIEF! [html_encode(visible_name)]!"), ignored_mobs = list(user), vision_distance = 5)
	user.apply_status_effect(/datum/status_effect/debuff/thiefalert)
	if(GLOB.church_devotion.has_undivided_upgrade("voice_heavens"))
		GLOB.church_devotion.notify_clergy("An ethereal voice rings through your head: [html_encode(reported_name)], the [html_encode(role_is)], has stolen [offering_name] from the altar!")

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
		offerings += list(list(
			"ref" = REF(offering),
			"name" = offering.name,
			"icon" = offering_icons[offering],
			"donor" = offering.altar_donor,
			"favor_per_minute" = offering_rates[offering],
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
		var/offering_name = html_encode(offering.name)
		user.put_in_hands(offering)
		if(!QDELETED(offering) && offering.loc == src)
			to_chat(user, span_warning("The offering could not be removed from the altar."))
			return FALSE
		var/unnoticed = FALSE
		// The Bishop and Vicar are immune cause we can only hold up to 9?~ offerings and someone has to replace the trashier ones
		if(!has_church_head_authority(user))
			var/took_own = (offering.altar_donor == user.real_name)
			var/is_loyal_clergy = (user.job in GLOB.church_positions) && !HAS_TRAIT(user, TRAIT_EXCOMMUNICATED)
			// Taking back your own offering is never theft. Clergy are never thieves (hopefully).
			if(took_own || is_loyal_clergy)
				if(GLOB.church_devotion.has_undivided_upgrade("voice_heavens"))
					if(took_own)
						GLOB.church_devotion.notify_clergy("An ethereal voice rings through your head: [html_encode(user.real_name)] has taken back their own offering, [offering_name]. Shame on them!")
					else
						GLOB.church_devotion.notify_clergy("An ethereal voice rings through your head: [html_encode(user.real_name)], of the Church, is removing [offering_name] from the altar.")
				// An offering taken back doesn't keep its blessing.
				user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor)
				user.remove_stress(/datum/stressevent/gave_altar_offering)
			else
				unnoticed = handle_theft(user, offering_name)
		if(unnoticed)
			to_chat(user, span_notice("I quietly paw [offering] off the altar."))
		else
			user.visible_message(span_warning("[user] takes [offering] from [src]."), span_warning("I take [offering] from the altar."))
		return TRUE

#undef ALTAR_BASE_FAVOR_PER_MINUTE
#undef ALTAR_FAVOR_VALUE_PER_MINUTE
#undef ALTAR_FAVOR_PROCESS_INTERVAL
#undef ALTAR_MINIMUM_OFFERING_VALUE
#undef TRAIT_ALTAR_DONATED
#undef ALTAR_THEFT_WINDOW
