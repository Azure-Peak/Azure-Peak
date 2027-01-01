/datum/familiar_prefs
	/// Reference to our prefs
	var/datum/preferences/prefs
	var/alist/familiar_names
	var/alist/familiar_species
	var/alist/familiar_flavortexts
	var/alist/familiar_pronouns
	var/alist/familiar_voice_colors
	var/list/familiar_flavortext
	var/list/familiar_flavortext_display
	var/list/familiar_headshot_link
	var/list/familiar_ooc_notes
	var/list/familiar_ooc_notes_display
	var/list/familiar_ooc_extra
	var/list/familiar_ooc_extra_link
	var/cur_plane

/datum/familiar_prefs/New(datum/preferences/passed_prefs)
	. = ..()
	prefs = passed_prefs
	familiar_names = alist()
	familiar_species = alist(
		"fae" = /mob/living/carbon/human/species/familiar/fae,
		"infernal" = /mob/living/carbon/human/species/familiar/infernal,
		"elemental" = /mob/living/carbon/human/species/familiar/elemental,
		"void" = /mob/living/carbon/human/species/familiar/void
	)
	familiar_flavortexts = alist()
	familiar_pronouns = alist(
		"fae" = THEY_THEM,
		"infernal" = THEY_THEM,
		"elemental" = THEY_THEM,
		"void" = THEY_THEM
	)
	familiar_voice_colors = alist(
		"fae" = "#a0a0a0",
		"infernal" = "#a0a0a0",
		"elemental" = "#a0a0a0",
		"void" = "#a0a0a0"
	)
	familiar_flavortext = list()
	familiar_flavortext_display = list()
	familiar_headshot_link = list()
	familiar_ooc_notes = list()
	familiar_ooc_notes_display = list()
	familiar_ooc_extra = list()
	familiar_ooc_extra_link = list()
	cur_plane = "fae"

/datum/familiar_prefs/proc/get_type_name(plane)
	var/list/plane_types = GLOB.planar_lists[plane]
	for(var/type_name in plane_types)
		if(plane_types[type_name] == familiar_species[plane])
			return type_name

/datum/familiar_prefs/proc/sanitize_loaded()
	if(isnull(familiar_names))
		familiar_names = alist()
	if(isnull(familiar_species))
		familiar_species = alist()
	if(isnull(familiar_pronouns))
		familiar_pronouns = alist()
	if(isnull(familiar_voice_colors))
		familiar_voice_colors = alist()
	if(isnull(familiar_flavortext))
		familiar_flavortext = list()
	if(isnull(familiar_flavortext_display))
		familiar_flavortext_display = list()
	if(isnull(familiar_headshot_link))
		familiar_headshot_link = list()
	if(isnull(familiar_ooc_notes))
		familiar_ooc_notes = list()
	if(isnull(familiar_ooc_notes_display))
		familiar_ooc_notes_display = list()
	if(isnull(familiar_ooc_extra))
		familiar_ooc_extra = list()
	if(isnull(familiar_ooc_extra_link))
		familiar_ooc_extra_link = list()

	for(var/plane in GLOB.planar_lists)
		if(!get_type_name(plane))
			var/list/plane_types = GLOB.planar_lists[plane]
			familiar_species[plane] = plane_types[plane_types[1]]
		if(!(familiar_pronouns[plane] in GLOB.pronouns_list))
			familiar_pronouns[plane] = THEY_THEM
		familiar_voice_colors[plane] = sanitize_hexcolor(familiar_voice_colors[plane], 6, TRUE, "#a0a0a0", TRUE)

/datum/familiar_prefs/proc/set_text(text_type, plane, value)
	var/list/raw = text_type == "flavortext" ? familiar_flavortext : familiar_ooc_notes
	var/list/display = text_type == "flavortext" ? familiar_flavortext_display : familiar_ooc_notes_display
	. = raw[plane]
	raw[plane] = value || null
	display[plane] = value ? parsemarkdown_basic(html_encode(value), hyperlink = TRUE) : null

/datum/familiar_prefs/proc/set_ooc_extra(plane, link)
	familiar_ooc_extra_link[plane] = link || null
	familiar_ooc_extra[plane] = null
	if(!link)
		return
	var/list/link_parts = splittext(link, ".")
	switch(LOWER_TEXT(link_parts[length(link_parts)]))
		if("jpg", "jpeg", "png", "gif")
			familiar_ooc_extra[plane] = "<div align='center'><br><img src=\"[html_encode(link)]\"/></div>"
		if("mp4")
			familiar_ooc_extra[plane] = "<div align='center'><br><video width='288' height='288' controls><source src=\"[html_encode(link)]\" type='video/mp4'></video></div>"
		if("mp3")
			familiar_ooc_extra[plane] = "<div align='center'><br><audio controls><source src=\"[html_encode(link)]\" type='audio/mp3'>Your browser does not support the audio element.</audio></div>"

/proc/count_waiting_familiars()
	. = list()
	for(var/plane in GLOB.planar_lists)
		.[plane] = 0

	for(var/mob/dead/candidate in GLOB.player_list)
		if(!isobserver(candidate) && !isnewplayer(candidate))
			continue
		if(isscryeye(candidate))
			continue
		var/datum/familiar_prefs/familiar_prefs = candidate.client?.prefs?.familiar_prefs
		if(!familiar_prefs?.familiar_names)
			continue
		for(var/plane in GLOB.planar_lists)
			if(familiar_prefs.familiar_names[plane])
				.[plane]++

/datum/familiar_prefs/proc/send_pulse(mob/user)
	if(world.time < GLOB.familiar_advertised[user.ckey])
		to_chat(user, span_info("You have already advertised your presence recently; have patience."))
		return
	GLOB.familiar_advertised[user.ckey] = world.time + 10 MINUTES

	var/list/counts = count_waiting_familiars()
	var/message = "The leylines pulse beneath your feet... a new familiar strains against the veil, seeking to be summoned! (You can summon most familiars at no cost by drawing a binding rune; it doesn't need to be near a leyline. There are currently [counts[FAMILIAR_PLANE_FAE]] fae spirits, [counts[FAMILIAR_PLANE_INFERNAL]] infernal spirits, [counts[FAMILIAR_PLANE_ELEMENTAL]] elemental spirits, and [counts[FAMILIAR_PLANE_VOID]] void spirits waiting to be summoned.)"
	for(var/mob/living/carbon/human/advertisee in GLOB.alive_mob_list)
		if(!advertisee.client)
			continue
		if(HAS_TRAIT(advertisee, TRAIT_ARCYNE))
			to_chat(advertisee, span_info(message))
	to_chat(user, span_notice("All alive arcyne users have been notified; you may send out another pulse in 10 minutes."))

// used for updating old objects without wiping the rest of the prefs
/datum/familiar_prefs/proc/instantiate_examine_prefs()
	familiar_flavortext = list()
	familiar_flavortext_display = list()
	familiar_headshot_link = list()
	familiar_ooc_notes = list()
	familiar_ooc_notes_display = list()
	familiar_ooc_extra = list()
	familiar_ooc_extra_link = list()
