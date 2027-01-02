#define HUMAN_NPC_WEAKPOINT_SCAN_CHANCE			15
#define HUMAN_NPC_WEAKPOINT_CACHE_DURATION		(6 SECONDS)
#define HUMAN_NPC_SUBZONE_WEAKPOINT_SKILL		SKILL_LEVEL_EXPERT
#define HUMAN_NPC_ZONE_SWITCH_THRESHOLD_BASE			9
#define HUMAN_NPC_ZONE_SWITCH_THRESHOLD_JOURNEYMAN	12
#define HUMAN_NPC_ZONE_SWITCH_THRESHOLD_EXPERT		15
#define HUMAN_NPC_ZONE_SWITCH_THRESHOLD_MASTER		18

#define HUMAN_NPC_WEAPON_SPECIAL_CHANCE			15
#define HUMAN_NPC_SPECIAL_EVAL_INTERVAL			(5 SECONDS)
#define HUMAN_NPC_SPECIAL_CD_PENALTY			1.5

#define HUMAN_NPC_INTENT_SWITCH_CHANCE			25

#define HUMAN_NPC_ATTACK_INTENT_SWINGS_MIN		4
#define HUMAN_NPC_ATTACK_INTENT_SWINGS_MAX		8
#define HUMAN_NPC_ATTACK_INTENT_REEVAL_CHANCE	50
#define HUMAN_NPC_PRIMARY_INTENT_WEIGHT			20
#define HUMAN_NPC_OTHER_INTENT_WEIGHT			10
#define HUMAN_NPC_INTENT_ARMOR_BLOCKED_MULT		0.15

#define HUMAN_NPC_RMB_ATTEMPT_CHANCE			25

#define HUMAN_NPC_FEINT_COOLDOWN				(30 SECONDS)
#define HUMAN_NPC_FEINT_RECOVERY_MULT		1.6

#define HUMAN_NPC_CLICK_RECOVERY_JITTER_MIN	0.15
#define HUMAN_NPC_CLICK_RECOVERY_JITTER_MAX	0.3


//Note alot of this is just adapted from old code so its probably not the best

/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc
	melee_attack_behavior = /datum/ai_behavior/basic_melee_attack/human_npc
	end_planning = TRUE

/datum/ai_planning_subtree/basic_melee_attack_subtree/human_npc/SelectBehaviors(datum/ai_controller/controller, delta_time)
	if(controller.blackboard[BB_THROW_WINDUP_UNTIL])
		return SUBTREE_RETURN_FINISH_PLANNING
	var/mob/living/carbon/human/pawn = controller.pawn
	if(istype(pawn))
		// If we're disarmed and a weapon is reachable nearby, skip melee planning so find_weapon
		// can run (it's the next subtree). Otherwise we'd just punch the target empty-handed forever.
		if(!ai_npc_has_weapon(pawn) && !HAS_TRAIT(pawn, TRAIT_WEAPONLESS))
			for(var/obj/item/rogueweapon/nearby_weapon in view(7, pawn))
				if(!isturf(nearby_weapon.loc) || !ai_is_melee_weapon(nearby_weapon) || ai_ignores_ground_weapon(nearby_weapon, pawn))
					continue
				return
	return ..()

/datum/ai_behavior/basic_melee_attack/human_npc
	action_cooldown = 0.2 SECONDS
	behavior_flags = AI_BEHAVIOR_REQUIRE_MOVEMENT | AI_BEHAVIOR_REQUIRE_REACH | AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION

