// How long it takes to start butchering as an unskilled person
#define BUTCHERING_UNSKILLED_PRE_TIME 0.5 SECONDS
// Time pre calculations
#define BUTCHERING_BASE_TIME_PER_STEP 2 SECONDS
// Max time per butchering step
#define BUTCHERING_MAX_TIME_PER_STEP 1.8 SECONDS
// Time per step reduction per skill level
#define BUTCHERING_TIME_REDUCTION_PER_SKILL 0.3 SECONDS
// EXP per int per step
#define BUTCHERING_EXP_PER_STEP 0.4
// EXP for fully finishing a butchering process per int
#define BUTCHERING_EXP_FINISH 2
#define BUTCHERING_MEATHOOK_SKILL_BONUS 1
#define BUTCHERING_MEATHOOK_EXTRA_JOURNEYMAN 0.1
#define BUTCHERING_MEATHOOK_EXTRA_EXPERT 0.25
#define BUTCHERING_MEATHOOK_EXTRA_MASTER 0.33
#define BUTCHERING_MEATHOOK_EXTRA_LEGENDARY 0.5

/mob/living/simple_animal
	name = "animal"
	npc_tactics = NPC_TACTICS_BASIC
	possible_rmb_intents = list(/datum/rmb_intent/feint,\
	/datum/rmb_intent/aimed,\
	/datum/rmb_intent/strong,\
	/datum/rmb_intent/swift,\
	/datum/rmb_intent/riposte,\
	/datum/rmb_intent/weak)
	icon = 'icons/mob/animal.dmi'
	health = 20
	maxHealth = 20
	gender = PLURAL //placeholder

	status_flags = CANSTUN|CANPUSH
	fire_stack_decay_rate = -3
	var/icon_living = ""
	///Icon when the animal is dead. Don't use animated icons for this.
	var/icon_dead = ""
	///We only try to show a gibbing animation if this exists.
	var/icon_gib = null
	///Icon states already drawn lying down. Toppling must not rotate the sprite while one of these is showing.
	var/list/prone_icon_states = null
	///Flip the sprite upside down on death. Mostly here for things lacking custom dead sprites.
	var/flip_on_death = FALSE

	var/list/speak = list()
	///Emotes while speaking IE: Ian [emote], [text] -- Ian barks, "WOOF!". Spoken text is generated from the speak variable.
	var/list/speak_emote = list()
	var/speak_chance = 0
	///Hearable emotes
	var/list/emote_hear = list()
	///Unlike speak_emote, the list of things in this variable only show by themselves with no spoken text. IE: Ian barks, Ian yaps
	var/list/emote_see = list()

	var/obj/item/handcuffed = null //Whether or not the mob is handcuffed
	var/obj/item/legcuffed = null	//Same as handcuffs but for legs. Bear traps use this.

	var/blood_color = BLOOD_COLOR_RED

	///When someone interacts with the simple animal.
	///Help-intent verb in present continuous tense.
	var/response_help_continuous = "pokes"
	///Help-intent verb in present simple tense.
	var/response_help_simple = "poke"
	///Disarm-intent verb in present continuous tense.
	var/response_disarm_continuous = "shoves"
	///Disarm-intent verb in present simple tense.
	var/response_disarm_simple = "shove"
	///Harm-intent verb in present continuous tense.
	var/response_harm_continuous = "hits"
	///Harm-intent verb in present simple tense.
	var/response_harm_simple = "hit"
	var/harm_intent_damage = 3
	///Minimum force required to deal any damage.
	var/force_threshold = 0
	///Temperature effect.
	var/minbodytemp = 250
	var/maxbodytemp = 350

	///Healable by medical stacks? Defaults to yes.
	var/healable = 1

	///Atmos effect - Yes, you can make creatures that require plasma or co2 to survive. N2O is a trace gas and handled separately, hence why it isn't here. It'd be hard to add it. Hard and me don't mix (Yes, yes make all the dick jokes you want with that.) - Errorage
	///Leaving something at 0 means it's off - has no maximum.
	var/list/atmos_requirements = list("min_oxy" = 5, "max_oxy" = 0, "min_tox" = 0, "max_tox" = 1, "min_co2" = 0, "max_co2" = 5, "min_n2" = 0, "max_n2" = 0)
	///This damage is taken when atmos doesn't fit all the requirements above.
	var/unsuitable_atmos_damage = 2

	///LETTING SIMPLE ANIMALS ATTACK? WHAT COULD GO WRONG. Defaults to zero so Ian can still be cuddly.
	var/melee_damage_lower = 0
	var/melee_damage_upper = 0
	///how much damage this simple animal does to objects, if any.
	var/obj_damage = 0
	///Damage type of a simple mob's melee attack, should it do damage.
	var/melee_damage_type = BRUTE
	/// Height band this mob's melee attacks favors.
	var/attack_aim = MOB_AIM_LEVEL
	/// Explicit list that overrides attack_aim
	var/list/attack_zone_weights
	/// 1 for full damage , 0 for none , -1 for 1:1 heal from that source.
	var/list/damage_coeff = list(BRUTE = 1, BURN = 1, TOX = 1, CLONE = 1, STAMINA = 0, OXY = 1)
	///Attacking verb in present continuous tense.
	var/attack_verb_continuous = "attacks"
	///Attacking verb in present simple tense.
	var/attack_verb_simple = "attack"
	var/attack_sound = PUNCHWOOSH
	///Attacking, but without damage, verb in present continuous tense.
	var/friendly_verb_continuous = "nuzzles"
	///Attacking, but without damage, verb in present simple tense.
	var/friendly_verb_simple = "nuzzle"
	///Set to 1 to allow breaking of crates,lockers,racks,tables; 2 for walls; 3 for Rwalls.
	var/environment_smash = ENVIRONMENT_SMASH_NONE

	// Base tile to tile delay
	var/move_base_delay = null
	var/run_multiplier = SIMPLEMOB_RUN_MULTIPLIER
	var/sneak_multiplier = SIMPLEMOB_SNEAK_MULTIPLIER
	var/ride_move_delay = 3
	var/gallops = FALSE

	///Hot simple_animal baby making vars.
	var/list/childtype = null
	var/next_scan_time = 0
	///Sorry, no spider+corgi buttbabies.
	var/animal_species
	var/adult_growth
	var/breedcd = LIVESTOCK_BREED_COOLDOWN
	// Used to enforce global breeding limit, per kind
	var/livestock_profile
	var/livestock_herd_size = 1
	var/plural_name

	///Simple_animal access.
	var/list/lock_hashes
	///Innate access uses an internal ID card.
	var/obj/item/card/id/access_card = null
	///In the event that you want to have a buffing effect on the mob, but don't want it to stack with other effects, any outside force that applies a buff to a simple mob should at least set this to 1, so we have something to check against.
	var/buffed = 0
	///If the mob can be spawned with a gold slime core. HOSTILE_SPAWN are spawned with plasma, FRIENDLY_SPAWN are spawned with blood.
	var/gold_core_spawnable = NO_SPAWN

	var/datum/component/spawner/nest

	///Sentience type, for slime potions.
	var/sentience_type = SENTIENCE_ORGANIC

	///List of things spawned at mob's loc when it dies.
	var/list/loot = list()
	///Causes mob to be deleted on death, useful for mobs that spawn lootable corpses.
	var/del_on_death = 0
	var/deathmessage = ""

	///Played when someone punches the creature.
	var/attacked_sound = "punch"

	///If the creature has, and can use, hands.
	var/dextrous = FALSE
	var/dextrous_hud_type = /datum/hud/dextrous
	hud_type = /datum/hud/creature

	///Domestication.
	var/tame = FALSE
	///What the mob eats, typically used for taming or animal husbandry.
	var/list/food_type
	var/list/diet
	///A typecache used for faster lookups of food_type.
	var/list/food_typecache
	///Starting success chance for taming.
	var/tame_chance
	///Added success chance after every failed tame attempt.
	var/bonus_tame_chance
	var/tame_assault_chance = 0

	var/mob/owner = null

	///I don't want to confuse this with client registered_z.
	var/my_z
	///What kind of footstep this mob should have. Null if it shouldn't have any.
	var/footstep_type

	var/food = 0	//increase to make poop
	var/production = 0

	var/swinging = FALSE
	var/cleaving = FALSE
	var/last_swing_stopped = FALSE
	var/matrix/topple_upright
	var/charge_topple_ready = 0

	var/familiar_headshot_link = null
	var/familiar_ooc_notes = null
	var/familiar_flavortext = null

	buckle_lying = FALSE
	cmode = 1
	canparry = TRUE

	var/remains_type
	var/binded = FALSE // Whether it is bound to a summoning circle or not

	var/botched_butcher_results
	var/perfect_butcher_results
	/// Length of the initial butchery list. Used to check if butchery results have been removed e.g whether or not a corpse is partially butchered or not.
	var/initial_butcher_count = 0
	/// Path of head to drop upon butchering. Guaranteed but value scales with butchering skill.
	var/head_butcher
	var/list/inherent_spells = list()

	var/obj/item/caparison/ccaparison
	var/obj/item/clothing/barding/bbarding
	var/caparison_over_barding = FALSE
	var/do_footstep = FALSE
	var/fly_time = 3 SECONDS //default fly delay
	var/datum/voicepack/voicepack = null

