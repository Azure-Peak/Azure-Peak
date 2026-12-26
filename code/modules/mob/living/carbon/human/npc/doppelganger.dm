#define DOPPEL_CLONE_RANGE 15
#define DOPPEL_AUDIENCE_RANGE 7
#define DOPPEL_TAKE_FORM_RANGE 14
#define DOPPEL_UNSEEN_TIME (10 HOURS)
#define DOPPEL_CHATTER_CHANCE 8 // Should makes masked Doppel more obviouss
#define DOPPEL_LAUGH_CHANCE 50
#define DOPPEL_MIRACLE_TIER_CAP CLERIC_T3
#define DOPPEL_NAME_PREFIX "Wyrd"
#define DOPPEL_SIZE_UP_TIME (4 SECONDS)
#define DOPPEL_FRESH_FACE_PATIENCE (12 SECONDS)
#define DOPPEL_MIRROR_WEAKER -1
#define DOPPEL_MIRROR_EQUAL 0

/mob/living/carbon/human/species/human/northern/doppelganger
	MAP_LABEL("DOPPEL")
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_FAE)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	var/cloned_target = FALSE
	var/clone_ready = FALSE
	var/copied_name
	var/first_sighting = 0
	var/form_registered = FALSE
	var/mirror_offset = DOPPEL_MIRROR_WEAKER
	var/static/list/forms_worn = list()
	var/static/list/ranged_skills = list(
		/datum/skill/combat/bows,
		/datum/skill/combat/crossbows,
		/datum/skill/combat/slings,
	)
	var/static/list/mirrored_traits = list(
		TRAIT_MEDIUMARMOR,
		TRAIT_HEAVYARMOR,
		TRAIT_DODGEEXPERT,
		TRAIT_CIVILIZEDBARBARIAN,
		TRAIT_DUALWIELDER,
		TRAIT_FENCERDEXTERITY,
		TRAIT_FREEBLADE,
		TRAIT_SENTINELOFWITS,
		TRAIT_TEMPO,
		TRAIT_LONGSWORDSMAN,
		TRAIT_SABRIST,
		TRAIT_WEAPONLESS,
		TRAIT_NODEF,
		TRAIT_STRONGBITE,
		TRAIT_NUTCRACKER,
		TRAIT_STRENGTH_UNCAPPED,
		TRAIT_SHARPER_BLADES,
		TRAIT_BIGGUY,
		TRAIT_FORTITUDE,
		TRAIT_CRITICAL_RESISTANCE,
		TRAIT_CRITICAL_WEAKNESS,
		TRAIT_BLOOD_RESISTANCE,
		TRAIT_BLOODLOSS_IMMUNE,
		TRAIT_NOPAIN,
		TRAIT_NOPAINSTUN,
		TRAIT_IGNOREDAMAGESLOWDOWN,
		TRAIT_GRABIMMUNE,
		TRAIT_HARDDISMEMBER,
		TRAIT_EASYDISMEMBER,
		TRAIT_BRITTLE,
		TRAIT_NORUN,
		TRAIT_DECEIVING_MEEKNESS,
		TRAIT_COMBAT_AWARE,
	)
	var/static/list/unmirrored_aspects = list(
		/datum/magic_aspect/pseudo/wards,
		/datum/magic_aspect/pseudo/spellblade,
		/datum/magic_aspect/pseudo/spellfist,
	)
	var/static/list/mirrored_vices = list(
		/datum/charflaw/noeyer,
		/datum/charflaw/noeyel,
		/datum/charflaw/noeyeall,
		/datum/charflaw/colorblind,
		/datum/charflaw/limbloss/arm_r,
		/datum/charflaw/limbloss/arm_l,
	)

/mob/living/carbon/human/species/human/northern/doppelganger/Destroy()
	release_form()
	return ..()

/mob/living/carbon/human/species/human/northern/doppelganger/proc/release_form()
	if(!form_registered)
		return
	form_registered = FALSE
	forms_worn -= copied_name

/mob/living/carbon/human/species/human/northern/doppelganger/proc/times_worn(form_name)
	var/count = 0
	for(var/worn in forms_worn)
		if(worn == form_name)
			count++
	return count

/mob/living/carbon/human/species/human/northern/doppelganger/proc/contract_hunters()
	var/datum/component/contract_soft_leash/leash = GetComponent(/datum/component/contract_soft_leash)
	var/datum/quest/kill/notorious_bounty/quest = leash?.quest_ref?.resolve()
	return istype(quest) ? quest.get_hunting_party() : null

