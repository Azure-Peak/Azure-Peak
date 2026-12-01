GLOBAL_LIST_EMPTY(miracle_registry)
GLOBAL_LIST_EMPTY(ritual_registry)

/proc/build_miracle_registry()
	if(length(GLOB.miracle_registry))
		return
	for(var/patron_type in subtypesof(/datum/patron))
		var/datum/patron/P = new patron_type()
		if(!length(P.miracles))
			qdel(P)
			continue
		for(var/spell_path in P.miracles)
			var/tier = P.miracles[spell_path]
			var/path_key = "[spell_path]"
			if(!GLOB.miracle_registry[path_key])
				GLOB.miracle_registry[path_key] = list()
			GLOB.miracle_registry[path_key] += list(list("patron" = P.name, "tier" = tier))
		qdel(P)

/proc/build_ritual_registry()
	for(var/ritual_path in subtypesof(/datum/ritual_chalk_encyclopedia_entry))
		if(is_abstract(ritual_path))
			continue
		var/path_key = "[ritual_path]"
		var/already_registered = FALSE
		for(var/list/registered_entry in GLOB.ritual_registry[path_key])
			if(registered_entry["chalk_ritual"])
				already_registered = TRUE
				break
		if(already_registered)
			continue
		var/datum/ritual_chalk_encyclopedia_entry/chalk_entry = new ritual_path()
		if(!GLOB.ritual_registry[path_key])
			GLOB.ritual_registry[path_key] = list()
		GLOB.ritual_registry[path_key] += list(list(
			"patron" = chalk_entry.patron_name,
			"tier" = 5,
			"chalk_ritual" = TRUE
		))
		qdel(chalk_entry)

	for(var/patron_type in subtypesof(/datum/patron))
		var/datum/patron/P = new patron_type()
		if(!length(P.rituals))
			qdel(P)
			continue
		for(var/ritual_path in P.rituals)
			var/tier = P.rituals[ritual_path]
			var/path_key = "[ritual_path]"
			var/already_registered = FALSE
			for(var/list/registered_entry in GLOB.ritual_registry[path_key])
				if(registered_entry["patron"] == P.name && registered_entry["tier"] == tier && !registered_entry["chalk_ritual"])
					already_registered = TRUE
					break
			if(already_registered)
				continue
			if(!GLOB.ritual_registry[path_key])
				GLOB.ritual_registry[path_key] = list()
			GLOB.ritual_registry[path_key] += list(list("patron" = P.name, "tier" = tier))
		qdel(P)

/datum/ritual_chalk_encyclopedia_entry
	abstract_type = /datum/ritual_chalk_encyclopedia_entry
	var/name
	var/patron_name
	var/short_desc
	var/mechanics_desc

/datum/ritual_chalk_encyclopedia_entry/proc/generate_html()
	return "<h2>[name]</h2><p class='description'>[short_desc]</p>"

/datum/ritual_chalk_encyclopedia_entry/astrata
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/astrata

/datum/ritual_chalk_encyclopedia_entry/astrata/guiding_light
	name = "Guiding Light"
	patron_name = "Astrata"
	short_desc = "Calls Astrata's light onto those gathered around the Sun rune."
	mechanics_desc = "After three 5-second prayers, gives every human within 7 tiles Guiding Light for 20 minutes. It grants 2 Perception and a bright personal light. If the ritualist does not have Astrata's Chosen blessing, they receive 10 fire stacks, which make the flames burn more intensely, and catch fire. They must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/noc/moonlight_dance
	name = "Moonlight Dance"
	patron_name = "Noc"
	short_desc = "Shares Noc's wisdom with nearby supplicants."
	mechanics_desc = "After three 5-second prayers, gives humans within 7 tiles of the Moon rune Moonlight Dance for 20 minutes, increasing their Intelligence by 2. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/noc
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/noc

/datum/ritual_chalk_encyclopedia_entry/noc/moonlight_inspiration
	name = "Moonlight Inspiration"
	patron_name = "Noc"
	short_desc = "Inspires nearby minds to pursue dream-study."
	mechanics_desc = "After three 5-second prayers, gives each human with a mind within 2 tiles of the Moon rune 3 points to spend on dream abilities. This is an immediate grant, not a timed effect. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/xylix/stagehands_silence
	name = "Stagehand's Silence"
	patron_name = "Xylix"
	short_desc = "Quietly quickens those gathered near the Rune of Trickery."
	mechanics_desc = "After three 5-second prayers, gives humans within 1 tile Stagehand's Silence. For a limited time, it improves movement and stealth and makes footsteps quieter. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/xylix
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/xylix