/datum/ai_behavior/basic_melee_attack/human_npc/setup(datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/pawn = controller.pawn
	var/atom/target = controller.blackboard[target_key]

	if(pawn.incapacitated())
		return FALSE

	var/obj/item/held_item = pawn.get_active_held_item()
	if(istype(held_item, /obj/item/rogueweapon/shield))
		var/obj/item/offhand = pawn.get_inactive_held_item()
		if(isweapon(offhand) && !istype(offhand, /obj/item/rogueweapon/shield))
			pawn.swap_hand()
			npc_spend_input(pawn)
		else if(!offhand && _draw_stowed(pawn, active = FALSE))
			pawn.swap_hand()
	else if(istype(held_item, /obj/item/gun))
		_restore_stashed_weapon(controller, pawn, draw_sidearm = TRUE)
	else if(held_item?.flags_ai_inventory & AI_ITEM_THROWING)
		if(!controller.blackboard[BB_HELD_CONSUMABLE])
			_rearm(controller, pawn)
	else if(!isweapon(held_item))
		pawn.swap_hand()
		if(isweapon(pawn.get_active_held_item()))
			npc_spend_input(pawn)
		if(pawn.belt)
			for(var/slot in list(SLOT_BELT_R, SLOT_BELT_L))
				if(!pawn.get_item_by_slot(slot) && pawn.equip_to_slot_if_possible(held_item, slot, disable_warning = TRUE, bypass_equip_delay_self = TRUE))
					break

	var/list/possible_intents = npc_attack_intents(pawn)
	if(length(possible_intents))
		if(!(pawn.a_intent in possible_intents) || controller.blackboard[BB_HUMAN_NPC_SWINGS_TARGET] != target)
			npc_select_intent(pawn, _pick_attack_intent(pawn, target, possible_intents))
			controller.set_blackboard_key(BB_HUMAN_NPC_ATTACK_INTENT_SWINGS_LEFT, rand(HUMAN_NPC_ATTACK_INTENT_SWINGS_MIN, HUMAN_NPC_ATTACK_INTENT_SWINGS_MAX))
		pawn.used_intent = pawn.a_intent

	if(prob(HUMAN_NPC_WEAKPOINT_SCAN_CHANCE) && isliving(target))
		_scan_for_weakpoint(controller, pawn, target)

/datum/ai_behavior/basic_melee_attack/human_npc/perform(delta_time, datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	var/mob/living/carbon/human/pawn = controller.pawn
	var/atom/target = controller.blackboard[target_key]
	var/datum/targetting_datum/td = controller.blackboard[targetting_datum_key]

	if(pawn.incapacitated())
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/obj/item/held_weapon = pawn.get_active_held_item()
	if(!controller.blackboard[BB_HELD_CONSUMABLE] && !HAS_TRAIT(pawn, TRAIT_CHUNKYFINGERS) && !ai_npc_fights_unarmed(pawn) && !istype(held_weapon, /obj/item/gun) && (!isweapon(held_weapon) || (held_weapon.flags_ai_inventory & AI_ITEM_THROWING)))
		_rearm(controller, pawn)
	else if(!held_weapon && ai_npc_draws_unarmed_weapons(pawn))
		_draw_stowed(pawn, skill = /datum/skill/combat/unarmed)
	else if(!controller.blackboard[BB_HELD_CONSUMABLE])
		var/datum/component/ai_inventory_manager/inv = controller.get_inventory()
		if(inv?.reclaim_offhand())
			npc_spend_input(pawn)

	if(!td.can_attack(pawn, target))
		AI_THINK(pawn, "ATTACK: can't attack [target] - td rejected")
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if(ismob(target) && target:stat == DEAD)
		AI_THINK(pawn, "ATTACK: target [target] is dead")
		SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_TARGET_DOWN, target)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/hiding_target = td.find_hidden_mobs(pawn, target)
	controller.set_blackboard_key(hiding_location_key, hiding_target)

	pawn.face_atom(target)
	var/swing_ready = _swing_ready(pawn)
	_choose_attack_zone(controller, pawn, target, swing_ready)

	if(!pawn.CanReach(target, pawn.get_active_held_item()))
		AI_THINK(pawn, "ATTACK: can't reach [target]")
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(pawn.npc_uses_tactics())
		// Don't open with a special — need a few normal swings first
		var/attacks_done = controller.blackboard[BB_HUMAN_NPC_SWINGS_TAKEN]
		if(attacks_done >= 2 && _try_weapon_special(controller))
			return AI_BEHAVIOR_DELAY

	if(swing_ready)
		_update_attack_intent(controller, pawn, target)
		_update_combat_intent(controller, pawn, target)
	var/list/modifiers = list()
	if(pawn.npc_uses_tactics() && pawn.npc_tactic_prob(HUMAN_NPC_RMB_ATTEMPT_CHANCE))
		#ifdef NPC_THINK_DEBUG
		AI_THINK(pawn, "RMB: intent=[pawn.rmb_intent?.type] stam=[pawn.stamina]/[pawn.max_stamina]")
		#endif
		var/feint_ready = world.time >= (controller.blackboard[BB_HUMAN_NPC_FEINT_COOLDOWN] || 0)
		var/technique_ready = world.time >= (controller.blackboard[BB_HUMAN_NPC_TECHNIQUE_CD] || 0)
		if(feint_ready && technique_ready && !pawn.is_carried() && pawn.stamina < pawn.max_stamina * 0.7 && istype(pawn.rmb_intent, /datum/rmb_intent/feint))
			AI_THINK(pawn, "FEINT: attempting feint on [target]!")
			modifiers = list(RIGHT_CLICK = TRUE)
			var/feint_cd = npc_technique_cd(pawn, HUMAN_NPC_FEINT_COOLDOWN)
			controller.set_blackboard_key(BB_HUMAN_NPC_FEINT_COOLDOWN, world.time + feint_cd)
			controller.set_blackboard_key(BB_HUMAN_NPC_TECHNIQUE_CD, world.time + 3 SECONDS)
			propagate_technique_cd(pawn, target, BB_HUMAN_NPC_FEINT_COOLDOWN, world.time + feint_cd)
		#ifdef NPC_THINK_DEBUG
		else if(istype(pawn.rmb_intent, /datum/rmb_intent/feint) && !feint_ready)
			AI_THINK(pawn, "FEINT: on cooldown ([controller.blackboard[BB_HUMAN_NPC_FEINT_COOLDOWN] - world.time]ds remaining)")
		else if(istype(pawn.rmb_intent, /datum/rmb_intent/feint))
			AI_THINK(pawn, "FEINT: too exhausted ([pawn.stamina] >= [pawn.max_stamina * 0.7])")
		#endif

	var/atom/swing_at = resolve_swing_target(controller, pawn, target, target_key, hiding_target)
	if(!swing_at)
		return AI_BEHAVIOR_DELAY

	if(HAS_TRAIT(pawn, TRAIT_DEADITE) && isliving(swing_at) && pawn.Adjacent(swing_at) && pawn.next_move <= world.time && !pawn.incapacitated() && pawn.do_deadite_attack(swing_at))
		return AI_BEHAVIOR_DELAY

	controller.ai_interact(swing_at, TRUE, TRUE, modifiers)
	if(swing_ready)
		SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, _swing_bark(target), target)

	if(pawn.next_click < world.time)
		var/recovery_mult = modifiers[RIGHT_CLICK] ? HUMAN_NPC_FEINT_RECOVERY_MULT : 1.0
		var/jitter = 1 + rand(HUMAN_NPC_CLICK_RECOVERY_JITTER_MIN, HUMAN_NPC_CLICK_RECOVERY_JITTER_MAX)
		pawn.next_click = world.time + (pawn.used_intent?.clickcd * recovery_mult * jitter)
		SEND_SIGNAL(pawn, COMSIG_MOB_BREAK_SNEAK)

	var/scan_chance = HUMAN_NPC_WEAKPOINT_SCAN_CHANCE + (pawn.get_wskill(pawn.get_active_held_item()) * 5)
	if(prob(scan_chance) && isliving(target))
		_scan_for_weakpoint(controller, pawn, target)

	if(sidesteps_after && !pawn.mind?.has_antag_datum(/datum/antagonist/zombie) && prob(sidestep_chance))
		pawn.combat_sidestep(target, sidestep_offsets, sidestep_seeks_flank)
	return AI_BEHAVIOR_DELAY

