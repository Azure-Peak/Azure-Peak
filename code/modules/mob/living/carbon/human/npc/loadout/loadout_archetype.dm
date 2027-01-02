GLOBAL_LIST_INIT(npc_melee_skills, list(
	/datum/skill/combat/knives,
	/datum/skill/combat/polearms,
	/datum/skill/combat/staves,
	/datum/skill/combat/maces,
	/datum/skill/combat/axes,
	/datum/skill/combat/swords,
	/datum/skill/combat/shields,
	/datum/skill/combat/whipsflails,
))

GLOBAL_LIST_INIT(npc_brawl_skills, list(
	/datum/skill/combat/unarmed,
	/datum/skill/combat/wrestling,
))

GLOBAL_LIST_INIT(npc_magic_skills, list(
	/datum/skill/magic/arcane,
	/datum/skill/combat/arcyne,
))

GLOBAL_LIST_INIT(npc_survival_skills, list(
	/datum/skill/misc/swimming,
	/datum/skill/misc/climbing,
))

GLOBAL_LIST_INIT(npc_athletics_skills, list(
	/datum/skill/misc/athletics,
))

GLOBAL_LIST_INIT(npc_crafting_skills, list(
	/datum/skill/craft/carpentry,
	/datum/skill/craft/masonry,
	/datum/skill/craft/crafting,
	/datum/skill/craft/sewing,
))

GLOBAL_LIST_INIT(npc_custom_fit_pouches, list(
	/obj/item/storage/belt/rogue/pouch/coins/poor = 75,
	/obj/item/storage/belt/rogue/pouch/coins/mid = 25,
))

GLOBAL_LIST_INIT(npc_custom_fit_elite_pouches, list(
	/obj/item/storage/belt/rogue/pouch/coins/poor = 40,
	/obj/item/storage/belt/rogue/pouch/coins/mid = 60,
))

GLOBAL_LIST_INIT(npc_custom_fit_valuables, list(
	/obj/item/clothing/ring/silver = 30,
	/obj/item/clothing/ring/gold = 20,
	/obj/item/roguegem/yellow = 25,
	/obj/item/roguegem/green = 15,
	/obj/item/roguegem/violet = 10,
))

/datum/npc_archetype
	parent_type = /datum/npc_part
	abstract_type = /datum/npc_archetype
	var/name = "NPC"
	var/job
	var/category
	var/faction_tag
	var/threat_point = 0
	var/body
	var/name_culture
	var/origin
	var/statpack
	var/patron
	var/joins_cabal = TRUE
	var/armor_training = ARMOR_CLASS_NONE
	var/melee
	var/brawl
	var/magic
	var/survival
	var/athletics
	var/crafting
	var/tactics
	var/list/skills
	var/outfit_type = /datum/outfit/npc
	var/custom_fit_kit = FALSE
	var/carries_pouch = FALSE
	var/combat_drug
	var/combat_drug_bound = FALSE
	var/list/loadouts
	var/list/variants
	var/ai_controller
	var/default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward
	var/aspect_variant
	var/list/traits
	var/taur_type
	var/list/taur_colors
	// Factional stat modifiers. These are applied on top of statpacks. They do not need to be even trade
	var/list/stat_modifiers
	var/player_statpack
	// We want to make the PVE a bit fairer between High PER and low PER build without having to make everyone modify archetypes. So, most NPCs that are NOT supposed to be very hard will now have damaged armor. General rule of thumb: TP 40 or above NPCS should have full integrity.
	var/chest_armor_integrity_mult = NPC_CHEST_ARMOR_INTEGRITY_MULT

/datum/npc_archetype/proc/apply_early(mob/living/carbon/human/H)
	var/datum/npc_body/npc_body = get_npc_part(body)
	if(npc_body)
		npc_body.apply_early(H)