/datum/ritual_chalk_encyclopedia_entry/ravox/vow
	name = "Vow to Ravox"
	patron_name = "Ravox"
	short_desc = "The ritualist swears to fight for the weak."
	mechanics_desc = "After three 5-second prayers and a final 3-second vow, gives the ritualist Ravox's Vow for 20 minutes. It slowly heals wounds and sets known Outlaws on fire when the ritualist strikes them, unless armor blocks the hit. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/ravox
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/ravox

/datum/ritual_chalk_encyclopedia_entry/pestra/flylord_triage
	name = "Flylord's Triage"
	patron_name = "Pestra"
	short_desc = "Calls a healing swarm of flies to those standing on the Rune of Plague."
	mechanics_desc = "After about 23 seconds of uninterrupted chanting, humans on the rune are stunned and knocked down for 20 seconds. They then receive 20 seconds of healing: each pulse can restore up to 40 brute, burn, oxygen, toxin, brain, and clone damage, heal wounds, and restore up to 100 blood volume. The treatment is painful. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/pestra
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/pestra

/datum/ritual_chalk_encyclopedia_entry/pestra/vow_of_aesculapius
	name = "Vow of Aesculapius"
	patron_name = "Pestra"
	short_desc = "Transforms a qualified host into a plague-bearing healer."
	mechanics_desc = "Choose a target within 1 tile who has Rot Eater, a trait that lets them eat rotten food safely, then complete four 5-second vows. The target must also have at least Journeyman Holy skill. On success, they are briefly stunned and become Plaguebringer for 20 minutes. Nearby eligible creatures gain Fortify, which increases incoming healing by 30%, while the Plaguebringer becomes much more vulnerable to critical hits. The ritualist's 30-minute wait applies even if the selected target fails the requirements."

/datum/ritual_chalk_encyclopedia_entry/dendor/lesser_volf
	name = "Rite of the Lesser Volf"
	patron_name = "Dendor"
	short_desc = "Bestows a temporary volf-like transformation on the ritualist."
	mechanics_desc = "Stand on the Rune of Beasts, complete three 5-second prayers, then howl for 3 seconds. For 20 minutes, the ritualist moves faster and has a stronger bite. They must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/dendor
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/dendor

/datum/ritual_chalk_encyclopedia_entry/malum/bestow_blessing
	name = "Bestow Blessing"
	patron_name = "Malum"
	short_desc = "Shares Malum's persistence with those near the Rune of Forge."
	mechanics_desc = "After four 5-second prayers, gives humans within 4 tiles Malum's Blessing for 20 minutes. It improves their chances when crafting items, helping them accomplish difficult work. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/malum
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/malum

/datum/ritual_chalk_encyclopedia_entry/abyssor/rite_of_the_tides
	name = "Rite of the Tides"
	patron_name = "Abyssor"
	short_desc = "Creates a tidal abyssal marker that can unleash an expanding sea."
	mechanics_desc = "After three 5-second chants, creates a Tidal Abyssal Marker on the Rune of Storms. The marker lets you choose where to place an active rune; 10 seconds later, a tidal spire appears and gradually turns nearby ground into deep Abyssal water, growing to a 4-tile radius. It does not create dreamfiends. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/abyssor
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/abyssor