/mob/living/carbon/human/species/human/northern/doppelganger/ambush
	threat_point = THREAT_DANGEROUS_PLUS // Ochre had it at 20, let's go for 35 since it copies you with a stat penalty
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/doppelganger/equal
	MAP_LABEL("DOPPEL - EQUAL")
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_DOPPELGANGER
	mirror_offset = DOPPEL_MIRROR_EQUAL

/mob/living/carbon/human/species/human/northern/doppelganger/Initialize(mapload)
	. = ..()
	set_species(/datum/species/human/northern)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/don_shroud()
	if(cloned_target || length(get_equipped_items(TRUE)))
		return
	equipOutfit(new /datum/outfit/doppelganger_shroud)
	for(var/obj/item/shroud_item in get_equipped_items(TRUE))
		shroud_item.AddComponent(/datum/component/doppel_copy, src)

/mob/living/carbon/human/species/human/northern/doppelganger/after_creation()
	..()
	don_shroud()
	AddComponent(/datum/component/ai_aggro_system)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DODGEEXPERT, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_STEELHEARTED, TRAIT_GENERIC)
	for(var/skill in GLOB.npc_melee_skills + GLOB.npc_brawl_skills + GLOB.npc_athletics_skills + ranged_skills)
		adjust_skillrank_up_to(skill, SKILL_LEVEL_EXPERT, TRUE)
	for(var/skill in GLOB.npc_survival_skills)
		adjust_skillrank_up_to(skill, SKILL_LEVEL_JOURNEYMAN, TRUE)
	clone_ready = TRUE

/mob/living/carbon/human/species/human/northern/doppelganger/Life()
	. = ..()
	if(stat == DEAD || client)
		return
	if(!cloned_target)
		if(clone_ready)
			find_clone_target()
		return
	if(!prob(DOPPEL_CHATTER_CHANCE))
		return
	if(prob(DOPPEL_LAUGH_CHANCE))
		emote("laugh")
	else
		say(doppel_voiceline(FALSE), forced = TRUE, npc_speech = TRUE)

// A party tends to enter staggered, so copying the closest player meant it would copy only one person, and sometimes it is the least deadly. So, we wait a moment to spread it out.
/mob/living/carbon/human/species/human/northern/doppelganger/proc/find_clone_target()
	if(!isturf(loc))
		return
	var/list/hunters = contract_hunters()
	var/list/freshest = list()
	var/fewest_copies = INFINITY
	for(var/mob/living/carbon/human/candidate in (hunters || GLOB.player_list))
		if(candidate.stat == DEAD)
			continue
		if(istype(candidate, /mob/living/carbon/human/species/human/northern/doppelganger))
			continue
		if(!hunters && (candidate.z != z || get_dist(src, candidate) > DOPPEL_CLONE_RANGE))
			continue
		var/copies = times_worn(candidate.real_name)
		if(copies < fewest_copies)
			fewest_copies = copies
			freshest = list(candidate)
		else if(copies == fewest_copies)
			freshest += candidate
	if(!length(freshest))
		first_sighting = 0
		return
	if(!first_sighting)
		first_sighting = world.time
	var/waited = world.time - first_sighting
	if(waited < DOPPEL_SIZE_UP_TIME)
		return
	if(fewest_copies > 0 && waited < DOPPEL_FRESH_FACE_PATIENCE)
		return
	become(pick(freshest))

/mob/living/carbon/human/species/human/northern/doppelganger/proc/become(mob/living/carbon/human/target)
	if(!target.dna?.species)
		return FALSE
	cloned_target = TRUE
	return_to_sight()
	for(var/obj/item/shroud_item in get_equipped_items(TRUE) + held_items)
		qdel(shroud_item)
	mirror_body(target)
	mirror_vices(target)
	mirror_traits(target)
	mirror_training(target)
	forms_worn += copied_name
	form_registered = TRUE
	mirror_gear(target)
	mirror_traits(target, TRUE)
	mirror_abilities(target)
	var/controller_type = mirror_magic(target)
	if(!controller_type && _find_archer_bow(src))
		controller_type = /datum/ai_controller/human_npc/archer
	if(!controller_type && (locate(/datum/action/cooldown/spell) in actions))
		controller_type = /datum/ai_controller/human_npc/melee/abilities
	if(!client && controller_type)
		upgrade_ai_controller(controller_type)
	if(current_fellowship)
		for(var/datum/action/cooldown/spell/spell in actions)
			spell.set_fellowship_snap(TRUE)
	fill_energy()
	regenerate_icons()
	return TRUE