/datum/npc_archetype/proc/apply(mob/living/carbon/human/H)
	if(!H)
		return
	if(job)
		H.job = job
	var/datum/npc_body/npc_body = get_npc_part(body)
	var/datum/npc_statpack/npc_statpack = get_npc_part(statpack)
	if(npc_body)
		npc_body.apply_setup(H)
	for(var/trait in traits)
		var/trait_source = traits[trait] || INNATE_TRAIT
		ADD_TRAIT(H, trait, trait_source)
	if(patron)
		H.set_patron(resolve_npc_pick(patron))
		if(!joins_cabal)
			H.faction -= FACTION_CABAL
	if(npc_statpack)
		npc_statpack.apply(H)
	apply_skills(H)
	apply_armor_training(H)
	if(!isnull(tactics) && H.npc_tactics == initial(H.npc_tactics))
		H.npc_tactics = tactics
	if(ai_controller)
		H.upgrade_ai_controller(ai_controller)
	// Before the outfit, as Taurize drops worn shoes
	if(taur_type)
		H.Taurize(taur_type, length(taur_colors) ? pick(taur_colors) : "#ffffff")
	else
		npc_body?.apply_taur(H)
	var/datum/outfit/npc/outfit = build_outfit()
	H.equipOutfit(outfit)
	outfit.add_aesthetics(H)
	give_custom_fit_pouch(H)
	give_combat_drug(H)
	weaken_chest_armor(H)
	if(loadouts_grant_magic(outfit.loadouts))
		apply_skill_group(H, GLOB.npc_magic_skills, magic)
	grant_spellblade_chant(H, outfit.loadouts)
	grant_magic_aspect(H, outfit.loadouts)
	grant_npc_miracles(H, outfit.loadouts)
	grant_loadout_spells(H, outfit.loadouts)
	grant_npc_inspiration(H, outfit.loadouts)
	apply_stat_modifiers(H)
	var/datum/name_culture/culture = get_npc_part(name_culture)
	var/datum/name_culture/heritage = culture?.resolve_mix()
	apply_origin(H, heritage)
	if(npc_body)
		npc_body.apply_appearance(H)
		npc_body.apply_name(H, culture, heritage)
		npc_body.finish(H)
	H.fill_energy()

/datum/npc_archetype/proc/apply_origin(mob/living/carbon/human/H, datum/name_culture/heritage)
	var/datum/virtue/origin/homeland = resolve_npc_pick(origin) || heritage?.origin
	if(!homeland || !H.dna?.species)
		return
	H.dna.species.origin = initial(homeland.origin_name)

/datum/npc_archetype/proc/give_custom_fit_pouch(mob/living/carbon/human/H)
	if((!custom_fit_kit && !carries_pouch) || !prob(NPC_CUSTOM_FIT_POUCH_CHANCE))
		return
	var/is_elite = max(threat_point, H.threat_point) >= THREAT_DEADLY
	var/pouch_type = pickweight(is_elite ? GLOB.npc_custom_fit_elite_pouches : GLOB.npc_custom_fit_pouches)
	var/obj/item/storage/pouch = new pouch_type(H.loc)
	if(prob(NPC_CUSTOM_FIT_VALUABLE_CHANCE))
		var/valuable_type = pickweight(GLOB.npc_custom_fit_valuables)
		var/obj/item/valuable = new valuable_type(H.loc)
		if(!SEND_SIGNAL(pouch, COMSIG_TRY_STORAGE_INSERT, valuable, null, TRUE, TRUE))
			qdel(valuable)
	H.equip_in_one_of_slots(pouch, list("beltl" = SLOT_BELT_L, "beltr" = SLOT_BELT_R, "cloak" = SLOT_CLOAK, "neck" = SLOT_NECK))

/datum/npc_archetype/proc/give_combat_drug(mob/living/carbon/human/H)
	if(!combat_drug || !H.belt)
		return
	var/obj/item/drug = new combat_drug(H.loc)
	if(!SEND_SIGNAL(H.belt, COMSIG_TRY_STORAGE_INSERT, drug, null, TRUE, TRUE))
		qdel(drug)
		return
	if(combat_drug_bound)
		drug.AddComponent(/datum/component/custom_fit, H, TRUE)
	H.RegisterSignal(H, COMSIG_AI_BLACKBOARD_KEY_SET(BB_BASIC_MOB_CURRENT_TARGET), TYPE_PROC_REF(/mob/living/carbon/human, take_combat_drug))

/mob/living/carbon/human/proc/take_combat_drug()
	SIGNAL_HANDLER
	UnregisterSignal(src, COMSIG_AI_BLACKBOARD_KEY_SET(BB_BASIC_MOB_CURRENT_TARGET))
	if(!belt)
		return
	var/obj/item/reagent_containers/powder/drug = locate() in belt
	if(drug)
		INVOKE_ASYNC(drug, TYPE_PROC_REF(/obj/item/reagent_containers/powder, npc_sniff), src)