/mob/living/simple_animal/get_mechanics_examine(mob/user)
	. = ..()
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	if(domestic)
		. += domestic.mechanics_examine()
	var/datum/component/riding/R = GetComponent(/datum/component/riding)
	if(!R || !can_buckle || !max_buckled_mobs)
		return
	. += span_info("This can carry up to [max_buckled_mobs] rider[max_buckled_mobs == 1 ? "" : "s"].")
	. += span_info("Drag yourself onto the mount to ride it, and press the 'RESIST' hotkey to get off. Riding skill shortens mounting, and Expert riders mount instantly.")
	. += span_info("The first conscious rider takes the reins. If the driver gets off, passengers keep their seats, and a passenger who steers takes the empty reins.")
	. += span_info("Mounts start slow and reach full speed after [R.ramp] tiles of travel. Turning around or running into something loses all speed, and while galloping any turn sheds speed.")
	. += span_info("Riders can parry, but cannot dodge.")
	. += span_info("Riders below Journeyman in Riding may be thrown off whenever they or their mount take damage. The harder the hit and the lower the skill, the likelier the fall.")
	. += span_info("Riding a mount that is not bonded to you counts your Riding skill as Apprentice at most. Feeding a mount until it takes to you bonds it to you.")
	. += span_info("Riding through a door that is not wide enough throws off anyone without the Saddleborn virtue.")
	if(gallops)
		. += span_info("Activate the 'RUN' button to gallop after a short wind-up that skill shortens. Galloping riders below Master are thrown off when they or their mount are hurt.")
		. += span_info("A person can own only one steed at a time. Taming a new one is only possible once the old one has died, and it eases the grief of a lost Saddleborn mount.")
	. += span_info("Drag an incapacitated or tied up mob onto the mount to load them as a passenger.")
	. += span_info("Click the mount on help intent to pull an incapacitated or tied up passenger off.")
	if(ssaddle)
		. += span_info("Use middle-mouse button on the mount to open its inventory.")
	if(owner && user != owner)
		. += span_warning("This mount belongs to [owner.real_name].")

/mob/living/simple_animal/get_blood_color()
	return blood_color

/mob/living/simple_animal/get_bleed_mod()
	. = ..()
	if(maxHealth > SIMPLEMOB_BLEED_REFERENCE_HEALTH)
		. *= SIMPLEMOB_BLEED_REFERENCE_HEALTH / maxHealth

/mob/living/simple_animal/Initialize(mapload)
	. = ..()
	if(gender == PLURAL)
		gender = pick(MALE,FEMALE)
	if(!real_name)
		real_name = name
	if(!loc)
		stack_trace("Simple animal being instantiated in nullspace")
	if(threat_point >= THREAT_DANGEROUS && npc_tactics == NPC_TACTICS_BASIC)
		npc_tactics = NPC_TACTICS_TRAINED
	apply_combat_skill()
	apply_anatomy_traits()
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DARKVISION, TRAIT_GENERIC)
	calculate_stamina()
	calculate_energy()
	energy = max_energy
	if(length(diet))
		food_type = feed_types(diet)
		food_typecache = feed_typecache(diet)
	else if(length(food_type))
		food_typecache = typecacheof(food_type)
//	if(dextrous)
//		AddComponent(/datum/component/personal_crafting)
	for(var/spell in inherent_spells)
		var/obj/effect/proc_holder/spell/newspell = new spell()
		AddSpell(newspell)
	initial_butcher_count = length(butcher_results)
	if(livestock_profile)
		AddComponent(/datum/component/domestic_animal, livestock_profile, livestock_herd_size)
	add_verb(src, list(
		/mob/living/proc/emote_squeak,
		/mob/living/proc/emote_mrrp,
		/mob/living/proc/emote_prbt,
		/mob/living/proc/emote_hiss,
	))

/mob/living/simple_animal/Destroy()
	if(nest)
		nest.spawned_mobs -= src
		nest = null

	drop_tack()
	QDEL_NULL(ssaddle)
	QDEL_NULL(ccaparison)
	QDEL_NULL(bbarding)

	return ..()

/mob/living/simple_animal/proc/drop_tack()
	var/turf/T = get_turf(src)
	if(!T)
		return
	for(var/obj/item/gear as anything in list(ssaddle, bbarding, ccaparison))
		gear?.forceMove(T)
	ssaddle = null
	bbarding = null
	ccaparison = null

/mob/living/simple_animal/proc/is_feed(obj/item/O)
	if(O.refused_as_feed())
		return FALSE
	if(food_typecache?[O.type])
		return TRUE
	var/obj/item/natural/bundle/bundle = O
	return istype(bundle) && food_typecache?[bundle.stacktype]

/mob/living/simple_animal/attackby(obj/item/O, mob/user, params)
	if(!is_feed(O))
		..()
		return
	else
		if(!stat)
			var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
			if(domestic?.is_full())
				to_chat(user, span_warning("[src] isn't hungry."))
				return
			user.visible_message(span_info("[user] hand-feeds [O] to [src]."), span_notice("I hand-feed [O] to [src]."))
			playsound(loc,'sound/misc/eat.ogg', rand(30,60), TRUE)
			var/obj/item/natural/bundle/bundle = O
			if(domestic)
				domestic.hand_feed(O, user)
			else if(istype(bundle))
				bundle.use(1)
			else
				qdel(O)
			food = min(food + LIVESTOCK_FOOD_PER_MEAL, LIVESTOCK_FOOD_CAP)
			adjustHealth(-rand(10,20))
			if(tame && owner == user)
				return
			var/mob/living/carbon/human/feeder = user
			if(domestic?.brand && (!istype(feeder) || feeder.livestock_brand != domestic.brand))
				return
			var/mob/living/simple_animal/steed = user.mind?.steed?.resolve()
			if(gallops && steed && steed != src && steed.stat != DEAD)
				to_chat(user, span_warning("I already have a steed in [steed]."))
				return
			var/realchance = tame_chance
			if(realchance)
				var/handling_bonus = 0
				if(HAS_TRAIT(user, TRAIT_MONSTER_HUNTER) || domestic?.is_specialist(user))
					handling_bonus = TAMING_MONSTER_HUNTER_BONUS
				else if(HAS_TRAIT(user, TRAIT_HERDSMAN))
					handling_bonus = TAMING_HERDSMAN_BONUS
				if(prob(realchance + handling_bonus))
					tamed(user)
					record_round_statistic(STATS_ANIMALS_TAMED)
				else
					tame_chance += bonus_tame_chance
					if(!tame && prob(tame_assault_chance - (handling_bonus ? TAMING_ASSAULT_REDUCTION : 0)))
						taming_assault(user)

