/datum/component/contract_soft_leash
	var/datum/weakref/quest_ref
	var/list/pursued_since = list()
	var/list/let_go = list()

/datum/component/contract_soft_leash/Initialize(datum/quest/kill/_quest)
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE
	quest_ref = WEAKREF(_quest)

/datum/component/contract_soft_leash/RegisterWithParent()
	var/mob/living/pawn = parent
	pawn.request_attack_relay()
	RegisterSignal(parent, COMSIG_LIVING_AI_VET_TARGET, PROC_REF(on_vet_target))
	RegisterSignal(parent, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_attacked))

/datum/component/contract_soft_leash/UnregisterFromParent()
	var/mob/living/pawn = parent
	pawn.release_attack_relay()
	UnregisterSignal(parent, list(COMSIG_LIVING_AI_VET_TARGET, COMSIG_ATOM_WAS_ATTACKED))

/datum/component/contract_soft_leash/proc/on_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	if(!isliving(attacker))
		return
	var/datum/quest/kill/quest = quest_ref?.resolve()
	quest?.on_gang_attacked(attacker)
	var/datum/weakref/W = WEAKREF(attacker)
	let_go -= W
	if(W in pursued_since)
		pursued_since[W] = world.time

/datum/component/contract_soft_leash/proc/on_vet_target(mob/living/source, mob/living/target)
	SIGNAL_HANDLER
	var/datum/quest/kill/quest = quest_ref?.resolve()
	if(quest?.holds_fire_on(target))
		return COMPONENT_AI_REFUSE_TARGET
	var/datum/weakref/W = WEAKREF(target)
	if(W in let_go)
		return COMPONENT_AI_REFUSE_TARGET
	var/datum/ai_controller/controller = source.ai_controller
	if(source.client || !controller || (controller.blackboard[BB_HIGHEST_THREAT_MOB] != target && controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET] != target))
		pursued_since -= W
		return
	if(!(W in pursued_since))
		pursued_since[W] = world.time
		return
	if(world.time - pursued_since[W] < QUEST_MOB_PURSUIT_LIMIT)
		return
	if(quest?.is_party_member(target))
		return
	pursued_since -= W
	let_go += W
	INVOKE_ASYNC(src, PROC_REF(release_target), target)
	return COMPONENT_AI_REFUSE_TARGET

/datum/component/contract_soft_leash/proc/release_target(mob/living/target)
	var/mob/living/pawn = parent
	SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_LET_GO, target)
	pawn.ai_controller?.forget_target(target, bark_event = null)
