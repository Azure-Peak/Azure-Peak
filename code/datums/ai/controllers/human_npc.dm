/// Base human NPC controller. Holds infrastructure shared by all humanoid NPC archetypes:
/// movement settings, targeting, common subtrees, and signal wiring. Do not assign this
/// controller directly — use /melee or /archer subtypes.
/datum/ai_controller/human_npc
	max_target_distance = 13
	ai_movement = /datum/ai_movement/hybrid_pathing
	climb_windup = 1 SECONDS
	climb_interval = 3 SECONDS
	blackboard = list(
		BB_WEAPON_TYPE = /obj/item/rogueweapon,
		BB_ARMOR_CLASS = 2,
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
		BB_PET_TARGETING_DATUM = new /datum/targetting_datum/basic/not_friends(),

		BB_HUMAN_NPC_SWINGS_TAKEN = 0,			// swings this engagement, gates the special opener
		BB_HUMAN_NPC_SWINGS_TARGET = null,		// who the above is counting against
		BB_HUMAN_NPC_ZONE_COMMIT_COUNTER = 0,	// swings spent on the current self-picked zone
		BB_HUMAN_NPC_LAST_ATTACK_ZONE = null,	// last zone we attacked
		BB_HUMAN_NPC_WEAKPOINT = null,			// cached weakpoint zone if we found one
		BB_HUMAN_NPC_JUMP_COOLDOWN = 0,		// world.time when we can next jump
		BB_HUMAN_NPC_HARASS_MODE = FALSE,		// TRUE when in hit-and-run mode
		BB_HUMAN_NPC_HARASS_RETREATING = FALSE,// TRUE when in the back-off phase of harass
		BB_HUMAN_NPC_HARASS_COOLDOWN = 0,		// world.time before we can dart in again
	)
	/// Subtrees shared by all human NPC archetypes. Subtypes prepend archetype-specific
	/// subtrees via their own planning_subtrees list.
	planning_subtrees = list(
		// /datum/ai_planning_subtree/pet_planning, - TEMP COMMENT OUT
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/call_for_help,
		/datum/ai_planning_subtree/generic_break_restraints,
		/datum/ai_planning_subtree/use_throwable,
		/datum/ai_planning_subtree/generic_wield,
		/datum/ai_planning_subtree/kick_attack,
		/datum/ai_planning_subtree/generic_resist,
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/flee_target,
		/datum/ai_planning_subtree/tree_climb,
		/datum/ai_planning_subtree/tree_descend,
		/datum/ai_planning_subtree/aggro_find_target,
		/datum/ai_planning_subtree/sprint_burst,
		/datum/ai_planning_subtree/stamina_disengage,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/leap_attack,
		/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc,
		/datum/ai_planning_subtree/find_weapon,
		/datum/ai_planning_subtree/equip_item,
		/datum/ai_planning_subtree/loot,
	)

/datum/ai_controller/human_npc/TryPossessPawn(atom/new_pawn)
	. = ..()
	new_pawn.AddComponent(/datum/component/ai_inventory_manager)
	new_pawn.AddComponent(/datum/component/ranged_evade)
	force_cmode(new_pawn)

/datum/ai_controller/human_npc/SelectBehaviors(delta_time)
	force_cmode(pawn)
	if(!blackboard[BB_BASIC_MOB_CURRENT_TARGET] && !blackboard[BB_TARGET_SEARCH_TURF])
		SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_IDLE)
	return ..()

/datum/ai_controller/human_npc/proc/hear_order(event, mob/living/speaker, atom/subject)
	var/mob/living/living_pawn = pawn
	switch(event)
		if(NPC_BARK_SAW_CASTER, NPC_BARK_SAW_PRIEST, NPC_BARK_SAW_ARCHER)
			var/atom/current_target = blackboard[BB_BASIC_MOB_CURRENT_TARGET]
			if(!ismob(subject) || current_target == subject || (current_target && living_pawn.Adjacent(current_target)))
				return
			var/datum/component/ai_aggro_system/aggro = living_pawn.GetComponent(/datum/component/ai_aggro_system)
			if(!aggro)
				return
			aggro.add_threat_to_mob_capped(subject, AGGRO_THREAT_FOCUS_CALL, AGGRO_THREAT_FOCUS_CALL)
			AI_THINK(living_pawn, "ORDER: focusing [subject] on [speaker]'s call")
		if(NPC_BARK_WEAKPOINT)
			if(speaker == living_pawn || blackboard[BB_BASIC_MOB_CURRENT_TARGET] != subject)
				return
			var/list/own = blackboard[BB_HUMAN_NPC_WEAKPOINT]
			if(length(own) >= 4 && own[3] == subject && world.time < own[2])
				return
			var/list/called = speaker.ai_controller?.blackboard[BB_HUMAN_NPC_WEAKPOINT]
			if(length(called) < 4)
				return
			set_blackboard_key(BB_HUMAN_NPC_WEAKPOINT, called.Copy())
			AI_THINK(living_pawn, "ORDER: aiming [called[1]] on [speaker]'s call")

