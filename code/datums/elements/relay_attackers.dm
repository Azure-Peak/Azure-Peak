/**
 * This element registers to a shitload of signals which can signify "someone attacked me".
 * If anyone does it sends a single "someone attacked me" signal containing details about who done it.
 * This prevents other components and elements from having to register to the same list of a million signals, should be more maintainable in one place.
 */
/datum/element/relay_attackers

/datum/element/relay_attackers/Attach(datum/target)
	. = ..()
	if (!HAS_TRAIT(target, TRAIT_RELAYING_ATTACKER))
		// Boy this sure is a lot of ways to tell us that someone tried to attack us
		RegisterSignals(target, list(COMSIG_ATOM_ATTACK_HAND), PROC_REF(on_attack_generic))
		RegisterSignal(target, COMSIG_ATOM_ATTACK_ANIMAL, PROC_REF(on_attack_npc))
		RegisterSignal(target, COMSIG_ATOM_BULLET_ACT, PROC_REF(on_bullet_act))
		RegisterSignal(target, COMSIG_ATOM_HITBY, PROC_REF(on_hitby))
		RegisterSignal(target, COMSIG_MOB_ITEM_BEING_ATTACKED, PROC_REF(on_rogue_weapon_attack))
		RegisterSignal(target, COMSIG_MOB_ATTACKED_BY_HAND, PROC_REF(on_rogue_hand_attack))
		RegisterSignal(target, COMSIG_MOB_ATTACKED_BY_BITE, PROC_REF(on_bite))
		RegisterSignal(target, COMSIG_MOB_CHEWED, PROC_REF(on_chew))
		RegisterSignal(target, COMSIG_MOB_KICKED_SUCCESSFUL, PROC_REF(on_kicked))
	ADD_TRAIT(target, TRAIT_RELAYING_ATTACKER, REF(src))

/datum/element/relay_attackers/Detach(datum/source, ...)
	. = ..()
	UnregisterSignal(source, list(
		COMSIG_ATOM_ATTACK_HAND,
		COMSIG_ATOM_ATTACK_ANIMAL,
		COMSIG_ATOM_BULLET_ACT,
		COMSIG_ATOM_HITBY,
		COMSIG_MOB_ITEM_BEING_ATTACKED,
		COMSIG_MOB_ATTACKED_BY_HAND,
		COMSIG_MOB_ATTACKED_BY_BITE,
		COMSIG_MOB_CHEWED,
		COMSIG_MOB_KICKED_SUCCESSFUL,
	))
	REMOVE_TRAIT(source, TRAIT_RELAYING_ATTACKER, REF(src))

/datum/element/relay_attackers/proc/on_attack_generic(atom/target, mob/living/attacker, list/modifiers)
	SIGNAL_HANDLER
	if(!attacker.cmode || ishuman(target))
		return
	relay_attacker(target, attacker, attacker.get_punch_dmg())

/datum/element/relay_attackers/proc/on_attack_npc(atom/target, mob/living/attacker)
	SIGNAL_HANDLER
	var/dmg = 10
	if(isanimal(attacker))
		var/mob/living/simple_animal/beast = attacker
		dmg = round((beast.melee_damage_lower + beast.melee_damage_upper) * 0.5) || 10
	relay_attacker(target, attacker, dmg)

/datum/element/relay_attackers/proc/on_rogue_weapon_attack(atom/target, atom/victim, mob/user, obj/item/weapon)
	SIGNAL_HANDLER
	if(!ismob(user) || !istype(weapon))
		return
	var/dmg = get_complex_damage(weapon, user)
	if(dmg <= 0)
		return
	relay_attacker(target, user, dmg)

/datum/element/relay_attackers/proc/on_rogue_hand_attack(atom/target, mob/living/attacker, atom/victim, datum/martial_art/style)
	SIGNAL_HANDLER
	if(!isliving(attacker) || !attacker.cmode)
		return
	relay_attacker(target, attacker, attacker.get_punch_dmg())

/datum/element/relay_attackers/proc/on_bite(atom/target, mob/living/attacker)
	SIGNAL_HANDLER
	if(!isliving(attacker))
		return
	relay_attacker(target, attacker, attacker.get_punch_dmg())

/datum/element/relay_attackers/proc/on_chew(atom/target, mob/living/attacker, damage)
	SIGNAL_HANDLER
	if(!isliving(attacker))
		return
	relay_attacker(target, attacker, damage)

/datum/element/relay_attackers/proc/on_kicked(atom/target, mob/living/attacker)
	SIGNAL_HANDLER
	if(!isliving(attacker))
		return
	relay_attacker(target, attacker, attacker.get_punch_dmg())

/datum/element/relay_attackers/proc/on_bullet_act(atom/target, obj/projectile/hit_projectile)
	SIGNAL_HANDLER
	AI_THINK(target, "RELAY: bullet_act from [hit_projectile.firer]")
	if(hit_projectile.nodamage)
		return
	if(!ismob(hit_projectile.firer))
		return
	// Track ranged hit timing for stamina disengage system
	// Also records the shooter so aggro code can grant a "hot pursuit" grace period
	// that overrides the normal melee-leash distance checks.
	if(ismob(target))
		var/mob/living/living_target = target
		living_target.ai_controller?.set_blackboard_key("bb_last_ranged_hit_time", world.time)
		living_target.ai_controller?.set_blackboard_key("bb_last_ranged_attacker", hit_projectile.firer)
	relay_attacker(target, hit_projectile.firer, initial(hit_projectile.damage))

/datum/element/relay_attackers/proc/on_hitby(atom/target, atom/movable/hit_atom, skipcatch = FALSE, hitpush = TRUE, blocked = FALSE, datum/thrownthing/throwingdatum)
	SIGNAL_HANDLER
	if(!isitem(hit_atom))
		return
	var/obj/item/hit_item = hit_atom
	if(!hit_item.throwforce)
		return
	var/mob/thrown_by = hit_item.thrownby
	if(!ismob(thrown_by))
		return
	relay_attacker(target, thrown_by, hit_item.throwforce)

/// Send out a signal identifying whoever just attacked us (usually a mob but sometimes a mech or turret)
/datum/element/relay_attackers/proc/relay_attacker(atom/victim, atom/attacker, damage)
	AI_THINK(victim, "RELAY: was_attacked by [attacker] dmg=[damage]")
	SEND_SIGNAL(victim, COMSIG_ATOM_WAS_ATTACKED, attacker, damage)