/mob/living/simple_animal/attack_right(mob/user, params)
	if(ccaparison)
		user.visible_message(span_notice("[user] is removing the caparison from [src]..."), span_notice("I start removing the caparison from [src]..."))
		if(!do_after(user, 10 SECONDS, TRUE, src))
			return
		playsound(loc, 'sound/foley/saddledismount.ogg', 100, FALSE)
		user.visible_message(span_notice("[user] removes the caparison from [src]."), span_notice("I remove the caparison from [src]."))
		var/obj/item/caparison/C = ccaparison
		ccaparison = null
		C.forceMove(get_turf(src))
		user.put_in_hands(C)
		update_icon()
		return
	else if(bbarding)
		user.visible_message(span_notice("[user] is removing the bard from [src]..."), span_notice("I start removing the bard from [src]..."))
		if(!do_after(user, 10 SECONDS, TRUE, src))
			return
		playsound(loc, 'sound/foley/saddledismount.ogg', 100, FALSE)
		user.visible_message(span_notice("[user] removes the bard from [src]."), span_notice("I remove the bard from [src]."))
		var/obj/item/clothing/barding/B = bbarding
		bbarding = null
		B.forceMove(get_turf(src))
		user.put_in_hands(B)
		update_icon()
		return
	else if(ssaddle)
		user.visible_message(span_notice("[user] is removing the saddle from [src]..."), span_notice("I start removing the saddle from [src]..."))
		if(!do_after(user, 5 SECONDS, TRUE, src))
			return
		playsound(loc, 'sound/foley/saddledismount.ogg', 100, FALSE)
		user.visible_message(span_notice("[user] removes the saddle from [src]."), span_notice("I remove the saddle from [src]."))
		var/obj/item/natural/saddle/S = ssaddle
		ssaddle = null
		S.forceMove(get_turf(src))
		user.put_in_hands(S)
		update_icon()
		return
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	if(domestic && !stat && !user.get_active_held_item() && domestic.open_menu(user))
		return
	return ..()

/mob/living/simple_animal/play_overhead_indicator_flick(icon_path, overlay_name, clear_time, overlay_layer = ABOVE_MOB_LAYER, soundin = null, y_offset = 0, x_offset = 0)
	var/list/dimensions = get_icon_dimensions(icon)
	x_offset += round((dimensions["width"] - world.icon_size) / 2)
	if(y_offset >= 0 && dimensions["height"] > world.icon_size)
		y_offset += dimensions["height"] - world.icon_size + 8
	return ..()

/mob/living/simple_animal/update_icon()
	cut_overlays()
	. = ..()
	var/barding_layer = 6
	var/caparison_layer = 5
	if(caparison_over_barding)
		caparison_layer = 6
		barding_layer = 5

	if(stat == CONSCIOUS && !resting)
		if(ccaparison)
			var/caparison_overlay_string = ccaparison.female_caparison_state && gender == FEMALE ? ccaparison.female_caparison_state : ccaparison.caparison_state

			var/mutable_appearance/caparison_overlay = mutable_appearance(ccaparison.caparison_icon, caparison_overlay_string, caparison_layer)
			caparison_overlay.color = ccaparison.color
			caparison_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
			add_overlay(caparison_overlay)
			if(ccaparison.detail_state)
				var/mutable_appearance/detail_overlay = mutable_appearance(ccaparison.caparison_icon, caparison_overlay_string + "_" + ccaparison.detail_state, caparison_layer)
				detail_overlay.color = ccaparison.detail_color
				detail_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
				add_overlay(detail_overlay)

			var/mutable_appearance/caparison_above_overlay = mutable_appearance(ccaparison.caparison_icon, caparison_overlay_string + "-above", caparison_layer - 0.69)
			caparison_above_overlay.color = ccaparison.color
			caparison_above_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
			add_overlay(caparison_above_overlay)
			if(ccaparison.detail_state)
				var/mutable_appearance/detail_above_overlay = mutable_appearance(ccaparison.caparison_icon, caparison_overlay_string + "_" + ccaparison.detail_state + "-above", caparison_layer - 0.69)
				detail_above_overlay.color = ccaparison.detail_color
				detail_above_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
				add_overlay(detail_above_overlay)

		if(bbarding)
			var/barding_overlay = bbarding.female_barding_state && gender == FEMALE ? bbarding.female_barding_state : bbarding.barding_state
			var/mutable_appearance/barding_base_overlay = mutable_appearance(bbarding.barding_icon, barding_overlay, barding_layer)
			barding_base_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
			var/mutable_appearance/barding_above_overlay = mutable_appearance(bbarding.barding_icon, barding_overlay + "-above", barding_layer - 0.69)
			barding_above_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
			add_overlay(barding_base_overlay)
			add_overlay(barding_above_overlay)

/mob/living/simple_animal/is_legbound()
	return !!legcuffed

///Extra effects to add when the mob is tamed, such as adding a riding component
/mob/living/simple_animal/proc/tamed(mob/user)
	INVOKE_ASYNC(src, PROC_REF(emote), "lower_head", null, null, null, TRUE)
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	if(!tame && domestic)
		domestic.local_count = domestic.count
	tame = TRUE
	if(user)
		claim(user)
		var/mob/living/carbon/human/tamer = user
		if(istype(tamer) && domestic && !domestic.brand)
			domestic.set_brand(tamer.get_livestock_brand())
		if(gallops)
			user.remove_stress(/datum/stressevent/precious_mob_died)
		SEND_SIGNAL(user, COMSIG_ANIMAL_TAMED, src)
	pet_passive = TRUE

/mob/living/simple_animal/proc/taming_assault(mob/living/user)
	if(!ai_controller)
		return
	visible_message(span_danger("[src] turns on [user]!"))
	emote("aggro")
	ai_controller.insert_blackboard_key_lazylist(BB_BASIC_MOB_RETALIATE_LIST, user)
	ai_controller.set_blackboard_key(BB_LIVESTOCK_CORNERED_UNTIL, world.time + TAMING_ASSAULT_TIME)
	addtimer(CALLBACK(src, PROC_REF(end_taming_assault), user), TAMING_ASSAULT_TIME)

/mob/living/simple_animal/proc/end_taming_assault(mob/living/user)
	var/list/grudges = ai_controller?.blackboard[BB_BASIC_MOB_RETALIATE_LIST]
	if(islist(grudges) && (user in grudges))
		ai_controller.remove_thing_from_blackboard_key(BB_BASIC_MOB_RETALIATE_LIST, user)

//mob/living/simple_animal/examine(mob/user)
//	. = ..()
//	if(stat == DEAD)
//		. += span_deadsay("Upon closer examination, [p_they()] appear[p_s()] to be dead.")

/mob/living/simple_animal/updatehealth()
	..()
	update_damage_overlays()
	show_damage_stage()
	hud_used?.update_health_indicator(src)

/mob/living/simple_animal/hostile/forceMove(turf/T)
	var/list/BM = list()
	for(var/m in buckled_mobs)
		BM += m
	. = ..()
	for(var/mob/x in BM)
		x.forceMove(get_turf(src))
		buckle_mob(x, TRUE)

/mob/living/simple_animal/update_stat()
	if(status_flags & GODMODE)
		return
	if(stat != DEAD)
		if(health <= 0)
			death()
			SEND_SIGNAL(src, COMSIG_MOB_STATCHANGE, DEAD)
			return
	if(footstep_type)
		if(!QDELING(src))
			AddComponent(/datum/component/footstep, footstep_type)

/mob/living/simple_animal/handle_status_effects()
	..()
	if(stuttering)
		stuttering = 0

