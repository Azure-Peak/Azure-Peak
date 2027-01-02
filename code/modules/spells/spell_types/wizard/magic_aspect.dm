/datum/magic_aspect
	var/name = "Aspect"
	var/latin_name = ""
	var/desc = "An arcyne discipline."
	var/aspect_type = ASPECT_MAJOR
	/// Appended to implements when attuned: "Fire" -> "Staff of Fire"
	var/attuned_name = ""
	// Always granted spells
	var/list/fixed_spells = list()
	/// Choice spells - pick exactly one. Granted FIRST (before fixed) so they appear first on the action bar.
	var/list/choice_spells = list()
	/// Subset of choice_spells only selectable at Mastery (T4). Still live in choice_spells for the grant/swap machinery.
	var/list/mastery_choice_spells = list()
	/// Pointbuy are optionals - for point buy aspect
	var/list/pointbuy_spells = list()
	var/pointbuy_budget = 0
	/// When set, spells are granted in this order. Empty = legacy choice-first-then-fixed.
	var/list/spell_order = list()
	/// Named variant spell swaps. Assoc list: variant_name = list(base_path = replacement_path, ...)
	/// "mastery" is automatically applied for T4 casters.
	/// Other variants (e.g. "gefechtsgelehrter") are passed in via attune_aspect().
	var/list/variants = list()
	var/applied_variant
	var/school_color
	/// Major: Latin, English, Latin. Minor: Latin, English.
	var/list/binding_chants = list()
	var/list/unbinding_chants = list()
	/// The choice spell that was actually picked during attunement. Set by grant_choice_spell().
	var/chosen_spell
	// Hide this aspect unless a class grants it or it is allowed explicitly
	var/class_locked = FALSE

/datum/magic_aspect/proc/can_select(mob/living/user)
	return TRUE

/datum/magic_aspect/proc/get_implement_name(base_name)
	if(!attuned_name)
		return base_name
	return "[base_name] of [attuned_name]"

/// Grant a single choice spell. Called before grant_spells() so it appears first on the action bar.
/datum/magic_aspect/proc/grant_choice_spell(datum/mind/target, spell_path)
	if(!spell_path || !(spell_path in choice_spells))
		return
	chosen_spell = spell_path
	if(target.has_spell(spell_path, specific = TRUE))
		claim_utility_spell(target, spell_path)
		return
	var/datum/new_spell = new spell_path
	mark_aspect_spell(new_spell)
	target.AddSpell(new_spell)

/datum/magic_aspect/proc/grant_fixed_one(datum/mind/target, spell_path)
	if(!spell_path)
		return null
	if(target.has_spell(spell_path, specific = TRUE))
		claim_utility_spell(target, spell_path)
		return null
	var/datum/new_spell = new spell_path
	mark_aspect_spell(new_spell)
	target.AddSpell(new_spell)
	return new_spell

/datum/magic_aspect/proc/claim_utility_spell(datum/mind/target, spell_path)
	var/datum/action/cooldown/spell/existing = target.get_spell(spell_path, specific = TRUE)
	if(!istype(existing) || !existing.utility_learned)
		return FALSE
	existing.utility_learned = FALSE
	mark_aspect_spell(existing)
	if(target.current)
		to_chat(target.current, span_notice("[name] grants [existing.name], so its utility points are refunded."))
	return TRUE

/datum/magic_aspect/proc/grant_spells(datum/mind/target)
	var/list/granted = list()
	for(var/spell_path in fixed_spells)
		var/datum/new_spell = grant_fixed_one(target, spell_path)
		if(new_spell)
			granted += new_spell
	return granted

/// Grant this aspect's spells in spell_order (manifest) order when defined; the resolved choice pick
/// slots in at the ASPECT_CHOICE token. Falls back to choice-first-then-fixed when no manifest is set.
/datum/magic_aspect/proc/grant_ordered(datum/mind/target, choice_spell)
	if(!length(spell_order))
		if(choice_spell)
			grant_choice_spell(target, choice_spell)
		grant_spells(target)
		return
	for(var/entry in spell_order)
		if(entry == ASPECT_CHOICE)
			if(choice_spell)
				grant_choice_spell(target, choice_spell)
		else if(entry == ASPECT_POINTBUY)
			continue
		else
			grant_fixed_one(target, entry)
	for(var/spell_path in fixed_spells)
		grant_fixed_one(target, spell_path)
	if(choice_spell && !target.has_spell(choice_spell, specific = TRUE))
		grant_choice_spell(target, choice_spell)

