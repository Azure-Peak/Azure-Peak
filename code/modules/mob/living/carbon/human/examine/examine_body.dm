/mob/living/carbon/human/proc/generate_main_examine_body(mob/user, m1, m2, m3, obscure_name, race_name, origin_name, observer_privilege, list/unknown_names)
	. = list()

	var/datum/component/hag_name/HN = GetComponent(/datum/component/hag_name)
	if((name in unknown_names) && !HN) // the identity datum can set your name to 'unknown' but we do still want full examine unless they're masked
		. += span_info("ø ------------ ø\nThis is <EM>[name]</EM>.")
		. += deadite_examine()
		. += get_ssd_examine_text(m3)
	else if(obscure_name && !client?.prefs?.masked_examine)
		. += span_info("ø ------------ ø\nThis is an unknown <EM>[name]</EM>.")
		. += deadite_examine()
		. += get_ssd_examine_text(m3)
	else
		on_examine_face(user)
		var/used_name = name
		var/used_title = get_role_title()
		if(HAS_TRAIT(src, TRAIT_WELLKNOWN) && used_title == "Licker" && licker_subclass)
			used_title = licker_subclass.name
		if(GLOB.church_election.is_vicar(src))
			used_title = used_title ? "[used_title] Vicar" : "Vicar"
		if(SSticker.rulermob != src)
			if(SSticker.regentmob == src)
				if(src.mind?.has_antag_datum(/datum/antagonist/vampire/lord))
					used_title = "Ancient Lord Regent"
				else
					used_title = "[used_title] Regent"
			else if(src.mind?.has_antag_datum(/datum/antagonist/lich))
				used_title = "Lich"
			else if(src.mind?.has_antag_datum(/datum/antagonist/vampire/lord))
				used_title = "Ancient Lord"
		var/display_as_wanderer = FALSE
		if(observer_privilege)
			used_name = get_unmasked_name()
		var/datum/migrant_role/migrant = migrant_type ? MIGRANT_ROLE(migrant_type) : null
		if(migrant?.job_type == /datum/job/roguetown/migrant)
			if(migrant.show_wanderer_examine)
				display_as_wanderer = TRUE
		else if(job)
			var/datum/job/J = SSjob.GetJob(job)
			if(!J || (J.wanderer_examine && !(HAS_TRAIT(src, TRAIT_WELLKNOWN))))
				display_as_wanderer = TRUE
		if(src.mind?.has_antag_datum(/datum/antagonist/lich))
			display_as_wanderer = FALSE
		if(src.mind?.has_antag_datum(/datum/antagonist/vampire/lord) && SSticker.rulermob != src && SSticker.regentmob != src)
			display_as_wanderer = TRUE
		if(fake_title)
			used_title = fake_title
			display_as_wanderer = FALSE
		var/displayed_headshot
		var/datum/antagonist/vampire/vampireplayer = src.mind?.has_antag_datum(/datum/antagonist/vampire)
		var/datum/antagonist/lich/lichplayer = src.mind?.has_antag_datum(/datum/antagonist/lich)
		if(vampireplayer && (!SEND_SIGNAL(src, COMSIG_DISGUISE_STATUS))&& !isnull(vampire_headshot_link))
			displayed_headshot = src.vampire_headshot_link
		else if (lichplayer && !isnull(src.lich_headshot_link))
			displayed_headshot = src.lich_headshot_link
		else
			displayed_headshot = src.headshot_link

		if ((valid_headshot_link(src, displayed_headshot, TRUE)) && (user.client?.prefs.chatheadshot))
			if(display_as_wanderer)
				. += (span_info("ø ------------ ø\n[chat_headshot(displayed_headshot)]\nThis is <EM>[used_name]</EM>, the wandering [race_name]."))
			else if(used_title)
				. += (span_info("ø ------------ ø\n[chat_headshot(displayed_headshot)]\nThis is <EM>[used_name]</EM>, the [race_name] [used_title]."))
			else
				. += (span_info("ø ------------ ø\n[chat_headshot(displayed_headshot)]\nThis is the <EM>[used_name]</EM>, the [race_name]."))
		else
			if(display_as_wanderer)
				. += (span_info("ø ------------ ø\nThis is <EM>[used_name]</EM>, the wandering [race_name]."))
			else if(used_title)
				. += (span_info("ø ------------ ø\nThis is <EM>[used_name]</EM>, the [race_name] [used_title]."))
			else
				. += (span_info("ø ------------ ø\nThis is the <EM>[used_name]</EM>, the [race_name]."))

		if(HN && HN.identity.name == "Unknown")
			. += (span_redtext("Surely they must have a name, but... I can't seem to recall it?")) // freaky

		var/pronoun
		if(!dna.species.use_skin_tone_wording_for_examine)
			if(user == src)
				pronoun = "I"
			else
				pronoun = capitalize(p_they(TRUE))
		else
			pronoun = capitalize(m2)
		var/wording = (dna.species.use_skin_tone_wording_for_examine ? "[LOWER_TEXT(dna.species.skin_tone_wording)]" : "hail[(user == src) ? "" : "s"] from")
		var/origin
		if(dna.species.use_skin_tone_wording_for_examine)
			if(dna.species.origin == "Unknown")
				origin = span_bold("is implacable..")
			else
				origin = "originates in [origin_name]"
		else
			if(dna.species.origin == "Unknown")
				origin = span_bold("nowhere..")
			else
				origin = dna.species.origin
		var/astratan_symbol
		var/astratan_tooltip
		if(HAS_TRAIT(user, TRAIT_ASTRATAN_AFFINITY) && get_dist(user, src) <= 2)
			if(!HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
				if(issunelf(src) || patron?.type == /datum/patron/divine/astrata)
					astratan_symbol = icon2html('icons/misc/language.dmi', world, "celestial")
					astratan_tooltip = SPAN_TOOLTIP("One of Astrata's [issunelf(src) ? "chosen" : "followers"]", astratan_symbol)
		. += span_info("[pronoun] [wording] [origin]. [astratan_tooltip]")

		if(HAS_TRAIT(src, TRAIT_WITCH))
			if(HAS_TRAIT(user, TRAIT_NOBLE) || HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_WITCH))
				. += span_warning("A witch! Their presence brings an unsettling aura.")
			else if(HAS_TRAIT(user, TRAIT_FREEMAN) || HAS_TRAIT(user, TRAIT_CABAL) || HAS_TRAIT(user, TRAIT_HORDE) || HAS_TRAIT(user, TRAIT_DEPRAVED))
				. += span_notice("A practitioner of the old ways.")
			else
				. += span_notice("Something about them seems... different.")

		if((HAS_TRAIT(user, TRAIT_ANCIENT_HAG) || HAS_TRAIT(user, TRAIT_FEYBOUND) || HAS_TRAIT(user, TRAIT_FEYTOUCHED) || istype(user, /mob/living/carbon/human/species/familiar/fae)) && (HAS_TRAIT(src, TRAIT_FEYBOUND) || HAS_TRAIT(src, TRAIT_FEYTOUCHED)))
			. += span_nicegreen("Someone touched by, or created by fey. Perhaps a vessel of the past, or a deeply affected puppet.")

		if((HAS_TRAIT(user, TRAIT_FEYBOUND) || HAS_TRAIT(user, TRAIT_FEYTOUCHED) ||	istype(user, /mob/living/carbon/human/species/familiar/fae)) && HAS_TRAIT(src, TRAIT_ANCIENT_HAG))
			. += span_nicegreen("A true force of the fey, the mossmother speaks to this one closely.")

		if(GLOB.church_election.is_vicar(src))
			. += span_notice("<b>The acting head of the Church.</b>")

		var/is_ruler = SSticker.rulermob == src
		var/list/standing = list()
		if(is_ruler)
			standing += "<b>The ruler of this land.</b>"
		else if(GLOB.lord_titles[name])
			. += span_notice("[m3] been granted the title of \"[GLOB.lord_titles[name]]\".")

		if(show_descriptors || observer_privilege)
			var/datum/political_faction/faction = political_faction_seen_by(user)
			var/fellow = user != src && is_political_noble(user)
			if(is_political_noble(src) && !is_ruler)
				var/noble_line = "[fellow ? "A fellow" : "A"] noble"
				if(noble_rank > NOBLE_RANK_NONE)
					noble_line += " (<span class='tooltip' title=\"[GLOB.noble_rank_descs[noble_rank]]\">[GLOB.noble_rank_titles[noble_rank]]</span>)"
				if(faction && !faction.examine_text)
					noble_line += " of the [faction.name] faction"
				var/datum/noble_estate/estate = SSeconomy.estates[src]
				if(estate && (fellow || observer_privilege) && !HAS_TRAIT(src, TRAIT_OUTLAW))
					var/estate_name = estate.estate_name()
					if(estate.region_id == ESTATE_LANDLESS)
						noble_line += ", without any significant estates"
					else if(estate_name)
						noble_line += ", with an estate in [estate_name]"
				standing += "[noble_line]."
				if(faction?.examine_text)
					standing += faction.examine_line(TRUE, user == src)
			else if(faction)
				standing += faction.examine_line(is_political_noble(src), user == src)

		if(length(standing))
			. += span_smallnotice(jointext(standing, " "))

		if(HAS_TRAIT(src, TRAIT_RESIDENT))
			. += span_notice("A chartered resident of Azuria.")

		if(HAS_TRAIT(src, TRAIT_AGENT_MERCHANT))
			. += span_notice("An agent of the Azurian Trading Company.")

		if(HAS_TRAIT_FROM(src, TRAIT_BADTRAINER, REF(user)))
			. += span_nicegreen("This is my protégé.")
		else if(HAS_TRAIT_FROM(user, TRAIT_BADTRAINER, REF(src)))
			. += span_nicegreen("This is my mentor.")

		// only bath-house workers and other bath-house agents can recognize bath-house agents
		if(HAS_TRAIT(src, TRAIT_AGENT_BATHHOUSE) && ishuman(user))
			var/mob/living/carbon/human/bath_viewer = user
			if((bath_viewer.job in GLOB.bathhouse_positions) || HAS_TRAIT(bath_viewer, TRAIT_AGENT_BATHHOUSE))
				. += span_notice("[m1] an agent of the Bathhouse.")

		if(HAS_TRAIT(src, TRAIT_ARMOR_BREAK))
			. += span_phobia("[capitalize(m2)] armor hangs on by a thread...")

		if(src.job in GLOB.church_positions)
			if(!HAS_TRAIT(user, TRAIT_CLERGY))
				. += span_notice("A member of the Church of Azuria.")
		else if(HAS_TRAIT(src, TRAIT_AGENT_CHURCH))
			. += span_notice("A benefactor of the Church of Azuria.")

		if(src.job in GLOB.inquisition_positions && !HAS_TRAIT(user, TRAIT_INQUISITION))
			. += span_notice("An adherent of the Holy Otavan Inquisition.")

		if(HAS_TRAIT(src, TRAIT_DEBTOR))
			if(ishuman(user))
				var/mob/living/carbon/human/viewer = user
				var/saw_specific = FALSE
				if(HAS_TRAIT(src, TRAIT_DEBTOR_CHURCH) && (viewer.job in GLOB.church_positions))
					. += span_userdanger("DEFAULT DEBTOR OF THE CHURCH!")
					saw_specific = TRUE
				if(HAS_TRAIT(src, TRAIT_DEBTOR_MERCHANT) && (viewer.job == "Merchant" || viewer.job == "Shophand" || HAS_TRAIT(viewer, TRAIT_AGENT_MERCHANT)))
					. += span_userdanger("DEFAULT DEBTOR OF THE TRADING COMPANY!")
					saw_specific = TRUE
				if(HAS_TRAIT(src, TRAIT_DEBTOR_BATHHOUSE) && (viewer.job == "Bathmaster" || viewer.job == "Bathhouse Attendant" || HAS_TRAIT(viewer, TRAIT_AGENT_BATHHOUSE)))
					. += span_userdanger("DEFAULT DEBTOR OF THE BATHHOUSE!")
					saw_specific = TRUE
				if(!saw_specific && HAS_TRAIT(src, TRAIT_DEBTOR_CROWN))
					if((viewer.job in GLOB.garrison_positions) || (viewer.job in GLOB.retinue_positions) || (viewer.job in GLOB.courtier_positions) || (viewer.job in GLOB.noble_positions))
						. += span_userdanger("DEFAULT DEBTOR OF THE CROWN!")

		if(name in GLOB.excommunicated_players)
			. += span_userdanger("HERETIC! SHAME!")

		if(HAS_TRAIT(src, TRAIT_EXCOMMUNICATED))
			. += span_userdanger("EXCOMMUNICATED! SHAME!")
		if(name in GLOB.outlawed_players)
			. += span_userdanger("OUTLAW!")
		if(wear_neck && istype(wear_neck, /obj/item/clothing/neck/roguetown/collar/prisoner))
			var/obj/item/clothing/neck/roguetown/collar/prisoner/castifico_collar = wear_neck
			var/collar_faction = "unknown"
			switch(castifico_collar.issuing_faction)
				if("crown")
					collar_faction = "the Justiciary of Azuria"
				if("church")
					collar_faction = "the Church of the Ten"
				if("inquisition")
					collar_faction = "the Otavan Inquisition"
			. += span_greentext("[m1] wearing a castifico collar with markings belonging to [collar_faction]!")

		. += deadite_examine()
		. += get_ssd_examine_text(m3)

		var/datum/antagonist/vampire/vamp_inspect_vlord = src.mind?.has_antag_datum(/datum/antagonist/vampire/lord)
		if(vamp_inspect_vlord && (!SEND_SIGNAL(src, COMSIG_DISGUISE_STATUS)))
			. += span_userdanger("A MONSTER!")

		if(HAS_TRAIT(src, TRAIT_ARREARS))
			if(ishuman(user))
				var/mob/living/carbon/human/viewer = user
				if((viewer.job in GLOB.garrison_positions) || (viewer.job in GLOB.retinue_positions) || (viewer.job in GLOB.courtier_positions) || (viewer.job in GLOB.noble_positions))
					. += span_smallred("Destitute..")

		if(length(GLOB.tennite_schisms))
			var/datum/tennite_schism/S = GLOB.tennite_schisms[1]
			var/user_side = (WEAKREF(user) in S.supporters_astrata) ? "astrata" : (WEAKREF(user) in S.supporters_challenger) ? "challenger" : null
			var/mob_side = (WEAKREF(src) in S.supporters_astrata) ? "astrata" : (WEAKREF(src) in S.supporters_challenger) ? "challenger" : null

			if(user_side && mob_side)
				var/datum/patron/their_god = (mob_side == "astrata") ? S.astrata_god.resolve() : S.challenger_god.resolve()
				if(their_god)
					. += (user_side == mob_side) ? span_notice("Fellow [their_god.name] supporter!") : span_userdanger("Vile [their_god.name] supporter!")

		if(ishuman(user))
			var/mob/living/carbon/human/H = user
			if(H.marriedto == name)
				. += span_love("It's my spouse.")

		if(HAS_TRAIT(user, TRAIT_JUSTICARSIGHT) && !HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
			for(var/datum/bounty/b in GLOB.head_bounties)
				if(b.target == real_name)
					. += span_syndradio("[m3] a bounty on [m2] head of [b.amount] mammon for [b.reason], issued by [b.employer].")
					break

		if(name in GLOB.court_agents)
			var/datum/job/J = SSjob.GetJob(user.mind?.assigned_role)
			if(J?.department_flag & GARRISON || J?.department_flag & NOBLEMEN || J?.department_flag & COURTIERS || J?.department_flag & RETINUE)
				. += span_greentext("<b>[m1] an agent of the court!</b>")

		if(user != src && !HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
			if(has_flaw(/datum/charflaw/addiction/lovefiend) && user.has_flaw(/datum/charflaw/addiction/lovefiend))
				. += span_aiprivradio("[m1] as lovesick as I.")

			if(has_flaw(/datum/charflaw/addiction/junkie) && user.has_flaw(/datum/charflaw/addiction/junkie))
				. += span_deadsay("[m1] carrying the same dust marks on their nose as I.")

			if(has_flaw(/datum/charflaw/addiction/smoker) && user.has_flaw(/datum/charflaw/addiction/smoker))
				. += span_suppradio("[m1] enveloped by the familiar, faint stench of smoke. I know it well.")

			if(has_flaw(/datum/charflaw/addiction/alcoholic) && user.has_flaw(/datum/charflaw/addiction/alcoholic))
				. += span_syndradio("[m1] struggling to hide the hangover, and the stench of spirits. We're alike.")

			if(user.has_flaw(/datum/charflaw/addiction/factionalist))
				var/datum/charflaw/addiction/factionalist/pflaw = user.get_flaw(/datum/charflaw/addiction/factionalist)
				if(ishuman(user))
					if(has_flaw(/datum/charflaw/addiction/factionalist))
						. += span_nicegreen("[m1] is the kind who sticks to their own. I understand.")
						user.sate_addiction(/datum/charflaw/addiction/factionalist)
					else if(pflaw)
						if(pflaw.check_faction(src))
							. += span_nicegreen("One of my own.")
							user.sate_addiction(/datum/charflaw/addiction/factionalist)
						else
							user.add_stress(/datum/stressevent/paracrowd)

			if(has_flaw(/datum/charflaw/addiction/masochist) && user.has_flaw(/datum/charflaw/addiction/sadist))
				. += span_secradio("[m1] marked by scars inflicted for pleasure. A delectable target for my urges.")

			if(has_flaw(/datum/charflaw/addiction/sadist) && user.has_flaw(/datum/charflaw/addiction/masochist))
				. += span_secradio("[m1] looking with eyes filled with a desire to inflict pain. So exciting.")

			if(has_flaw(/datum/charflaw/addiction/thrillseeker) && user.has_flaw(/datum/charflaw/addiction/thrillseeker))
				. += span_rose("[m1] twitching for a thrilling fight. So am I.")

			if(user.has_flaw(/datum/charflaw/averse))
				var/datum/charflaw/averse/averseflaw = user.get_flaw(/datum/charflaw/averse)
				if(averseflaw?.check_aversion(user, src))
					user.add_stress(/datum/stressevent/averse)
					. += span_secradio("One of <b>them...</b>")

			if(user.has_flaw(/datum/charflaw/addiction/voyeur) && get_dist(src, user) <= 3)
				if(charflaws.len)
					var/list/vice_desc = list()
					for(var/datum/charflaw/cf in charflaws)
						if(cf.voyeur_descriptor)
							vice_desc.Add(cf.voyeur_descriptor)
					if(length(vice_desc))
						. += span_voyeurvice("[m1] [english_list(vice_desc)]...")

			if(has_flaw(/datum/charflaw/sleepless) && HAS_TRAIT(user, TRAIT_INK_AFFINITY))
				. += span_secradio("[m1] forsaken by the Dream, sleep escapes them entirely.")

			if(HAS_TRAIT(user, TRAIT_EMPATH) && HAS_TRAIT(src, TRAIT_PERMAMUTE))
				. += span_notice("[m3] no voice. [m1] mute!") // [they have] no voice [they are] mute.

		var/villain_text = get_villain_text(user)
		if(villain_text)
			. += villain_text
		var/heretic_text = get_heretic_text(user)
		if(heretic_text)
			. += span_notice(heretic_text)
		var/inquisition_text = get_inquisition_text(user)
		if(inquisition_text)
			. +=span_notice(inquisition_text)
		var/clergy_text = get_clergy_text(user)
		if(clergy_text)
			. +=span_notice(clergy_text)

		if (HAS_TRAIT(src, TRAIT_LEPROSY))
			. += span_necrosis("A LEPER...")

		var/we_got_spooked
		if (HAS_TRAIT(src, TRAIT_BEAUTIFUL_UNCANNY) && user != src)
			we_got_spooked = prob(50)
			if(we_got_spooked)
				user.add_stress(/datum/stressevent/uncanny)
			else
				user.add_stress(/datum/stressevent/beautiful)

		if (HAS_TRAIT(src, TRAIT_BEAUTIFUL) || HAS_TRAIT(src, TRAIT_BEAUTIFUL_UNCANNY) || (issunelf(src) && issunelf(user)))
			switch (pronouns)
				if (HE_HIM)
					. += span_beautiful_masc("[m1] handsome! [we_got_spooked ? "...Something is deeply wrong." : ""]")
				if (SHE_HER)
					. += span_beautiful_fem("[m1] beautiful! [we_got_spooked ? "...Something is deeply wrong." : ""]")
				if (THEY_THEM, IT_ITS)
					. += span_beautiful_nb("[m1] good-looking! [we_got_spooked ? "...Something is deeply wrong." : ""]")

		if (HAS_TRAIT(src, TRAIT_UNSEEMLY))
			switch (pronouns)
				if (HE_HIM)
					. += span_redtext("[m1] revolting!")
				if (SHE_HER)
					. += span_redtext("[m1] repugnant!")
				if (THEY_THEM, IT_ITS)
					. += span_redtext("[m1] repulsive!")

		var/datum/antagonist/vampire/vamp_inspect =src.mind?.has_antag_datum(/datum/antagonist/vampire)
		if(vamp_inspect && (!SEND_SIGNAL(src, COMSIG_DISGUISE_STATUS)))
			. += span_redtext("[m3] strange glowing eyes and fangs!")

		if(HAS_TRAIT(src, TRAIT_DNR) && src != user)
			if(!HAS_TRAIT(user, TRAIT_DEATHSIGHT))
				if(src.stat == DEAD)
					if(HAS_TRAIT_FROM_ONLY(src, TRAIT_DNR, GRAGGAR_ASSASSINATED))
						. += span_cult("A ghastly red-mist spills from their chest. Their soul yearns to be returned to their body...")
					else
						. += span_danger("Their body holds not even a glimmer of life. No miracle or medicine can bring them back.")
				else if(user.get_skill_level(/datum/skill/misc/medicine) >= SKILL_LEVEL_EXPERT)
					. += span_danger("Their humors are visibly unbalanced. This will be their only chance at lyfe.")
			else if(HAS_TRAIT(user, TRAIT_DEATHSIGHT))
				if(HAS_TRAIT_FROM_ONLY(src, TRAIT_DNR, GRAGGAR_ASSASSINATED))
					. += span_cult("Their soul is screaming! It's been stolen by an Assassin of Graggar! Find and destroy the dagger that contains it to bring them back!")
				else
					. += span_danger("They extrude a pale aura. Their soul [stat == DEAD ? "was not" : "is not"] clean. This [stat == DEAD ? "was" : "is"] their only chance at lyfe.")

	if (HAS_TRAIT(src, TRAIT_CRITICAL_WEAKNESS) && (!HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS)))
		if(isliving(user))
			var/mob/living/L = user
			if(L.STAINT > 9 && L.STAPER > 9)
				. += span_redtext("<i>[m1] critically fragile!</i>")

	var/medical_text = ""
	if(Adjacent(user))
		if(observer_privilege)
			var/static/list/check_zones = list(
				BODY_ZONE_HEAD,
				BODY_ZONE_CHEST,
				BODY_ZONE_R_ARM,
				BODY_ZONE_L_ARM,
				BODY_ZONE_R_LEG,
				BODY_ZONE_L_LEG,
			)
			for(var/zone in check_zones)
				var/obj/item/bodypart/bodypart = get_bodypart(zone)
				if(!bodypart)
					continue
				. += "<a href='?src=[REF(src)];inspect_limb=[zone]'>Inspect [parse_zone(zone)]</a>"
			. += "<a href='?src=[REF(src)];check_hb=1'>Check Heartbeat</a>"
		else
			var/checked_zone = check_zone(user.zone_selected)
			var/heartbeat
			if(!(mobility_flags & MOBILITY_STAND) && user != src && (user.zone_selected == BODY_ZONE_CHEST))
				heartbeat = "<a href='?src=[REF(src)];check_hb=1'>Listen to Heartbeat</a>"
			medical_text = "[heartbeat ? "[heartbeat] | " : ""]<a href='?src=[REF(src)];inspect_limb=[checked_zone]'>Inspect [parse_zone(checked_zone)]</a>"

	. += medical_text

	var/showassess = FALSE
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(get_dist(src, H) <= ((2 + clamp(floor(((H.STAPER - 10))),-1, 4)) + HAS_TRAIT(user, TRAIT_INTELLECTUAL)))
			showassess = TRUE

	if((!obscure_name || client?.prefs.masked_examine) && (flavortext || headshot_link || ooc_notes))
		. += "<a href='?src=[REF(src)];task=view_headshot;'>Examine closer</a> [showassess ? " | <a href='?src=[REF(src)];task=assess;'>Assess</a>" : ""]"

	if(length(rumour_cached) || length(noble_gossip_cached))
		if(!obscure_name || (obscure_name && client?.prefs.masked_examine) || observer_privilege)
			. += "<a href='?src=[REF(src)];task=view_rumours_gossip;'>Recall Rumours & Gossip</a>"

	// Secrets
	var/list/known_secrets = get_examine_secrets_for(user)
	if(length(known_secrets))
		if(!obscure_name || (obscure_name && client?.prefs.masked_examine) || observer_privilege)
			. += "<a href='?src=[REF(src)];task=view_secrets;'>Recall Secrets</a>"