/datum/ai_behavior/basic_melee_attack/human_npc/finish_action(datum/ai_controller/controller, succeeded, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	var/mob/living/carbon/human/pawn = controller.pawn
	SEND_SIGNAL(pawn, COMSIG_COMBAT_TARGET_SET, FALSE)

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_swing_bark(mob/living/target)
	if(!isliving(target))
		return NPC_BARK_TAUNT
	if(target.stat != CONSCIOUS)
		return NPC_BARK_TARGET_DOWN
	if(!(target.mobility_flags & MOBILITY_STAND) || target.has_status_effect(/datum/status_effect/debuff/exposed) || target.has_status_effect(/datum/status_effect/debuff/vulnerable))
		return NPC_BARK_TARGET_STAGGERED
	if(target.get_bleed_rate() >= NPC_BARK_BLEEDING_RATE)
		return NPC_BARK_WOUNDED_TARGET
	return NPC_BARK_TAUNT

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_swing_ready(mob/living/carbon/human/pawn)
	var/swing_at = world.time + pawn.npc_reaction_time()
	return swing_at > pawn.next_click && swing_at >= pawn.next_move

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_rearm(datum/ai_controller/controller, mob/living/carbon/human/pawn)
	var/obj/item/held = pawn.get_active_held_item()
	if(held?.flags_ai_inventory & AI_ITEM_THROWING)
		var/datum/component/ai_inventory_manager/inv = controller.get_inventory()
		if(inv?.stow_item(held))
			npc_spend_input(pawn)
		held = pawn.get_active_held_item()
	if((!held || (held.flags_ai_inventory & AI_ITEM_THROWING)) && ai_is_melee_weapon(pawn.get_inactive_held_item()))
		pawn.swap_hand()
		npc_spend_input(pawn)
		return
	if(held)
		return
	if(_draw_stowed(pawn))
		return
	for(var/obj/item/rogueweapon/candidate in range(1, pawn))
		if(!isturf(candidate.loc) || !ai_is_melee_weapon(candidate) || ai_ignores_ground_weapon(candidate, pawn))
			continue
		if(_draw_into_hand(pawn, candidate, active = TRUE))
			return

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_draw_stowed(mob/living/carbon/human/pawn, active = TRUE, skill)
	var/obj/item/stowed = ai_find_stowed_weapon(pawn, skill)
	if(!stowed)
		return FALSE
	var/datum/component/holster/holster = isitem(stowed.loc) ? stowed.loc.GetComponent(/datum/component/holster) : null
	if(!ai_draw_stowed_weapon(pawn, stowed, active))
		return FALSE
	npc_spend_input(pawn, pawn.npc_reaction_time() + (holster ? holster.sheathe_time : 0))
	return TRUE

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_update_attack_intent(datum/ai_controller/controller, mob/living/carbon/human/pawn, atom/target)
	var/swings_left = controller.blackboard[BB_HUMAN_NPC_ATTACK_INTENT_SWINGS_LEFT]
	if(swings_left > 0)
		controller.set_blackboard_key(BB_HUMAN_NPC_ATTACK_INTENT_SWINGS_LEFT, swings_left - 1)
		return
	controller.set_blackboard_key(BB_HUMAN_NPC_ATTACK_INTENT_SWINGS_LEFT, rand(HUMAN_NPC_ATTACK_INTENT_SWINGS_MIN, HUMAN_NPC_ATTACK_INTENT_SWINGS_MAX))
	if(!pawn.npc_tactic_prob(HUMAN_NPC_ATTACK_INTENT_REEVAL_CHANCE))
		return
	var/list/possible_intents = npc_attack_intents(pawn)
	if(length(possible_intents) < 2)
		return
	var/datum/intent/old_intent = pawn.a_intent
	if(!npc_select_intent(pawn, _pick_attack_intent(pawn, target, possible_intents)))
		return
	AI_THINK(pawn, "INTENT: switched attack intent to [pawn.a_intent]")
	var/obj/item/clothing/beaten_armor = _armor_switched_around(pawn, target, old_intent)
	if(beaten_armor)
		SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_ARMOR_READ, target, pawn.a_intent.blade_class, beaten_armor)

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_armor_switched_around(mob/living/carbon/human/pawn, atom/target, datum/intent/old_intent)
	if(!ishuman(target) || !old_intent)
		return null
	var/zone = pawn.zone_selected || BODY_ZONE_CHEST
	if(!_intent_armor_blocked(old_intent, target, zone) || _intent_armor_blocked(pawn.a_intent, target, zone))
		return null
	var/mob/living/carbon/human/human_target = target
	return human_target.get_best_worn_armor(zone, old_intent.item_d_type)

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_pick_attack_intent(mob/living/carbon/human/pawn, atom/target, list/possible_intents)
	var/reads_armor = ishuman(target) && pawn.npc_uses_tactics() && pawn.get_wskill(pawn.get_active_held_item()) >= SKILL_LEVEL_NOVICE
	var/zone = pawn.zone_selected || BODY_ZONE_CHEST
	var/list/weighted = list()
	for(var/datum/intent/intent as anything in possible_intents)
		var/weight = (intent == possible_intents[1]) ? HUMAN_NPC_PRIMARY_INTENT_WEIGHT : HUMAN_NPC_OTHER_INTENT_WEIGHT
		weight *= max(intent.damfactor, 0.1)
		if(reads_armor && _intent_armor_blocked(intent, target, zone))
			weight *= HUMAN_NPC_INTENT_ARMOR_BLOCKED_MULT
		weighted[intent] = max(1, round(weight))
	return pickweight(weighted)

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_intent_armor_blocked(datum/intent/intent, mob/living/carbon/human/target, zone)
	var/d_type = intent.item_d_type
	var/obj/item/clothing/worn = target.get_best_worn_armor(zone, d_type)
	if(!worn)
		return FALSE
	var/tier = worn.armor.getRating(d_type)
	if(tier <= 0)
		return FALSE
	if(d_type in ARMOR_DR_TYPES)
		return TRUE
	return intent.penfactor < tier

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_update_combat_intent(datum/ai_controller/controller, mob/living/carbon/human/pawn, mob/living/target)
	var/attacks_left = controller.blackboard[BB_HUMAN_NPC_CURRENT_INTENT_ATTACKS_LEFT]

	if(attacks_left > 0)
		controller.set_blackboard_key(BB_HUMAN_NPC_CURRENT_INTENT_ATTACKS_LEFT, attacks_left - 1)
		return

	if(!pawn.npc_tactic_prob(HUMAN_NPC_INTENT_SWITCH_CHANCE))
		return

	var/skill_level = pawn.get_wskill(pawn.get_active_held_item())

	var/list/weighted = list()
	for(var/intent_type in pawn.possible_rmb_intents)
		if(ispath(intent_type, /datum/rmb_intent/feint))
			weighted[intent_type] = 15
		else if(ispath(intent_type, /datum/rmb_intent/strong))
			weighted[intent_type] = 30
		else if(ispath(intent_type, /datum/rmb_intent/swift))
			weighted[intent_type] = 15
		else if(ispath(intent_type, /datum/rmb_intent/aimed))
			weighted[intent_type] = 5
		else if(ispath(intent_type, /datum/rmb_intent/riposte))
			weighted[intent_type] = 0

	if(!length(weighted))
		return

	if(skill_level >= SKILL_LEVEL_EXPERT)
		if(/datum/rmb_intent/aimed in weighted)
			weighted[/datum/rmb_intent/aimed] += 20
		if(/datum/rmb_intent/swift in weighted)
			weighted[/datum/rmb_intent/swift] += 10
		if(/datum/rmb_intent/riposte in weighted)
			weighted[/datum/rmb_intent/riposte] += 10
	else if(skill_level >= SKILL_LEVEL_JOURNEYMAN)
		if(/datum/rmb_intent/aimed in weighted)
			weighted[/datum/rmb_intent/aimed] += 10
		if(/datum/rmb_intent/strong in weighted)
			weighted[/datum/rmb_intent/strong] += 10
		if(/datum/rmb_intent/riposte in weighted)
			weighted[/datum/rmb_intent/riposte] += 5

	if(isliving(target))
		var/mob/living/carbon/human/htarget = target
		if(istype(htarget?.rmb_intent, /datum/rmb_intent/riposte) || istype(htarget?.rmb_intent, /datum/rmb_intent/guard))
			if(/datum/rmb_intent/feint in weighted)
				weighted[/datum/rmb_intent/feint] += 30

	for(var/intent_type in weighted)
		if(!weighted[intent_type])
			weighted -= intent_type

	var/chosen_type = pickweight(weighted)
	if(chosen_type)
		pawn.swap_rmb_intent(type = chosen_type)
		AI_THINK(pawn, "INTENT: picked [chosen_type]")

	controller.set_blackboard_key(BB_HUMAN_NPC_CURRENT_INTENT_ATTACKS_LEFT, rand(3, 6))