/datum/ritual_chalk_encyclopedia_entry/abyssor/sea_grounds
	name = "Rite of Sea-grounds Aplenty"
	patron_name = "Abyssor"
	short_desc = "Blesses rolled fishing bait using an offering of ale."
	mechanics_desc = "Place 1 to 18 rolled bait that is not already deluxe on the Rune of Storms, along with 25 units of ale in an open container. After three 5-second prayers, the rite consumes the ale and upgrades the bait to deluxe quality. Bait beyond the first 18 is left untouched. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/abyssor/crystal_spire
	name = "Rite of the Crystal Spire"
	patron_name = "Abyssor"
	short_desc = "Creates a marker that opens a dangerous dream-rift."
	mechanics_desc = "After three 5-second chants, creates an Abyssal Marker on the Rune of Stirring. It can mark a location for an active rune; 10 seconds later, a crystal spire appears, slowly turns nearby ground to dark ice, and creates up to three dreamfiends. This rite only becomes available 30 minutes into the round. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/abyssor/dreamcraft
	name = "Rite of Dreamcraft"
	patron_name = "Abyssor"
	short_desc = "Dreamwalkers forge a weapon and armor from dream-stuff."
	mechanics_desc = "Only Dreamwalkers can perform this rite at the Rune of Stirring. Choose a dream weapon, then complete four 5-second chants to receive that weapon, matching armor, and combat training. The chosen weapon's skill is raised to Expert and Athletics to Legendary. The rite also grants the Dreamwalker role. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/necra/undermaidens_bargain
	name = "Undermaiden's Bargain"
	patron_name = "Necra"
	short_desc = "Places a death bargain over all nearby supplicants."
	mechanics_desc = "After three uninterrupted prayers (6 seconds, 6 seconds, then 2 seconds), gives humans within 7 tiles Undermaiden's Bargain for 20 minutes. If a recipient reaches near-death while marked, Necra's bargain triggers a brief recovery that restores them and prevents death for 10 seconds. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/necra
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/necra

/datum/ritual_chalk_encyclopedia_entry/necra/toll
	name = "The Toll"
	patron_name = "Necra"
	short_desc = "Trades a prepared toll token to attempt to return a dead person to life."
	mechanics_desc = "Requires a toll token that was broken over the Rune of Death and a dead human within 1 tile. After 14 seconds, the person or their spirit must consent to return. They must have an active mind and cannot have chosen Do Not Resuscitate or sworn Necra's Vow. A successful revival consumes the token, clears oxygen loss, removes zombie status, and provides healing over time. The revived person is weakened for a time, with all attributes reduced by 1. The ritualist must wait 30 minutes before performing another rite. Undead can instead be permanently destroyed if the ritualist confirms a purge."

/datum/ritual_chalk_encyclopedia_entry/necra/shatter_the_binds
	name = "Shatter the Binds"
	patron_name = "Necra"
	short_desc = "Breaks a dead assassin's soul-trapping dagger to release its captive souls."
	mechanics_desc = "Requires a dead owner and their profane assassin's dagger on the Rune of Death. After about 30 seconds of chanting, the dagger is destroyed and releases the souls trapped inside. A released spirit may return to Necra or to its corpse, which can allow revival. This rite does not prevent the ritualist from performing another rite."

/datum/ritual_chalk_encyclopedia_entry/necra/hollow_the_mist
	name = "Hollow the Mist"
	patron_name = "Necra"
	short_desc = "Manifests a cross-construction kit from the Rune of Death."
	mechanics_desc = "Only available while a fog event is scheduled. After 10 seconds, creates a kit for building a cross on the rune. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/eora/pacification
	name = "Rite of Pacification"
	patron_name = "Eora"
	short_desc = "Eases the hearts of people gathered on the Rune of Love."
	mechanics_desc = "After three 5-second verses, gives humans standing on the rune Eora's Blessing for 20 minutes, making them pacifists who cannot directly attack others. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/eora
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/eora

/datum/ritual_chalk_encyclopedia_entry/eora/open_hearth
	name = "Rite of the Open Hearth"
	patron_name = "Eora"
	short_desc = "Makes a qualified Eoran host an aura of healing and peace."
	mechanics_desc = "Choose a human within 1 tile who has Exteroception, a heightened sense of bodies and surroundings, then complete four 5-second oaths. The target is stunned and gains Eora's Aura for 20 minutes, making them especially vulnerable to critical hits. Nearby creatures receive Eora's Blessing, which soothes their mood. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/zizo/armaments
	name = "Rite of Armaments"
	patron_name = "Zizo"
	short_desc = "Equips a Cabal member with Avantyne armor and combat training."
	mechanics_desc = "Choose a Cabal host within 1 tile and select a helmet and half- or full-plate. The rite replaces their equipment with Zizo's armor and raises their sword skill to Expert. Certain senior devotees may also learn Intervention, a Miracle that repairs severe wounds on one limb. Heretics, their spies, and Gnoll Shamans must wait 2 hours before performing another Armaments rite; all ritualists must wait 30 minutes before another rite."

