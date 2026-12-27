/datum/component/npc_guard
	var/mob/living/leader

/datum/component/npc_guard/Initialize(mob/living/_leader)
	var/mob/living/guard = parent
	if(!isliving(guard) || !isliving(_leader) || _leader == guard)
		return COMPONENT_INCOMPATIBLE
	leader = _leader
	leader.request_attack_relay()
	RegisterSignal(leader, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_leader_attacked))
	RegisterSignal(leader, COMSIG_MOB_ITEM_ATTACK, PROC_REF(on_leader_item_attack))
	RegisterSignal(leader, COMSIG_HUMAN_MELEE_UNARMED_ATTACK, PROC_REF(on_leader_unarmed_attack))
	RegisterSignal(leader, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_leader_lost))
	guard.ai_controller?.set_blackboard_key(BB_GUARD_LEADER, leader)

/datum/component/npc_guard/Destroy()
	var/mob/living/guard = parent
	if(guard?.ai_controller?.blackboard[BB_GUARD_LEADER] == leader)
		guard.ai_controller.clear_blackboard_key(BB_GUARD_LEADER)
	UnregisterSignal(leader, list(COMSIG_ATOM_WAS_ATTACKED, COMSIG_MOB_ITEM_ATTACK, COMSIG_HUMAN_MELEE_UNARMED_ATTACK, COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING))
	leader.release_attack_relay()
	leader = null
	return ..()

/datum/component/npc_guard/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_AI_VET_TARGET, PROC_REF(on_vet_target))

/datum/component/npc_guard/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_LIVING_AI_VET_TARGET)

/datum/component/npc_guard/proc/on_vet_target(mob/living/source, mob/living/target)
	SIGNAL_HANDLER
	if(get_dist(target, leader) > AI_GUARD_LEASH_RANGE)
		return COMPONENT_AI_REFUSE_TARGET

/datum/component/npc_guard/proc/on_leader_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	add_guard_threat(attacker, AI_GUARD_DEFEND_THREAT)

/datum/component/npc_guard/proc/on_leader_item_attack(datum/source, mob/target, mob/user, obj/item/weapon)
	SIGNAL_HANDLER
	if(weapon && !weapon.force)
		return
	add_guard_threat(target, AI_GUARD_ASSIST_THREAT)

/datum/component/npc_guard/proc/on_leader_unarmed_attack(datum/source, atom/target, proximity)
	SIGNAL_HANDLER
	if(!leader.cmode)
		return
	add_guard_threat(target, AI_GUARD_ASSIST_THREAT)

/datum/component/npc_guard/proc/on_leader_lost(datum/source)
	SIGNAL_HANDLER
	qdel(src)

/datum/component/npc_guard/proc/add_guard_threat(atom/target, amount)
	var/mob/living/guard = parent
	var/mob/living/foe = target
	if(!istype(foe) || foe == guard || foe == leader || foe.stat == DEAD || guard.stat == DEAD || guard.faction_check_mob(foe))
		return
	if(get_dist(foe, leader) > AI_GUARD_LEASH_RANGE)
		return
	var/datum/component/ai_aggro_system/aggro = guard.GetComponent(/datum/component/ai_aggro_system)
	aggro?.add_threat_to_mob_capped(foe, amount, amount)
