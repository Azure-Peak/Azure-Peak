/datum/species/ooze
	name = "Murkling"
	id = "ooze"
	desc_title = "Murkling"
	desc = "Murklings possess a peculiar physiology, their bodies formed around a rigid, \
	translucent bone-like membrane of hardened slime, surrounded in a softer, malleable exterior of living ooze.<br><br>\
	Few know of their true origins. Ancient records place their beginnings deep within the cold caverns of the Underdark \
	where primordial ooze infested tunnels and defended its spawning pits with relentless hostility. \
	For centuries, Dark Elves and Dwarven delvers alike sealed these regions away, leaving the living mire undisturbed. \
	Only within the last century did something new begin to emerge from these \
	pools - crude humanoid figures that could speak and think, an imperfect imitation of man. \
	As the ancient spawning pools gradually withered, their offspring ventured outwards, forming colonies of their own. \
	Though born of the violent depths of the Underdark, Murklings remain a young and volatile people, \
	struggling to understand a world that sees them as monsters.<br><br>\
	Creatures of remarkable adaptability, their bodies readily changing to reflect the environments in which they settle. \
	Yet their malleable nature makes them particularly susceptible to intoxicants. \
	Dusts, spirits, and smoke may leave lasting impressions upon their bodies, sometimes fundamentally altering their composition. \
	With prolonged exposure, some develop an insatiable dependence upon these substances, \
	their bodies eventually learning to produce and secrete the very things they've come to crave.<br><br>\
	Caught now in the struggles of surface faiths and kingdoms, Murklings search for new purpose beyond their primordial mothers. \
	Some turn to the gods, using faith to fill the gaps their spawning pools left behind, while others reject mankind's deities entirely. \
	Yet all carry the memory of the deep: the silent, all-encompassing love and will from which they were born."
	blood_color = "#00FFFF" //Defaults to blue, but we recolor this later to match the slime person's body color.
	origin_default = /datum/virtue/origin/racial/underdark
	base_name = "Ooze"
	origin = "Underdark"
	default_color = "79F299"
	species_traits = list(EYECOLOR,HAIR,FACEHAIR,LIPS,MUTCOLORS)
	restricted_virtues = list(/datum/virtue/utility/feral_appetite, /datum/virtue/utility/noble)
	default_features = MANDATORY_FEATURE_LIST
	use_skintones = FALSE
	possible_ages = ALL_AGES_LIST
	changesource_flags = MIRROR_BADMIN | WABBAJACK | MIRROR_MAGIC | MIRROR_PRIDE | RACE_SWAP | SLIME_EXTRACT
	limbs_icon_m = 'icons/roguetown/mob/bodies/m/mt.dmi'
	limbs_icon_f = 'icons/roguetown/mob/bodies/f/fm.dmi'
	dam_icon = 'icons/roguetown/mob/bodies/dam/dam_male.dmi'
	dam_icon_f = 'icons/roguetown/mob/bodies/dam/dam_female.dmi'
	soundpack_m = /datum/voicepack/male
	soundpack_f = /datum/voicepack/female
	allowed_body_builds = STANDARD_BODY_BUILDS
	default_body_build_m = BODY_BUILD_BULKY
	default_body_build_f = BODY_BUILD_SLIM
	race_bonus = list(STAT_CONSTITUTION = 1, STAT_INTELLIGENCE = 1)
	inherent_traits = list(
						TRAIT_NASTY_EATER,
						TRAIT_EASYDISMEMBER,
						TRAIT_REGROW_LIMBS,
						TRAIT_ZOMBIE_IMMUNE,
						TRAIT_WATERBREATHING,
						)
	enflamed_icon = "widefire"
	customizers = list(
		/datum/customizer/organ/eyes/humanoid,
		/datum/customizer/bodypart_feature/hair/head/humanoid/slime,
		/datum/customizer/bodypart_feature/hair/facial/humanoid/slime,
		/datum/customizer/bodypart_feature/accessory,
		/datum/customizer/bodypart_feature/face_detail,
		/datum/customizer/bodypart_feature/underwear,
		/datum/customizer/bodypart_feature/legwear,
		/datum/customizer/organ/penis/anthro,
		/datum/customizer/organ/breasts/human,
		/datum/customizer/organ/vagina/human_anthro,
		/datum/customizer/organ/testicles/anthro,
		/datum/customizer/organ/snout/anthro/slime,
		/datum/customizer/organ/tail/slime,
		/datum/customizer/organ/ears/slime,
		/datum/customizer/organ/wings/slime,
		)
	body_marking_sets = list(
		/datum/body_marking_set/none,
		/datum/body_marking_set/belly,
		/datum/body_marking_set/bellysocks,
		/datum/body_marking_set/tiger,
		/datum/body_marking_set/tiger_dark,
		/datum/body_marking_set/gradient,
	)
	body_markings = list(
		/datum/body_marking/flushed_cheeks,
		/datum/body_marking/eyeliner,
		/datum/body_marking/tonage,
		/datum/body_marking/nose,
		/datum/body_marking/bangs,
		/datum/body_marking/bun,
		/datum/body_marking/waist,
		/datum/body_marking/womb_tattoo,
		/datum/body_marking/butterfly
	)
	organs = list(
		ORGAN_SLOT_BRAIN = /obj/item/organ/brain/ooze,
		ORGAN_SLOT_HEART = /obj/item/organ/heart/ooze,
		ORGAN_SLOT_LUNGS = /obj/item/organ/lungs/ooze,
		ORGAN_SLOT_EYES = /obj/item/organ/eyes/ooze,
		ORGAN_SLOT_EARS = /obj/item/organ/ears,
		ORGAN_SLOT_TONGUE = /obj/item/organ/tongue/wild_tongue/ooze,
		ORGAN_SLOT_LIVER = /obj/item/organ/liver/ooze,
		ORGAN_SLOT_STOMACH = /obj/item/organ/stomach/ooze,
		)

	mechanics_explanations = list("Limbs melt away when they would otherwise be fractured, dislocated, or cut off.",
		"Can regenerate lost limbs when well-fed.",
		"Instead of zombifying: reform as a shapeless, pure ooze. A splash of 30 units of red or blessed water restores your former body for revival.",
		"Have uniquely colored blood that matches the color of their bodies.",
		"Will gradually shift their body's colors toward the most recently metabolized reagent.",
		"Can eat primordial jelly to restore their original body color.",
		"Can shapeshift and change certain features at will.")