/mob/living/carbon/human/species/human/northern/doppelganger/Login()
	. = ..()
	if(!client)
		return
	if(istype(ai_controller))
		QDEL_NULL(ai_controller)
	if(cloned_target)
		to_chat(src, span_notice("You are a doppelganger wearing the form of [copied_name]."))
		return
	if(!(locate(/datum/action/cooldown/doppel_take_form) in actions))
		var/datum/action/cooldown/doppel_take_form/take_form = new(src)
		take_form.Grant(src)
	don_shroud()
	fade_from_sight()
	to_chat(src, span_notice("You are a doppelganger. You are unseen until you attack, are struck or take a form. Use Take Form to pick someone within [DOPPEL_TAKE_FORM_RANGE] paces and copy them. You get one form."))

/mob/living/carbon/human/species/human/northern/doppelganger/proc/fade_from_sight()
	mob_timers[MT_INVISIBILITY] = world.time + DOPPEL_UNSEEN_TIME
	rogue_sneaking = TRUE
	alpha = 0

/mob/living/carbon/human/species/human/northern/doppelganger/proc/return_to_sight()
	if(mob_timers[MT_INVISIBILITY] <= world.time)
		return
	mob_timers[MT_INVISIBILITY] = world.time
	update_sneak_invis(TRUE)

/datum/outfit/doppelganger_shroud
	head = /obj/item/clothing/head/roguetown/roguehood/black
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/black
	gloves = /obj/item/clothing/gloves/roguetown/leather/black
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather

/datum/action/cooldown/doppel_take_form
	name = "Take Form"
	desc = "Copy the body, gear, traits and magic of someone nearby. Works once."
	var/choosing = FALSE

/datum/action/cooldown/doppel_take_form/proc/can_copy(mob/living/carbon/human/species/human/northern/doppelganger/doppel, mob/living/carbon/human/victim)
	if(QDELETED(victim) || victim == doppel || victim.stat == DEAD)
		return FALSE
	if(istype(victim, /mob/living/carbon/human/species/human/northern/doppelganger))
		return FALSE
	var/list/hunters = doppel.contract_hunters()
	if(hunters)
		return victim in hunters
	return victim.z == doppel.z && get_dist(doppel, victim) <= DOPPEL_TAKE_FORM_RANGE