/datum/npc_archetype/proc/weaken_chest_armor(mob/living/carbon/human/H)
	if(chest_armor_integrity_mult >= 1 || max(threat_point, H.threat_point) >= THREAT_DEADLY || HAS_TRAIT(H, TRAIT_NPC_STEEL_KIT))
		return
	var/obj/item/clothing/strongest
	var/best_rating = -1
	for(var/obj/item/clothing/layer as anything in H.get_worn_chest_armor_layers())
		var/rating = max(layer.armor.getRating("slash"), layer.armor.getRating("stab"))
		if(rating > best_rating || (rating == best_rating && layer.obj_integrity > strongest.obj_integrity))
			best_rating = rating
			strongest = layer
	strongest?.weaken_as_npc_chest_layer(chest_armor_integrity_mult)

/mob/living/carbon/human/proc/get_worn_chest_armor_layers()
	. = list()
	for(var/obj/item/clothing/worn in list(head, wear_mask, wear_wrists, gloves, wear_neck, cloak, wear_armor, wear_shirt, shoes, wear_pants, backr, backl, belt, s_store, glasses, ears, wear_ring))
		if(worn.is_chest_armor_layer())
			. += worn

/obj/item/clothing/proc/is_chest_armor_layer()
	return zone2covered(BODY_ZONE_CHEST, body_parts_covered_dynamic) && has_armor_value()

/obj/item/clothing/proc/weaken_as_npc_chest_layer(mult)
	if(!max_integrity || obj_broken || (resistance_flags & INDESTRUCTIBLE))
		return
	var/usable = obj_integrity - max_integrity * integrity_failure
	if(usable <= 1)
		return
	obj_integrity -= usable - max(usable * mult, 1)

/datum/npc_archetype/proc/apply_stat_modifiers(mob/living/carbon/human/H)
	if(!H || (!length(stat_modifiers) && !player_statpack))
		return
	if(length(stat_modifiers))
		H.STASTR += stat_modifiers["strength"]
		H.STASPD += stat_modifiers["speed"]
		H.STACON += stat_modifiers["constitution"]
		H.STAWIL += stat_modifiers["willpower"]
		H.STAPER += stat_modifiers["perception"]
		H.STAINT += stat_modifiers["intelligence"]
	var/datum/statpack/pack = player_statpack ? GLOB.statpacks[player_statpack] : null
	for(var/stat in pack?.stat_array)
		var/value = pack.stat_array[stat]
		if(isnum(value))
			H.change_stat(stat, value)
	H.recalculate_pain_threshold()

/datum/npc_archetype/proc/base_speed()
	var/datum/npc_statpack/npc_statpack = get_npc_part(statpack)
	if(!npc_statpack)
		return 0
	. = npc_statpack.speed + (stat_modifiers?["speed"] || 0)
	var/datum/statpack/pack = player_statpack ? GLOB.statpacks[player_statpack] : null
	var/pack_speed = pack?.stat_array[STAT_SPEED]
	if(isnum(pack_speed))
		. += pack_speed

/datum/npc_archetype/proc/loadouts_grant_magic(list/loadout_types)
	for(var/path in loadout_types)
		var/datum/npc_loadout/loadout = get_npc_part(path)
		if(!loadout)
			continue
		if(length(loadout.magic_aspects) || length(loadout.spells) || loadout.spellblade_chant)
			return TRUE
	return FALSE

/datum/npc_archetype/proc/grant_spellblade_chant(mob/living/carbon/human/H, list/loadout_types)
	if(!H)
		return
	var/chant_name
	for(var/path in loadout_types)
		var/datum/npc_loadout/loadout = get_npc_part(path)
		if(loadout?.spellblade_chant)
			chant_name = loadout.spellblade_chant
	if(!chant_name)
		return
	var/datum/spellblade_chant/chant = GLOB.npc_spellblade_chants[chant_name]
	if(!chant)
		stack_trace("npc archetype [type] names unknown spellblade chant [chant_name]")
		return
	chant.apply_npc_chant(H)