////// ORGAN SPRITES, provided by VelSlime
/obj/item/organ/brain/ooze
	name = "Ooze Neural Core"
	icon = 'icons/obj/velslime.dmi'
	desc = "A dense knot of concentrated ooze, serving as the central processing hub for the creature's thoughts, memories, and instincts. Despite its seemingly primitive composition, it is capable of remarkably complex cognition."
	organ_flags = ORGAN_ORGANIC
	decoy_override = TRUE

/obj/item/organ/lungs/ooze
	name = "Ooze Breathing Sac"
	icon = 'icons/obj/velslime.dmi'
	icon_state = "liver" //No lungs sprite, re-using the liver sprite instead.
	desc = "A porous, gelatinous sac that absorbs and processes gases through its permeable membrane. Its internal structure constantly shifts and contracts to facilitate respiration."
	organ_flags = ORGAN_ORGANIC

/obj/item/organ/heart/ooze
	name = "Ooze Fluid Pump"
	icon = 'icons/obj/velslime.dmi'
	desc = "A pulsing mass of dense, viscous fluid that circulates nutrients and vital compounds throughout the body. Its rhythmic contractions keep the creature's amorphous form alive and cohesive."
	icon_state = "heart"
	organ_flags = ORGAN_ORGANIC

/obj/item/organ/eyes/ooze
	name = "Ooze Ocular Sensors"
	icon = 'icons/obj/velslime.dmi'
	desc = "Clusters of light-sensitive cells suspended within a translucent gelatinous membrane. They allow the creature to perceive its surroundings, though their appearance bears little resemblance to conventional eyes."
	organ_flags = ORGAN_ORGANIC

/obj/item/organ/tongue/wild_tongue/ooze
	name = "Ooze Taste Buds"
	icon = 'icons/obj/velslime.dmi'
	desc = "A small collection of specialized sensory cells capable of detecting and distinguishing a wide variety of tastes."
	organ_flags = ORGAN_ORGANIC

/obj/item/organ/stomach/ooze
	name = "Ooze Digestive Chamber"
	icon = 'icons/obj/velslime.dmi'
	desc = "A remarkably elastic chamber capable of dissolving and breaking down ingested matter within a bath of digestive fluids. Its walls continually reshape themselves to accommodate whatever the creature happens to consume."
	organ_flags = ORGAN_ORGANIC

/obj/item/organ/liver/ooze
	name = "Ooze Detoxification Organelle"
	icon = 'icons/obj/velslime.dmi'
	desc = "A dense, sponge-like organelle responsible for filtering harmful substances and processing toxins throughout the body."
	organ_flags = ORGAN_ORGANIC

/datum/species/ooze/check_roundstart_eligible()
	return TRUE

/datum/species/ooze/regenerate_icons(mob/living/carbon/human/H)
	var/datum/component/amorphous_landing/landing = H.GetComponent(/datum/component/amorphous_landing)
	if(!landing || !landing.is_landing)
		return FALSE
	H.cut_overlays()
	H.icon = 'icons/roguetown/mob/ooze_blob.dmi'
	H.icon_state = "ooze_dead"
	H.color = "#[H.dna.features["mcolor"]]"
	return TRUE

//Set slime blood color to match body color.
/datum/species/ooze/on_species_gain(mob/living/carbon/C, datum/species/old_species, datum/preferences/pref_load)
	. = ..()
	blood_color = C.dna.features["mcolor"]
	blood_color = "#[blood_color]"
	if(ishuman(C))
		C.AddComponent(/datum/component/ooze_color_shift)
		C.AddComponent(/datum/component/murkling_afterlife)
		add_verb(C, /mob/living/carbon/human/proc/toggle_ooze_color_shifting)
		var/datum/action/cooldown/spell/murkling_shapeshift/shapeshift = new()
		shapeshift.Grant(C)
		if(HAS_TRAIT(C, TRAIT_AMORPHOUS_LANDING))
			C.AddComponent(/datum/component/amorphous_landing)