/datum/ai_controller/human_npc/proc/force_cmode(mob/living/living_pawn)
	if(istype(living_pawn) && !living_pawn.client && !living_pawn.cmode)
		living_pawn.cmode = TRUE

/datum/ai_controller/human_npc/UnpossessPawn(destroy)
	var/mob/living/living_pawn = pawn
	qdel(living_pawn.GetComponent(/datum/component/ai_inventory_manager))
	qdel(living_pawn.GetComponent(/datum/component/ranged_evade))
	stop_sprint("lost the body")
	end_overshoot("lost the body")
	return ..()

/datum/ai_controller/human_npc/on_pawn_attacked(mob/living/source, atom/attacker, damage)
	. = ..()
	if(attacker == source || !isliving(attacker) || get_dist(source, attacker) <= 1)
		return
	blackboard["bb_last_ranged_hit_time"] = world.time
	if(blackboard["bb_last_ranged_attacker"] != attacker)
		set_blackboard_key("bb_last_ranged_attacker", attacker)

/datum/ai_controller/human_npc/can_move()
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/living_pawn = pawn
	if(living_pawn.pulledby)
		return FALSE

/mob/living/carbon/human/proc/upgrade_ai_controller(new_controller_type)
	if(!ispath(new_controller_type, /datum/ai_controller))
		CRASH("upgrade_ai_controller called with non-controller typepath: [new_controller_type]")
	if(HAS_TRAIT(src, TRAIT_AI_DISABLED))
		return
	if(istype(ai_controller, new_controller_type))
		return // already on the right controller
	if(ai_controller)
		QDEL_NULL(ai_controller)
	ai_controller = new_controller_type
	InitializeAIController()

/// Melee-only human NPC. Same as base — the base class is already melee-focused since it
/datum/ai_controller/human_npc/melee

/datum/ai_controller/human_npc/melee/abilities
	planning_subtrees = list(
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/call_for_help,
		/datum/ai_planning_subtree/generic_break_restraints,
		/datum/ai_planning_subtree/use_throwable,
		/datum/ai_planning_subtree/generic_wield,
		/datum/ai_planning_subtree/kick_attack,
		/datum/ai_planning_subtree/generic_resist,
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/flee_target,
		/datum/ai_planning_subtree/tree_climb,
		/datum/ai_planning_subtree/tree_descend,
		/datum/ai_planning_subtree/aggro_find_target,
		/datum/ai_planning_subtree/spell_rotation,
		/datum/ai_planning_subtree/sprint_burst,
		/datum/ai_planning_subtree/stamina_disengage,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/leap_attack,
		/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc,
		/datum/ai_planning_subtree/find_weapon,
		/datum/ai_planning_subtree/equip_item,
		/datum/ai_planning_subtree/loot,
	)

/// Archer human NPC. Adds archer-specific planning subtrees and blackboard keys on top of
/// the base. Uses the same melee subtree as a fallback when out of ammo / in melee range.
/datum/ai_controller/human_npc/archer
	blackboard = list(
		BB_WEAPON_TYPE = /obj/item/rogueweapon,
		BB_ARMOR_CLASS = 2,
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
		BB_PET_TARGETING_DATUM = new /datum/targetting_datum/basic/not_friends(),

		BB_HUMAN_NPC_SWINGS_TAKEN = 0,
		BB_HUMAN_NPC_SWINGS_TARGET = null,
		BB_HUMAN_NPC_ZONE_COMMIT_COUNTER = 0,
		BB_HUMAN_NPC_LAST_ATTACK_ZONE = null,
		BB_HUMAN_NPC_WEAKPOINT = null,
		BB_HUMAN_NPC_JUMP_COOLDOWN = 0,
		BB_HUMAN_NPC_HARASS_MODE = FALSE,
		BB_HUMAN_NPC_HARASS_RETREATING = FALSE,
		BB_HUMAN_NPC_HARASS_COOLDOWN = 0,

		// Archer-specific state — only relevant to mobs that carry a bow
		BB_ARCHER_NPC_BOW = null,
		BB_ARCHER_NPC_QUIVER = null,
		BB_ARCHER_NPC_EQUIPMENT_CACHE_EXPIRY = 0,
		BB_ARCHER_NPC_TARGET_ARROW = null,
		BB_ARCHER_NPC_STASHED_WEAPON = null,
		BB_ARCHER_NPC_NEXT_SHOT = 0,
		BB_ARCHER_NPC_REPOSITION_TURF = null,
		BB_ARCHER_NPC_REPOSITION_UNTIL = 0,
	)
	planning_subtrees = list(
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/call_for_help,
		/datum/ai_planning_subtree/generic_break_restraints,
		/datum/ai_planning_subtree/use_throwable,
		/datum/ai_planning_subtree/generic_wield,
		/datum/ai_planning_subtree/kick_attack,
		/datum/ai_planning_subtree/generic_resist,
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/flee_target,
		/datum/ai_planning_subtree/tree_climb,
		/datum/ai_planning_subtree/tree_descend,
		/datum/ai_planning_subtree/archer_base, // Archer only
		/datum/ai_planning_subtree/retrieve_arrows, // Archer only
		/datum/ai_planning_subtree/ranged_attack_subtree, // Archer only
		/datum/ai_planning_subtree/aggro_find_target,
		/datum/ai_planning_subtree/stamina_disengage,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/leap_attack,
		/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc,
		/datum/ai_planning_subtree/find_weapon,
		/datum/ai_planning_subtree/equip_item,
		/datum/ai_planning_subtree/loot,
	)