GLOBAL_LIST_INIT(npc_skipped_spells, list(
	/datum/action/cooldown/spell/arcyne_forge,
	/datum/action/cooldown/spell/bind_armament,
	/datum/action/cooldown/spell/bind_weapon,
	/datum/action/cooldown/spell/fridigitation,
	/datum/action/cooldown/spell/touch/orison,
	/datum/action/cooldown/spell/miracle/bloodmiracle,
))

/datum/magic_aspect/proc/grant_npc_spells(mob/living/target, choice_spell, variant_name)
	if(!isliving(target))
		return
	if(!choice_spell)
		var/list/options = choice_spells - mastery_choice_spells
		if(length(options))
			choice_spell = pick(options)
	var/list/paths = list()
	for(var/entry in spell_order)
		if(entry == ASPECT_CHOICE)
			if(choice_spell)
				paths |= choice_spell
		else if(entry != ASPECT_POINTBUY)
			paths |= entry
	paths |= fixed_spells
	if(choice_spell)
		paths |= choice_spell
	var/list/swaps = variant_name ? variants[variant_name] : null
	for(var/base_path in swaps)
		var/upgrade = swaps[base_path]
		if(base_path == VARIANT_ADDITIVE)
			paths |= upgrade
		else if(base_path in paths)
			paths[paths.Find(base_path)] = upgrade
	for(var/spell_path in paths)
		if((spell_path in GLOB.utility_spells) || (spell_path in GLOB.npc_skipped_spells))
			continue
		var/datum/action/cooldown/spell/new_spell = new spell_path(target)
		mark_aspect_spell(new_spell)
		new_spell.Grant(target)

/// Apply a named variant's spell swaps. T4 casters automatically get "mastery".
/datum/magic_aspect/proc/apply_variant(datum/mind/target, variant_name)
	if(!variant_name || !length(variants) || !(variant_name in variants))
		return
	applied_variant = variant_name
	var/list/swaps = variants[variant_name]
	if(!length(swaps))
		return
	for(var/base_path in swaps)
		var/upgrade_path = swaps[base_path]
		if(base_path == VARIANT_ADDITIVE)
			// Additive mastery - grant new spells without removing anything
			for(var/added_path in (islist(upgrade_path) ? upgrade_path : list(upgrade_path)))
				var/datum/added = new added_path
				mark_aspect_spell(added)
				target.AddSpell(added)
			continue
		var/datum/existing = target.get_spell(base_path)
		if(existing)
			// Find position in spell_list to preserve order
			var/spell_index = target.spell_list.Find(existing)
			target.RemoveSpell(existing)
			var/datum/action/cooldown/spell/upgraded = new upgrade_path
			// Tag the spell desc with variant name for display — don't change the name
			upgraded.desc = "[upgraded.desc]\n<b>Variant:</b> [capitalize(variant_name)]"
			mark_aspect_spell(upgraded)
			// Insert at original position instead of appending
			if(spell_index && spell_index <= length(target.spell_list) + 1)
				target.spell_list.Insert(spell_index, upgraded)
				upgraded.Grant(target.current)
			else
				target.AddSpell(upgraded)
	target.rebuild_action_order()

/// Resolve a base choice-spell path to the spell actually granted, accounting for the applied variant swap.
/datum/magic_aspect/proc/resolve_variant_spell(base_path)
	if(!base_path || !applied_variant || !(applied_variant in variants))
		return base_path
	var/list/swaps = variants[applied_variant]
	return swaps[base_path] || base_path