/datum/species/ooze/on_species_loss(mob/living/carbon/C)
	. = ..()
	if(ishuman(C))
		qdel(C.GetComponent(/datum/component/amorphous_landing))
		qdel(C.GetComponent(/datum/component/murkling_afterlife))
	remove_verb(C, /mob/living/carbon/human/proc/toggle_ooze_color_shifting)
	qdel(C.GetComponent(/datum/component/ooze_color_shift))
	for(var/datum/action/cooldown/spell/murkling_shapeshift/shapeshift in C.actions)
		qdel(shapeshift)

/datum/component/murkling_afterlife
	var/reform_timer
	var/reform_time_remaining
	var/next_reform_message
	var/list/used_reform_messages = list()
	var/datum/mind/reforming_mind
	var/mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob/pure_form/pure_form

/datum/component/murkling_afterlife/Initialize()
	. = ..()
	if(!ishuman(parent))
		return COMPONENT_INCOMPATIBLE
	RegisterSignal(parent, COMSIG_LIVING_DEATH, PROC_REF(on_body_death))
	RegisterSignal(parent, COMSIG_LIVING_REVIVE, PROC_REF(on_body_revive))

/datum/component/murkling_afterlife/Destroy()
	if(reform_timer)
		deltimer(reform_timer)
		reform_timer = null
	if(pure_form && !QDELETED(pure_form))
		pure_form.origin_body = null
	return ..()

/datum/component/murkling_afterlife/proc/on_body_death(mob/living/carbon/human/body, gibbed)
	SIGNAL_HANDLER
	if(gibbed || !body.mind || HAS_TRAIT(body, TRAIT_DNR) || !body.get_bodypart(BODY_ZONE_HEAD))
		return
	reforming_mind = body.mind
	if(reform_timer)
		deltimer(reform_timer)
	reform_time_remaining = 5 MINUTES
	next_reform_message = 4 MINUTES
	used_reform_messages.Cut()
	reform_timer = addtimer(CALLBACK(src, PROC_REF(tick_reform_timer)), 1 SECONDS, TIMER_STOPPABLE)

/datum/component/murkling_afterlife/proc/on_body_revive(mob/living/carbon/human/body)
	SIGNAL_HANDLER
	if(reform_timer)
		deltimer(reform_timer)
		reform_timer = null
	reform_time_remaining = 0
	reforming_mind = null

/datum/component/murkling_afterlife/proc/tick_reform_timer()
	reform_timer = null
	var/mob/living/carbon/human/body = parent
	if(!body || QDELETED(body) || body.stat != DEAD || !reforming_mind || reforming_mind.current != body || HAS_TRAIT(body, TRAIT_DNR) || !body.get_bodypart(BODY_ZONE_HEAD))
		reform_time_remaining = 0
		reforming_mind = null
		return

	if(!body.buried && !istype(get_area(body), /area/rogue/indoors))
		reform_time_remaining -= 1 SECONDS
		if(reform_time_remaining > 0 && reform_time_remaining <= next_reform_message)
			var/list/reform_messages = list(
				"[body]'s corpse twitches faintly, something rippling within...",
				"[body]'s limbs shift slightly, as though a current moves through their lifeless form...",
				"A slick sheen spreads across [body]'s skin before quickly receding...",
				"[body]'s body gives a soft, unnatural shudder...",
				"The shape of [body]'s corpse briefly wobbles, then settles back into place..."
			)
			for(var/used_message in used_reform_messages)
				reform_messages -= used_message
			var/reform_message = pick(reform_messages)
			used_reform_messages += reform_message
			body.visible_message(
				span_warningbig(reform_message),
				runechat_message = "twitches.",
				log_seen = SEEN_LOG_EMOTE
			)
			next_reform_message -= 1 MINUTES

	if(reform_time_remaining <= 0)
		reform_as_pure_ooze()
		return
	reform_timer = addtimer(CALLBACK(src, PROC_REF(tick_reform_timer)), 1 SECONDS, TIMER_STOPPABLE)

/datum/component/murkling_afterlife/proc/reform_as_pure_ooze()
	reform_timer = null
	var/mob/living/carbon/human/body = parent
	if(!body || QDELETED(body) || body.stat != DEAD || !reforming_mind || reforming_mind.current != body || HAS_TRAIT(body, TRAIT_DNR))
		return
	var/turf/spawn_turf = get_turf(body)
	if(!spawn_turf)
		return

	pure_form = new(spawn_turf)
	pure_form.hostile_grace_until = world.time + 15 SECONDS
	pure_form.origin_body = body
	pure_form.name = body.real_name
	if(body.dna?.features)
		pure_form.color = "#[body.dna.features["mcolor"]]"
		pure_form.blood_color = pure_form.color
	pure_form.familiar_flavortext = body.flavortext
	pure_form.flavortext_cached = body.flavortext_cached
	pure_form.examine_theme = body.examine_theme
	pure_form.examine_texture = body.examine_texture
	pure_form.textured_flavortext = body.textured_flavortext
	pure_form.textured_ooc_notes = body.textured_ooc_notes
	pure_form.familiar_ooc_notes = body.ooc_notes
	pure_form.ooc_notes_cached = body.ooc_notes_cached
	pure_form.familiar_headshot_link = body.headshot_link
	pure_form.headshot_artist_credit = body.headshot_artist_credit
	pure_form.headshot_artist_link = body.headshot_artist_link
	playsound(spawn_turf, 'sound/combat/gib (2).ogg', 50, TRUE)
	reforming_mind.transfer_to(pure_form)
	reforming_mind = null
	pure_form.enable_undercommon_only()
	body.moveToNullspace()
	pure_form.visible_message(
		span_infection("[body]'s corpse liquefies into a glistening puddle. It gathers itself into a formless, moving blob of pure ooze!"),
		runechat_message = "melts into ooze!",
		log_seen = SEEN_LOG_EMOTE
	)
	to_chat(pure_form, span_userdanger("In a last ditch effort to keep me alive, my body has regressed into a primal, pure state. I am vulnerable in this form, and lack the appendages needed to attack others or interact with the world at large. I should travel with caution and seek aid from others."))

/mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob/pure_form
	var/hostile_grace_until

/datum/component/murkling_afterlife/proc/reconstitute_body(mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob/pure_form/ooze)
	var/mob/living/carbon/human/body = parent
	if(!ooze || QDELETED(ooze) || ooze != pure_form || !body || QDELETED(body) || body.stat != DEAD)
		return FALSE

	pure_form = null
	ooze.origin_body = null
	playsound(ooze.loc, 'sound/combat/gib (1).ogg', 50, TRUE)
	ooze.visible_message(span_warningbig("The shapeless ooze splashes apart, and [body]'s body reforms from the mass of slime!"))
	body.forceMove(get_turf(ooze))
	ooze.restore_language_holder()
	if(ooze.mind)
		ooze.mind.transfer_to(body)
	body.update_body()
	to_chat(body, span_userdanger("My body reforms, but life has not returned. I can be revived through the usual means."))
	qdel(ooze)
	return TRUE

/mob/living/carbon/human/onZImpact(turf/T, levels)
	var/datum/component/amorphous_landing/landing = GetComponent(/datum/component/amorphous_landing)
	if(landing)
		if(!isgroundlessturf(T))
			landing.amorphous_landing(levels)
		return
	return ..()

/mob/living/carbon/human/fall(forced)
	var/datum/component/amorphous_landing/landing = GetComponent(/datum/component/amorphous_landing)
	if(landing?.suppress_fall_sound)
		loc?.handle_fall(src, forced, TRUE)
		return
	return ..()

/datum/component/amorphous_landing
	var/landing_timer
	var/is_landing = FALSE
	var/suppress_fall_sound = FALSE
	var/original_icon
	var/original_icon_state
	var/original_color
	var/original_rotate_on_lying