/mob/living/simple_animal/proc/handle_automated_speech(override)
	set waitfor = FALSE
	if(speak_chance)
		if(prob(speak_chance) || override)
			if(speak && speak.len)
				if((emote_hear && emote_hear.len) || (emote_see && emote_see.len))
					var/length = speak.len
					if(emote_hear && emote_hear.len)
						length += emote_hear.len
					if(emote_see && emote_see.len)
						length += emote_see.len
					var/randomValue = rand(1,length)
					if(randomValue <= speak.len)
						say(pick(speak), forced = "poly")
					else
						randomValue -= speak.len
						if(emote_see && randomValue <= emote_see.len)
							emote("me [pick(emote_see)]", 1)
						else
							emote("me [pick(emote_hear)]", 2)
				else
					say(pick(speak), forced = "poly")
			else
				if(!(emote_hear && emote_hear.len) && (emote_see && emote_see.len))
					emote("me", 1, pick(emote_see))
				if((emote_hear && emote_hear.len) && !(emote_see && emote_see.len))
					emote("me", 2, pick(emote_hear))
				if((emote_hear && emote_hear.len) && (emote_see && emote_see.len))
					var/length = emote_hear.len + emote_see.len
					var/pick = rand(1,length)
					if(pick <= emote_see.len)
						emote("me", 1, pick(emote_see))
					else
						emote("me", 2, pick(emote_hear))


/mob/living/simple_animal/proc/environment_is_safe(check_temp = FALSE)
	. = TRUE

	if(pulledby && pulledby.grab_state >= GRAB_KILL && atmos_requirements["min_oxy"])
		. = FALSE //getting choked

	if(check_temp)
		//ATMO/TURF/TEMPERATURE
		var/turf/cur_turf = get_turf(src)
		var/areatemp = cur_turf.temperature
		if((areatemp < minbodytemp) || (areatemp > maxbodytemp))
			. = FALSE

/mob/living/simple_animal/proc/handle_temperature_damage()
	if((bodytemperature < minbodytemp) || (bodytemperature > maxbodytemp))
		adjustHealth(unsuitable_atmos_damage)

/mob/living/simple_animal/MiddleClick(mob/living/user, params)
	if(stat == DEAD)
		var/obj/item/held_item = user.get_active_held_item()
		if(held_item)
			if((butcher_results || guaranteed_butcher_results) && ((held_item.get_sharpness() && held_item.wlength == WLENGTH_SHORT) || istype(held_item, /obj/item/rogueweapon/contraption/shears)))
				var/used_time = BUTCHERING_UNSKILLED_PRE_TIME
				var/on_meathook = FALSE
				if((src.buckled && istype(src.buckled, /obj/structure/meathook))|| istype(held_item, /obj/item/rogueweapon/contraption/shears))
					on_meathook = TRUE //will work efficiently if they are using autosheers as well
					used_time -= BUTCHERING_UNSKILLED_PRE_TIME
					visible_message("[user] begins to efficiently butcher [src]...")
				else
					visible_message("[user] begins to butcher [src]...")
				if(user.mind)
					used_time -= (user.get_skill_level(/datum/skill/labor/butchering) * 30)
				playsound(src, 'sound/foley/gross.ogg', 100, FALSE)
				if(used_time <= 0 || do_after(user, used_time, target = src))
					butcher(user, on_meathook)

	else if (stat != DEAD && istype(ssaddle, /obj/item/natural/saddle) && bbarding && ccaparison)
		var/pick = alert(user, "What would you like to do?", "[src.name]", "Adjust caparison", "Look through the saddle bags")
		if(!pick)
			pick = "Look through the saddle bags"
		switch(pick)
			if("Adjust caparison")
				caparison_over_barding = !caparison_over_barding
				to_chat(user, span_info("I [caparison_over_barding ? "adjust [ccaparison] to cover [bbarding]" : "adjust [ccaparison] to be under [bbarding]"]."))
				update_icon()
			if("Look through the saddle bags")
				var/datum/component/storage/saddle_storage = ssaddle.GetComponent(/datum/component/storage)
				var/access_time = (user in buckled_mobs) ? 10 : 30
				if (do_after(user, access_time, target = src))
					saddle_storage.show_to(user)
	else if(bbarding && ccaparison)
		caparison_over_barding = !caparison_over_barding
		to_chat(user, span_info("I [caparison_over_barding ? "adjust [ccaparison] to cover [bbarding]" : "adjust [ccaparison] to be under [bbarding]"]."))
		update_icon()
	else if (stat != DEAD && istype(ssaddle, /obj/item/natural/saddle))		//Fallback saftey for saddles
		var/datum/component/storage/saddle_storage = ssaddle.GetComponent(/datum/component/storage)
		var/access_time = (user in buckled_mobs) ? 10 : 30
		if (do_after(user, access_time, target = src))
			saddle_storage.show_to(user)
	..()

/mob/living/simple_animal/proc/butcher(mob/living/user, on_meathook = FALSE)
	drop_tack()

	var/butchery_skill_level = user.get_skill_level(/datum/skill/labor/butchering)
	var/time_per_cut = min(BUTCHERING_MAX_TIME_PER_STEP, BUTCHERING_BASE_TIME_PER_STEP - butchery_skill_level * BUTCHERING_TIME_REDUCTION_PER_SKILL) // 1.8 seconds for no skill, 0.2 seconds for legendary
	var/hook_extra = 0
	if(on_meathook)
		time_per_cut *= 0.75
		switch(butchery_skill_level)
			if(SKILL_LEVEL_LEGENDARY to INFINITY)
				hook_extra = BUTCHERING_MEATHOOK_EXTRA_LEGENDARY
			if(SKILL_LEVEL_MASTER)
				hook_extra = BUTCHERING_MEATHOOK_EXTRA_MASTER
			if(SKILL_LEVEL_EXPERT)
				hook_extra = BUTCHERING_MEATHOOK_EXTRA_EXPERT
			if(SKILL_LEVEL_JOURNEYMAN)
				hook_extra = BUTCHERING_MEATHOOK_EXTRA_JOURNEYMAN
		butchery_skill_level = min(butchery_skill_level + BUTCHERING_MEATHOOK_SKILL_BONUS, SKILL_LEVEL_LEGENDARY)
	var/botch_chance = 0
	if(length(botched_butcher_results) && butchery_skill_level < SKILL_LEVEL_JOURNEYMAN)
		botch_chance = 70 - (20 * butchery_skill_level) // 70% at unskilled, 20% lower for each level above it, 0% at journeyman or higher

	var/perfect_chance = 0
	if(length(perfect_butcher_results))
		switch(butchery_skill_level)
			if(SKILL_LEVEL_NONE to SKILL_LEVEL_APPRENTICE)
				perfect_chance = 0
			if(SKILL_LEVEL_JOURNEYMAN)
				perfect_chance = 10
			if(SKILL_LEVEL_EXPERT)
				perfect_chance = 50
			if(SKILL_LEVEL_MASTER to INFINITY)
				perfect_chance = 100

	var/list/fattened_bonus
	var/fattened_mult = 1
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	if(domestic?.fattened_count)
		fattened_bonus = domestic.profile.fattened_butcher_bonus
		fattened_mult = min(LIVESTOCK_FATTENED_BONUS_BASE + butchery_skill_level * LIVESTOCK_FATTENED_BONUS_PER_SKILL, 1)
		if(!domestic.fattened_cuts_added)
			domestic.fattened_cuts_added = TRUE
			for(var/bonus_path in fattened_bonus)
				if(!(bonus_path in butcher_results))
					butcher_results[bonus_path] = 0

	var/obj/item/butcher_tool = user.get_active_held_item()
	var/extra_meat = butcher_tool?.butcher_extra_meat

	var/rotstuff = FALSE
	var/datum/component/rot/simple/CR = GetComponent(/datum/component/rot/simple)
	if(CR && CR.amount >= CR.rot_start)
		rotstuff = TRUE
	var/atom/Tsec = drop_location()

	// Track results
	var/botch_count = 0
	var/perfect_count = 0
	var/normal_count = 0

	for(var/path in butcher_results)
		var/amount = butcher_results[path]
		if(!do_after(user, time_per_cut, target = src))
			if(botch_count || normal_count || perfect_count)
				to_chat(user, "<span class='notice'>I stop butchering: [butcher_summary(botch_count, normal_count, perfect_count, botch_chance, perfect_chance)].</span>")
			else
				to_chat(user, "<span class='notice'>I stop butchering for now.</span>")
			break

		// Check for botch first
		if(prob(botch_chance))
			botch_count++
			if(length(botched_butcher_results) && (path in botched_butcher_results))
				amount = botched_butcher_results[path]
			else
				amount = 0

		// Otherwise check for perfect
		else if(length(perfect_butcher_results) && (path in perfect_butcher_results) && prob(perfect_chance))
			amount = perfect_butcher_results[path]
			perfect_count++
			if(hook_extra && ispath(path, /obj/item/reagent_containers/food/snacks))
				var/raw_extra = amount * hook_extra
				var/extra = round(raw_extra)
				if(prob((raw_extra - extra) * 100))
					extra++
				amount += extra

		else
			normal_count++

		if(fattened_bonus)
			var/raw_bonus = (fattened_bonus[path] || 0) * fattened_mult
			var/bonus = FLOOR(raw_bonus, 1)
			if(prob((raw_bonus - bonus) * 100))
				bonus++
			amount += bonus

		if(extra_meat && amount > 0 && ispath(path, /obj/item/reagent_containers/food/snacks/rogue/meat))
			amount += extra_meat

		butcher_results -= path

		// Spawn the item(s)
		for(var/j in 1 to amount)
			var/obj/item/I = new path(Tsec)
			if(QDELETED(I))
				continue
			I.add_mob_blood(src)
			if(istype(I,/obj/item/reagent_containers/food/snacks))
				I.item_flags |= FRESH_FOOD_ITEM
				if(rotstuff)
					var/obj/item/reagent_containers/food/snacks/F = I
					F.become_rotten()

		if(user.mind && !isemptylist(butcher_results))
			user.mind.add_sleep_experience(/datum/skill/labor/butchering, user.STAINT * BUTCHERING_EXP_PER_STEP)
		playsound(src, 'sound/foley/gross.ogg', 100, FALSE)
	if(isemptylist(butcher_results))
		if(head_butcher)
			var/head_path = head_butcher
			head_butcher = null
			var/obj/item/natural/head/head = new head_path(Tsec)
			var/head_quality = 0
			switch(butchery_skill_level)
				if(SKILL_LEVEL_NONE to SKILL_LEVEL_NOVICE)
					head_quality = 0
				if(SKILL_LEVEL_APPRENTICE)
					head_quality = 1
					if(prob(user.STALUC))
						head_quality = 2
				if(SKILL_LEVEL_JOURNEYMAN)
					head_quality = 2
				if(SKILL_LEVEL_EXPERT to INFINITY)
					head_quality = 3
			if(rotstuff)
				head_quality = -1
			head.scale_butchering_quality(head_quality)
		to_chat(user, "<span class='notice'>I finish butchering: [butcher_summary(botch_count, normal_count, perfect_count, botch_chance, perfect_chance)].</span>")
		if(user.mind)
			user.mind.add_sleep_experience(/datum/skill/labor/butchering, user.STAINT * BUTCHERING_EXP_FINISH)
		gib(leave_gibs = FALSE)