/// Revoke all spells granted by this aspect.
/// skip_spells: flat list of spell paths that should NOT be removed (granted by another source).
/datum/magic_aspect/proc/revoke_spells(datum/mind/target, list/skip_spells)
	for(var/spell_path in choice_spells)
		if(LAZYLEN(skip_spells) && (spell_path in skip_spells))
			continue
		var/datum/existing = target.get_spell(spell_path, specific = TRUE)
		if(existing)
			target.RemoveSpell(existing)
	for(var/spell_path in fixed_spells)
		if(LAZYLEN(skip_spells) && (spell_path in skip_spells))
			continue
		var/datum/existing = target.get_spell(spell_path, specific = TRUE)
		if(existing)
			target.RemoveSpell(existing)
	for(var/variant_name in variants)
		var/list/swaps = variants[variant_name]
		for(var/base_path in swaps)
			var/upgrade_paths = swaps[base_path]
			for(var/upgrade_path in (islist(upgrade_paths) ? upgrade_paths : list(upgrade_paths)))
				if(LAZYLEN(skip_spells) && (upgrade_path in skip_spells))
					continue
				var/datum/existing = target.get_spell(upgrade_path, specific = TRUE)
				if(existing)
					target.RemoveSpell(existing)
	for(var/spell_path in pointbuy_spells)
		if(LAZYLEN(skip_spells) && (spell_path in skip_spells))
			continue
		var/datum/existing = target.get_spell(spell_path, specific = TRUE)
		if(existing)
			target.RemoveSpell(existing)

/proc/mark_spell_source_aspect(datum/spell_instance, aspect_path)
	if(istype(spell_instance, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/S = spell_instance
		S.refundable = FALSE
		S.source_aspect = aspect_path

/datum/magic_aspect/proc/mark_aspect_spell(datum/spell_instance)
	mark_spell_source_aspect(spell_instance, type)

/// Perform the binding or unbinding chant. Returns TRUE if completed, FALSE if interrupted.
/// Each line is spoken aloud with a 2-second do_after between them.
/datum/magic_aspect/proc/perform_chant(mob/living/chanter, binding = TRUE)
	var/list/chant_lines = binding ? binding_chants : unbinding_chants
	if(!length(chant_lines) || chant_lines[1] == "TODO")
		return TRUE
	for(var/line in chant_lines)
		chanter.say(line, forced = "spell", language = /datum/language/common)
		if(!do_after(chanter, 2 SECONDS, target = chanter))
			return FALSE
	return TRUE

/datum/magic_aspect/pseudo
	aspect_type = ASPECT_PSEUDO

/datum/magic_aspect/pseudo/wards
	name = "Warding"
// Pseudo aspect meant for gating purpose

/datum/magic_aspect/pseudo/spellblade
	name = "Spellblade"

/datum/magic_aspect/pseudo/spellfist
	name = "Spellfist"

/datum/magic_aspect/pseudo/bardic
	name = "Bardic"

/datum/magic_aspect/pseudo/vizier
	name = "Vizier"

/datum/magic_aspect/pseudo/hierophant
	name = "Hierophant"

/datum/magic_aspect/pseudo/desertrider
	name = "Desert Rider"

/datum/magic_aspect/pseudo/berserker
	name = "Berserker"

/datum/magic_aspect/pseudo/mistwalker
	name = "Mistwalker"

/datum/magic_aspect/pseudo/hornwulf
	name = "Hornwulf"

/datum/magic_aspect/pseudo/lamplighter
	name = "Lamplighter"

/datum/magic_aspect/pseudo/psydonite
	name = "Psydonite"

GLOBAL_LIST_INIT(magic_aspects_major, init_magic_aspects(ASPECT_MAJOR))
GLOBAL_LIST_INIT(magic_aspects_minor, init_magic_aspects(ASPECT_MINOR))
GLOBAL_LIST_INIT(magic_aspect_singletons, init_magic_aspect_singletons())

/proc/init_magic_aspects(filter_type)
	var/list/result = list()
	for(var/path in subtypesof(/datum/magic_aspect))
		var/datum/magic_aspect/A = path
		if(initial(A.aspect_type) == filter_type)
			result += path
	return result

/proc/init_magic_aspect_singletons()
	var/list/result = list()
	for(var/path in subtypesof(/datum/magic_aspect))
		result[path] = new path
	return result