/datum/action/cooldown/doppel_take_form/Activate(atom/target)
	var/mob/living/carbon/human/species/human/northern/doppelganger/doppel = owner
	if(!istype(doppel) || doppel.cloned_target || choosing)
		return FALSE
	var/list/choices = list()
	for(var/mob/living/carbon/human/candidate in (doppel.contract_hunters() || range(DOPPEL_TAKE_FORM_RANGE, doppel)))
		if(!can_copy(doppel, candidate))
			continue
		var/label = candidate.real_name
		var/copies = 1
		while(choices[label])
			copies++
			label = "[candidate.real_name] ([copies])"
		choices[label] = candidate
	if(!length(choices))
		to_chat(doppel, span_warning("There is no one near enough to copy."))
		return FALSE
	choosing = TRUE
	var/picked = tgui_input_list(doppel, "Whose form will you take?", "Take Form", choices)
	choosing = FALSE
	if(QDELETED(src) || QDELETED(doppel) || !picked || doppel.cloned_target)
		return FALSE
	var/mob/living/carbon/human/victim = choices[picked]
	if(!can_copy(doppel, victim))
		to_chat(doppel, span_warning("[picked] is no longer near enough."))
		return FALSE
	if(!doppel.become(victim))
		to_chat(doppel, span_warning("I cannot copy that."))
		return FALSE
	log_game("[key_name(doppel)] took the form of [key_name(victim)] as a doppelganger.")
	message_admins("[key_name_admin(doppel)] took the form of [key_name_admin(victim)] as a doppelganger.")
	to_chat(doppel, span_notice("I take the form of [victim.real_name]."))
	QDEL_IN(src, 1)
	return TRUE

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_body(mob/living/carbon/human/target)
	gender = target.gender
	skin_tone = target.skin_tone
	dna.features = target.dna.features.Copy()
	dna.body_markings = deepCopyList(target.dna.body_markings)
	set_species(target.dna.species.type)
	dna.features = target.dna.features.Copy()
	dna.body_markings = deepCopyList(target.dna.body_markings)
	apply_markings_to_body_parts(dna.body_markings, src)
	eye_color = target.eye_color
	copied_name = target.real_name
	name = "[DOPPEL_NAME_PREFIX] [target.name]"
	real_name = "[DOPPEL_NAME_PREFIX] [target.real_name]"
	dna.real_name = real_name
	job = target.job
	advjob = target.advjob
	patron = target.patron
	political_faction = target.political_faction
	noble_rank = target.noble_rank
	pronouns = target.pronouns
	voice_type = target.voice_type
	copy_known_languages_from(target, TRUE)
	var/datum/language_holder/their_languages = target.get_language_holder()
	var/datum/language_holder/our_languages = get_language_holder()
	our_languages.selected_default_language = their_languages.selected_default_language
	mob_descriptors = target.mob_descriptors?.Copy()
	show_descriptors = target.show_descriptors
	def_intent_change(target.d_intent)

	for(var/obj/item/bodypart/taur/their_taur in target.bodyparts)
		Taurize(their_taur.type, their_taur.taur_color || "#ffffff")

	remove_all_bodypart_features()
	for(var/obj/item/bodypart/their_part as anything in target.bodyparts)
		var/obj/item/bodypart/our_part = get_bodypart(their_part.body_zone)
		if(!our_part)
			continue
		for(var/datum/bodypart_feature/feature as anything in their_part.bodypart_features)
			our_part.clone_bodypart_feature(feature)

	for(var/obj/item/organ/ours as anything in internal_organs.Copy())
		if(!ours.visible_organ || target.getorganslot(ours.slot))
			continue
		ours.Remove(src, TRUE)
		qdel(ours)
	for(var/obj/item/organ/theirs as anything in target.internal_organs)
		if(!theirs.visible_organ)
			continue
		var/datum/organ_dna/blueprint = theirs.create_organ_dna()
		var/obj/item/organ/copy = blueprint.create_organ()
		copy.Insert(src, TRUE, FALSE)

	mirror_stats(target)
	update_body()

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_stats(mob/living/carbon/human/target)
	STASTR = target.STASTR
	STASPD = target.STASPD
	STACON = max(1, target.STACON + mirror_offset)
	STAWIL = max(1, target.STAWIL + mirror_offset)
	STAPER = target.STAPER
	STAINT = target.STAINT
	STALUC = target.STALUC
	recalculate_pain_threshold()

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_vices(mob/living/carbon/human/target)
	for(var/datum/charflaw/their_vice in target.charflaws)
		if(!(their_vice.type in mirrored_vices) || has_flaw(their_vice.type))
			continue
		var/datum/charflaw/our_vice = new their_vice.type()
		charflaws += our_vice
		our_vice.apply_body(src)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_traits(mob/living/carbon/human/target, dressed = FALSE)
	var/static/list/copied_sources = list(JOB_TRAIT, TRAIT_VIRTUE, TRAIT_GENERIC)
	var/static/list/uncopied_traits = list(TRAIT_PACIFISM)
	var/static/list/dress_refusals = list(TRAIT_NUDIST, TRAIT_SHIRTLESS, TRAIT_INHUMEN_ANATOMY)
	for(var/trait in target.status_traits)
		if(trait in uncopied_traits)
			continue
		if(dressed != (trait in dress_refusals))
			continue
		for(var/source in target.status_traits[trait] & copied_sources)
			ADD_TRAIT(src, trait, source)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_training(mob/living/carbon/human/target)
	for(var/skill in GLOB.npc_melee_skills + GLOB.npc_brawl_skills + GLOB.npc_athletics_skills + GLOB.npc_survival_skills + ranged_skills + /datum/skill/combat/arcyne)
		var/their_level = clamp(target.get_skill_level(skill) + mirror_offset, SKILL_LEVEL_NONE, SKILL_LEVEL_LEGENDARY)
		adjust_skillrank_up_to(skill, their_level, TRUE)
		adjust_skillrank_down_to(skill, their_level, TRUE)
	for(var/skill in list(/datum/skill/magic/arcane, /datum/skill/magic/holy))
		var/their_level = clamp(target.get_skill_level(skill) + mirror_offset, SKILL_LEVEL_NONE, SKILL_LEVEL_EXPERT)
		adjust_skillrank_up_to(skill, their_level, TRUE)
		adjust_skillrank_down_to(skill, their_level, TRUE)
	for(var/trait in mirrored_traits)
		REMOVE_TRAIT(src, trait, TRAIT_GENERIC)
		if(HAS_TRAIT(target, trait))
			ADD_TRAIT(src, trait, TRAIT_GENERIC)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_gear(mob/living/carbon/human/target)
	var/static/list/worn_slots = list(
		SLOT_SHIRT,
		SLOT_PANTS,
		SLOT_ARMOR,
		SLOT_SHOES,
		SLOT_GLOVES,
		SLOT_WRISTS,
		SLOT_NECK,
		SLOT_WEAR_MASK,
		SLOT_HEAD,
		SLOT_MOUTH,
		SLOT_GLASSES,
		SLOT_RING,
		SLOT_CLOAK,
		SLOT_BELT,
		SLOT_BELT_L,
		SLOT_BELT_R,
		SLOT_BACK,
		SLOT_BACK_L,
		SLOT_BACK_R,
		SLOT_L_STORE,
		SLOT_R_STORE,
		SLOT_S_STORE,
	)
	for(var/slot in worn_slots)
		var/obj/item/copy = copy_item(target.get_item_by_slot(slot))
		if(copy)
			equip_to_slot_or_del(copy, slot)
	for(var/hand_index in 1 to length(target.held_items))
		var/obj/item/copy = copy_item(target.held_items[hand_index])
		if(copy && !put_in_hand(copy, hand_index))
			qdel(copy)
	if(target.skin_armor && !istype(target.skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward))
		skin_armor = copy_item(target.skin_armor)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/copy_item(obj/item/original)
	if(!istype(original) || (original.item_flags & ABSTRACT) || istype(original, /obj/item/grabbing))
		return null
	var/obj/item/copy = new original.type(src)
	if(QDELETED(copy))
		return null
	copy.color = original.color
	copy.AddComponent(/datum/component/doppel_copy, src)

	var/datum/component/holster/their_holster = original.GetComponent(/datum/component/holster)
	var/datum/component/holster/our_holster = copy.GetComponent(/datum/component/holster)
	if(their_holster?.sheathed && our_holster && !our_holster.sheathed)
		var/obj/item/blade = copy_item(their_holster.sheathed)
		if(blade)
			blade.forceMove(copy)
			our_holster.sheathed = blade
			our_holster.update_icon()

	var/datum/component/storage/our_storage = copy.GetComponent(/datum/component/storage)
	if(our_storage)
		var/static/list/aesthetic_storages = typecacheof(list(
			/datum/component/storage/concrete/roguetown/hat,
			/datum/component/storage/concrete/roguetown/gloves,
			/datum/component/storage/concrete/roguetown/neck,
			/datum/component/storage/concrete/roguetown/armor,
		))
		var/aesthetic = is_type_in_typecache(our_storage, aesthetic_storages)
		for(var/obj/item/prefilled in copy.held_contents())
			our_storage.remove_from_storage(prefilled, null)
			qdel(prefilled)
		for(var/obj/item/stored in original.held_contents())
			if(!aesthetic && !isweapon(stored) && !istype(stored, /obj/item/gun))
				continue
			var/obj/item/stored_copy = copy_item(stored)
			if(!stored_copy)
				continue
			if(!(our_storage.can_be_inserted(stored_copy, TRUE, src) && our_storage.handle_item_insertion(stored_copy, TRUE, src)))
				qdel(stored_copy)
				continue
			stored_copy.item_flags |= (stored.item_flags & NOT_SHOW_IN_STORAGE)

	if(istype(copy, /obj/item/quiver))
		var/obj/item/quiver/their_quiver = original
		var/obj/item/quiver/our_quiver = copy
		QDEL_LIST(our_quiver.arrows)
		for(var/obj/item/arrow in their_quiver.arrows)
			var/obj/item/arrow_copy = copy_item(arrow)
			if(arrow_copy)
				arrow_copy.forceMove(our_quiver)
				our_quiver.arrows += arrow_copy
		our_quiver.update_icon()
	return copy

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_magic(mob/living/carbon/human/target)
	var/controller_type

	var/datum/status_effect/buff/arcyne_momentum/their_momentum = target.has_status_effect(/datum/status_effect/buff/arcyne_momentum)
	if(their_momentum?.chant)
		var/datum/spellblade_chant/chant = GLOB.npc_spellblade_chants[their_momentum.chant]
		if(chant)
			chant.apply_npc_chant(src)
			controller_type = /datum/ai_controller/human_npc/caster/melee

	var/datum/mind/their_mind = target.mind
	var/list/aspects = list()
	if(LAZYLEN(their_mind?.major_aspects))
		aspects += their_mind.major_aspects
	if(LAZYLEN(their_mind?.minor_aspects))
		aspects += their_mind.minor_aspects
	for(var/datum/magic_aspect/aspect as anything in aspects)
		var/choice_spell
		for(var/candidate in aspect.choice_spells - aspect.mastery_choice_spells)
			if(their_mind.has_spell(candidate, TRUE))
				choice_spell = candidate
				break
		aspect.grant_npc_spells(src, choice_spell)
		mirror_pointbuy_spells(target, aspect)
		if(!controller_type)
			controller_type = /datum/ai_controller/human_npc/caster
	if(locate(/datum/action/cooldown/spell/form_blade) in actions)
		controller_type = /datum/ai_controller/human_npc/caster/melee

	var/datum/action/cooldown/spell/conjure_arcyne_ward/their_ward = locate() in target.actions
	if(their_ward && !(locate(/datum/action/cooldown/spell/conjure_arcyne_ward) in actions))
		var/datum/action/cooldown/spell/our_ward = new their_ward.type(src)
		our_ward.Grant(src)

	if(target.devotion && grant_npc_miracle_tier(min(target.devotion.level, DOPPEL_MIRACLE_TIER_CAP)))
		if(!controller_type)
			controller_type = /datum/ai_controller/human_npc/caster/melee

	for(var/datum/action/cooldown/spell/spell in actions)
		spell.npc_on_spawn(src)
	return controller_type

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_pointbuy_spells(mob/living/carbon/human/target, datum/magic_aspect/aspect)
	for(var/datum/action/cooldown/spell/their_spell in target.actions)
		if(their_spell.source_aspect != aspect.type || !(their_spell.type in aspect.pointbuy_spells))
			continue
		if((their_spell.type in GLOB.utility_spells) || (their_spell.type in GLOB.npc_skipped_spells) || (locate(their_spell.type) in actions))
			continue
		var/datum/action/cooldown/spell/our_spell = new their_spell.type(src)
		aspect.mark_aspect_spell(our_spell)
		our_spell.Grant(src)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirror_abilities(mob/living/carbon/human/target)
	for(var/datum/action/cooldown/spell/their_spell in target.actions)
		if(!mirrors_aspect(their_spell.source_aspect) || (locate(their_spell.type) in actions))
			continue
		var/datum/action/cooldown/spell/our_spell = new their_spell.type(src)
		our_spell.Grant(src)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/mirrors_aspect(aspect)
	return ispath(aspect, /datum/magic_aspect/pseudo) && !(aspect in unmirrored_aspects)