/datum/npc_archetype/proc/grant_loadout_spells(mob/living/carbon/human/H, list/loadout_types)
	if(!H)
		return
	for(var/path in loadout_types)
		var/datum/npc_loadout/loadout = get_npc_part(path)
		for(var/spell_type in loadout?.spells)
			var/copies = loadout.spells[spell_type]
			if(!isnum(copies))
				copies = 1
			for(var/i in 1 to copies)
				var/datum/action/cooldown/spell/spell = new spell_type(H)
				spell.Grant(H)

/datum/npc_archetype/proc/grant_magic_aspect(mob/living/carbon/human/H, list/loadout_types)
	if(!H)
		return
	var/list/aspects = list()
	for(var/path in loadout_types)
		var/datum/npc_loadout/loadout = get_npc_part(path)
		for(var/aspect_type in loadout?.magic_aspects)
			aspects[aspect_type] = loadout.magic_aspects[aspect_type]
	if(!length(aspects))
		return
	for(var/aspect_type in aspects)
		var/datum/magic_aspect/aspect = GLOB.magic_aspect_singletons[aspect_type]
		if(!aspect)
			stack_trace("npc archetype [type] names unknown magic aspect [aspect_type]")
			continue
		aspect.grant_npc_spells(H, aspects[aspect_type], aspect_variant)
	if(default_ward)
		for(var/datum/action/cooldown/spell/conjure_arcyne_ward/upgraded in H.actions)
			if(upgraded.type == default_ward)
				continue
			upgraded.Remove(H)
			qdel(upgraded)
	var/datum/action/cooldown/spell/conjure_arcyne_ward/ward = locate() in H.actions
	if(!ward && default_ward)
		ward = new default_ward(H)
		ward.Grant(H)
	for(var/datum/action/cooldown/spell/spell in H.actions)
		spell.npc_on_spawn(H)

/datum/npc_archetype/proc/grant_npc_miracles(mob/living/carbon/human/H, list/loadout_types)
	if(!H)
		return
	var/tier
	for(var/path in loadout_types)
		var/datum/npc_loadout/loadout = get_npc_part(path)
		if(isnull(loadout?.miracle_tier))
			continue
		tier = isnull(tier) ? loadout.miracle_tier : max(tier, loadout.miracle_tier)
	if(isnull(tier))
		return
	if(!H.grant_npc_miracle_tier(tier))
		stack_trace("npc archetype [type] grants miracles but its patron has none")

/datum/npc_archetype/proc/grant_npc_inspiration(mob/living/carbon/human/H, list/loadout_types)
	if(!H)
		return
	var/tier
	for(var/path in loadout_types)
		var/datum/npc_loadout/loadout = get_npc_part(path)
		if(isnull(loadout?.bard_tier))
			continue
		tier = isnull(tier) ? loadout.bard_tier : max(tier, loadout.bard_tier)
	if(isnull(tier))
		return
	var/datum/inspiration/inspiration = H.inspiration || new /datum/inspiration(H)
	inspiration.grant_inspiration(H, tier)
	if(!inspiration.rhythm_tracker && (locate(/datum/action/cooldown/spell/rhythm) in H.actions))
		inspiration.rhythm_tracker = new /datum/rhythm_tracker()
	for(var/datum/action/cooldown/spell/rhythm/rhythm in H.actions)
		rhythm.tracker = inspiration.rhythm_tracker
	for(var/datum/action/cooldown/spell/song/song in H.actions)
		inspiration.songsbought++

/mob/living/carbon/human/proc/grant_npc_miracle_tier(tier)
	var/datum/patron/god = patron
	if(!length(god?.miracles))
		return FALSE
	var/datum/devotion/holder = devotion || new /datum/devotion(src, god)
	holder.npc_granted = TRUE
	holder.level = tier
	holder.max_devotion = tier >= CLERIC_T3 ? CLERIC_REQ_2 : CLERIC_REQ_1
	holder.devotion = holder.max_devotion
	holder.passive_devotion_gain = CLERIC_REGEN_WEAK
	START_PROCESSING(SSobj, holder)
	for(var/spell_type in god.miracles)
		if(god.miracles[spell_type] > tier || !ispath(spell_type, /datum/action/cooldown/spell))
			continue
		if((spell_type in GLOB.utility_spells) || (spell_type in GLOB.npc_skipped_spells))
			continue
		if(locate(spell_type) in actions)
			continue
		var/datum/action/cooldown/spell/miracle = new spell_type(src)
		miracle.Grant(src)
	if(client)
		holder.on_player_takeover()
	return TRUE

