// Used to generate the preferences.json containing metadata for the UI
/datum/asset/json/preferences
	name = "preferences"
	early = TRUE

/datum/asset/json/preferences/generate()
	var/list/data = list(
		// Defines
		"MAX_VICES" = MAX_VICES,
		"MINIMUM_FLAVOR_TEXT" = MINIMUM_FLAVOR_TEXT,
		"MINIMUM_OOC_NOTES" = MINIMUM_OOC_NOTES,
		"MAX_KEYS_PER_KEYBIND" = MAX_KEYS_PER_KEYBIND,
		"MAX_NOTE_SIZE" = MAX_NOTE_SIZE,
		"MAXIMUM_MARKINGS_PER_LIMB" = MAXIMUM_MARKINGS_PER_LIMB,
		"MIN_VOICE_PITCH" = MIN_VOICE_PITCH,
		"MAX_VOICE_PITCH" = MAX_VOICE_PITCH,
		// Lists
		"barksounds" = get_barksounds(),
		"charflaws" = get_charflaws(),
		"classes" = get_classes(),
		"combat_music" = get_combat_music(),
		"culinary" = get_culinary(),
		"customizer_choices" = get_customizer_choices(),
		"customizers" = get_customizers(),
		"descriptor_choices" = get_descriptor_choices(),
		"descriptors" = get_descriptors(),
		"faiths" = get_faiths(),
		"markings_by_zone" = get_markings_by_zone(),
		"patrons" = get_patrons(),
		"political_factions" = get_political_factions(),
		"familiar_planes" = get_familiar_planes(),
		"estate_routes" = get_estate_routes(),
		"estate_realms" = get_estate_realms(),
		"preview_backgrounds" = get_preview_bgs(),
		"species" = get_species(),
		"sprite_accessories" = get_sprite_accessories(),
		"statpacks" = get_statpacks(),
		"taur_types" = get_taur_types(),
		"parchment_skins" = GLOB.parchment_skins,
		"menu_sound_sets" = GLOB.menu_sound_sets,
		"tgui_themes" = GLOB.tgui_themes,
		"statbrowser_themes" = GLOB.statbrowser_themes,
		"virtues" = get_virtues(),
		"quirks" = get_quirks(),
		"voicepacks" = get_voicepacks(),
		"voice_types" = GLOB.voice_types_list,
		"pronouns" = GLOB.pronouns_list,
		"averse_factions" = get_averse_factions(),
		"feature_options" = get_feature_options(),
		"voice_lines" = build_voice_line_catalog(),
		// Other data
		"lore_primer" = build_lore_primer_content(),
	)

	return data

/datum/asset/json/preferences/proc/get_political_factions()
	. = list()
	for(var/faction_id in GLOB.political_factions)
		var/datum/political_faction/faction = GLOB.political_factions[faction_id]
		var/list/forced_by = list()
		for(var/datum/job/job_type as anything in subtypesof(/datum/job))
			if(initial(job_type.political_faction) == faction.id)
				forced_by |= initial(job_type.title)
		. += list(list(
			"id" = faction.id,
			"name" = faction.name,
			"color_name" = faction.color_name,
			"color" = faction.color,
			"motto" = faction.motto,
			"description" = faction.description,
			"members" = faction.members,
			"goals" = faction.goals,
			"has_wiki" = !!faction.wiki_url,
			"psydonite_only" = faction.psydonite_only,
			"forced_by" = forced_by,
		))

/datum/asset/json/preferences/proc/get_familiar_planes()
	. = list()
	for(var/plane in GLOB.planar_lists)
		var/list/plane_types = GLOB.planar_lists[plane]
		var/list/types = list()
		for(var/type_name in plane_types)
			types += list(list(
				"name" = type_name,
				"lore" = GLOB.familiar_lore_blurbs[plane_types[type_name]],
			))
		. += list(list(
			"id" = plane,
			"name" = capitalize(plane),
			"types" = types,
		))