/datum/ritual_chalk_encyclopedia_entry/zizo
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/zizo

/datum/ritual_chalk_encyclopedia_entry/zizo/chant_of_insight
	name = "Chant of Insight"
	patron_name = "Zizo"
	short_desc = "Grants nearby supplicants Zizo's knowledge at the cost of extinguishing nearby lights."
	mechanics_desc = "After three 5-second chants, puts out nearby lights except psycensers. Humans within 7 tiles gain Zizo's knowledge blessing, which improves Intelligence and night vision but makes sunlight harmful. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/zizo/progressive_trance
	name = "Progressive Trance"
	patron_name = "Zizo"
	short_desc = "Quickens the work of those gathered around the Rune of Progress."
	mechanics_desc = "After three 5-second chants, puts out nearby lights and gives humans within 7 tiles a blessing that helps them learn skills faster for a limited time. The ritualist must wait 30 minutes before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/matthios/armaments
	name = "Rite of Armaments"
	patron_name = "Matthios"
	short_desc = "Equips a Freeman with gilded armor and flail training."
	mechanics_desc = "Choose a Freeman within 1 tile and complete four 5-second prayers. The rite replaces their equipment with Matthios's gilded armor, raises their whips-and-flails skill to Expert, and grants Lesser Mending, which repairs damaged items and prosthetics. Certain senior devotees may also learn Intervention, a Miracle that repairs severe wounds on one limb. Heretics, their spies, and Gnoll Shamans must wait 2 hours before performing another Armaments rite; all ritualists must wait 30 minutes before another rite."

/datum/ritual_chalk_encyclopedia_entry/matthios
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/matthios

/datum/ritual_chalk_encyclopedia_entry/matthios/defenestration
	name = "Defenestration"
	patron_name = "Matthios"
	short_desc = "Strips a noble of their birthright and converts it into coins."
	mechanics_desc = "Requires an eligible noble standing on the rune. After four 5-second prayers, the target loses their noble status, is defiled, and is stripped of Strength, Willpower, Constitution, Speed, and Luck for an hour. The rite creates gold and silver coins; higher noble ranks pay more, with a much larger reward for the ruler, regent, prince, or princess. Targeting those royal roles can also plunge the area into darkness and cause hauntings. The ritualist only has to wait 30 minutes after a successful rite."

/datum/ritual_chalk_encyclopedia_entry/graggar/armaments
	name = "Rite of Armaments"
	patron_name = "Graggar"
	short_desc = "Equips a Horde member with vicious plate and axe training."
	mechanics_desc = "Choose a Horde host within 1 tile and select a helmet and half- or full-plate. The rite replaces their equipment with Graggar's armor and raises their axe skill to Expert. Certain senior devotees may also learn Intervention, a Miracle that repairs severe wounds on one limb. Heretics, their spies, and Gnoll Shamans must wait 2 hours before performing another Armaments rite; all ritualists must wait 30 minutes before another rite."

/datum/ritual_chalk_encyclopedia_entry/graggar/war_ritual
	name = "War Ritual"
	patron_name = "Graggar"
	short_desc = "Sacrifices a qualified victim to unleash goblin portals and blood rain."
	mechanics_desc = "Requires a noble, Inquisition member, or Tennite clergy member standing on the rune. After about 20 seconds of chanting, the victim is stunned and knocked down, then weakened for an hour: their Strength, Willpower, Constitution, Speed, and Luck are reduced. A successful rite is announced throughout the world and starts blood rain. If hauntings are active, it also triggers a goblin invasion. The ritualist must wait 1 hour before performing another rite."

/datum/ritual_chalk_encyclopedia_entry/graggar
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/graggar

/datum/ritual_chalk_encyclopedia_entry/baotha/armaments
	name = "Rite of Armaments"
	patron_name = "Baotha"
	short_desc = "Equips a Depraved host with Baotha's armor and polearm training."
	mechanics_desc = "Choose a Depraved host within 1 tile and complete four 5-second prayers. The rite replaces their equipment with Baotha's armor and raises their polearm skill to Expert. Certain senior devotees may also learn Intervention, a Miracle that repairs severe wounds on one limb. Heretics, their spies, and Gnoll Shamans must wait 2 hours before performing another Armaments rite; all ritualists must wait 30 minutes before another rite."