/datum/component/amorphous_landing/Initialize()
	. = ..()
	if(!ishuman(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/amorphous_landing/Destroy()
	if(is_landing)
		restore_landing_sprite()
	return ..()

/datum/component/amorphous_landing/proc/amorphous_landing(levels)
	var/mob/living/carbon/human/owner = parent
	if(!owner)
		return
	var/fall_levels = max(levels - 1, 1) // zImpact starts at level 1 and increments before the first drop.
	var/landing_duration = min(fall_levels * 5 SECONDS, 15 SECONDS)
	var/has_acrobatics = HAS_TRAIT(owner, TRAIT_LEAPER)
	if(has_acrobatics)
		landing_duration /= 2
	if(landing_timer)
		deltimer(landing_timer)
	else
		original_icon = owner.icon
		original_icon_state = owner.icon_state
		original_color = owner.color
		original_rotate_on_lying = owner.rotate_on_lying
		if(original_rotate_on_lying)
			var/matrix/landing_transform = matrix(owner.transform)
			landing_transform.TurnTo(owner.lying_prev, 0)
			owner.transform = landing_transform
			owner.rotate_on_lying = FALSE

	is_landing = TRUE
	var/datum/component/ooze_color_shift/color_shift = owner.GetComponent(/datum/component/ooze_color_shift)
	if(color_shift?.shifting)
		color_shift.update_shift_colors()
	color_shift?.clear_visuals()
	owner.Stun(landing_duration, ignore_canstun = TRUE)
	owner.regenerate_icons()
	owner.visible_message(
		span_warning("[owner] splats against the ground, flattening into a puddle of ooze!"),
		span_warning("I splat against the ground, my body flattening!"),
	)
	if(isturf(owner.loc))
		playsound(owner.loc, "bodyfall", 100, TRUE)
	playsound(owner.loc, 'sound/magic/splat.ogg', 50, TRUE)
	landing_timer = addtimer(CALLBACK(src, PROC_REF(finish_landing)), landing_duration, TIMER_STOPPABLE)

/datum/component/amorphous_landing/proc/finish_landing()
	landing_timer = null
	restore_landing_sprite()
	var/mob/living/carbon/human/owner = parent
	if(!owner)
		return
	owner.visible_message(
		span_notice("[owner]'s body reforms, taking shape once more."),
		span_notice("My body slowly reforms, taking shape once more."),
	)
	playsound(owner.loc, 'sound/magic/slimesquish.ogg', 50, TRUE)
	suppress_fall_sound = TRUE
	owner.Knockdown(2 SECONDS, ignore_canstun = TRUE)
	suppress_fall_sound = FALSE

/datum/component/amorphous_landing/proc/restore_landing_sprite()
	var/mob/living/carbon/human/owner = parent
	if(landing_timer)
		deltimer(landing_timer)
		landing_timer = null
	is_landing = FALSE
	if(!original_icon || !owner)
		return
	if(original_rotate_on_lying)
		var/matrix/restored_transform = matrix(owner.transform)
		if(!owner.dna?.species?.custom_rotation_icon)
			restored_transform.TurnTo(0, owner.lying_prev)
		owner.transform = restored_transform
		owner.rotate_on_lying = original_rotate_on_lying
	original_rotate_on_lying = null
	owner.icon = original_icon
	owner.icon_state = original_icon_state
	owner.color = original_color
	original_icon = null
	original_icon_state = null
	original_color = null
	if(!QDELETED(owner))
		owner.regenerate_icons()

/mob/living/carbon/human/proc/toggle_ooze_color_shifting()
	set name = "Toggle Color Shifting"
	set category = "RoleUnique.Murkling"

	if(!dna || !istype(dna.species, /datum/species/ooze))
		return
	var/datum/component/ooze_color_shift/color_shift = GetComponent(/datum/component/ooze_color_shift)
	if(!color_shift)
		to_chat(src, span_warning("My body cannot currently shift its colors."))
		return
	color_shift.enabled = !color_shift.enabled
	if(color_shift.enabled)
		to_chat(src, span_notice("My body will shift its colors as I metabolize reagents."))
	else
		color_shift.stop_shift()
		to_chat(src, span_notice("My body will hold its current colors."))
	if(!color_shift.save_preference(client))
		to_chat(src, span_warning("My color shifting preference could not be saved for future rounds."))

/obj/effect/overlay/ooze_color
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	anchored = TRUE
	vis_flags = VIS_INHERIT_DIR | VIS_INHERIT_PLANE | VIS_INHERIT_ID

/datum/reagent/consumable/murkling_color_restore
	name = "primordial jelly"
	description = "A taste of the spawning pools, said to return a Murkling to its first hue."
	taste_description = "a cool, sweet jelly"
	color = "#8ED8B0"

/datum/component/ooze_color_shift
	var/original_body_color
	var/target_color
	var/start_body_color
	var/list/start_accessory_colors
	var/list/accessory_start_times
	var/list/accessory_start_types
	var/shift_started
	var/shift_duration = 30 SECONDS
	var/enabled = TRUE
	var/preference_ckey
	var/preference_slot
	var/shifting = FALSE
	var/list/visual_roots = list()
	var/list/visuals = list()

/datum/component/ooze_color_shift/Initialize()
	if(!ishuman(parent))
		return COMPONENT_INCOMPATIBLE
	var/mob/living/carbon/human/ooze = parent
	if(ooze.dna?.features)
		original_body_color = sanitize_hexcolor(ooze.dna.features["mcolor"], 6, FALSE)
	RegisterSignal(parent, COMSIG_MOB_REAGENT_METABOLIZED, PROC_REF(on_reagent_metabolized))
	return ..()

/datum/component/ooze_color_shift/Destroy()
	UnregisterSignal(parent, COMSIG_MOB_REAGENT_METABOLIZED)
	STOP_PROCESSING(SSprocessing, src)
	clear_visuals()
	return ..()

/datum/component/ooze_color_shift/proc/apply_preferences(datum/preferences/prefs)
	enabled = prefs.ooze_color_shifting
	if(!enabled)
		stop_shift()
	preference_ckey = prefs.parent?.ckey
	preference_slot = prefs.default_slot

/datum/component/ooze_color_shift/proc/save_preference(client/player)
	if(!player || player.ckey != preference_ckey || !preference_slot)
		return FALSE
	var/datum/preferences/prefs = player.prefs
	if(!prefs)
		return FALSE
	return prefs.save_ooze_color_shifting(preference_slot, enabled)

/datum/preferences/proc/save_ooze_color_shifting(slot, enabled)
	if(!path || savefile_write_locked)
		return FALSE
	var/savefile/S = new /savefile(path)
	if(!S)
		return FALSE
	S.cd = "/"
	if(!S.dir.Find("character[slot]"))
		return FALSE
	S.cd = "/character[slot]"
	WRITE_FILE(S["ooze_color_shifting"], enabled)
	S.Flush()
	if(default_slot == slot)
		ooze_color_shifting = enabled
	return TRUE

/datum/component/ooze_color_shift/proc/on_reagent_metabolized(mob/living/carbon/human/ooze, datum/reagent/reagent)
	SIGNAL_HANDLER
	var/is_color_restore = istype(reagent, /datum/reagent/consumable/murkling_color_restore)
	if(!is_color_restore && (!enabled || istype(reagent, /datum/reagent/water) || istype(reagent, /datum/reagent/consumable/nutriment) || istype(reagent, /datum/reagent/blood)))
		return
	var/new_target = is_color_restore ? original_body_color : sanitize_hexcolor(reagent.color, 6, FALSE, null, TRUE)
	if(!new_target)
		return
	if(shifting)
		update_shift_colors()
	if(!is_color_restore)
		var/list/target_hsl = rgb2hsl(
			hex2num(copytext(new_target, 1, 3)),
			hex2num(copytext(new_target, 3, 5)),
			hex2num(copytext(new_target, 5, 7)),
		)
		target_hsl[2] = min(target_hsl[2], 0.45)
		var/list/target_rgb = hsl2rgb(arglist(target_hsl))
		new_target = "[num2hex(target_rgb[1], 2)][num2hex(target_rgb[2], 2)][num2hex(target_rgb[3], 2)]"
	target_color = new_target
	start_body_color = sanitize_hexcolor(ooze.dna.features["mcolor"], 6, FALSE)
	shift_started = world.time
	start_accessory_colors = get_accessory_color_snapshot(ooze)
	accessory_start_times = list()
	accessory_start_types = list()
	for(var/datum/holder as anything in start_accessory_colors)
		accessory_start_times[holder] = shift_started
		if(istype(holder, /datum/bodypart_feature))
			var/datum/bodypart_feature/feature = holder
			accessory_start_types[holder] = feature.accessory_type
		else if(istype(holder, /obj/item/organ))
			var/obj/item/organ/organ = holder
			accessory_start_types[holder] = organ.accessory_type
	shifting = TRUE
	var/datum/component/amorphous_landing/landing = ooze.GetComponent(/datum/component/amorphous_landing)
	if(!landing?.is_landing)
		ooze.update_body_parts(TRUE)
	START_PROCESSING(SSprocessing, src)

/datum/component/ooze_color_shift/process()
	if(!shifting)
		return
	var/mob/living/carbon/human/ooze = parent
	if(!ooze.dna || !istype(ooze.dna.species, /datum/species/ooze))
		qdel(src)
		return
	update_shift_colors()
	var/datum/component/amorphous_landing/landing = ooze.GetComponent(/datum/component/amorphous_landing)
	if(landing?.is_landing)
		ooze.color = "#[ooze.dna.features["mcolor"]]"
	if(world.time >= shift_started + shift_duration)
		stop_shift()

/datum/component/ooze_color_shift/proc/update_shift_colors()
	var/mob/living/carbon/human/ooze = parent
	// Preserve pending appearance changes while keeping color-only changes out of the redraw key.
	var/key_is_current = ooze.icon_render_key == ooze.generate_icon_render_key()
	var/progress = clamp((world.time - shift_started) / shift_duration, 0, 1)
	ooze.dna.features["mcolor"] = interpolate_color(start_body_color, target_color, progress)
	ooze.dna.species.blood_color = "#[ooze.dna.features["mcolor"]]"
	update_accessory_colors(start_accessory_colors)
	if(key_is_current)
		ooze.icon_render_key = ooze.generate_icon_render_key()

/datum/component/ooze_color_shift/proc/stop_shift()
	if(!shifting)
		return
	var/mob/living/carbon/human/ooze = parent
	update_shift_colors()
	shifting = FALSE
	STOP_PROCESSING(SSprocessing, src)
	clear_visuals()
	var/datum/component/amorphous_landing/landing = ooze.GetComponent(/datum/component/amorphous_landing)
	if(landing?.is_landing)
		ooze.color = "#[ooze.dna.features["mcolor"]]"
	else if(!QDELETED(ooze))
		ooze.update_body_parts(TRUE)

/datum/component/ooze_color_shift/proc/clear_visuals()
	var/mob/living/carbon/human/ooze = parent
	ooze.vis_contents -= visual_roots
	visual_roots.Cut()
	for(var/obj/effect/overlay/ooze_color/visual as anything in visuals)
		visual.vis_contents.Cut()
	QDEL_LIST(visuals)

/datum/component/ooze_color_shift/proc/new_visual(mutable_appearance/appearance, root = FALSE)
	var/obj/effect/overlay/ooze_color/visual = new
	if(appearance)
		visual.appearance = appearance
	visual.vis_flags = VIS_INHERIT_DIR | VIS_INHERIT_PLANE | VIS_INHERIT_ID
	visual.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	visuals += visual
	if(root)
		var/mob/living/carbon/human/ooze = parent
		visual_roots += visual
		ooze.vis_contents += visual
	return visual

/datum/component/ooze_color_shift/proc/add_body_visual(image/appearance)
	// The animated source is hidden; its regular overlay participates in clothing layer sorting.
	var/obj/effect/overlay/ooze_color/visual = new_visual(appearance, TRUE)
	visual.pixel_x = 0
	visual.pixel_y = 0
	visual.layer = FLOAT_LAYER
	visual.alpha = 255
	visual.appearance_flags |= KEEP_TOGETHER
	visual.render_target = "*ooze-color-[REF(visual)]"
	var/mutable_appearance/overlay = new
	overlay.appearance = appearance
	overlay.color = null
	overlay.render_source = visual.render_target
	animate(visual, color = "#[target_color]", time = max(shift_started + shift_duration - world.time, 0), space = COLORSPACE_RGB)
	return overlay

/datum/component/ooze_color_shift/proc/prepare_accessory(datum/holder, accessory_type, colors)
	if(!accessory_type || !colors)
		return FALSE
	if(start_accessory_colors[holder] && accessory_start_types[holder] == accessory_type)
		return TRUE
	var/list/normalized_colors = get_normalized_accessory_colors(colors)
	if(!length(normalized_colors))
		return FALSE
	start_accessory_colors[holder] = normalized_colors
	accessory_start_times[holder] = world.time
	accessory_start_types[holder] = accessory_type
	return TRUE

/datum/component/ooze_color_shift/proc/add_accessory_visuals(datum/sprite_accessory/accessory, obj/item/bodypart/bodypart, obj/item/organ/organ, list/appearances, colors)
	var/mob/living/carbon/human/ooze = parent
	var/state = accessory.get_icon_state(organ, bodypart, ooze)
	var/list/color_list = color_string_to_list(accessory.sanitize_color_string(colors))
	var/layer_count = accessory.relevant_layers ? length(accessory.relevant_layers) : 1
	for(var/layer_index in 1 to layer_count)
		var/mutable_appearance/appearance = appearances[layer_index]
		var/state_for_layer = state
		if(accessory.relevant_layers)
			state_for_layer += "_[accessory.get_layer_suffix(accessory.relevant_layers[layer_index])]"
		var/obj/effect/overlay/ooze_color/group = new_visual(null, TRUE)
		group.icon = 'icons/effects/effects.dmi'
		group.icon_state = "nothing"
		group.layer = FLOAT_LAYER
		group.appearance_flags |= KEEP_TOGETHER
		group.render_target = "*ooze-color-[REF(group)]"
		appearance.render_source = group.render_target
		for(var/color_index in 1 to accessory.color_keys)
			var/obj/effect/overlay/ooze_color/color_layer = new_visual()
			color_layer.icon = accessory.icon
			color_layer.icon_state = accessory.color_keys == 1 ? state_for_layer : "[state_for_layer]_[color_index]"
			color_layer.layer = FLOAT_LAYER
			color_layer.color = color_list[color_index]
			group.vis_contents += color_layer
			animate(color_layer, color = "#[target_color]", time = max(shift_started + shift_duration - world.time, 0), space = COLORSPACE_RGB)
		if(accessory.extra_state)
			var/obj/effect/overlay/ooze_color/extra = new_visual()
			extra.icon = accessory.icon
			extra.icon_state = "[state_for_layer]_extra"
			extra.layer = FLOAT_LAYER
			group.vis_contents += extra
	return appearances

/datum/component/ooze_color_shift/proc/get_accessory_color_snapshot(mob/living/carbon/human/ooze)
	var/list/color_snapshot = list()
	for(var/obj/item/bodypart/bodypart as anything in ooze.bodyparts)
		for(var/datum/bodypart_feature/feature as anything in bodypart.bodypart_features)
			if(feature.accessory_type && feature.accessory_colors)
				var/list/colors = get_normalized_accessory_colors(feature.accessory_colors)
				if(length(colors))
					color_snapshot[feature] = colors
	for(var/obj/item/organ/organ as anything in ooze.internal_organs)
		if(istype(organ, /obj/item/organ/eyes) || !organ.accessory_type || !organ.accessory_colors)
			continue
		var/list/colors = get_normalized_accessory_colors(organ.accessory_colors)
		if(length(colors))
			color_snapshot[organ] = colors
	return color_snapshot

/datum/component/ooze_color_shift/proc/get_normalized_accessory_colors(accessory_colors)
	var/list/colors = color_string_to_list(accessory_colors)
	var/list/normalized_colors = list()
	for(var/color in colors)
		var/normalized_color = sanitize_hexcolor(color, 6, FALSE, null, TRUE)
		if(!normalized_color)
			return
		normalized_colors += normalized_color
	return normalized_colors

/datum/component/ooze_color_shift/proc/update_accessory_colors(list/color_snapshot)
	var/mob/living/carbon/human/ooze = parent
	for(var/datum/accessory_holder as anything in color_snapshot)
		if(QDELETED(accessory_holder))
			continue
		if(istype(accessory_holder, /datum/bodypart_feature))
			var/datum/bodypart_feature/feature = accessory_holder
			var/obj/item/bodypart/bodypart = ooze.get_bodypart(feature.body_zone)
			if(!bodypart || !(feature in bodypart.bodypart_features) || feature.accessory_type != accessory_start_types[feature])
				continue
		else if(istype(accessory_holder, /obj/item/organ))
			var/obj/item/organ/organ = accessory_holder
			if(organ.owner != ooze || organ.accessory_type != accessory_start_types[organ])
				continue
		var/list/start_colors = color_snapshot[accessory_holder]
		var/list/updated_colors = list()
		var/start_time = accessory_start_times[accessory_holder]
		var/remaining_duration = shift_started + shift_duration - start_time
		var/accessory_progress = remaining_duration > 0 ? clamp((world.time - start_time) / remaining_duration, 0, 1) : 1
		for(var/start_color in start_colors)
			updated_colors += "#[interpolate_color(start_color, target_color, accessory_progress)]"
		if(istype(accessory_holder, /datum/bodypart_feature))
			var/datum/bodypart_feature/feature = accessory_holder
			feature.accessory_colors = color_list_to_string(updated_colors)
		else if(istype(accessory_holder, /obj/item/organ))
			var/obj/item/organ/organ = accessory_holder
			organ.accessory_colors = color_list_to_string(updated_colors)

/datum/component/ooze_color_shift/proc/interpolate_color(start_color, end_color, progress)
	var/start_red = hex2num(copytext(start_color, 1, 3))
	var/start_green = hex2num(copytext(start_color, 3, 5))
	var/start_blue = hex2num(copytext(start_color, 5, 7))
	var/end_red = hex2num(copytext(end_color, 1, 3))
	var/end_green = hex2num(copytext(end_color, 3, 5))
	var/end_blue = hex2num(copytext(end_color, 5, 7))
	var/red = round(start_red + ((end_red - start_red) * progress))
	var/green = round(start_green + ((end_green - start_green) * progress))
	var/blue = round(start_blue + ((end_blue - start_blue) * progress))
	return "[num2hex(red, 2)][num2hex(green, 2)][num2hex(blue, 2)]"

/datum/species/ooze/random_name(gender,unique,lastname)

	var/randname
	if(unique)
		if(gender == MALE)
			for(var/i in 1 to 10)
				randname = pick( world.file2list("strings/rt/names/other/oozem.txt") )
				if(!findname(randname))
					break
		if(gender == FEMALE)
			for(var/i in 1 to 10)
				randname = pick( world.file2list("strings/rt/names/other/oozef.txt") )
				if(!findname(randname))
					break
	else
		if(gender == MALE)
			randname = pick( world.file2list("strings/rt/names/other/oozem.txt") )
		if(gender == FEMALE)
			randname = pick( world.file2list("strings/rt/names/other/oozef.txt") )
	return randname

/datum/species/ooze/random_surname()
	return

/datum/action/cooldown/regrow_limb
	name = "Regrow Limb"
	desc = "Spend 250 nutrition and 15 seconds to regrow a missing arm or leg."
	button_icon = 'icons/mob/actions/roguespells.dmi'
	button_icon_state = "heal"
	check_flags = AB_CHECK_CONSCIOUS|AB_CHECK_IMMOBILE

	var/is_regrowing = FALSE

/datum/action/cooldown/regrow_limb/Activate(atom/target)
	var/mob/living/carbon/ooze = owner
	if(!HAS_TRAIT(ooze, TRAIT_REGROW_LIMBS))
		return FALSE
	if(is_regrowing)
		to_chat(ooze, span_warning("I am already reshaping my body."))
		return FALSE
	if(ooze.nutrition <= NUTRITION_LEVEL_STARVING)
		to_chat(ooze, span_warning("I am too starved to regrow a limb."))
		return FALSE
	if(ooze.nutrition <= 250)
		to_chat(ooze, span_warning("I need more nutrition to regrow a limb."))
		return FALSE

	var/list/missing_limb_options = list()
	for(var/limb_zone in list(BODY_ZONE_R_ARM, BODY_ZONE_L_ARM, BODY_ZONE_R_LEG, BODY_ZONE_L_LEG))
		if(ooze.get_bodypart(limb_zone))
			continue
		var/limb_name = LOWER_TEXT(bodyzone2readablezone(limb_zone))
		missing_limb_options[limb_name] = limb_zone
	if(!length(missing_limb_options))
		to_chat(ooze, span_warning("I have no missing limbs to regrow."))
		return FALSE

	var/selected_limb_name = tgui_input_list(ooze, "Which limb should I regrow?", name, null|missing_limb_options)
	if(!selected_limb_name || QDELETED(ooze) || QDELETED(src) || owner != ooze)
		return FALSE
	var/selected_limb_zone = missing_limb_options[selected_limb_name]
	is_regrowing = TRUE
	ooze.visible_message(
		span_notice("[ooze] begins reshaping [ooze.p_their()] body to regrow [ooze.p_their()] [selected_limb_name]..."),
		span_notice("I begin reshaping my body to regrow my [selected_limb_name]..."),
	)
	play_regrowth_sound()
	if(!do_after(ooze, 15 SECONDS, target = ooze))
		if(!QDELETED(ooze) && HAS_TRAIT(ooze, TRAIT_REGROW_LIMBS))
			ooze.visible_message(
				span_notice("[ooze] stops reshaping [ooze.p_their()] body."),
				span_notice("I stop reshaping my body."),
			)
		if(!QDELETED(src))
			is_regrowing = FALSE
		return FALSE

	if(QDELETED(ooze) || QDELETED(src) || owner != ooze || !HAS_TRAIT(ooze, TRAIT_REGROW_LIMBS))
		return FALSE
	is_regrowing = FALSE
	if(ooze.nutrition <= NUTRITION_LEVEL_STARVING)
		to_chat(ooze, span_warning("I became too starved to finish regrowing my limb."))
		return FALSE
	if(ooze.nutrition <= 250)
		to_chat(ooze, span_warning("I no longer have enough nutrition to finish regrowing my limb."))
		return FALSE
	if(ooze.get_bodypart(selected_limb_zone))
		to_chat(ooze, span_warning("That limb has already been restored."))
		return FALSE
	if(!ooze.regenerate_limb(selected_limb_zone))
		to_chat(ooze, span_warning("I cannot regrow that limb right now."))
		return FALSE

	ooze.adjust_nutrition(-250)
	playsound(ooze.loc, 'sound/magic/slimesquish.ogg', 50, TRUE)
	ooze.visible_message(
		span_notice("[ooze]'s [selected_limb_name] finishes regrowing."),
		span_notice("My [selected_limb_name] finishes regrowing."),
	)
	return TRUE

/datum/action/cooldown/regrow_limb/proc/play_regrowth_sound()
	if(!is_regrowing || QDELETED(owner) || !HAS_TRAIT(owner, TRAIT_REGROW_LIMBS))
		return
	playsound(owner.loc, 'sound/foley/gross.ogg', 50, TRUE)
	addtimer(CALLBACK(src, PROC_REF(play_regrowth_sound)), 2 SECONDS)