/datum/asset/json/preferences/proc/get_estate_routes()
	. = list()
	for(var/route in subtypesof(/datum/trade_route))
		var/list/subroutes = list()
		for(var/datum/trade_subroute/subroute as anything in subtypesof(/datum/trade_subroute))
			if(initial(subroute.route) != route)
				continue
			var/list/regions = list()
			for(var/datum/economic_region/region as anything in get_subroute_regions(subroute))
				regions += list(list(
					"id" = region.region_id,
					"name" = region.name,
					"description" = region.description,
					"parcels" = estate_good_names(region.estate_goods, ESTATE_GOOD_REGULAR),
					"occasional" = estate_good_names(region.estate_goods, ESTATE_GOOD_OCCASIONAL),
					"gifts" = gift_names(region.gifts),
				))
			subroutes += list(list(
				"name" = initial(subroute.name),
				"regions" = regions,
			))
		. += list(list(
			"name" = get_route_name(route),
			"subroutes" = subroutes,
		))

/datum/asset/json/preferences/proc/get_estate_realms()
	. = list()
	for(var/realm_id in GLOB.estate_realms)
		var/datum/estate_realm/realm = GLOB.estate_realms[realm_id]
		. += list(list(
			"id" = realm.id,
			"name" = realm.name,
			"description" = realm.description,
			"parcels" = estate_good_names(realm.estate_goods, ESTATE_GOOD_REGULAR),
			"occasional" = estate_good_names(realm.estate_goods, ESTATE_GOOD_OCCASIONAL),
			"gifts" = gift_names(realm.gifts),
			"carrier" = realm.carrier,
		))

/* INSTRUCTIONS FOR DOWNSTREAM:
Add a new override in your modular folder that looks like this:
/datum/asset/json/preferences/generate()
	var/list/data = ..()

	data[...] = ...

	return data
*/

/datum/asset/json/preferences/proc/get_averse_factions()
	. = list()
	for(var/faction in GLOB.averse_factions)
		. += faction

/datum/asset/json/preferences/proc/get_feature_options()
	var/list/sources = list(
		"gradient" = hair_gradient_types(),
		"penis_size" = PENIS_SIZES_BY_NAME,
		"sheath_type" = SHEATH_TYPES_BY_NAME,
		"ball_size" = TESTICLE_SIZES_BY_NAME,
		"breast_size" = BREAST_SIZES_BY_NAME,
		"descriptor_prefix" = CUSTOM_PREFIX_INPUT_LIST,
		"descriptor_article" = CUSTOM_ARTICLE_INPUT_LIST,
		"examine_theme" = get_examine_theme_choices(),
		"bounty_poster" = get_bounty_choices(GLOB.bounty_posters),
		"wretch_severity" = get_bounty_choices(GLOB.wretch_severities),
		"bandit_severity" = get_bounty_choices(GLOB.bandit_severities),
		"vagabond_severity" = get_bounty_choices(GLOB.vagabond_severities),
	)
	. = list()
	for(var/option in sources)
		var/list/names = list()
		for(var/name in sources[option])
			names += name
		.[option] = names

/datum/asset/json/preferences/proc/get_barksounds()
	. = list()
	for(var/id in GLOB.bark_list)
		var/datum/bark/B = GLOB.bark_list[id]
		if(B::ignore)
			continue
		. += B::name

/datum/asset/json/preferences/proc/get_charflaws()
	. = list()
	for(var/cf_path in GLOB.character_flaws_singletons)
		var/datum/charflaw/cf = GLOB.character_flaws_singletons[cf_path]
		.["[cf_path]"] = cf.constant_ui_data()

/datum/asset/json/preferences/proc/get_classes()
	. = list()
	// Force SSjob to load occupations
	SSjob.GetJob()

	for(var/datum/job/job as anything in SSjob.occupations)
		// note: this transmits info about all existing jobs with 0 respect for any secrecy
		.["[job.title]"] = job.constant_ui_data()

/datum/asset/json/preferences/proc/get_combat_music()
	. = list()
	for(var/name in GLOB.cmode_tracks_by_name)
		var/datum/combat_music/combat_music = GLOB.cmode_tracks_by_name[name]
		.["[combat_music.name]"] = combat_music.constant_ui_data()

/datum/asset/json/preferences/proc/get_culinary()
	. = list(
		"cuisines" = GLOB.culinary_cuisines,
		"dishes" = GLOB.culinary_dishes,
		"drinks" = GLOB.culinary_drinks,
	)