// Lock down the progression and then update devotion and add in a devotion bars and verb, which is not built for NPC usage.
/datum/devotion/proc/on_player_takeover()
	if(!holder?.client)
		return
	lock_down_progression()
	if(holder.hud_used && !holder.hud_used.bloodpool)
		holder.hud_used.initialize_bloodpool()
		holder.hud_used.bloodpool.set_fill_color("#3C41A4")
	update_devotion(0, 0, silent = TRUE)
	add_verb(holder, list(/mob/living/carbon/human/proc/devotionreport, /mob/living/carbon/human/proc/clericpray))

/datum/npc_archetype/proc/apply_skills(mob/living/carbon/human/H)
	apply_skill_group(H, GLOB.npc_melee_skills, melee)
	apply_skill_group(H, GLOB.npc_brawl_skills, brawl)
	apply_skill_group(H, GLOB.npc_survival_skills, survival)
	apply_skill_group(H, GLOB.npc_athletics_skills, athletics)
	apply_skill_group(H, GLOB.npc_crafting_skills, crafting)
	for(var/skill in skills)
		H.adjust_skillrank_up_to(skill, skills[skill], TRUE)

/datum/npc_archetype/proc/apply_skill_group(mob/living/carbon/human/H, list/group, rank)
	if(isnull(rank))
		return
	for(var/skill in group)
		H.adjust_skillrank_up_to(skill, rank, TRUE)

/datum/npc_archetype/proc/apply_armor_training(mob/living/carbon/human/H)
	switch(armor_training)
		if(ARMOR_CLASS_MEDIUM)
			ADD_TRAIT(H, TRAIT_MEDIUMARMOR, NPC_LOADOUT_TRAIT)
		if(ARMOR_CLASS_HEAVY)
			ADD_TRAIT(H, TRAIT_HEAVYARMOR, NPC_LOADOUT_TRAIT)

/datum/npc_archetype/proc/resolve_variant()
	var/datum/npc_archetype/archetype = src
	for(var/depth in 1 to 5)
		if(!length(archetype.variants))
			return archetype
		var/datum/npc_archetype/next = get_npc_part(resolve_npc_pick(archetype.variants))
		if(!next)
			stack_trace("npc archetype [archetype.type] rolled an unregistered variant")
			return archetype
		archetype = next
	stack_trace("npc archetype [type] variants nest too deep")
	return archetype

/datum/npc_archetype/proc/build_outfit()
	var/datum/outfit/npc/outfit = new outfit_type
	outfit.loadouts = resolve_loadouts()
	outfit.custom_fit_kit = custom_fit_kit
	return outfit

/datum/npc_archetype/proc/resolve_loadouts()
	. = list()
	for(var/entry in loadouts)
		var/picked = resolve_npc_pick(entry)
		if(picked && picked != NPC_NOTHING)
			. += picked

/mob/living/carbon/human/proc/init_npc_archetype()
	var/datum/npc_archetype/archetype = get_npc_part(npc_archetype)
	if(!archetype)
		return
	archetype = archetype.resolve_variant()
	npc_archetype = archetype.type
	archetype.apply_early(src)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/proc/set_npc_gender(new_gender)
	if(!new_gender || gender == new_gender)
		return
	var/datum/npc_archetype/archetype = get_npc_part(npc_archetype)
	var/datum/npc_body/npc_body = archetype ? get_npc_part(archetype.body) : null
	if(npc_body)
		npc_body.apply_gender(src, new_gender)
	else
		gender = new_gender

/mob/living/carbon/human/proc/apply_culture_name()
	var/datum/npc_archetype/archetype = get_npc_part(npc_archetype)
	var/datum/name_culture/culture = get_npc_part(archetype?.name_culture)
	var/name_file = culture?.roll_name_file(gender)
	if(!name_file)
		return
	var/list/titles = get_boss_class_titles(type, gender)
	var/template = length(titles) ? pick(titles) : "%N"
	real_name = replacetext(template, "%N", pick(world.file2list(name_file)))
	name = real_name

/mob/living/carbon/human/proc/apply_npc_archetype()
	var/datum/npc_archetype/archetype = get_npc_part(npc_archetype)
	if(!archetype)
		return
	archetype.apply(src)