/datum/ai_controller/human_npc/caster
	blackboard = list(
		BB_WEAPON_TYPE = /obj/item/rogueweapon,
		BB_ARMOR_CLASS = 2,
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
		BB_PET_TARGETING_DATUM = new /datum/targetting_datum/basic/not_friends(),

		BB_HUMAN_NPC_SWINGS_TAKEN = 0,
		BB_HUMAN_NPC_SWINGS_TARGET = null,
		BB_HUMAN_NPC_ZONE_COMMIT_COUNTER = 0,
		BB_HUMAN_NPC_LAST_ATTACK_ZONE = null,
		BB_HUMAN_NPC_WEAKPOINT = null,
		BB_HUMAN_NPC_JUMP_COOLDOWN = 0,
		BB_HUMAN_NPC_HARASS_MODE = FALSE,
		BB_HUMAN_NPC_HARASS_RETREATING = FALSE,
		BB_HUMAN_NPC_HARASS_COOLDOWN = 0,

		BB_CASTER_NEXT_CAST = 0,
		BB_CASTER_RESERVE = 0.75,
		BB_NPC_WINDED_AT = 0.65,
	)
	planning_subtrees = list(
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/call_for_help,
		/datum/ai_planning_subtree/generic_break_restraints,
		/datum/ai_planning_subtree/generic_wield,
		/datum/ai_planning_subtree/kick_attack,
		/datum/ai_planning_subtree/generic_resist,
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/flee_target,
		/datum/ai_planning_subtree/tree_climb,
		/datum/ai_planning_subtree/aggro_find_target,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/spell_rotation,
		/datum/ai_planning_subtree/stamina_disengage/caster,
		/datum/ai_planning_subtree/spacing/ranged/caster,
		/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc,
	)

/datum/ai_controller/human_npc/caster/melee
	blackboard = list(
		BB_WEAPON_TYPE = /obj/item/rogueweapon,
		BB_ARMOR_CLASS = 2,
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
		BB_PET_TARGETING_DATUM = new /datum/targetting_datum/basic/not_friends(),

		BB_HUMAN_NPC_SWINGS_TAKEN = 0,
		BB_HUMAN_NPC_SWINGS_TARGET = null,
		BB_HUMAN_NPC_ZONE_COMMIT_COUNTER = 0,
		BB_HUMAN_NPC_LAST_ATTACK_ZONE = null,
		BB_HUMAN_NPC_WEAKPOINT = null,
		BB_HUMAN_NPC_JUMP_COOLDOWN = 0,
		BB_HUMAN_NPC_HARASS_MODE = FALSE,
		BB_HUMAN_NPC_HARASS_RETREATING = FALSE,
		BB_HUMAN_NPC_HARASS_COOLDOWN = 0,

		BB_CASTER_NEXT_CAST = 0,
		BB_CASTER_RESERVE = 0.65,
		BB_CASTER_MELEE = TRUE,
	)
	planning_subtrees = list(
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/call_for_help,
		/datum/ai_planning_subtree/generic_break_restraints,
		/datum/ai_planning_subtree/generic_wield,
		/datum/ai_planning_subtree/kick_attack,
		/datum/ai_planning_subtree/generic_resist,
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/flee_target,
		/datum/ai_planning_subtree/tree_climb,
		/datum/ai_planning_subtree/aggro_find_target,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/spell_rotation,
		/datum/ai_planning_subtree/sprint_burst,
		/datum/ai_planning_subtree/stamina_disengage,
		/datum/ai_planning_subtree/leap_attack,
		/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc,
		/datum/ai_planning_subtree/find_weapon,
		/datum/ai_planning_subtree/equip_item,
	)