/datum/asset/json/preferences/proc/get_customizer_choices()
	. = list()
	for(var/type in GLOB.customizer_choices)
		var/datum/customizer_choice/choice = GLOB.customizer_choices[type]
		.[type] = choice.constant_ui_data()

/datum/asset/json/preferences/proc/get_customizers()
	. = list()
	for(var/type in GLOB.customizers)
		var/datum/customizer/customizer = GLOB.customizers[type]
		.[type] = customizer.constant_ui_data()

/datum/asset/json/preferences/proc/get_descriptor_choices()
	. = list()
	for(var/type in GLOB.descriptor_choices)
		var/datum/descriptor_choice/choice = GLOB.descriptor_choices[type]
		.[type] = choice.constant_ui_data()

/datum/asset/json/preferences/proc/get_descriptors()
	. = list()
	for(var/type in GLOB.mob_descriptors)
		var/datum/mob_descriptor/descriptor = GLOB.mob_descriptors[type]
		.[type] = descriptor.constant_ui_data()

/datum/asset/json/preferences/proc/get_faiths()
	. = list()
	for(var/type in GLOB.preference_faiths)
		var/datum/faith/faith = GLOB.preference_faiths[type]
		if(faith.name)
			.[type] = faith.constant_ui_data()

/datum/asset/json/preferences/proc/get_markings_by_zone()
	. = list()
	for(var/zone in GLOB.body_markings_per_limb)
		var/list/data_for_this_zone = list()
		for(var/marking_name in GLOB.body_markings_per_limb[zone])
			var/datum/body_marking/marking = GLOB.body_markings[marking_name]
			UNTYPED_LIST_ADD(data_for_this_zone, marking.constant_ui_data())
		.[zone] = data_for_this_zone

/datum/asset/json/preferences/proc/get_patrons()
	. = list()
	for(var/type in GLOB.preference_patrons)
		var/datum/patron/patron = GLOB.preference_patrons[type]
		if(patron.name)
			.[type] = patron.constant_ui_data()

/datum/asset/json/preferences/proc/get_preview_bgs()
	. = list()
	// icon_states return always gets json_encode'd as assoc despite not being assoc :D
	for(var/state in GLOB.char_preview_bgs)
		. += state

/datum/asset/json/preferences/proc/get_species()
	. = list()

	for(var/species_name in get_selectable_species())
		var/datum/species/species = GLOB.species_list[species_name]
		// fix this one day...
		species = new species()
		UNTYPED_LIST_ADD(., species.constant_ui_data())
		qdel(species)

/datum/asset/json/preferences/proc/get_sprite_accessories()
	. = list()
	for(var/type in GLOB.sprite_accessories)
		var/datum/sprite_accessory/sa = GLOB.sprite_accessories[type]
		.[type] = sa.constant_ui_data()

/datum/asset/json/preferences/proc/get_statpacks()
	. = list()
	for(var/type in GLOB.statpacks)
		var/datum/statpack/statpack = GLOB.statpacks[type]
		if(!statpack.name)
			continue
		.[type] = statpack.constant_ui_data()

/datum/asset/json/preferences/proc/get_taur_types()
	. = list()
	for(var/obj/item/bodypart/taur/tt as anything in GLOB.taur_types)
		.[tt] = list(
			"name" = tt::name,
			"icon" = REF(tt::icon),
			"taur_icon_state" = tt::taur_icon_state,
			"offset_x" = tt::offset_x,
		)

/datum/asset/json/preferences/proc/get_virtues()
	. = list()
	for(var/virtue_path as anything in GLOB.virtues)
		var/datum/virtue/V = GLOB.virtues[virtue_path]
		.["[virtue_path]"] = V.constant_ui_data()

/datum/asset/json/preferences/proc/get_quirks()
	. = list()
	for(var/quirk_path as anything in GLOB.quirks)
		var/datum/quirk/Q = GLOB.quirks[quirk_path]
		.["[quirk_path]"] = Q.constant_ui_data()

/datum/asset/json/preferences/proc/get_voicepacks()
	. = list()
	for(var/voicepack_name in GLOB.voice_packs_list)
		. += voicepack_name