/datum/ai_behavior/basic_melee_attack/human_npc/proc/_choose_attack_zone(datum/ai_controller/controller, mob/living/carbon/human/pawn, mob/living/target, swing_ready = TRUE)
	// Every path below is one swing, and the special opener doesn't care which zone we picked,
	// so account for it once here instead of in each branch. Zeroing on a target change is what
	// keeps "don't open with a special" meaning per fight rather than per mob lifetime.
	if(controller.blackboard[BB_HUMAN_NPC_SWINGS_TARGET] != target)
		controller.set_blackboard_key(BB_HUMAN_NPC_SWINGS_TARGET, target)
		controller.set_blackboard_key(BB_HUMAN_NPC_SWINGS_TAKEN, 0)
		controller.set_blackboard_key(BB_HUMAN_NPC_ZONE_COMMIT_COUNTER, 0)
	if(swing_ready)
		controller.set_blackboard_key(BB_HUMAN_NPC_SWINGS_TAKEN, controller.blackboard[BB_HUMAN_NPC_SWINGS_TAKEN] + 1)

	var/forced_zone = controller.blackboard[BB_FORCED_ATTACK_ZONE]
	if(forced_zone)
		var/forced_aim = _zone_to_aimheight(forced_zone)
		if(forced_aim)
			pawn.aimheight_change(forced_aim)
		pawn.zone_selected = forced_zone
		return
	var/list/wp = controller.blackboard[BB_HUMAN_NPC_WEAKPOINT]
	if(_weakpoint_lock_valid(controller, target))
		// Reuse the aimheight resolved at scan time. Re-deriving it per swing re-rolls the
		// zone every attack, which is the whole reason a cached weakpoint looked like noise.
		pawn.aimheight_change(wp[4])
		AI_THINK(pawn, "ZONE: hitting cached weakpoint [wp[1]] (aim [wp[4]])")
		return

	if(!swing_ready)
		return

	var/skill_level = pawn.get_wskill(pawn.get_active_held_item())
	var/switch_threshold = HUMAN_NPC_ZONE_SWITCH_THRESHOLD_BASE
	if(skill_level >= SKILL_LEVEL_MASTER)
		switch_threshold = HUMAN_NPC_ZONE_SWITCH_THRESHOLD_MASTER
	else if(skill_level >= SKILL_LEVEL_EXPERT)
		switch_threshold = HUMAN_NPC_ZONE_SWITCH_THRESHOLD_EXPERT
	else if(skill_level >= SKILL_LEVEL_JOURNEYMAN)
		switch_threshold = HUMAN_NPC_ZONE_SWITCH_THRESHOLD_JOURNEYMAN

	var/counter = controller.blackboard[BB_HUMAN_NPC_ZONE_COMMIT_COUNTER]
	if(counter < switch_threshold)
		controller.set_blackboard_key(BB_HUMAN_NPC_ZONE_COMMIT_COUNTER, counter + 1)
		AI_THINK(pawn, "ZONE: committing to current zone ([counter+1]/[switch_threshold], skill [skill_level])")
		return

	controller.set_blackboard_key(BB_HUMAN_NPC_ZONE_COMMIT_COUNTER, 0)
	controller.clear_blackboard_key(BB_HUMAN_NPC_WEAKPOINT)
	AI_THINK(pawn, "ZONE: switching up! (skill [skill_level], threshold was [switch_threshold])")

	if(pawn.mind?.has_antag_datum(/datum/antagonist/zombie))
		pawn.aimheight_change(pawn.deadite_get_aimheight(target))
		return
	if(!(pawn.mobility_flags & MOBILITY_STAND))
		pawn.aimheight_change(rand(1, 4))
		return
	if(HAS_TRAIT(target, TRAIT_BLOODLOSS_IMMUNE))
		pawn.aimheight_change(rand(12, 19))
		return

	if(skill_level >= SKILL_LEVEL_APPRENTICE && isliving(target))
		_scan_for_weakpoint(controller, pawn, target)
		wp = controller.blackboard[BB_HUMAN_NPC_WEAKPOINT]
		if(length(wp) >= 4)
			pawn.aimheight_change(wp[4])
			AI_THINK(pawn, "ZONE: re-scan found weakpoint [wp[1]] (aim [wp[4]])")
			return
		AI_THINK(pawn, "ZONE: re-scan found nothing, going random")

	var/new_aim
	if(skill_level >= SKILL_LEVEL_JOURNEYMAN)
		new_aim = pick(50;rand(9, 11), 25;rand(5, 8), 25;rand(12, 19))
		AI_THINK(pawn, "ZONE: skilled random pick -> aim [new_aim] (chest-favored)")
	else
		new_aim = pick(rand(5, 8), rand(9, 11), rand(12, 19))
		AI_THINK(pawn, "ZONE: random pick -> aim [new_aim]")
	pawn.aimheight_change(new_aim)

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_try_weapon_special(datum/ai_controller/controller)
	var/mob/living/carbon/human/pawn = controller.pawn

	if(pawn.has_status_effect(/datum/status_effect/debuff/specialcd))
		return FALSE

	var/next_technique = controller.blackboard[BB_HUMAN_NPC_TECHNIQUE_CD]
	if(next_technique && world.time < next_technique)
		return FALSE

	var/obj/item/rogueweapon/held_weapon = pawn.get_active_held_item()
	if(!istype(held_weapon) || !held_weapon.special)
		return FALSE

	var/datum/special_intent/special = held_weapon.get_special()
	if(special.stamcost)
		var/cost = (special.stamcost < 1) ? (pawn.max_stamina * special.stamcost) : special.stamcost
		if(pawn.stamina + cost > pawn.max_stamina)
			return FALSE

	var/atom/target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!target)
		return FALSE

	// Certain special will judge its own usage conditions on the battlefield, others just guarantee a fire
	var/use_chance = special.npc_use_chance(pawn, target)
	if(isnull(use_chance))
		use_chance = HUMAN_NPC_WEAPON_SPECIAL_CHANCE
	if(use_chance <= 0)
		return FALSE
	if(use_chance < 100)
		var/next_eval = controller.blackboard[BB_HUMAN_NPC_SPECIAL_EVAL_AT]
		if(next_eval && world.time < next_eval)
			return FALSE
		if(!pawn.npc_tactic_prob(use_chance))
			controller.set_blackboard_key(BB_HUMAN_NPC_SPECIAL_EVAL_AT, world.time + HUMAN_NPC_SPECIAL_EVAL_INTERVAL)
			return FALSE
		AI_THINK(pawn, "SPECIAL: rolled [use_chance]% and passed")
	else
		AI_THINK(pawn, "SPECIAL: conditions met, firing [special.name] immediately")

	if(!special.check_reqs(pawn, held_weapon))
		return FALSE
	if(!special.apply_cost(pawn))
		return FALSE
	SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_SPECIAL, target)
	special.deploy(pawn, held_weapon, target)
	controller.set_blackboard_key(BB_HUMAN_NPC_TECHNIQUE_CD, world.time + 3 SECONDS)
	// AI penalty: re-stamp the special cooldown longer than the player baseline so NPCs
	// can't chain specials as tightly as a human player could. Override replaces the
	// debuff applied inside deploy() with our extended version. Conjured summons keep
	// the player-baseline cooldown via npc_technique_cd.
	var/special_cd = npc_technique_cd(pawn, special.cooldown * HUMAN_NPC_SPECIAL_CD_PENALTY)
	special.apply_cooldown(special_cd, override = TRUE)
	propagate_technique_cd(pawn, target, specialcd_duration = special_cd)
	// Recovery: block the next swing for longer than a normal attack so specials don't chain
	if(pawn.next_click < world.time + pawn.used_intent?.clickcd * 1.8)
		pawn.next_click = world.time + (pawn.used_intent?.clickcd * 1.8)
	return TRUE