/mob/living/simple_animal/proc/gib_with_novice_butchery()
	var/atom/Tsec = drop_location()

	var/botch_chance = 50
	var/rotstuff = FALSE
	var/datum/component/rot/simple/CR = GetComponent(/datum/component/rot/simple)
	if(CR && CR.amount >= CR.rot_start)
		rotstuff = TRUE

	for(var/path in butcher_results)
		var/amount = butcher_results[path]

		if(prob(botch_chance))
			if(length(botched_butcher_results) && (path in botched_butcher_results))
				amount = botched_butcher_results[path]
			else
				amount = 0

		butcher_results -= path

		for(var/j in 1 to amount)
			var/obj/item/I = new path(Tsec)
			if(QDELETED(I))
				continue
			I.add_mob_blood(src)
			if(istype(I, /obj/item/reagent_containers/food/snacks))
				I.item_flags |= FRESH_FOOD_ITEM
				if(rotstuff)
					var/obj/item/reagent_containers/food/snacks/F = I
					F.become_rotten()

	if(head_butcher)
		var/head_path = head_butcher
		head_butcher = null
		var/obj/item/natural/head/head = new head_path(Tsec)
		var/head_quality = 0
		if(rotstuff)
			head_quality = -1
		head.scale_butchering_quality(head_quality)
	gib()

/mob/living/simple_animal/mark_contract_spawned(dust_corpse = TRUE, head_bounty = FALSE)
	. = ..()
	if(!head_bounty)
		head_butcher = null

/mob/living/proc/butcher_summary(botch_count, normal_count, perfect_count, botch_chance, perfect_chance)
	var/list/parts = list()
	if(botch_count)
		parts += "[botch_count] botched ([botch_chance]%)"
	if(normal_count)
		parts += "[normal_count] normal"
	if(perfect_count)
		parts += "[perfect_count] perfect ([perfect_chance]%)"

	var/msg = ""
	for(var/i = 1, i <= length(parts), i++)
		msg += parts[i]
		if(i < length(parts))
			msg += ", "

	return msg

/mob/living/simple_animal/spawn_dust(just_ash = FALSE)
	if(just_ash || !remains_type)
		for(var/i in 1 to 5)
			new /obj/item/natural/ash(loc)
	else
		new remains_type(loc)

/mob/living/simple_animal/gib_animation()
	if(icon_gib)
		new /obj/effect/temp_visual/gib_animation/animal(loc, icon_gib)

/mob/living/simple_animal/spawn_gibs()
	if(mob_size < MOB_SIZE_LARGE)
		return ..()
	new /obj/effect/gibspawner/beast(drop_location(), src)

/mob/living/simple_animal/say_mod(input, message_mode)
	if(speak_emote && speak_emote.len)
		verb_say = pick(speak_emote)
	. = ..()

/mob/living/simple_animal/proc/get_move_base_delay()
	var/base = isnull(move_base_delay) ? SIMPLEMOB_DEFAULT_MOVE_DELAY : move_base_delay
	return clamp(base, SIMPLEMOB_MINIMUM_MOVE_DELAY, SIMPLEMOB_MAXIMUM_MOVE_DELAY)

/mob/living/simple_animal/update_move_intent_slowdown()
	var/mod = get_move_base_delay()
	switch(m_intent)
		if(MOVE_INTENT_RUN)
			mod *= run_multiplier
		if(MOVE_INTENT_SNEAK)
			mod *= sneak_multiplier
	// Only apply the penalty of slowing down. Raising speed to make something fast is not OK, because we want to decouple movement from combat speed on simple animals
	var/spd = get_effective_speed()
	if(spd < 10)
		mod += (10 - spd) * SPEED_MOVSPD_MOD
	add_movespeed_modifier(MOVESPEED_ID_MOB_WALK_RUN_CONFIG_SPEED, TRUE, 100, override = TRUE, multiplicative_slowdown = mod)

/mob/living/simple_animal/update_movespeed(resort = TRUE)
	. = ..()
	if(cached_multiplicative_slowdown >= SIMPLEMOB_MINIMUM_MOVE_DELAY)
		return
	. = SIMPLEMOB_MINIMUM_MOVE_DELAY
	cached_multiplicative_slowdown = .
	if(updating_glide_size)
		set_glide_size(DELAY_TO_GLIDE_SIZE(cached_multiplicative_slowdown))

/mob/living/simple_animal/proc/drop_loot()
	for(var/i in loot) // If someone puts a turf in this list I'm going to kill you.
		new i(loc)