/mob/living/carbon/human/species/human/northern/doppelganger/proc/pick_audience()
	for(var/mob/living/carbon/human/audience in range(DOPPEL_AUDIENCE_RANGE, src))
		if(audience == src || !audience.client)
			continue
		if(audience.nickname == "Please Change Me" || audience.real_name == copied_name)
			continue
		return audience
	return null

/mob/living/carbon/human/species/human/northern/doppelganger/proc/doppel_voiceline(dying)
	var/static/list/combat_lines = list(
		"Help me!",
		"I'm the real one!",
		"They're fake!",
		"What the fuck.",
		"Who-",
		"They're me!",
		"Get them!!!",
		"???",
	)
	var/static/list/dying_lines = list(
		"Augh, no...",
		"I only wanted a chance.",
		"I was the real one...",
	)
	var/static/list/patron_combat_lines = list(
		"Psydon" = "I will ENDURE!",
		"Undivided" = "By the Ten!",
		"Xylix" = "HAHAHA!",
		"Ravox" = "I will deliver you unto justice!",
		"Abyssor" = "I shall crash a tide upon you!",
		"Astrata" = "Light guide my hand!",
		"Dendor" = "For the call of the wilds!",
		"Eora" = "I have Eora's love about me.",
		"Malum" = "I am a divine instrument!",
		"Necra" = "Fear not, I shall bury you proper.",
		"Noc" = "For the moon.",
		"Pestra" = "I shall soothe what ails you.",
		"Baotha" = "Oh, what joy!",
		"Graggar" = "I WILL kill you!",
		"Matthios" = "This is justice!",
		"Zizo" = "What manner of creation are you?",
	)
	var/static/list/patron_dying_lines = list(
		"Psydon" = "Allfather, I could not endure any longer...",
		"Undivided" = "I fall into the arms of the ten...",
		"Xylix" = "Xylix, did I amuse you?",
		"Ravox" = "Ravox, was I unjust?",
		"Abyssor" = "Sink me into the abyss of dreams.",
		"Astrata" = "Sun, please shine your light on me one last time...",
		"Dendor" = "Argh- NOW I AM ONE WITH THE TREEFATHER!",
		"Eora" = "Into the bosom I fall...",
		"Malum" = "What was I if not a beautiful creation?",
		"Necra" = "My lady, I was always ready.",
		"Noc" = "I have never seen the night so dark...",
		"Pestra" = "Imbue my heart unto others, it is my gift to you.",
		"Baotha" = "What an interruption...",
		"Graggar" = "I fought to the end...",
		"Matthios" = "You stole my right to a lyfe.",
		"Zizo" = "What am I?",
	)
	var/list/lines = dying ? dying_lines.Copy() : combat_lines.Copy()
	if(patron)
		var/patron_line = dying ? patron_dying_lines[patron.name] : patron_combat_lines[patron.name]
		if(patron_line)
			lines += patron_line
	var/mob/living/carbon/human/audience = pick_audience()
	if(audience)
		if(dying)
			lines += "[audience.real_name], why?"
		else
			lines += "Help, [audience.nickname]!"
			lines += "Please, [audience.real_name]!"
			lines += "[audience.nickname]!"
			lines += "I'm the real [copied_name]!"
			lines += "It's me, [copied_name]!"
			lines += "[audience.real_name]..."
			lines += "[audience.nickname], get the fake [copied_name]!"
			lines += "[copied_name] is a fake!"
	return pick(lines)