GLOBAL_LIST_INIT(npc_weakpoint_subzones, list(
	BODY_ZONE_HEAD = list(BODY_ZONE_HEAD, BODY_ZONE_PRECISE_NECK),
	BODY_ZONE_CHEST = list(BODY_ZONE_CHEST, BODY_ZONE_PRECISE_STOMACH, BODY_ZONE_PRECISE_GROIN),
	BODY_ZONE_L_ARM = list(BODY_ZONE_L_ARM, BODY_ZONE_PRECISE_L_HAND),
	BODY_ZONE_R_ARM = list(BODY_ZONE_R_ARM, BODY_ZONE_PRECISE_R_HAND),
	BODY_ZONE_L_LEG = list(BODY_ZONE_L_LEG, BODY_ZONE_PRECISE_L_FOOT),
	BODY_ZONE_R_LEG = list(BODY_ZONE_R_LEG, BODY_ZONE_PRECISE_R_FOOT),
))

GLOBAL_LIST_INIT(npc_weakpoint_zone_weights, list(
	BODY_ZONE_PRECISE_NECK = 10, // We really don't want the mass decap incident of 2026
	BODY_ZONE_HEAD = 25,
	BODY_ZONE_CHEST = 25,
	BODY_ZONE_PRECISE_STOMACH = 20,
	BODY_ZONE_PRECISE_GROIN = 15,
	BODY_ZONE_L_ARM = 15,
	BODY_ZONE_R_ARM = 15,
	BODY_ZONE_L_LEG = 15,
	BODY_ZONE_R_LEG = 15,
	BODY_ZONE_PRECISE_L_HAND = 15,
	BODY_ZONE_PRECISE_R_HAND = 15,
	BODY_ZONE_PRECISE_L_FOOT = 15,
	BODY_ZONE_PRECISE_R_FOOT = 15,
))

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_pick_weighted_zone(list/zones)
	if(!length(zones))
		return null
	var/list/weighted = list()
	for(var/zone in zones)
		weighted[zone] = GLOB.npc_weakpoint_zone_weights[zone] || 10
	return pickweight(weighted)


