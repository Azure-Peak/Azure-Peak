/mob/living/carbon/human/examine(mob/user)
	// Every sentence below goes through these, so it reads correctly for any pronouns and in first person on ourselves.
	var/self = (user == src)
	var/they = self ? "I" : p_they(TRUE)
	var/their = self ? "my" : p_their()
	var/Their = capitalize(their)
	var/them = self ? "me" : p_them()
	var/they_are = self ? "I am" : "[they] [p_are()]"
	var/they_have = self ? "I have" : "[they] [p_have()]"
	var/verb_s = self ? "" : p_s()

	var/mob/living/living_user = isliving(user) ? user : null
	var/mob/living/carbon/human/human_user = ishuman(user) ? user : null
	var/observer_privilege = isobserver(user)
	var/meek = HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS)
	var/datum/antagonist/maniac/maniac = user.mind?.has_antag_datum(/datum/antagonist/maniac) //obfusicate examining other races

	var/is_smart = FALSE
	var/is_stupid = FALSE
	var/is_normal = FALSE
	var/guarded = FALSE
	if(human_user)
		is_smart = HAS_TRAIT(human_user, TRAIT_INTELLECTUAL) || human_user.get_skill_level(/datum/skill/craft/blacksmithing) >= SKILL_LEVEL_EXPERT
		is_stupid = !is_smart && ((human_user.STAINT - 10) + round((human_user.STAPER - 10) / 2) + human_user.get_skill_level(/datum/skill/misc/reading)) < 0
		is_normal = ((human_user.STAINT - 10) + (human_user.STAPER - 10) + human_user.get_skill_level(/datum/skill/misc/reading)) >= 5
		guarded = !self && meek

	var/title // Heads the examine box with top examine, or opens the closing section about who they are without it.
	var/list/identity = list()
	var/list/alarms = list()
	var/list/standing = list()
	var/list/looks = list()
	var/list/look_blocks = list() // Descriptors and pose, which are block elements and can't sit inside the span.
	var/list/gear = list()
	var/list/linked_items = list() // REFs of the items linked in this examine; the only ones this viewer's links may open.
	var/list/condition = list() // Soul and body: wounds, blood, limbs.
	var/list/state = list() // Needs, mood and consciousness.
	var/list/effects = list() // Status effects.
	var/list/insights = list()
	var/list/interactions = list() // Clickable lines, gathered at the bottom.
	var/list/action_links = list()

	// ------ Identity: who this is and how they stand with the viewer. Appearance: how they look ------

	var/race_name = "<a href='?src=[REF(src)];species_lore=1'><u>[dna.species.race_title || dna.species.name]</u></A>"
	var/origin_name = "<a href='?src=[REF(src)];origin_lore=1'><u>[dna.species.origin]</u></A>"
	//outwards examine obfusicates
	if(!self && !observer_privilege) //don't obfusicate in dchat
		if(maniac)
			race_name = "disgusting pig"
		if(user.mind?.has_antag_datum(/datum/antagonist/zombie)) //obfusicate examining other races
			race_name = span_boldred("[pick("Shambling Thing", "Taut Thing", "Decrepit Thing", "Wyrd thing", "UHHHHHHH...", "Something", "Walking Thing", "Decaying Thing")]")
			origin_name = "[pick("what..", "huh..", "remember..", "home..", "hell..", "heaven..", "where..", "here..", "somewhere..", "where am I..")]" //confused walking corpse hours
	//inwards I.E we don't show race of these antags, but examining others shows their races
	if(mind?.has_antag_datum(/datum/antagonist/lich))
		race_name = span_boldred("[pick("Ancient Skeleton", "Unnatural Skeleton", "Decrepit Skeleton")]")
	else if(mind?.has_antag_datum(/datum/antagonist/skeleton))
		race_name = span_boldred("[pick("Shambling Skeleton", "Ancient Skeleton", "Taut Skeleton", "Decrepit Skeleton")]")

	var/static/list/unknown_names = list(
		"Unknown",
		"Unknown Man",
		"Unknown Woman",
	)
	var/masked = get_face_name("U") != get_unmasked_name() // 'U' is an impossible name to actually enter; thus, setting that as the default will properly differentiate between having the name 'Unknown' and being masked
	var/obscure_name = !observer_privilege && (HAS_TRAIT(user, TRAIT_PROSOPAGNOSIA) || masked)
	var/datum/component/hag_name/hag_name = GetComponent(/datum/component/hag_name)

	if((name in unknown_names) && !hag_name) // the identity datum can set your name to 'unknown' but we do still want full examine unless they're masked
		title = "This is [name == "Unknown" ? "someone <EM>Unknown</EM>" : "an <EM>[name]</EM>"]."
	else if(obscure_name && !client?.prefs?.masked_examine)
		title = "This is an unknown <EM>[name]</EM>."
	else
		if(human_user)
			if(client)
				human_user.mind?.i_know_person(src)
			if(human_user.has_flaw(/datum/charflaw/paranoid) && (STASTR - human_user.STASTR) > 1 && !has_flaw(/datum/charflaw/paranoid)) //The weak should fear the strong..
				human_user.add_stress(/datum/stressevent/parastr)
			if(HAS_TRAIT(human_user, TRAIT_JESTERPHOBIA) && job == "Jester")
				human_user.add_stress(/datum/stressevent/jesterphobia)
			if(!self)
				if(HAS_TRAIT(src, TRAIT_BEAUTIFUL))
					human_user.add_stress(/datum/stressevent/beautiful)
				if(HAS_TRAIT(src, TRAIT_UNSEEMLY) && !HAS_TRAIT(human_user, TRAIT_UNSEEMLY))
					human_user.add_stress(/datum/stressevent/unseemly)
				if(HAS_TRAIT(src, TRAIT_LEPROSY))
					human_user.add_stress(/datum/stressevent/leprosy)
			if(HAS_TRAIT(human_user, TRAIT_XYLIX) && !human_user.has_status_effect(/datum/status_effect/buff/xylix_joy) && human_user.has_stress_event(/datum/stressevent/beautiful))
				human_user.apply_status_effect(/datum/status_effect/buff/xylix_joy)
				to_chat(human_user, span_info("[Their] beauty brings a smile to my face, and fortune to my steps!"))

		var/datum/antagonist/vampire/vampire_datum = mind?.has_antag_datum(/datum/antagonist/vampire)
		var/datum/antagonist/vampire/lord/vampire_lord_datum = mind?.has_antag_datum(/datum/antagonist/vampire/lord)
		var/datum/antagonist/lich/lich_datum = mind?.has_antag_datum(/datum/antagonist/lich)
		var/disguised = SEND_SIGNAL(src, COMSIG_DISGUISE_STATUS)

		var/used_title = get_role_title()
		if(HAS_TRAIT(src, TRAIT_WELLKNOWN) && used_title == "Licker" && licker_subclass)
			used_title = licker_subclass.name
		var/is_vicar = GLOB.church_election.is_vicar(src)
		if(is_vicar)
			used_title = used_title ? "[used_title] Vicar" : "Vicar"
		if(SSticker.rulermob != src)
			if(SSticker.regentmob == src)
				used_title = vampire_lord_datum ? "Ancient Lord Regent" : "[used_title] Regent"
			else if(lich_datum)
				used_title = "Lich"
			else if(vampire_lord_datum)
				used_title = "Ancient Lord"

		var/display_as_wanderer = FALSE
		var/datum/migrant_role/migrant = migrant_type ? MIGRANT_ROLE(migrant_type) : null
		if(migrant?.job_type == /datum/job/roguetown/migrant)
			display_as_wanderer = migrant.show_wanderer_examine
		else if(job)
			var/datum/job/job_datum = SSjob.GetJob(job)
			display_as_wanderer = !job_datum || (job_datum.wanderer_examine && !HAS_TRAIT(src, TRAIT_WELLKNOWN))
		if(lich_datum)
			display_as_wanderer = FALSE
		if(vampire_lord_datum && SSticker.rulermob != src && SSticker.regentmob != src)
			display_as_wanderer = TRUE
		if(fake_title)
			used_title = fake_title
			display_as_wanderer = FALSE

		var/displayed_headshot = headshot_link
		if(vampire_datum && !disguised && !isnull(vampire_headshot_link))
			displayed_headshot = vampire_headshot_link
		else if(lich_datum && !isnull(lich_headshot_link))
			displayed_headshot = lich_headshot_link

		var/title_text = race_name
		if(display_as_wanderer)
			title_text = "wandering [race_name]"
		else if(used_title)
			title_text = "[race_name] [used_title]"
		if(valid_headshot_link(src, displayed_headshot, TRUE) && user.client?.prefs.chatheadshot)
			identity += chat_headshot(displayed_headshot)
		title = "This is <EM>[observer_privilege ? get_unmasked_name() : name]</EM>, the [title_text]."
		if(hag_name?.identity.name == "Unknown")
			identity += span_redtext("Surely [they] must have a name, but... I can't seem to recall it?") // freaky

		var/origin_text
		if(dna.species.use_skin_tone_wording_for_examine)
			var/origin_clause = dna.species.origin == "Unknown" ? span_bold("is implacable..") : "originates in [origin_name]"
			origin_text = "[Their] [LOWER_TEXT(dna.species.skin_tone_wording)] [origin_clause]."
		else
			origin_text = "[they] hail[verb_s] from [dna.species.origin == "Unknown" ? span_bold("nowhere..") : dna.species.origin]."
		if(HAS_TRAIT(user, TRAIT_ASTRATAN_AFFINITY) && get_dist(user, src) <= 2 && !meek && (issunelf(src) || patron?.type == /datum/patron/divine/astrata))
			origin_text += " [SPAN_TOOLTIP("One of Astrata's [issunelf(src) ? "chosen" : "followers"]", icon2html('icons/misc/language.dmi', world, "celestial"))]"
		identity += span_info(origin_text)

		if(HAS_TRAIT(src, TRAIT_WITCH))
			if(HAS_TRAIT(user, TRAIT_NOBLE) || HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_WITCH))
				standing += span_warning("A witch! [Their] presence brings an unsettling aura.")
			else if(HAS_TRAIT(user, TRAIT_FREEMAN) || HAS_TRAIT(user, TRAIT_CABAL) || HAS_TRAIT(user, TRAIT_HORDE) || HAS_TRAIT(user, TRAIT_DEPRAVED))
				standing += span_notice("A practitioner of the old ways.")
			else
				standing += span_notice("Something about [them] seems... different.")

		var/user_is_fey_touched = HAS_TRAIT(user, TRAIT_FEYBOUND) || HAS_TRAIT(user, TRAIT_FEYTOUCHED) || istype(user, /mob/living/carbon/human/species/familiar/fae)
		if((user_is_fey_touched || HAS_TRAIT(user, TRAIT_ANCIENT_HAG)) && (HAS_TRAIT(src, TRAIT_FEYBOUND) || HAS_TRAIT(src, TRAIT_FEYTOUCHED)))
			standing += span_nicegreen("Someone touched by, or created by fey. Perhaps a vessel of the past, or a deeply affected puppet.")
		if(user_is_fey_touched && HAS_TRAIT(src, TRAIT_ANCIENT_HAG))
			standing += span_nicegreen("A true force of the fey, the mossmother speaks to this one closely.")

		if(is_vicar)
			standing += span_notice("<b>The acting head of the Church.</b>")

		var/is_ruler = SSticker.rulermob == src
		if(is_ruler)
			standing += span_notice("<b>The ruler of this land.</b>")
		else if(GLOB.lord_titles[name])
			standing += span_notice("[they_have] been granted the title of \"[GLOB.lord_titles[name]]\".")

		if(show_descriptors || observer_privilege)
			var/datum/political_faction/faction = political_faction_seen_by(user)
			var/fellow = !self && is_political_noble(user)
			if(is_political_noble(src) && !is_ruler)
				var/noble_line = "[fellow ? "A fellow" : "A"] noble"
				if(noble_rank > NOBLE_RANK_NONE)
					noble_line += " ([SPAN_TOOLTIP(GLOB.noble_rank_descs[noble_rank], GLOB.noble_rank_titles[noble_rank])])"
				if(faction && !faction.examine_text)
					noble_line += " of the [faction.name] faction"
				var/datum/noble_estate/estate = SSeconomy.estates[src]
				if(estate && (fellow || observer_privilege) && !HAS_TRAIT(src, TRAIT_OUTLAW))
					var/estate_name = estate.estate_name()
					if(estate.region_id == ESTATE_LANDLESS)
						noble_line += ", without any significant estates"
					else if(estate_name)
						noble_line += ", with an estate in [estate_name]"
				standing += span_notice("[noble_line].")
				if(faction?.examine_text)
					standing += span_notice(faction.examine_line(TRUE, self))
			else if(faction && faction.id != POLITICAL_FACTION_NEUTRAL) // Neutrality only says something about a noble.
				standing += span_notice(faction.examine_line(is_political_noble(src), self))

		if(HAS_TRAIT(src, TRAIT_RESIDENT))
			standing += span_notice("A chartered resident of Azuria.")
		if(HAS_TRAIT(src, TRAIT_AGENT_MERCHANT))
			standing += span_notice("An agent of the Azurian Trading Company.")
		if(HAS_TRAIT_FROM(src, TRAIT_BADTRAINER, REF(user)))
			standing += span_nicegreen("This is my protégé.")
		else if(HAS_TRAIT_FROM(user, TRAIT_BADTRAINER, REF(src)))
			standing += span_nicegreen("This is my mentor.")
		// only bath-house workers and other bath-house agents can recognize bath-house agents
		if(HAS_TRAIT(src, TRAIT_AGENT_BATHHOUSE) && human_user && ((human_user.job in GLOB.bathhouse_positions) || HAS_TRAIT(human_user, TRAIT_AGENT_BATHHOUSE)))
			standing += span_notice("[they_are] an agent of the Bathhouse.")
		if(HAS_TRAIT(src, TRAIT_ARMOR_BREAK))
			condition += "[Their] armor hangs on by a thread..."
		if(job in GLOB.church_positions)
			if(!HAS_TRAIT(user, TRAIT_CLERGY))
				standing += span_notice("A member of the Church of Azuria.")
		else if(HAS_TRAIT(src, TRAIT_AGENT_CHURCH))
			standing += span_notice("A benefactor of the Church of Azuria.")
		if((job in GLOB.inquisition_positions) && !HAS_TRAIT(user, TRAIT_INQUISITION))
			standing += span_notice("An adherent of the Holy Otavan Inquisition.")

		var/user_serves_crown = human_user && ((human_user.job in GLOB.garrison_positions) || (human_user.job in GLOB.retinue_positions) || (human_user.job in GLOB.courtier_positions) || (human_user.job in GLOB.noble_positions))
		if(HAS_TRAIT(src, TRAIT_DEBTOR) && human_user)
			var/saw_specific = FALSE
			if(HAS_TRAIT(src, TRAIT_DEBTOR_CHURCH) && (human_user.job in GLOB.church_positions))
				alarms += span_userdanger("DEFAULT DEBTOR OF THE CHURCH!")
				saw_specific = TRUE
			if(HAS_TRAIT(src, TRAIT_DEBTOR_MERCHANT) && (human_user.job == "Merchant" || human_user.job == "Shophand" || HAS_TRAIT(human_user, TRAIT_AGENT_MERCHANT)))
				alarms += span_userdanger("DEFAULT DEBTOR OF THE TRADING COMPANY!")
				saw_specific = TRUE
			if(HAS_TRAIT(src, TRAIT_DEBTOR_BATHHOUSE) && (human_user.job == "Bathmaster" || human_user.job == "Bathhouse Attendant" || HAS_TRAIT(human_user, TRAIT_AGENT_BATHHOUSE)))
				alarms += span_userdanger("DEFAULT DEBTOR OF THE BATHHOUSE!")
				saw_specific = TRUE
			if(!saw_specific && HAS_TRAIT(src, TRAIT_DEBTOR_CROWN) && user_serves_crown)
				alarms += span_userdanger("DEFAULT DEBTOR OF THE CROWN!")

		if(name in GLOB.excommunicated_players)
			alarms += span_userdanger("HERETIC! SHAME!")
		if(HAS_TRAIT(src, TRAIT_EXCOMMUNICATED))
			alarms += span_userdanger("EXCOMMUNICATED! SHAME!")
		if(name in GLOB.outlawed_players)
			alarms += span_userdanger("OUTLAW!")
		if(istype(wear_neck, /obj/item/clothing/neck/roguetown/collar/prisoner))
			var/obj/item/clothing/neck/roguetown/collar/prisoner/castifico_collar = wear_neck
			var/collar_faction = "unknown"
			switch(castifico_collar.issuing_faction)
				if("crown")
					collar_faction = "the Justiciary of Azuria"
				if("church")
					collar_faction = "the Church of the Ten"
				if("inquisition")
					collar_faction = "the Otavan Inquisition"
			standing += span_greentext("[they_are] wearing a castifico collar with markings belonging to [collar_faction]!")
		if(vampire_lord_datum && !disguised)
			alarms += span_userdanger("A MONSTER!")
		if(HAS_TRAIT(src, TRAIT_ARREARS) && user_serves_crown)
			standing += span_smallred("Destitute..")

		if(length(GLOB.tennite_schisms))
			var/datum/tennite_schism/schism = GLOB.tennite_schisms[1]
			var/user_side = (WEAKREF(user) in schism.supporters_astrata) ? "astrata" : (WEAKREF(user) in schism.supporters_challenger) ? "challenger" : null
			var/mob_side = (WEAKREF(src) in schism.supporters_astrata) ? "astrata" : (WEAKREF(src) in schism.supporters_challenger) ? "challenger" : null
			if(user_side && mob_side)
				var/datum/patron/their_god = (mob_side == "astrata") ? schism.astrata_god.resolve() : schism.challenger_god.resolve()
				if(their_god)
					standing += (user_side == mob_side) ? span_notice("Fellow [their_god.name] supporter!") : span_userdanger("<b>Vile [their_god.name] supporter!</b>")

		var/family_relation
		if(human_user && !self)
			family_relation = ducal_family_relationship(ducal_family_role(human_user), ducal_family_role(src), GLOB.ducal_heir_relationship, pronouns)
			if(family_relation)
				standing += span_love(family_relation)
		if(human_user?.marriedto == name && !(family_relation in list("My husband.", "My wife.", "My spouse.")))
			standing += span_love("It's my spouse.")

		if(HAS_TRAIT(user, TRAIT_JUSTICARSIGHT) && !meek)
			for(var/datum/bounty/bounty in GLOB.head_bounties)
				if(bounty.target == real_name)
					standing += span_syndradio("[they_have] a bounty on [their] head of [bounty.amount] mammon for [bounty.reason], issued by [bounty.employer].")
					break

		if(name in GLOB.court_agents)
			var/datum/job/user_job = SSjob.GetJob(user.mind?.assigned_role)
			if(user_job?.department_flag & GARRISON || user_job?.department_flag & NOBLEMEN || user_job?.department_flag & COURTIERS || user_job?.department_flag & RETINUE)
				standing += span_greentext("<b>[they_are] an agent of the court!</b>")

		// Kindred vices
		if(!self && !meek)
			if(has_flaw(/datum/charflaw/addiction/lovefiend) && user.has_flaw(/datum/charflaw/addiction/lovefiend))
				standing += span_aiprivradio("[they_are] as lovesick as I.")
			if(has_flaw(/datum/charflaw/addiction/junkie) && user.has_flaw(/datum/charflaw/addiction/junkie))
				standing += span_deadsay("[they_are] carrying the same dust marks on [their] nose as I.")
			if(has_flaw(/datum/charflaw/addiction/smoker) && user.has_flaw(/datum/charflaw/addiction/smoker))
				standing += span_suppradio("[they_are] enveloped by the familiar, faint stench of smoke. I know it well.")
			if(has_flaw(/datum/charflaw/addiction/alcoholic) && user.has_flaw(/datum/charflaw/addiction/alcoholic))
				standing += span_syndradio("[they_are] struggling to hide the hangover, and the stench of spirits. We're alike.")
			if(human_user && user.has_flaw(/datum/charflaw/addiction/factionalist))
				var/datum/charflaw/addiction/factionalist/faction_flaw = user.get_flaw(/datum/charflaw/addiction/factionalist)
				if(has_flaw(/datum/charflaw/addiction/factionalist))
					standing += span_nicegreen("[they_are] the kind who stick[verb_s] to [their] own. I understand.")
					user.sate_addiction(/datum/charflaw/addiction/factionalist)
				else if(faction_flaw)
					if(faction_flaw.check_faction(src))
						standing += span_nicegreen("One of my own.")
						user.sate_addiction(/datum/charflaw/addiction/factionalist)
					else
						user.add_stress(/datum/stressevent/paracrowd)
			if(has_flaw(/datum/charflaw/addiction/masochist) && user.has_flaw(/datum/charflaw/addiction/sadist))
				standing += span_secradio("[they_are] marked by scars inflicted for pleasure. A delectable target for my urges.")
			if(has_flaw(/datum/charflaw/addiction/sadist) && user.has_flaw(/datum/charflaw/addiction/masochist))
				standing += span_secradio("[they_are] looking with eyes filled with a desire to inflict pain. So exciting.")
			if(has_flaw(/datum/charflaw/addiction/thrillseeker) && user.has_flaw(/datum/charflaw/addiction/thrillseeker))
				standing += span_rose("[they_are] twitching for a thrilling fight. So am I.")
			if(user.has_flaw(/datum/charflaw/averse))
				var/datum/charflaw/averse/averse_flaw = user.get_flaw(/datum/charflaw/averse)
				if(averse_flaw?.check_aversion(user, src))
					user.add_stress(/datum/stressevent/averse)
					standing += span_secradio("One of <b>them...</b>")
			if(user.has_flaw(/datum/charflaw/addiction/voyeur) && get_dist(src, user) <= 3 && length(charflaws))
				var/list/vice_descriptors = list()
				for(var/datum/charflaw/flaw in charflaws)
					if(flaw.voyeur_descriptor)
						vice_descriptors += flaw.voyeur_descriptor
				if(length(vice_descriptors))
					standing += span_voyeurvice("[they_are] [english_list(vice_descriptors)]...")
			if(has_flaw(/datum/charflaw/sleepless) && HAS_TRAIT(user, TRAIT_INK_AFFINITY))
				standing += span_secradio("[they_are] forsaken by the Dream, sleep escapes [them] entirely.")
			if(HAS_TRAIT(user, TRAIT_EMPATH) && HAS_TRAIT(src, TRAIT_PERMAMUTE))
				standing += span_notice("[they_have] no voice. [they_are] mute!") // [they have] no voice [they are] mute.

		// Antagonist and faction recognition
		var/villain_text = get_villain_text(user)
		if(villain_text)
			alarms += villain_text

		if(!meek)
			var/list/heretic_lines = list()
			var/seer = HAS_TRAIT(user, TRAIT_HERETIC_SEER)
			if(HAS_TRAIT(src, TRAIT_DUSTRUNNER))
				if(HAS_TRAIT(user, TRAIT_DUSTRUNNER))
					heretic_lines += "Fellow runner. The dust moves."
				else if(living_user?.patron?.type == /datum/patron/inhumen/matthios)
					heretic_lines += "A Guild runner, by the look of [them]."
				else if(user.job in GLOB.bathhouse_positions)
					heretic_lines += "One of the Guild's runners. I know the signs."
			if(HAS_TRAIT(src, TRAIT_FREEMAN))
				if(seer)
					heretic_lines += "Matthiosian."
					if(HAS_TRAIT(user, TRAIT_FREEMAN))
						heretic_lines += "To share with. To take with. For all, and us."
				else if(HAS_TRAIT(user, TRAIT_FREEMAN))
					heretic_lines += "Fellow Free Man!"
			else if(seer && HAS_TRAIT(src, TRAIT_CABAL))
				heretic_lines += "A member of Zizo's cabal."
				if(!self && HAS_TRAIT(user, TRAIT_CABAL))
					heretic_lines += "May [their] ambitions not interfere with mine."
			else if(seer && HAS_TRAIT(src, TRAIT_HORDE))
				heretic_lines += "Hardened by Graggar's Rituals."
				if(HAS_TRAIT(user, TRAIT_HORDE))
					heretic_lines += "Mine were a glorious memory."
			else if(seer && HAS_TRAIT(src, TRAIT_DEPRAVED))
				heretic_lines += "Baotha's Touched."
				if(HAS_TRAIT(user, TRAIT_DEPRAVED))
					heretic_lines += "She leads us to the greatest ends."
			if(length(heretic_lines))
				standing += span_notice(heretic_lines.Join(" "))

		if(HAS_TRAIT(user, TRAIT_INQUISITION))
			var/inquisition_text
			if(HAS_TRAIT(src, TRAIT_INQUISITION))
				inquisition_text = "A fellow adherent to the Holy Otavan Inquisition's missives."
			if(HAS_TRAIT(src, TRAIT_PURITAN))
				inquisition_text = "My superior, sent by the Holy Otavan Inquisition to lead our sect."
			if(HAS_TRAIT(src, TRAIT_INQUISITION) && HAS_TRAIT(user, TRAIT_PURITAN))
				inquisition_text = "A subordinate to my authority, within the Holy Otavan Inquisition."
			if(HAS_TRAIT(src, TRAIT_PURITAN) && HAS_TRAIT(user, TRAIT_PURITAN))
				inquisition_text = "Myself. I lead this sect of the Holy Otavan Inquisition."
			if(HAS_TRAIT(src, TRAIT_MANORKEEPER))
				inquisition_text = "Our honored priest, this estate's keeper, and my superior's confidant."
			if(HAS_TRAIT(src, TRAIT_MANORKEEPER) && HAS_TRAIT(user, TRAIT_PURITAN))
				inquisition_text = "Our honored priest, this estate's keeper, and my trusted confidant."
			if(HAS_TRAIT(src, TRAIT_MANORKEEPER) && HAS_TRAIT(user, TRAIT_MANORKEEPER))
				inquisition_text = "Myself. I am an honored priest, this estate's keeper, and the Inquisitor's confidant."
			if(inquisition_text)
				standing += span_notice(inquisition_text)

		if(HAS_TRAIT(user, TRAIT_CLERGY))
			var/clergy_text
			if(HAS_TRAIT(src, TRAIT_CLERGY))
				clergy_text = "A fellow member of the Azurian Church of the Ten."
			if(HAS_TRAIT(src, TRAIT_CHOSEN))
				clergy_text = "The Bishop, the leader of my Church and Chosen of the Ten."
			if(HAS_TRAIT(src, TRAIT_CLERGY) && HAS_TRAIT(user, TRAIT_CHOSEN))
				clergy_text = "A member of the clergy under my leadership, as willed by the Ten."
			if(HAS_TRAIT(src, TRAIT_CHOSEN) && HAS_TRAIT(user, TRAIT_CHOSEN))
				clergy_text = "Myself. I am the Bishop of Azuria, voice of the Ten in these lands."
			if(clergy_text)
				standing += span_notice(clergy_text)

		if(HAS_TRAIT(src, TRAIT_LEPROSY))
			looks += "<b>A LEPER...</b>"

		var/we_got_spooked = FALSE
		if(HAS_TRAIT(src, TRAIT_BEAUTIFUL_UNCANNY) && !self)
			we_got_spooked = prob(50)
			user.add_stress(we_got_spooked ? /datum/stressevent/uncanny : /datum/stressevent/beautiful)

		if(HAS_TRAIT(src, TRAIT_BEAUTIFUL) || HAS_TRAIT(src, TRAIT_BEAUTIFUL_UNCANNY) || (issunelf(src) && issunelf(user)))
			var/spook_text = we_got_spooked ? " ...Something is deeply wrong." : ""
			switch(pronouns)
				if(HE_HIM)
					looks += span_beautiful_masc("[they_are] handsome![spook_text]")
				if(SHE_HER)
					looks += span_beautiful_fem("[they_are] beautiful![spook_text]")
				if(THEY_THEM, IT_ITS)
					looks += span_beautiful_nb("[they_are] good-looking![spook_text]")

		if(HAS_TRAIT(src, TRAIT_UNSEEMLY))
			switch(pronouns)
				if(HE_HIM)
					looks += span_redtext("[they_are] revolting!")
				if(SHE_HER)
					looks += span_redtext("[they_are] repugnant!")
				if(THEY_THEM, IT_ITS)
					looks += span_redtext("[they_are] repulsive!")

		if(vampire_datum && !disguised)
			looks += span_redtext("[they_have] strange glowing eyes and fangs!")

		if(HAS_TRAIT(src, TRAIT_DNR) && !self)
			if(HAS_TRAIT(user, TRAIT_DEATHSIGHT))
				if(HAS_TRAIT_FROM_ONLY(src, TRAIT_DNR, GRAGGAR_ASSASSINATED))
					condition += span_cult("[Their] soul is screaming! It's been stolen by an Assassin of Graggar! Find and destroy the dagger that contains it to bring [them] back!")
				else
					condition += span_danger("<b>[they] extrude[verb_s] a pale aura. [Their] soul [stat == DEAD ? "was not" : "is not"] clean. This [stat == DEAD ? "was" : "is"] [their] only chance at lyfe.</b>")
			else if(stat == DEAD)
				if(HAS_TRAIT_FROM_ONLY(src, TRAIT_DNR, GRAGGAR_ASSASSINATED))
					condition += span_cult("A ghastly red-mist spills from [their] chest. [Their] soul yearns to be returned to [their] body...")
				else
					condition += span_danger("<b>[Their] body holds not even a glimmer of life. No miracle or medicine can bring [them] back.</b>")
			else if(user.get_skill_level(/datum/skill/misc/medicine) >= SKILL_LEVEL_EXPERT)
				condition += span_danger("<b>[Their] humors are visibly unbalanced. This will be [their] only chance at lyfe.</b>")

	// Zombies always show up as deadites to others, even behind masks. OOC hint, not metagaming: you can very clearly tell what this abomination is.
	if(HAS_TRAIT(src, TRAIT_DEADITE))
		alarms += span_userdanger("DEADITE!")
		looks += span_warning("Uneasy steps, the sound of profane flesh and bone knitting itself and a stench of rot. A walking corpse!")

	var/ssd_text = get_ssd_examine_text(they_have)
	if(ssd_text)
		state += ssd_text

	if(dna?.species?.type == /datum/species/gnoll && human_user?.dna?.species?.type == /datum/species/gnoll && advjob)
		standing += span_notice("<i>[they_are] [findtext("aeiou", LOWER_TEXT(copytext(advjob, 1, 2))) ? "an" : "a"] [advjob] of the pack.</i>")

	if(show_descriptors)
		var/list/descriptor_lines
		if(masked && !observer_privilege)
			descriptor_lines = build_cool_description_unknown(get_mob_descriptors_unknown(obscure_name, user), src)
		else
			descriptor_lines = build_cool_description(get_mob_descriptors(obscure_name, user), src)
		if(length(descriptor_lines))
			var/descriptor_text = span_info(descriptor_lines.Join("<br>"))
			look_blocks += user.client?.prefs?.full_examine ? descriptor_text : "<details><summary>[span_info("Details")]</summary>[descriptor_text]</details>"

	if(pose_text)
		look_blocks += fieldset_block("Pose", pose_text, "pose_block")

	// ------ Gear: everything visibly carried or worn, top to bottom ------

	var/list/obscured = check_obscured_slots()

	var/accessory_text = ""
	if(istype(wear_pants, /obj/item/clothing/under))
		var/obj/item/clothing/under/pants = wear_pants
		if(pants.attached_accessory && !(SLOT_PANTS in obscured) && !is_stupid)
			linked_items += REF(pants.attached_accessory)
			accessory_text = " with [pants.attached_accessory.get_examine_icon(user)] <a class='examine_item' href='?src=[REF(src)];examine_item=[REF(pants.attached_accessory)]'>[pants.attached_accessory.get_examine_string(user)]</a>"

	var/armor_dim_text
	if(istype(wear_armor, /obj/item/clothing/suit/roguetown/armor))
		var/obj/item/clothing/suit/roguetown/armor/worn_armor = wear_armor
		switch(worn_armor.armor_class)
			if(ARMOR_CLASS_LIGHT)
				armor_dim_text = "[they_have] some flimsy leathers!"
			if(ARMOR_CLASS_MEDIUM)
				if(!HAS_TRAIT(user, TRAIT_MEDIUMARMOR))
					armor_dim_text = "[they_have] some metal and leather!"
			if(ARMOR_CLASS_HEAVY)
				if(!HAS_TRAIT(user, TRAIT_HEAVYARMOR))
					armor_dim_text = "[they_have] some heavy metal stuff!"

	var/ring_status_text = ""
	if(is_smart && istype(wear_ring, /obj/item/clothing/ring/active))
		var/obj/item/clothing/ring/active/active_ring = wear_ring
		if(active_ring.cooldowny)
			ring_status_text = " [world.time < active_ring.cooldowny + active_ring.cdtime ? "It cannot activate again, yet." : "It is ready to use."]"

	var/head_dim_text = "[they_have] some kinda [istype(head, /obj/item/clothing/head/roguetown/helmet) ? "helmet" : "hat"]!"
	var/cloak_dim_text = (!istype(cloak, /obj/item/clothing/cloak/tabard/stabard) && user.get_skill_level(/datum/skill/misc/reading) == 0) ? "[they_have] some kinda clothy thing on [their] shoulders!" : null
	var/show_armor_storage = (is_normal || is_smart) && wear_armor && !(SLOT_ARMOR in obscured)

	// Each entry: item, slot that hides it, how the sentence opens, how it closes, what a dim-witted viewer sees instead.
	var/list/visible_items = list()
	for(var/obj/item/held_item in held_items)
		if(!(held_item.item_flags & (ABSTRACT|INHANDS_INVISIBLE)))
			visible_items += list(list(held_item, null, "[they_are] holding", " in [their] [get_held_index_name(get_held_index_of_item(held_item))].", null))
	visible_items += list(
		list(head, SLOT_HEAD, they_have, " on [their] head.", head_dim_text),
		list(wear_mask, SLOT_WEAR_MASK, they_have, " on [their] face.", "[they_have] some kinda thing on [their] face!"),
		list(mouth, SLOT_MOUTH, they_have, " in [their] mouth.", "[they_have] some kinda thing on [their] mouth!"),
		list(glasses, SLOT_GLASSES, they_have, " covering [their] eyes.", null),
		list(ears, SLOT_HEAD, they_have, " on [their] ears.", null),
		list(wear_neck, SLOT_NECK, they_have, " around [their] neck.", "[they_have] something on [their] neck!"),
		list(cloak, SLOT_CLOAK, they_have, " on [their] shoulders.", cloak_dim_text),
		list(wear_armor, SLOT_ARMOR, they_have, ".", armor_dim_text),
		list(show_armor_storage ? s_store : null, SLOT_S_STORE, "[they_are] carrying", " on [their] [wear_armor?.name].", null),
		list(wear_shirt, SLOT_SHIRT, they_have, ".", "[they_have] some kind of shirt!"),
		list(wear_wrists, SLOT_WRISTS, they_have, " on [their] wrists.", "[they_have] something on [their] wrists!"),
		list(gloves, SLOT_GLOVES, they_have, " on [their] hands.", "[they_have] a pair of gloves of some kind!"),
		list(wear_ring, SLOT_RING, they_have, " on [their] finger.[ring_status_text]", "[they_have] some sort of ring!"),
		list(belt, SLOT_BELT, they_have, " about [their] waist.", null),
		list(beltr, SLOT_BELT_R, they_have, " on [their] belt.", null),
		list(beltl, SLOT_BELT_L, they_have, " on [their] belt.", null),
		list(backr, SLOT_BACK_R, they_have, " on [their] back.", null),
		list(backl, SLOT_BACK_L, they_have, " on [their] back.", null),
		list(wear_pants, SLOT_PANTS, they_have, "[accessory_text].", "[they_have] a pair of some pants!"),
		list(shoes, SLOT_SHOES, they_have, " on [their] feet.", "[they_have] some shoes on [their] feet!"),
	)

	for(var/list/entry as anything in visible_items)
		var/obj/item/item = entry[1]
		var/hiding_slot = entry[2]
		if(!item || (hiding_slot && (hiding_slot in obscured)))
			continue
		if(is_stupid && entry[5])
			gear += entry[5]
			continue
		linked_items += REF(item)
		var/item_text = "<a class='examine_item' href='?src=[REF(src)];examine_item=[REF(item)]'>[item.get_examine_string(user)]</a>"
		if(istype(item, /obj/item/clothing))
			item_text = item.generate_tooltip(item_text)
		else
			var/highlight_status = item.get_examine_highlight_status()
			if(highlight_status)
				var/severity = highlight_status[1]
				item_text = SPAN_TOOLTIP_DANGEROUS_HTML(item.get_examine_highlight_description(highlight_status) + "<br>" + item.get_examine_highlight_explanation(severity), item.get_examine_highlight_labeled_string(severity, item_text))
		var/integrity_text = item.integrity_check(is_smart, guarded)
		gear += "[entry[3]] [item.get_examine_icon(user)] [item_text][entry[4]][integrity_text ? " [integrity_text]" : ""]"

	if(!glasses && eye_color == BLOODCULT_EYE && !(SLOT_GLASSES in obscured))
		looks += "<B>[Their] eyes are glowing an unnatural red!</B>"

	if(lip_style && (lip_color in list("red", "purple", "lime", "black")))
		looks += "[they_are] wearing [lip_color] lipstick."

	if(istype(skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward))
		var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/ward = skin_armor
		if(is_stupid)
			gear += "[they_have] some weird shiny thing!"
		else
			var/integrity_text = ward.integrity_check(is_smart, guarded)
			var/ward_duration_text = ""
			if(istype(ward, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed))
				var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/bestowed_ward = ward
				var/total_seconds = round(max(0, bestowed_ward.expires_at - world.time) / 10)
				var/minutes = floor(total_seconds / 60)
				var/seconds = total_seconds % 60
				ward_duration_text = " <font color='#ffbd09'>It will last for [minutes > 0 ? "[minutes] minute[minutes == 1 ? "" : "s"], " : ""][seconds] second[seconds == 1 ? "" : "s"].</font>"
			linked_items += REF(ward)
			gear += "[they_have] <font color='[ward.ward_color]'>[ward.generate_tooltip("<font color='[ward.ward_color]'><a class='examine_item' href='?src=[REF(src)];examine_item=[REF(ward)]'>[ward.get_examine_string(user)]</a></font>")] shimmering around [them].</font>[ward_duration_text][integrity_text ? " [integrity_text]" : ""]"

	// Each viewer's latest examine replaces their earlier links, so stale ones stop working.
	if(length(linked_items))
		LAZYSET(examine_linked_items, REF(user), linked_items)
	else
		LAZYREMOVE(examine_linked_items, REF(user))

	// ------ Condition: soul and body, then needs and state of mind, then status effects; restraints go to the clickable lines ------

	var/appears_dead = stat == DEAD || HAS_TRAIT(src, TRAIT_FAKEDEATH)
	var/skipface = (wear_mask && (wear_mask.flags_inv & HIDEFACE)) || (head && (head.flags_inv & HIDEFACE))

	if(get_bodypart(BODY_ZONE_HEAD)?.grievously_wounded)
		condition += span_bloody("<b>[Their] neck is a ghastly ruin of blood and bone, barely hanging on!</b>")

	if(!(self && hal_screwyhud == SCREWYHUD_HEALTHY))
		var/worst_damage = 0
		for(var/obj/item/bodypart/part as anything in bodyparts)
			if(part.max_damage)
				worst_damage = max(worst_damage, part.get_damage() / part.max_damage)
		if(!HAS_TRAIT(src, TRAIT_NOPAIN))
			worst_damage = max(worst_damage, get_complex_pain() / max(pain_threshold, 1))
		switch(worst_damage)
			if(0.05 to 0.25)
				condition += "[they_are] a little wounded."
			if(0.25 to 0.5)
				condition += "[they_are] wounded."
			if(0.5 to CRIT_DISMEMBER_DAMAGE_THRESHOLD)
				condition += "<B>[they_are] severely wounded.</B>"
			if(CRIT_DISMEMBER_DAMAGE_THRESHOLD to INFINITY)
				condition += "<B>[they_are] gravely wounded.</B>"

	switch(blood_volume)
		if(-INFINITY to BLOOD_VOLUME_SURVIVE)
			condition += span_artery("<B>[they_are] extremely pale and sickly.</B>")
		if(BLOOD_VOLUME_SURVIVE to BLOOD_VOLUME_BAD)
			condition += span_artery("<B>[they_are] very pale.</B>")
		if(BLOOD_VOLUME_BAD to BLOOD_VOLUME_OKAY)
			condition += span_artery("[they_are] pale.")
		if(BLOOD_VOLUME_OKAY to BLOOD_VOLUME_SAFE)
			condition += span_artery("[they_are] a little pale.")

	var/bleed_rate = get_bleed_rate()
	if(bleed_rate)
		if(is_stupid)
			if(living_user)
				condition += span_bloody("[they_are] [living_user.patron.type == /datum/patron/inhumen/graggar ? "shedding lyfe's blood, exposing weakness!" : "letting out the red stuff!"]")
		else
			bleed_rate *= get_bleed_mod() * physiology.bleed_mod
			var/bleed_wording = "gushing blood"
			switch(bleed_rate)
				if(0 to 1)
					bleed_wording = "bleeding slightly"
				if(1 to 3)
					bleed_wording = "bleeding"
				if(3 to 8)
					bleed_wording = "bleeding a lot"
				if(8 to 18)
					bleed_wording = "bleeding profusely"
			var/list/bleeding_limbs = list()
			var/static/list/bleed_zones = list(
				BODY_ZONE_HEAD,
				BODY_ZONE_CHEST,
				BODY_ZONE_R_ARM,
				BODY_ZONE_L_ARM,
				BODY_ZONE_R_LEG,
				BODY_ZONE_L_LEG,
			)
			for(var/bleed_zone in bleed_zones)
				var/obj/item/bodypart/bleeder = get_bodypart(bleed_zone)
				if(bleeder?.get_bleed_rate() && (observer_privilege || get_location_accessible(src, bleeder.body_zone)))
					bleeding_limbs += parse_zone(bleeder.body_zone)
			var/bleed_text = length(bleeding_limbs) ? "[Their] [english_list(bleeding_limbs)] [length(bleeding_limbs) > 1 ? "are" : "is"] [bleed_wording]!" : "[they_are] [bleed_wording]!"
			condition += span_bloody("[bleed_rate >= 3 ? "<B>[bleed_text]</B>" : bleed_text]")

	var/datum/component/forensics/forensics = GetComponent(/datum/component/forensics)
	if(!(gloves && !(SLOT_GLOVES in obscured)) && length(forensics?.blood_DNA))
		var/hand_count = get_num_arms(FALSE)
		if(hand_count)
			condition += is_stupid ? "[they_have] got weird hands! They don't look right!" : "[they_have] [hand_count > 1 ? "" : "a "][span_bloody("blood-stained")] hand[hand_count > 1 ? "s" : ""]!"

	var/list/missing_limbs = list()
	for(var/missing_zone in get_missing_limbs())
		if(missing_zone == BODY_ZONE_HEAD && isdullahan(src))
			var/datum/species/dullahan/dullahan_species = dna.species
			if(dullahan_species.headless && !self && !isdullahan(user))
				user.add_stress(/datum/stressevent/headless)
		missing_limbs += parse_zone(missing_zone)
	if(length(missing_limbs))
		var/missing_text = "<B>[Their] [english_list(missing_limbs)] [length(missing_limbs) > 1 ? "are" : "is"] gone.</B>"
		condition += missing_text

	for(var/obj/item/bodypart/part as anything in bodyparts)
		for(var/obj/item/stuck_thing as anything in part.embedded_objects)
			if(stuck_thing.w_class >= WEIGHT_CLASS_SMALL)
				condition += "<b>[they_have] \a [stuck_thing] stuck in [their] [part.name]!</b>"

	if(handcuffed)
		var/handcuff_text = "[they_are] tied up with <b>\a [handcuffed]</b>!"
		interactions += self ? handcuff_text : "<A href='?src=[REF(src)];item=[SLOT_HANDCUFFED]'>[span_warning(handcuff_text)]</A>"
	if(legcuffed)
		interactions += "<A href='?src=[REF(src)];item=[SLOT_LEGCUFFED]'>[span_warning("[they_have] <b>\a [legcuffed]</b> around [their] legs!")]</A>"

	var/datum/status_effect/bugged/bug_effect = has_status_effect(/datum/status_effect/bugged)
	if(bug_effect && HAS_TRAIT(user, TRAIT_INQUISITION))
		interactions += "<A href='?src=[REF(src)];item=[bug_effect.device]'>[span_warning("[they_have] <b>\a [bug_effect.device]</b> implanted.")]</A>"

	if(pulledby?.grab_state)
		state += "[they_are] being grabbed by [pulledby]."

	if(nutrition < (NUTRITION_LEVEL_STARVING - 50))
		state += "[they_are] looking emaciated."

	if(HAS_TRAIT(user, TRAIT_EXTEROCEPTION))
		switch(nutrition)
			if(NUTRITION_LEVEL_HUNGRY to NUTRITION_LEVEL_FED)
				state += "[they_are] looking peckish."
			if(NUTRITION_LEVEL_STARVING to NUTRITION_LEVEL_HUNGRY)
				state += "[they_are] looking hungry."
			if(NUTRITION_LEVEL_STARVING-50 to NUTRITION_LEVEL_STARVING)
				state += "[they_are] looking starved."
		switch(hydration)
			if(HYDRATION_LEVEL_THIRSTY to HYDRATION_LEVEL_SMALLTHIRST)
				state += "[they_are] looking like [their] mouth is dry."
			if(HYDRATION_LEVEL_DEHYDRATED to HYDRATION_LEVEL_THIRSTY)
				state += "[they_are] looking thirsty for a drink."
			if(0 to HYDRATION_LEVEL_DEHYDRATED)
				state += "[they_are] looking parched."

	if(has_status_effect(/datum/status_effect/fire_handler))
		state += "[they_are] covered in something flammable."
	if(has_status_effect(/datum/status_effect/fire_handler/wet_stacks))
		state += "[they_are] soaked."

	// Status effect text is written third person singular, e.g. "SUBJECTPRONOUN looks well-rested!"
	var/static/regex/singular_verb = regex(@"SUBJECTPRONOUN ((?:\w+ly )?\w+)s\b")
	for(var/datum/status_effect/effect as anything in status_effects)
		if(!effect.examine_text)
			continue
		var/status_text = replacetext(effect.examine_text, "SUBJECTPRONOUN's", Their)
		status_text = replacetext(status_text, "SUBJECTPRONOUN is", they_are)
		status_text = replacetext(status_text, "SUBJECTPRONOUN are", they_are)
		status_text = replacetext(status_text, "SUBJECTPRONOUN has", they_have)
		status_text = replacetext(status_text, "SUBJECTPRONOUN have", they_have)
		if(!verb_s)
			status_text = replacetext(status_text, "SUBJECTPRONOUN carries", "[they] carry")
			status_text = singular_verb.Replace(status_text, "[they] $1")
		effects += replacetext(status_text, "SUBJECTPRONOUN", they)

	if(islist(stun_absorption))
		for(var/absorption in stun_absorption)
			if(stun_absorption[absorption]["end_time"] > world.time && stun_absorption[absorption]["examine_message"])
				effects += "[they_are][stun_absorption[absorption]["examine_message"]]"

	if(appears_dead)
		state += "[they_are] unconscious."
	else
		if(!skipface)
			switch(disgust)
				if(DISGUST_LEVEL_SLIGHTLYGROSS to DISGUST_LEVEL_GROSS)
					state += "[they_are] a little disgusted."
				if(DISGUST_LEVEL_GROSS to DISGUST_LEVEL_VERYGROSS)
					state += "[they_are] disgusted."
				if(DISGUST_LEVEL_VERYGROSS to DISGUST_LEVEL_DISGUSTED)
					state += "[they_are] really disgusted."
				if(DISGUST_LEVEL_DISGUSTED to INFINITY)
					state += "<B>[they_are] extremely disgusted.</B>"

			switch(drunkenness)
				if(11 to 21)
					state += "[they_are] slightly flushed."
				if(21.01 to 41)
					state += "[they_are] flushed."
				if(41.01 to 51)
					state += "[they_are] quite flushed and [their] breath smells of alcohol."
				if(51.01 to 61)
					state += "[they_are] very flushed, with breath reeking of alcohol."
				if(61.01 to 91)
					state += "[they_are] looking like a drunken mess."
				if(91.01 to INFINITY)
					state += "[they_are] a shitfaced, slobbering wreck."

			var/user_has_empathy = user.has_empath_for(src)
			if(user_has_empathy && HAS_TRAIT(src, TRAIT_DETACHED))
				state += "[they_are] completely hollow inside, radiating a deep, tragic silence."

			var/stress = get_stress_amount()
			if(user_has_empathy)
				switch(stress)
					if(20 to INFINITY)
						state += "[they_are] extremely stressed."
					if(10 to 19)
						state += "[they_are] very stressed."
					if(1 to 9)
						state += "[they_are] a little stressed."
					if(-9 to 0)
						state += "[they_are] not stressed."
					if(-19 to -10)
						state += "[they_are] somewhat at peace."
					if(-INFINITY to -20)
						state += "[they_are] at peace inside."
			else if(stress > 10)
				state += "[they_have] stress all over [their] face."

		switch(jitteriness)
			if(300 to INFINITY)
				state += "<B>[they_are] convulsing violently!</B>"
			if(200 to 300)
				state += "[they_are] extremely jittery."
			if(100 to 200)
				state += "[they_are] twitching ever so slightly."

		if(InCritical())
			state += span_warning("[they_are] barely conscious.")
		else if(stat >= UNCONSCIOUS)
			state += "[they_are] [IsSleeping() ? "sleeping" : "unconscious"]."
		else if(eyesclosed)
			state += "[Their] eyes are closed."
		else if(has_status_effect(/datum/status_effect/debuff/sleepytime))
			state += "[they_are] looking a little tired."

	// ------ Insights: what this particular viewer's traits and allegiances let them read ------

	if(HAS_TRAIT(user, TRAIT_DEADITE) && !HAS_TRAIT(src, TRAIT_ZOMBIE_IMMUNE) && stat == CONSCIOUS) //don't add DNR to the checks, I know they can't turn but you're meant to still hunt them down and kill them.
		insights += "<b>[pick("KILL IT. KILL IT", "FLESH. HUNGER.", "KILL. CONSUME.", "CONSUME.", "CLAW. BITE. KILL.", "EAT. FLESH. HUNGER.", "KILL THE RASPING THING.", "HUNGER.", "EAT IT.", "MUST HAVE FLESH.")]</b>"

	if(is_npc(src) && stat == CONSCIOUS)
		insights += span_warning("[src]'s hollow expression is filled with mindless anger!")

	if(!self)
		if(user.mind && mind)
			for(var/datum/antagonist/their_antag in mind.antag_datums)
				for(var/datum/antagonist/user_antag in user.mind.antag_datums)
					var/friend_or_foe = user_antag.examine_friendorfoe(their_antag, user, src)
					if(friend_or_foe)
						insights += friend_or_foe
		if(user.mind?.has_antag_datum(/datum/antagonist/vampire))
			interactions += span_userdanger("<a href='?src=[REF(src)];task=bloodpoolinfo;'>Vitae: [(mind && !clan) ? (bloodpool * CLIENT_VITAE_MULTIPLIER) : bloodpool]; Blood: [blood_volume]</a>")

	if(HAS_TRAIT(src, TRAIT_SILVER_BLESSED) && user.mind?.has_antag_datum(/datum/antagonist/vampire))
		insights += "<b>SILVER-BLOODED...</b>"

	if(!self && HAS_TRAIT(user, TRAIT_MATTHIOS_EYES) && !meek)
		var/atom/most_valuable = get_most_expensive()
		if(most_valuable)
			insights += span_notice("I get the feeling [src]'s most valuable possession is <b>\a [most_valuable]</b>.")
		var/mammons_carried = get_mammons_in_atom(src)
		var/mammons_banked = SStreasury.get_balance(src)
		var/mammons_total = mammons_carried + mammons_banked
		if(mammons_total && HAS_TRAIT(user, TRAIT_GILDED_SIGHT))
			insights += span_notice("[they_have] [mammons_carried] mammons on [them], with [format_mammon(mammons_banked)] stored away, totaling [format_mammon(mammons_total)].")
		else if(mammons_carried >= 100)
			insights += span_notice("[they_have] about [mammons_carried] mammons on [them].")

	if(HAS_TRAIT(user, TRAIT_ROYALSERVANT) && is_type_in_list(SSjob.name_occupations[job], list(/datum/job/roguetown/lord, /datum/job/roguetown/lady, /datum/job/roguetown/exlady, /datum/job/roguetown/prince)))
		var/list/tastes = list()
		if(favorite_cuisine)
			tastes += "[culinary_flag_name(GLOB.culinary_cuisines, favorite_cuisine)] cuisine"
		if(favorite_dish)
			tastes += culinary_flag_name(GLOB.culinary_dishes, favorite_dish)
		if(favorite_drink)
			tastes += culinary_flag_name(GLOB.culinary_drinks, favorite_drink)
		if(length(tastes))
			insights += span_notice("[they_have] a taste for [english_list(tastes)].")

	if(!self && living_user)
		var/final_str = meek ? living_user.STASTR - rand(1, 2) : STASTR
		var/final_con = meek ? living_user.STACON - rand(1, 2) : STACON
		var/strength_diff = final_str - living_user.STASTR
		var/con_diff = final_con - living_user.STACON

		var/str_desc
		var/str_extreme = FALSE
		switch(strength_diff)
			if(5 to INFINITY)
				str_desc = "much stronger"
				str_extreme = TRUE
			if(1 to 5)
				str_desc = "stronger"
			if(-5 to -1)
				str_desc = "weaker"
			if(-INFINITY to -5)
				str_desc = "much weaker"
				str_extreme = TRUE

		var/con_desc
		var/con_extreme = FALSE
		switch(con_diff)
			if(5 to INFINITY)
				con_desc = "much tougher"
				con_extreme = TRUE
			if(1 to 5)
				con_desc = "tougher"
			if(-5 to -1)
				con_desc = "frailer"
			if(-INFINITY to -5)
				con_desc = "much frailer"
				con_extreme = TRUE

		var/physique_text
		if(str_desc && con_desc)
			physique_text = "[str_desc] [((strength_diff > 0) == (con_diff > 0)) ? "and" : "but"] [con_desc] than me"
		else if(str_desc || con_desc)
			physique_text = "[str_desc || con_desc] than me"
		else
			physique_text = "about as strong as I"
		physique_text = "[they] look[verb_s] [physique_text]."

		if(str_extreme || con_extreme)
			insights += span_warning("<B>[physique_text]</B>")
		else if(str_desc || con_desc)
			insights += span_warning(physique_text)
		else
			insights += physique_text

	if(HAS_TRAIT(user, TRAIT_INTELLECTUAL) && living_user)
		switch((meek ? living_user.STAINT : STAINT) - living_user.STAINT)
			if(5 to INFINITY)
				insights += span_revenwarning("[they] look[verb_s] far more intelligent than me.")
			if(2 to 5)
				insights += span_revenminor("[they] look[verb_s] smarter than me.")
			if(-1 to 1)
				insights += "[they] look[verb_s] about as intelligent as I."
			if(-5 to -2)
				insights += span_revennotice("[they] look[verb_s] dumber than me.")
			if(-INFINITY to -5)
				insights += span_revennotice("[they] look[verb_s] as blunt-minded as a rock.")

	if(maniac)
		var/obj/item/organ/heart/heart = getorganslot(ORGAN_SLOT_HEART)
		if(heart?.inscryption && (heart.inscryption_key in maniac.key_nums))
			insights += span_danger("<b>[they] know[verb_s] [heart.inscryption_key], I AM SURE OF IT!</b>")

	if(!self && !meek && living_user && (HAS_TRAIT(living_user, TRAIT_INTELLECTUAL) || (living_user.STAINT > 9 && living_user.STAPER > 9)))
		if(HAS_TRAIT(src, TRAIT_COMBAT_AWARE))
			insights += span_warning("<i>[they_are] battle-aware.</i>")
		if(HAS_TRAIT(src, TRAIT_DEATHLESS) && !mind?.has_antag_datum(/datum/antagonist/vampire))
			insights += span_warning("<i>[they_are] absent of lyfe. [they] will linger even without blood.</i>")
		if(HAS_TRAIT(user, TRAIT_COMBAT_AWARE))
			var/skill_diff = round(user.get_wskill(user.get_active_held_item(), /datum/skill/combat/unarmed) - get_wskill(get_active_held_item(), /datum/skill/combat/unarmed), 1)
			insights += "<i>[skilldiff_report(skill_diff)] [skill_diff ? "in my wielded skill than [p_they()] [p_are()] in [their] own" : "in our wielded skills"].</i>"

	if(HAS_TRAIT(src, TRAIT_CRITICAL_WEAKNESS) && !meek && living_user && living_user.STAINT > 9 && living_user.STAPER > 9)
		insights += span_redtext("<i>[they_are] critically fragile!</i>")

	if(HAS_TRAIT(user, TRAIT_ASSASSIN) && has_flaw(/datum/charflaw/targeted) && human_user && (locate(/obj/item/rogueweapon/huntingknife/idagger/steel/profane) in human_user.get_all_gear()))
		if(HAS_TRAIT(src, TRAIT_CLAIMED_BY_DARKSTAR))
			insights += "<span style='color:#3F5C6D'>The profane dagger</span> whispers, " + span_cult("<i>\"That's [real_name]! Successfully claimed!\"</i>")
		else if(stat != DEAD)
			insights += "<span style='color:#3F5C6D'>The profane dagger</span> whispers, " + span_cult("<i>\"That's [real_name]! SLAY [uppertext(p_them())]!\"</i>")

	var/trait_examine_text = common_trait_examine()
	if(trait_examine_text)
		insights += trait_examine_text

	SEND_SIGNAL(src, COMSIG_PARENT_EXAMINE, user, insights)

	// ------ Actions: one row of links ------

	if(Adjacent(user))
		if(observer_privilege)
			var/static/list/inspectable_zones = list(
				BODY_ZONE_HEAD,
				BODY_ZONE_CHEST,
				BODY_ZONE_R_ARM,
				BODY_ZONE_L_ARM,
				BODY_ZONE_R_LEG,
				BODY_ZONE_L_LEG,
			)
			for(var/zone in inspectable_zones)
				if(get_bodypart(zone))
					action_links += "<a href='?src=[REF(src)];inspect_limb=[zone]'>Inspect [parse_zone(zone)]</a>"
			action_links += "<a href='?src=[REF(src)];check_hb=1'>Check Heartbeat</a>"
		else
			if(!(mobility_flags & MOBILITY_STAND) && !self && user.zone_selected == BODY_ZONE_CHEST)
				action_links += "<a href='?src=[REF(src)];check_hb=1'>Listen to Heartbeat</a>"
			var/checked_zone = check_zone(user.zone_selected)
			action_links += "<a href='?src=[REF(src)];inspect_limb=[checked_zone]'>Inspect [parse_zone(checked_zone)]</a>"

	var/recognized = !obscure_name || client?.prefs.masked_examine
	if(recognized && (flavortext || headshot_link || ooc_notes))
		action_links += "<a href='?src=[REF(src)];task=view_headshot;'>Examine closer</a>"
		if(human_user && get_dist(src, human_user) <= 2 + clamp(floor(human_user.STAPER - 10), -1, 4) + HAS_TRAIT(user, TRAIT_INTELLECTUAL))
			action_links += "<a href='?src=[REF(src)];task=assess;'>Assess</a>"

	if(recognized && (length(rumour_cached) || length(noble_gossip_cached)))
		action_links += "<a href='?src=[REF(src)];task=view_rumours_gossip;'>Recall Rumours & Gossip</a>"

	if((recognized || observer_privilege) && length(get_examine_secrets_for(user)))
		action_links += "<a href='?src=[REF(src)];task=view_secrets;'>Recall Secrets</a>"

	// ------ Assembly: who they are, what they carry and how they fare, divided by separators, empty ones skipped ------

	// Each block takes one base style from its examine_section span, which keeps the colours and bold of the lines inside but not their font sizes, so nesting can't shrink them.
	identity += alarms
	if(length(standing))
		identity += "<span class='smallnotice examine_section'>[bold_lines_first(standing.Join("\n"))]</span>"
	if(length(looks))
		identity += "<span class='info examine_section'>[bold_lines_first(looks.Join("\n"))]</span>"
	if(length(gear))
		gear = list("<span class='examine_section'>[gear.Join("\n")]</span>")
	// Bold lines lead the whole section, each tier keeping the groups in order, and anything clickable ends it.
	var/list/condition_lines = list()
	var/list/grouped = condition + state + effects + insights
	if(length(grouped))
		condition_lines += bold_lines_first(grouped.Join("\n"))
	condition_lines += interactions
	condition = length(condition_lines) ? list("<span class='warning examine_section'>[condition_lines.Join("\n")]</span>") : list()

	// With top examine, who they are comes first under a titled box. Without it, they close the examine, opened by the name, as they always have.
	var/top_examine = user.client?.prefs?.top_examine
	var/list/sections = top_examine ? list(identity + look_blocks, gear, condition) : list(gear, condition, list(title) + identity + look_blocks)
	// The links close the last section rather than taking one of their own.
	if(length(action_links))
		for(var/i in length(sections) to 1 step -1)
			var/list/last_section = sections[i]
			if(length(last_section))
				last_section += action_links.Join(" | ")
				break
	var/list/output = list()
	// examinate() joins these entries with newlines, and chat is pre-wrap: a newline beside a <details> or <fieldset> shows as a blank line, so those share an entry with their neighbours.
	var/share_next_entry = FALSE
	for(var/list/section as anything in sections)
		if(!length(section))
			continue
		var/list/lines = length(output) ? list(EXAMINE_SEPARATOR) + section : section
		for(var/line in lines)
			var/is_block = findtext(line, "<details") == 1 || findtext(line, "<fieldset") == 1
			if(length(output) && (is_block || share_next_entry))
				output[length(output)] += line
			else
				output += line
			share_next_entry = is_block
	// examinate() turns an examine that opens with a legend into a titled box. Sharing the first entry keeps a newline from opening the box with a blank line.
	if(top_examine)
		if(length(output))
			output[1] = "<legend class='fieldset_legend'>[title]</legend>" + output[1]
		else
			output += "<legend class='fieldset_legend'>[title]</legend>"
	return output

/// Moves the fully bold lines of newline-joined text ahead of the plain ones, keeping each group's order, so the serious ones read together.
/proc/bold_lines_first(text)
	// Colour spans around a line don't change whether all of it is bold.
	var/static/regex/colour_tags = regex(@"</?(?:span|font)\b[^>]*>", "gi")
	var/list/bold = list()
	var/list/plain = list()
	for(var/line in splittext(text, "\n"))
		var/bare = colour_tags.Replace(line, "")
		if(findtext(bare, "<b>") == 1 && cmptext(copytext(bare, -4), "</b>"))
			bold += line
		else
			plain += line
	return jointext(bold + plain, "\n")

/// Returns a simple symbol depending on the type of heretic!
/mob/living/proc/get_heretic_symbol(mob/examiner)
	var/heretic_text
	if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		return
	if(HAS_TRAIT(src, TRAIT_FREEMAN) && HAS_TRAIT(examiner, TRAIT_FREEMAN))
		heretic_text += "⚖️"
	if((HAS_TRAIT(src, TRAIT_FEYTOUCHED) || HAS_TRAIT(src, TRAIT_FEYBOUND)) && (HAS_TRAIT(examiner, TRAIT_ANCIENT_HAG) || HAS_TRAIT(examiner, TRAIT_FEYTOUCHED) || HAS_TRAIT(examiner, TRAIT_FEYBOUND)))
		heretic_text += "🌿"
	if(HAS_TRAIT(src, TRAIT_ANCIENT_HAG) && (HAS_TRAIT(examiner, TRAIT_ANCIENT_HAG) || HAS_TRAIT(examiner, TRAIT_FEYTOUCHED) || HAS_TRAIT(examiner, TRAIT_FEYBOUND)))
		heretic_text += "🌳"

	return heretic_text

/// Returns antagonist-related examine text for the mob, if any. Can return null.
/mob/living/proc/get_villain_text(mob/examiner)
	var/villain_text
	if(mind)
		if(mind.special_role == "Bandit")
			if(HAS_TRAIT(examiner, TRAIT_FREEMAN))
				villain_text = span_notice("Free man!")
			if(HAS_TRAIT(src, TRAIT_KNOWNCRIMINAL))
				villain_text = span_userdanger("BANDIT!")
		if(mind.assigned_role == "Lunatic")
			villain_text += span_userdanger("LUNATIC!")
	return villain_text

/proc/get_blade_dulling_text(obj/item/rogueweapon/I, verbose = FALSE)
	switch(I.blade_dulling)
		if(DULLING_SHAFT_WOOD)
			return "[verbose ? "Wooden" : "(W. shaft)"]"
		if(DULLING_SHAFT_REINFORCED)
			return "[verbose ? "Reinforced" : "(R. shaft)"]"
		if(DULLING_SHAFT_METAL)
			return "[verbose ? "Metal" : "(M. shaft)"]"
		if(DULLING_SHAFT_GRAND)
			return "[verbose ? "Grand" : "(G. shaft)"]"
		if(DULLING_SHAFT_CONJURED)
			return "[verbose ? "Conjured" : "(C. shaft)"]"
		else
			return null