/datum/ritual_chalk_encyclopedia_entry/baotha
	abstract_type = /datum/ritual_chalk_encyclopedia_entry/baotha

/datum/ritual_chalk_encyclopedia_entry/baotha/joybringer
	name = "Joybringer"
	patron_name = "Baotha"
	short_desc = "Bathes the ritualist in euphoric mist that spreads intoxication nearby."
	mechanics_desc = "After four verses (about 18 seconds), gives the ritualist Joybringer for 20 minutes. Nearby creatures within 2 tiles periodically become drunk and drugged, except Crackheads and Psydonites. The ritualist must wait 30 minutes before performing another rite."

/proc/generate_miracle_granted_html(spell_path)
	var/path_key = "[spell_path]"
	var/list/patrons = GLOB.miracle_registry[path_key]
	if(!length(patrons))
		return ""

	var/html = {"
		<h3>Granted By</h3>
		<table>
			<tr><th>Patron</th><th>Tier</th></tr>
	"}
	var/list/sorted_patrons = sortTim(patrons, GLOBAL_PROC_REF(cmp_miracle_patron_tier))
	for(var/list/entry in sorted_patrons)
		var/tier_label = cleric_tier_to_string(entry["tier"])
		html += "<tr><td>[entry["patron"]]</td><td>[tier_label]</td></tr>"
	html += "</table>"
	return html

/proc/generate_miracle_full_description_html(spell_path)
	var/full_description
	if(ispath(spell_path, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/action_miracle = spell_path
		full_description = initial(action_miracle.mechanics_desc)
	else if(ispath(spell_path, /obj/effect/proc_holder/spell))
		var/obj/effect/proc_holder/spell/legacy_miracle = spell_path
		full_description = initial(legacy_miracle.mechanics_desc)
	else
		return ""

	if(!full_description)
		return ""

	return "<details><summary>Full Description</summary><br>[full_description]</details>"

/proc/cmp_miracle_patron_tier(list/a, list/b)
	if(a["tier"] != b["tier"])
		return a["tier"] - b["tier"]
	return sorttext(b["patron"], a["patron"])

/proc/cleric_tier_to_string(tier_val)
	switch(tier_val)
		if(-1)
			return "Orison"
		if(0)
			return "Tier 0"
		if(1)
			return "Tier 1"
		if(2)
			return "Tier 2"
		if(3)
			return "Tier 3"
		if(4)
			return "Tier 4"
	return "Unknown"

/proc/cleric_tier_to_short(tier_val)
	switch(tier_val)
		if(-1)
			return "Ori"
		if(0)
			return "T0"
		if(1)
			return "T1"
		if(2)
			return "T2"
		if(3)
			return "T3"
		if(4)
			return "T4"
	return "?"

/proc/generate_ritual_granted_html(ritual_path)
	var/path_key = "[ritual_path]"
	var/list/patrons = GLOB.ritual_registry[path_key]
	if(!length(patrons))
		return ""

	var/html = {"
		<h3>Granted By</h3>
		<table>
			<tr><th>Patron</th><th>Tier / Type</th></tr>
	"}
	var/list/sorted_patrons = sortTim(patrons, GLOBAL_PROC_REF(cmp_miracle_patron_tier))
	for(var/list/entry in sorted_patrons)
		var/tier_label = entry["chalk_ritual"] ? "Rite" : cleric_tier_to_string(entry["tier"])
		html += "<tr><td>[entry["patron"]]</td><td>[tier_label]</td></tr>"
	html += "</table>"
	return html

/proc/generate_ritual_full_description_html(ritual_path)
	var/full_description
	if(ispath(ritual_path, /datum/ritual_chalk_encyclopedia_entry))
		var/datum/ritual_chalk_encyclopedia_entry/chalk_entry = new ritual_path()
		full_description = chalk_entry.mechanics_desc
		qdel(chalk_entry)
	else if(ispath(ritual_path, /datum/runeritual))
		var/datum/runeritual/temp_ritual = new ritual_path()
		full_description = temp_ritual.generate_html(null)
		if(temp_ritual.mechanics_desc)
			full_description += "<details><summary>Ritual Mechanics</summary><br>[temp_ritual.mechanics_desc]</details>"
		qdel(temp_ritual)
	else
		return ""

	if(!full_description)
		return ""

	return "<details><summary>Full Description</summary><br>[full_description]</details>"