/mob/living/simple_animal/death(gibbed)
	unbuckle_all_mobs()
	free_steed()
	movement_type &= ~FLYING
	if(nest)
		nest.spawned_mobs -= src
		nest = null
	drop_loot()
	if(dextrous)
		drop_all_held_items()
	if(!gibbed)
		play_death_emote()
	layer = layer-0.1
	if(del_on_death)
		..()
		//Prevent infinite loops if the mob Destroy() is overridden in such
		//a manner as to cause a call to death() again
		del_on_death = FALSE
		qdel(src)
	else
		health = 0
		icon_state = icon_dead
		var/datum/wound/cripple/limb/topple/toppled = has_wound(/datum/wound/cripple/limb/topple)
		toppled?.stand_upright(src)
		if(flip_on_death)
			transform = transform.Turn(180)
		density = FALSE
		..()
	update_icon()

//mob/living/simple_animal/ignite_mob()
//	return FALSE

///mob/living/simple_animal/extinguish_mob()
//	return

/mob/living/simple_animal/revive(full_heal = FALSE, admin_revive = FALSE)
	if(..()) //successfully ressuscitated from death
		if(icon_living)
			icon = initial(icon)
			icon_state = icon_living
		density = initial(density)
		mobility_flags = MOBILITY_FLAGS_DEFAULT
		update_mobility()
		. = TRUE
		setMovetype(initial(movement_type))

/mob/living/simple_animal/proc/make_babies() // <3 <3 <3
	if(next_scan_time > world.time || food < 10)
		return
	if(next_scan_time == 0)
		next_scan_time = world.time + breedcd
		return
	next_scan_time = world.time + breedcd
	if(can_breed())
		return give_birth()

/mob/living/simple_animal/proc/can_breed()
	return !breeding_blocker()

/mob/living/simple_animal/proc/breeding_blocker()
	if(gender != FEMALE || stat || !childtype || !animal_species || !SSticker.IsRoundInProgress())
		return "breeding is not possible"
	var/children = 0
	var/has_partner = FALSE
	for(var/mob/M in view(7, src))
		if(M.stat != CONSCIOUS)
			continue
		if(is_type_in_list(M, childtype))
			var/datum/component/domestic_animal/young_herd = M.GetComponent(/datum/component/domestic_animal)
			children += young_herd ? young_herd.count : 1
		else if(istype(M, animal_species) && !M.ckey && M.gender == MALE && !(M.flags_1 & HOLOGRAM_1))
			has_partner = TRUE
	if(children >= LIVESTOCK_MAX_YOUNG_NEARBY && !HAS_TRAIT(src, TRAIT_DOMESTIC_ANIMAL))
		return "there are too many young nearby"
	if(!has_partner)
		return "there is no mate nearby"
	return null

/mob/living/simple_animal/proc/give_birth()
	var/turf/target = get_turf(src)
	if(!target)
		return
	var/childspawn = pickweight(childtype)
	var/mob/living/simple_animal/child = new childspawn(target)
	child.inherit_friends(src)
	return child

/mob/living/simple_animal/proc/animal_friends()
	return null

/mob/living/simple_animal/hostile/animal_friends()
	return friends

/mob/living/simple_animal/proc/is_animal_friend(mob/who)
	var/list/known = animal_friends()
	return known && (who in known)

/mob/living/simple_animal/proc/add_animal_friend(mob/who)
	return

/mob/living/simple_animal/hostile/add_animal_friend(mob/who)
	friends |= who

/mob/living/simple_animal/proc/remove_animal_friend(mob/who)
	return

/mob/living/simple_animal/hostile/remove_animal_friend(mob/who)
	friends -= who

/mob/living/simple_animal/proc/inherit_friends(mob/living/simple_animal/from)
	var/list/known = from?.animal_friends()
	for(var/mob/friend as anything in known)
		add_animal_friend(friend)

/mob/living/simple_animal/proc/grow_up()
	if(!adult_growth || !isturf(loc))
		return FALSE
	var/mob/living/simple_animal/adult = new adult_growth(loc)
	if(tame)
		adult.tame = TRUE
	adult.inherit_friends(src)
	qdel(src)
	return adult

/mob/living/simple_animal/canUseTopic(atom/movable/M, be_close=FALSE, no_dexterity=FALSE, no_tk=FALSE)
	if(incapacitated())
		to_chat(src, span_warning("I can't do that right now!"))
		return FALSE
	if(be_close && !in_range(M, src))
		to_chat(src, span_warning("I am too far away!"))
		return FALSE
	if(!(no_dexterity || dextrous))
		to_chat(src, span_warning("I don't have the dexterity to do this!"))
		return FALSE
	return TRUE

/mob/living/simple_animal/stripPanelUnequip(obj/item/what, mob/who, where)
	if(!canUseTopic(who, BE_CLOSE))
		return
	else
		..()

/mob/living/simple_animal/stripPanelEquip(obj/item/what, mob/who, where)
	if(!canUseTopic(who, BE_CLOSE))
		return
	else
		..()

/mob/living/simple_animal/update_mobility(value_otherwise = TRUE)
	if(IsUnconscious() || IsParalyzed() || IsStun() || IsKnockdown() || IsParalyzed() || stat || resting)
		drop_all_held_items()
		mobility_flags = NONE
	else if(buckled)
		mobility_flags = MOBILITY_FLAGS_INTERACTION
	else
		if(value_otherwise)
			mobility_flags = MOBILITY_FLAGS_DEFAULT
		else
			mobility_flags = NONE
	if(!(mobility_flags & MOBILITY_MOVE))
		walk(src, 0) //stop mid walk

	update_transform()
	update_mob_action_buttons()

/mob/living/simple_animal/update_transform(forcepixel, animate_offsets = FALSE, offset_time)
	var/matrix/ntransform = matrix(transform) //aka transform.Copy()
	var/changed = FALSE

	if(resize != RESIZE_DEFAULT_SIZE)
		changed = TRUE
		ntransform.Scale(resize)
		resize = RESIZE_DEFAULT_SIZE

	if(changed)
		animate(src, transform = ntransform, time = 2, easing = EASE_IN|EASE_OUT)

/mob/living/simple_animal/update_sight()
	if(!client)
		return
	if(stat == DEAD)
		sight = (SEE_TURFS|SEE_MOBS|SEE_OBJS)
		see_in_dark = 8
		see_invisible = SEE_INVISIBLE_OBSERVER
		return

	see_invisible = initial(see_invisible)
	see_in_dark = initial(see_in_dark)
	lighting_alpha = initial(lighting_alpha)
	sight = initial(sight)

	if(HAS_TRAIT(src, TRAIT_DARKVISION))
		lighting_alpha = min(lighting_alpha, LIGHTING_PLANE_ALPHA_DARKVISION)
		see_in_dark = max(see_in_dark, 12)

	if(client.eye != src)
		var/atom/A = client.eye
		if(hascall(A, "update_remote_sight"))
			if(A.update_remote_sight(src))
				return
	sync_lighting_plane_alpha()

/mob/living/simple_animal/can_hold_items()
	return dextrous

/mob/living/simple_animal/IsAdvancedToolUser()
	return dextrous

/mob/living/simple_animal/activate_hand(selhand)
	if(!dextrous)
		return ..()
	if(!selhand)
		selhand = (active_hand_index % held_items.len)+1
	if(istext(selhand))
		selhand = LOWER_TEXT(selhand)
		if(selhand == "right" || selhand == "r")
			selhand = 2
		if(selhand == "left" || selhand == "l")
			selhand = 1
	if(selhand != active_hand_index)
		swap_hand(selhand)
	else
		mode()

/mob/living/simple_animal/swap_hand(hand_index)
	if(!dextrous)
		return ..()
	if(!hand_index)
		hand_index = (active_hand_index % held_items.len)+1
	var/obj/item/held_item = get_active_held_item()
	if(held_item)
		if(istype(held_item, /obj/item/twohanded))
			var/obj/item/twohanded/T = held_item
			if(T.wielded == 1)
				to_chat(usr, span_warning("My other hand is too busy holding [T]."))
				return FALSE
	var/oindex = active_hand_index
	active_hand_index = hand_index
	if(hud_used)
		var/atom/movable/screen/inventory/hand/H
		H = hud_used.hand_slots["[hand_index]"]
		if(H)
			H.update_hand_vis()
		H = hud_used.hand_slots["[oindex]"]
		if(H)
			H.update_hand_vis()
	return TRUE