/mob/living/carbon/human/species/human/northern/doppelganger/death(gibbed, nocutscene = FALSE)
	if(stat == DEAD)
		return ..()
	if(cloned_target && !client)
		say(doppel_voiceline(TRUE), forced = TRUE, npc_speech = TRUE)
	release_form()
	if(!gibbed)
		new /obj/item/doppel_heart(get_turf(src))
	. = ..()
	if(!gibbed)
		dust(FALSE, FALSE, TRUE)

/datum/component/doppel_copy

/datum/component/doppel_copy/Initialize(mob/living/doppel)
	if(!isitem(parent) || !istype(doppel))
		return COMPONENT_INCOMPATIBLE
	var/obj/item/copy = parent
	copy.sellprice = 0
	copy.static_price = TRUE
	copy.smeltresult = null
	copy.salvage_result = null
	copy.fiber_salvage = FALSE
	copy.craft_blocked = TRUE
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(doppel, COMSIG_PARENT_QDELETING, PROC_REF(on_doppel_gone))

/datum/component/doppel_copy/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += "There's a weird, unnatural shimmer to this item, as if it is not of this world or it will disappear with a touch."

/datum/component/doppel_copy/proc/on_doppel_gone(datum/source)
	SIGNAL_HANDLER
	qdel(parent)

/obj/item/doppel_heart
	name = "doppel heart"
	desc = "A chalky white heart. It is still beating. The HEADEATER pays a bounty for it."
	icon = 'icons/roguetown/items/doppel_heart.dmi'
	icon_state = "doppel"
	sellprice = 60
	dropshrink = 0.7
	grid_width = 32
	grid_height = 32

#undef DOPPEL_CLONE_RANGE
#undef DOPPEL_AUDIENCE_RANGE
#undef DOPPEL_TAKE_FORM_RANGE
#undef DOPPEL_UNSEEN_TIME
#undef DOPPEL_CHATTER_CHANCE
#undef DOPPEL_LAUGH_CHANCE
#undef DOPPEL_MIRACLE_TIER_CAP
#undef DOPPEL_NAME_PREFIX
#undef DOPPEL_SIZE_UP_TIME
#undef DOPPEL_FRESH_FACE_PATIENCE
#undef DOPPEL_MIRROR_WEAKER
#undef DOPPEL_MIRROR_EQUAL