/datum/ai_controller/human_npc/bomber
	planning_subtrees = list(
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/call_for_help,
		/datum/ai_planning_subtree/generic_break_restraints,
		/datum/ai_planning_subtree/use_throwable,
		/datum/ai_planning_subtree/generic_wield,
		/datum/ai_planning_subtree/kick_attack,
		/datum/ai_planning_subtree/generic_resist,
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/flee_target,
		/datum/ai_planning_subtree/tree_climb,
		/datum/ai_planning_subtree/aggro_find_target,
		/datum/ai_planning_subtree/stamina_disengage,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/spacing/ranged/thrower,
		/datum/ai_planning_subtree/leap_attack,
		/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc,
		/datum/ai_planning_subtree/find_weapon,
		/datum/ai_planning_subtree/equip_item,
		/datum/ai_planning_subtree/loot,
	)

/datum/ai_controller/human_npc/bomber/caster
	planning_subtrees = list(
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/call_for_help,
		/datum/ai_planning_subtree/generic_break_restraints,
		/datum/ai_planning_subtree/use_throwable,
		/datum/ai_planning_subtree/generic_wield,
		/datum/ai_planning_subtree/kick_attack,
		/datum/ai_planning_subtree/generic_resist,
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/flee_target,
		/datum/ai_planning_subtree/tree_climb,
		/datum/ai_planning_subtree/aggro_find_target,
		/datum/ai_planning_subtree/stamina_disengage,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/spell_rotation,
		/datum/ai_planning_subtree/spacing/ranged/thrower,
		/datum/ai_planning_subtree/leap_attack,
		/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc,
		/datum/ai_planning_subtree/find_weapon,
		/datum/ai_planning_subtree/equip_item,
		/datum/ai_planning_subtree/loot,
	)

/datum/ai_controller/human_npc/target_dummy
	planning_subtrees = list(
		/datum/ai_planning_subtree/generic_stand,
		/datum/ai_planning_subtree/aggro_find_target,
	)


/proc/npc_technique_cd(mob/living/user, base_cd)
	if(HAS_TRAIT(user, TRAIT_CONJURED_SUMMON))
		return base_cd / 1.5
	return base_cd

/proc/npc_spend_input(mob/living/pawn, cost)
	var/datum/ai_controller/controller = pawn?.ai_controller
	if(!controller || pawn.client)
		return
	if(isnull(cost))
		cost = pawn.npc_reaction_time()
	var/free_at = max(controller.blackboard[BB_NPC_INPUT_FREE_AT] || 0, world.time + cost)
	controller.set_blackboard_key(BB_NPC_INPUT_FREE_AT, free_at)
	pawn.next_click = max(pawn.next_click, free_at)

/proc/npc_click_locked(mob/living/pawn)
	return !!pawn.has_status_effect(/datum/status_effect/debuff/clickcd)

/proc/npc_attack_intents(mob/living/pawn)
	. = list()
	for(var/datum/intent/intent as anything in pawn.possible_a_intents)
		if(istype(intent, /datum/intent/unarmed/help) || istype(intent, /datum/intent/unarmed/shove) || istype(intent, /datum/intent/unarmed/grab))
			continue
		. += intent

/proc/npc_select_intent(mob/living/pawn, datum/intent/intent)
	if(!intent || pawn.a_intent == intent)
		return FALSE
	var/index = pawn.possible_a_intents.Find(intent)
	if(!index)
		return FALSE
	pawn.rog_intent_change(index)
	npc_spend_input(pawn)
	return TRUE

// Make it so that every other human NPC in view attacking the same target inherits the cooldown, so that they cannot be chained.
/proc/propagate_technique_cd(mob/living/user, atom/target, bb_key, cd_end, specialcd_duration = 0)
	if(!target)
		return
	for(var/mob/living/carbon/human/ally in view(5, user))
		if(ally == user || ally.client || ally.stat == DEAD)
			continue
		var/datum/ai_controller/AC = ally.ai_controller
		if(!istype(AC, /datum/ai_controller/human_npc))
			continue
		if(AC.blackboard[BB_BASIC_MOB_CURRENT_TARGET] != target)
			continue
		if(bb_key)
			AC.set_blackboard_key(bb_key, max(AC.blackboard[bb_key] || 0, cd_end))
		if(specialcd_duration)
			ally.apply_status_effect(/datum/status_effect/debuff/specialcd, specialcd_duration)