/datum/ai_behavior/basic_melee_attack/human_npc/proc/_weakpoint_lock_valid(datum/ai_controller/controller, mob/living/target)
	var/list/wp = controller.blackboard[BB_HUMAN_NPC_WEAKPOINT]
	if(length(wp) < 4)
		return FALSE
	if(world.time >= wp[2] || wp[3] != target)
		return FALSE
	if(iscarbon(target))
		var/mob/living/carbon/carbon_target = target
		if(!carbon_target.get_bodypart(check_zone(wp[1])))
			return FALSE
	return TRUE

/datum/ai_behavior/basic_melee_attack/human_npc/proc/_scan_for_weakpoint(datum/ai_controller/controller, mob/living/carbon/human/pawn, mob/living/target)
	if(!istype(target, /mob/living/carbon/human))
		return
	if(_weakpoint_lock_valid(controller, target))
		return
	var/mob/living/carbon/human/htarget = target

	var/bclass = null
	var/intent_reach = 1
	var/skill_level = SKILL_LEVEL_NONE
	if(pawn.used_intent)
		bclass = pawn.used_intent.blade_class
		intent_reach = pawn.used_intent.reach || 1
		skill_level = pawn.get_wskill(pawn.get_active_held_item())
	var/armor_rating = bclass ? bclass_to_armor_rating(bclass) : "blunt"

	var/list/wounded	= list()
	var/list/exposed	= list()
	var/list/soft		= list()
	var/reads_subzones = skill_level >= HUMAN_NPC_SUBZONE_WEAKPOINT_SKILL

	for(var/obj/item/bodypart/part in htarget.bodyparts)
		if(!part)
			continue

		var/wound_visible = (part.brute_dam > 40 || part.burn_dam > 40)
		if(!wound_visible && skill_level >= SKILL_LEVEL_JOURNEYMAN && pawn.STAPER >= 10)
			wound_visible = (part.brute_dam > 20 || part.burn_dam > 20)

		var/list/scan_zones = reads_subzones ? (GLOB.npc_weakpoint_subzones[part.body_zone] || list(part.body_zone)) : list(part.body_zone)
		for(var/zone in scan_zones)
			if(wound_visible)
				wounded += zone

			var/obj/item/clothing/worn = htarget.get_best_worn_armor(zone, armor_rating)
			if(!worn)
				exposed += zone
				continue

			// Basic+ fighters read armor and seek soft coverage for their damage type
			if(skill_level >= SKILL_LEVEL_NOVICE)
				var/rating = worn.armor.getRating(armor_rating)
				if(rating < 25)
					soft += zone

	var/chosen = null
	if(length(wounded))
		chosen = _pick_weighted_zone(wounded)
	else if(length(exposed))
		chosen = _pick_weighted_zone(exposed)
	else if(length(soft))
		chosen = _pick_weighted_zone(soft)
	else if(skill_level >= SKILL_LEVEL_EXPERT)
		var/lowest_rating = INFINITY
		var/lowest_zone = null
		for(var/obj/item/bodypart/part in htarget.bodyparts)
			if(!part)
				continue
			for(var/zone in (GLOB.npc_weakpoint_subzones[part.body_zone] || list(part.body_zone)))
				var/obj/item/clothing/fallback_armor = htarget.get_best_worn_armor(zone, armor_rating)
				if(!fallback_armor)
					continue
				var/rating = fallback_armor.armor.getRating(armor_rating)
				if(rating < lowest_rating)
					lowest_rating = rating
					lowest_zone = zone
		chosen = lowest_zone

	if(!chosen)
		AI_THINK(pawn, "SCAN: no weakpoint found (wounded=[length(wounded)] exposed=[length(exposed)] soft=[length(soft)], skill [skill_level])")
		return

	var/aimheight = _zone_to_aimheight(chosen)
	if(!aimheight)
		AI_THINK(pawn, "SCAN: [chosen] has no aimheight mapping, discarding")
		return

	AI_THINK(pawn, "SCAN: targeting [chosen] (aim [aimheight], skill [skill_level])")

	var/cache_duration = HUMAN_NPC_WEAKPOINT_CACHE_DURATION
	if(skill_level >= SKILL_LEVEL_LEGENDARY)
		cache_duration *= 3.0
	else if(skill_level >= SKILL_LEVEL_MASTER)
		cache_duration *= 2.0
	else if(skill_level >= SKILL_LEVEL_EXPERT)
		cache_duration *= 1.5
	else if(skill_level >= SKILL_LEVEL_JOURNEYMAN)
		cache_duration *= 1.0
	else if(skill_level >= SKILL_LEVEL_APPRENTICE)
		cache_duration *= 0.8
	else if(skill_level >= SKILL_LEVEL_NOVICE)
		cache_duration *= 0.6
	else
		cache_duration *= 0.35

	cache_duration *= (1 + ((intent_reach - 1) * 0.1))

	controller.set_blackboard_key(BB_HUMAN_NPC_WEAKPOINT, list(
		chosen,
		world.time + cache_duration,
		target,
		aimheight,
	))
	SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_WEAKPOINT, target, chosen)