/mob/living/simple_animal/put_in_hands(obj/item/I, del_on_fail = FALSE, merge_stacks = TRUE)
	. = ..(I, del_on_fail, merge_stacks)
	update_inv_hands()

/mob/living/simple_animal/update_inv_hands()
	if(client && hud_used && hud_used.hud_version != HUD_STYLE_NOHUD)
		var/obj/item/l_hand = get_item_for_held_index(1)
		var/obj/item/r_hand = get_item_for_held_index(2)
		if(r_hand)
			r_hand.layer = ABOVE_HUD_LAYER
			r_hand.plane = ABOVE_HUD_PLANE
			r_hand.screen_loc = ui_hand_position(get_held_index_of_item(r_hand))
			client.screen |= r_hand
		if(l_hand)
			l_hand.layer = ABOVE_HUD_LAYER
			l_hand.plane = ABOVE_HUD_PLANE
			l_hand.screen_loc = ui_hand_position(get_held_index_of_item(l_hand))
			client.screen |= l_hand

//ANIMAL RIDING

/datum/mind
	/// The steed this player tamed. A player may only keep one at a time
	var/datum/weakref/steed

/mob/living/simple_animal/proc/ride_skill(mob/living/M)
	. = M.get_skill_level(/datum/skill/misc/riding)
	if(owner != M)
		. = min(., SKILL_LEVEL_APPRENTICE)

/mob/living/simple_animal/proc/claim(mob/user)
	if(owner != user)
		free_steed()
	owner = user
	if(gallops && user.mind)
		user.mind.steed = WEAKREF(src)

/mob/living/simple_animal/proc/free_steed()
	var/datum/mind/M = owner?.mind
	if(M?.steed?.resolve() == src)
		M.steed = null

/mob/living/simple_animal/proc/brand_starting_mount(mob/living/carbon/human/keeper)
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	if(!domestic || !istype(keeper))
		return
	domestic.set_brand(keeper.get_livestock_brand())
	domestic.breeding = FALSE

/mob/living/simple_animal/proc/get_mount_time(mob/living/M, default_fail)
	var/time2mount = 12
	if(M.mind)
		var/amt = ride_skill(M)
		if(amt)
			if(amt > 3)
				return 0
		else
			return default_fail
	return time2mount

/mob/living/simple_animal/proc/setup_mount(list/riding_offsets = list(TEXT_NORTH = list(0, 8), TEXT_SOUTH = list(0, 8), TEXT_EAST = list(-2, 8), TEXT_WEST = list(2, 8)), south_layer = ABOVE_MOB_LAYER, north_layer = OBJ_LAYER, east_layer = OBJ_LAYER, west_layer = OBJ_LAYER)
	if(!can_buckle)
		return
	var/datum/component/riding/D = LoadComponent(/datum/component/riding/no_ocean)
	D.riding_offsets[RIDING_OFFSET_ALL] = riding_offsets
	D.directional_vehicle_layers = list(TEXT_NORTH = north_layer, TEXT_SOUTH = south_layer, TEXT_EAST = east_layer, TEXT_WEST = west_layer)

/mob/living/simple_animal/proc/add_saddleicon(saddle_above_state, saddle_state, overlay_layer = 4.3)
	if(!ssaddle)
		return
	var/mutable_appearance/saddle_overlay = mutable_appearance(icon, saddle_above_state, overlay_layer)
	saddle_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
	add_overlay(saddle_overlay)
	saddle_overlay = mutable_appearance(icon, saddle_state, overlay_layer)
	saddle_overlay.appearance_flags = RESET_ALPHA|RESET_COLOR
	add_overlay(saddle_overlay)

/mob/living/simple_animal/proc/add_ridericon(mounted_state, overlay_layer = 4.3)
	if(!has_buckled_mobs())
		return
	var/mutable_appearance/mounted_overlay = mutable_appearance(icon, mounted_state, overlay_layer)
	mounted_overlay.appearance_flags = RESET_ALPHA
	add_overlay(mounted_overlay)

/mob/living/simple_animal/proc/is_herd()
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	return domestic && domestic.count > 1

/mob/living/simple_animal/proc/can_gallop()
	return gallops && !is_herd()

/mob/living/simple_animal/proc/adjust_speed(mob/living/driver)
	if(is_herd())
		return LIVESTOCK_HERD_RIDE_DELAY
	var/delay = ride_move_delay
	if(driver?.m_intent == MOVE_INTENT_RUN)
		delay -= 1
	if(driver?.mind)
		var/amt = ride_skill(driver)
		if(amt)
			delay -= 5 + amt/6
		else
			delay -= 3
	return max(delay, 1)

/mob/living/simple_animal/user_unbuckle_mob(mob/living/M, mob/user)
	if(user != M)
		if(!M.restrained(TRUE) && !M.incapacitated(FALSE, TRUE))
			to_chat(user, span_warning("[M] keeps [M.p_their()] seat on [src]."))
			return
	else
		if(ssaddle)
			playsound(src, 'sound/foley/saddledismount.ogg', 100, TRUE)
		if(!move_after(M, get_mount_time(M, 30), target = src))
			M.Paralyze(50)
			M.Stun(50)
			playsound(src.loc, 'sound/foley/zfall.ogg', 100, FALSE)
			M.visible_message(span_danger("[M] falls off [src]!"))
	. = ..()
	update_icon()

/mob/living/simple_animal/user_buckle_mob(mob/living/M, mob/user)
	if(!GetComponent(/datum/component/riding) || M == src)
		return FALSE
	if(user != M)
		if(!in_range(user, src) || !in_range(M, src) || user.incapacitated() || M.buckled || M.anchored)
			return FALSE
		if(!M.restrained(TRUE) && !M.incapacitated(FALSE, TRUE))
			to_chat(user, span_warning("[M] needs to be incapacitated or chained!"))
			return FALSE
		if(length(buckled_mobs) >= max_buckled_mobs)
			to_chat(user, span_warning("[src] has no more room!"))
			return FALSE
		M.forceMove(loc)
		if(!buckle_mob(M, check_loc = FALSE))
			return FALSE
		M.visible_message(span_warning("[user] hoists [M] onto [src]!"), span_warning("[user] hoists me onto [src]!"))
		update_icon()
		return TRUE
	if(!move_after(M, get_mount_time(M, 50), target = src) || M.incapacitated())
		return FALSE
	M.forceMove(get_turf(src))
	if(ssaddle)
		playsound(src, 'sound/foley/saddlemount.ogg', 100, TRUE)
	. = ..()
	update_icon()

/mob/living/simple_animal/relaymove(mob/user, direction)
	var/datum/component/riding/riding_datum = GetComponent(/datum/component/riding)
	if(stat == DEAD || !tame || !riding_datum)
		return
	var/oldloc = loc
	riding_datum.vehicle_move_delay = adjust_speed(user)
	if(!riding_datum.handle_ride(user, direction) || loc == oldloc)
		return
	var/turf/open/T = loc
	if(do_footstep || !T.footstep)
		do_footstep = FALSE
	else
		do_footstep = TRUE
		if(user.m_intent == MOVE_INTENT_RUN)
			playsound(loc, pick('sound/foley/footsteps/hoof/horserun (1).ogg','sound/foley/footsteps/hoof/horserun (2).ogg','sound/foley/footsteps/hoof/horserun (3).ogg'), 100, TRUE)
		else
			playsound(loc, pick('sound/foley/footsteps/hoof/horsewalk (1).ogg','sound/foley/footsteps/hoof/horsewalk (2).ogg','sound/foley/footsteps/hoof/horsewalk (3).ogg'), 100, TRUE)
	var/obj/structure/mineral_door/MD = locate() in loc
	if(MD && !MD.ridethrough)
		for(var/mob/living/carbon/mountee in buckled_mobs)
			if(!HAS_TRAIT(mountee, TRAIT_EQUESTRIAN))
				violent_dismount(mountee)