/datum/ai_behavior/basic_melee_attack/human_npc/proc/_zone_to_aimheight(zone)
	switch(zone)
		if(BODY_ZONE_HEAD)
			return 19
		if(BODY_ZONE_PRECISE_SKULL)
			return 18
		if(BODY_ZONE_PRECISE_EARS)
			return 17
		if(BODY_ZONE_PRECISE_R_EYE)
			return 16
		if(BODY_ZONE_PRECISE_L_EYE)
			return 15
		if(BODY_ZONE_PRECISE_NOSE)
			return 14
		if(BODY_ZONE_PRECISE_MOUTH)
			return 13
		if(BODY_ZONE_PRECISE_NECK)
			return 12
		if(BODY_ZONE_CHEST)
			return 11
		if(BODY_ZONE_PRECISE_STOMACH)
			return 10
		if(BODY_ZONE_PRECISE_GROIN)
			return 9
		if(BODY_ZONE_R_ARM)
			return 8
		if(BODY_ZONE_L_ARM)
			return 7
		if(BODY_ZONE_PRECISE_R_HAND)
			return 6
		if(BODY_ZONE_PRECISE_L_HAND)
			return 5
		if(BODY_ZONE_R_LEG)
			return 4
		if(BODY_ZONE_L_LEG)
			return 3
		if(BODY_ZONE_PRECISE_R_FOOT)
			return 2
		if(BODY_ZONE_PRECISE_L_FOOT)
			return 1
	return null

/proc/bclass_to_armor_rating(bclass)
	switch(bclass)
		if(BCLASS_BLUNT, BCLASS_SMASH, BCLASS_PUNCH, BCLASS_LASHING)
			return "blunt"
		if(BCLASS_CUT, BCLASS_CHOP)
			return "slash"
		if(BCLASS_STAB, BCLASS_DRILL, BCLASS_PICK, BCLASS_TWIST, BCLASS_BITE)
			return "stab"
		if(BCLASS_PIERCE)
			return "piercing"
		if(BCLASS_BURN)
			return "fire"
	return "blunt"

#undef HUMAN_NPC_WEAKPOINT_SCAN_CHANCE
#undef HUMAN_NPC_WEAKPOINT_CACHE_DURATION
#undef HUMAN_NPC_SUBZONE_WEAKPOINT_SKILL
#undef HUMAN_NPC_WEAPON_SPECIAL_CHANCE
#undef HUMAN_NPC_SPECIAL_EVAL_INTERVAL
#undef HUMAN_NPC_INTENT_SWITCH_CHANCE
#undef HUMAN_NPC_ATTACK_INTENT_SWINGS_MIN
#undef HUMAN_NPC_ATTACK_INTENT_SWINGS_MAX
#undef HUMAN_NPC_ATTACK_INTENT_REEVAL_CHANCE
#undef HUMAN_NPC_PRIMARY_INTENT_WEIGHT
#undef HUMAN_NPC_OTHER_INTENT_WEIGHT
#undef HUMAN_NPC_INTENT_ARMOR_BLOCKED_MULT
#undef HUMAN_NPC_RMB_ATTEMPT_CHANCE
#undef HUMAN_NPC_FEINT_COOLDOWN
#undef HUMAN_NPC_CLICK_RECOVERY_JITTER_MIN
#undef HUMAN_NPC_CLICK_RECOVERY_JITTER_MAX
#undef HUMAN_NPC_FEINT_RECOVERY_MULT
#undef HUMAN_NPC_SPECIAL_CD_PENALTY
#undef HUMAN_NPC_ZONE_SWITCH_THRESHOLD_BASE
#undef HUMAN_NPC_ZONE_SWITCH_THRESHOLD_JOURNEYMAN
#undef HUMAN_NPC_ZONE_SWITCH_THRESHOLD_EXPERT
#undef HUMAN_NPC_ZONE_SWITCH_THRESHOLD_MASTER