/mob/living/simple_animal/proc/rider_hurt(mob/living/source, damage)
	SIGNAL_HANDLER
	for(var/mob/living/carbon/human/rider in buckled_mobs)
		if(rider.restrained(TRUE) || rider.incapacitated(FALSE, TRUE))
			continue
		var/skill = ride_skill(rider)
		if(can_gallop() && rider.m_intent == MOVE_INTENT_RUN && skill < SKILL_LEVEL_MASTER)
			violent_dismount(rider)
		else if((source == src || source == rider) && skill < SKILL_LEVEL_JOURNEYMAN && prob(min(damage, 25) * (SKILL_LEVEL_JOURNEYMAN - skill)))
			violent_dismount(rider)

/mob/living/simple_animal/post_buckle_mob(mob/living/M)
	. = ..()
	RegisterSignal(M, COMSIG_MOB_APPLY_DAMGE, PROC_REF(rider_hurt))
	if(length(buckled_mobs) == 1)
		RegisterSignal(src, COMSIG_MOB_APPLY_DAMGE, PROC_REF(rider_hurt))

/mob/living/simple_animal/post_unbuckle_mob(mob/living/M)
	. = ..()
	UnregisterSignal(M, COMSIG_MOB_APPLY_DAMGE)
	if(!has_buckled_mobs())
		UnregisterSignal(src, COMSIG_MOB_APPLY_DAMGE)

/mob/living/simple_animal/proc/violent_dismount(mob/living/user)
	if(!isliving(user))
		return FALSE

	var/mob/living/L = user
	unbuckle_mob(L)
	L.Paralyze(5 SECONDS)
	L.Stun(5 SECONDS)
	playsound(L.loc, 'sound/foley/zfall.ogg', 100, FALSE)
	L.visible_message(span_danger("[L] falls off [src]!"))

	return TRUE

/mob/living/simple_animal/Move(NewLoc, Dir, step_x, step_y)
	if(binded)
		return FALSE
	. = ..()
	if(. && m_intent == MOVE_INTENT_RUN && !buckled && !throwing && !pulledby)
		stamina_add(SIMPLEMOB_RUN_STAMINA_COST)

/mob/living/simple_animal/calculate_energy()
	max_energy = STAWIL * 100

/mob/living/simple_animal/update_stamina_hud()
	if(!client || !hud_used?.stamina || stat == DEAD)
		return
	hud_used.stamina.set_meter_fill(max_stamina ? 1 - stamina / max_stamina : 0)

/mob/living/simple_animal/update_energy_hud()
	if(!client || !hud_used?.energy || stat == DEAD)
		return
	hud_used.energy.set_meter_fill(max_energy ? energy / max_energy : 0)

/mob/living/simple_animal/proc/hold_still()
	if(!ai_controller || ai_controller.has_aggro())
		return
	if(!HAS_TRAIT(src, TRAIT_DOMESTIC_ANIMAL) && !tame)
		return
	if(world.time >= ai_controller.paused_until)
		overhead_emote("holds still", "hold still")
	ai_controller.PauseAi(LIVESTOCK_HANDLED_HOLD_TIME)

/mob/living/simple_animal/proc/overhead_emote(text, herd_text)
	if(herd_text && is_herd())
		text = herd_text
	if(!text || stat == DEAD)
		return
	for(var/mob/viewer in get_hearers_in_view(DEFAULT_MESSAGE_RANGE, src))
		if(viewer.can_see_runechat(src) && !is_blind(viewer))
			viewer.create_chat_message(src, raw_message = text, spans = list("emote"))

/mob/living/simple_animal/proc/eat_plants()

	var/obj/item/reagent_containers/food/I = locate(/obj/item/reagent_containers/food) in loc
	if(I && food_typecache?[I.type])
		qdel(I)
		food = min(food + LIVESTOCK_FOOD_PER_MEAL, LIVESTOCK_FOOD_CAP)

/mob/living/simple_animal/Login()
	. = ..()
	walk(src, 0)
	grant_mend_wounds()
	grant_see_through()

/mob/living/simple_animal/proc/grant_see_through()
	if(mob_size < MOB_SIZE_LARGE)
		return
	if(!GetComponent(/datum/component/seethrough_mob))
		AddComponent(/datum/component/seethrough_mob, 128)
	to_chat(src, span_notice("You can use See Through to see and click what is under you."))

/mob/living/simple_animal/proc/grant_mend_wounds()
	if(!HAS_TRAIT(src, TRAIT_SIMPLE_WOUNDS) || (locate(/obj/shapeshift_holder) in src))
		return
	if(locate(/datum/action/cooldown/spell/mend_wounds) in actions)
		return
	var/datum/action/cooldown/spell/mend_wounds/mend = new(src)
	mend.Grant(src)

/mob/living/simple_animal/proc/close_wounds(amount)
	var/static/list/unclosable = list(/datum/wound/cripple)
	return heal_wounds(amount, excluded_types = unclosable)

/mob/living/simple_animal/Life()
	. = ..()
	if(.)
		if(client || stamina > 0 || energy < max_energy)
			update_energy()
			update_stamina()
		if(simple_bleeding > 0 && !is_in_combat())
			close_wounds(SIMPLEMOB_WOUND_CLOSE_RATE)
		if(stat == CONSCIOUS && ai_controller?.ai_status == AI_STATUS_ON)
			handle_automated_speech()
		if(food > 0)
			food--
			production++
			production = min(production, 100)

//Flight related procs foy flying simple_animals
/mob/living/simple_animal/proc/fly_up()
	set category = "RoleUnique.Winged Form"
	set name = "Fly Up"

	if(src.pulledby != null)
		to_chat(src, span_notice("I can't fly away while being grabbed!"))
		return
	src.visible_message(span_notice("[src] begins to ascend!"), span_notice("You take flight..."))
	if(do_after(src, fly_time))
		if(src.pulledby == null)
			src.zMove(UP, TRUE)
			to_chat(src, span_notice("I fly up."))
		else
			to_chat(src, span_notice("I can't fly away while being grabbed!"))

/mob/living/simple_animal/proc/fly_down()
	set category = "RoleUnique.Winged Form"
	set name = "Fly Down"

	if(src.pulledby != null)
		to_chat(src, span_notice("I can't fly away while being grabbed!"))
		return
	src.visible_message(span_notice("[src] begins to descend!"), span_notice("You take flight..."))
	if(do_after(src, fly_time))
		if(src.pulledby == null)
			src.zMove(DOWN, TRUE)
			to_chat(src, span_notice("I fly down."))
		else
			to_chat(src, span_notice("I can't fly away while being grabbed!"))
//End flight

/mob/living/simple_animal/proc/get_animal_voicepack()
	if(voicepack)
		return voicepack

	// Only assign the animal voicepack if the simple animal is player-controlled / has a mind
	if(mind)
		var/static/datum/voicepack/animal/shared_animal_vp
		if(!shared_animal_vp)
			shared_animal_vp = new /datum/voicepack/animal()
		voicepack = shared_animal_vp

	return voicepack

#undef BUTCHERING_UNSKILLED_PRE_TIME
#undef BUTCHERING_BASE_TIME_PER_STEP
#undef BUTCHERING_MAX_TIME_PER_STEP
#undef BUTCHERING_TIME_REDUCTION_PER_SKILL
#undef BUTCHERING_EXP_PER_STEP
#undef BUTCHERING_EXP_FINISH
#undef BUTCHERING_MEATHOOK_SKILL_BONUS
#undef BUTCHERING_MEATHOOK_EXTRA_JOURNEYMAN
#undef BUTCHERING_MEATHOOK_EXTRA_EXPERT
#undef BUTCHERING_MEATHOOK_EXTRA_MASTER
#undef BUTCHERING_MEATHOOK_EXTRA_LEGENDARY
