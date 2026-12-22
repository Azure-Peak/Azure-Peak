///Datum for basic mobs to define what they can attack.
/datum/targetting_datum

///Returns true or false depending on if the target can be attacked by the mob
/datum/targetting_datum/proc/can_attack(mob/living/living_mob, atom/target)
	return

///Returns something the target might be hiding inside of
/datum/targetting_datum/proc/find_hidden_mobs(mob/living/living_mob, atom/target)

	if(!QDELETED(target) || !target.loc)
		return

	var/atom/target_hiding_location
	if(istype(target.loc, /obj/structure/closet))
		target_hiding_location = target.loc
	return target_hiding_location

/datum/targetting_datum/basic

/datum/targetting_datum/basic/can_attack(mob/living/living_mob, atom/the_target)
	if(isturf(the_target) || !the_target) // bail out on invalids
		return FALSE

	var/mob/living/simple_animal/simple_mob = living_mob
	if(istype(simple_mob) && simple_mob.binded)
		return FALSE

	if(ismob(the_target)) //Target is in godmode, ignore it.
		var/mob/M = the_target
		if(GODMODE_HIDDEN(M) || HAS_TRAIT(M, TRAIT_AI_IGNORED))
			return FALSE
		if(istype(M, /mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob/pure_form))
			var/mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob/pure_form/ooze = M
			if(world.time < ooze.hostile_grace_until)
				return FALSE // Grace period, mobs won't target player oozes for 15 seconds after their revival transformation.

	if(living_mob.see_invisible < the_target.invisibility)//Target's invisible to us, forget it
		return FALSE

	if(isturf(the_target.loc) && living_mob.z != the_target.z)
		return FALSE

	if(isliving(the_target)) //Targetting vs living mobs
		var/mob/living/L = the_target
		if(living_mob.summoner && living_mob.summoner == the_target.name) // won't attack whomever summoned it
			return FALSE
		// Short circuits the expensive faction check call if they are dead
		if(L.stat || faction_check(living_mob, L))
			return FALSE
		if(SEND_SIGNAL(living_mob, COMSIG_LIVING_AI_VET_TARGET, L) & COMPONENT_AI_REFUSE_TARGET)
			return FALSE
		return TRUE

	return FALSE

/datum/targetting_datum/basic/proc/faction_check(mob/living/living_mob, mob/living/the_target)
	return living_mob.faction_check_mob(the_target, FALSE)

/// Subtype which doesn't care about faction
/// Mobs which retaliate but don't otherwise target seek should just attack anything which annoys them
/datum/targetting_datum/basic/ignore_faction

/datum/targetting_datum/basic/ignore_faction/faction_check(mob/living/living_mob, mob/living/the_target)
	return FALSE

/datum/targetting_datum/basic/marked
	var/list/marks = list()

/datum/targetting_datum/basic/marked/can_attack(mob/living/living_mob, atom/the_target)
	if(!(WEAKREF(the_target) in marks))
		var/list/aggro_table = living_mob.ai_controller?.blackboard[BB_MOB_AGGRO_TABLE]
		if(!aggro_table?[the_target])
			return FALSE
	return ..()

GLOBAL_DATUM_INIT(conjured_targetting, /datum/targetting_datum/basic/conjured, new)

/datum/targetting_datum/basic/conjured

/datum/targetting_datum/basic/conjured/can_attack(mob/living/living_mob, atom/the_target)
	. = ..()
	if(!.)
		return FALSE
	var/datum/component/conjured_minion/comp = living_mob.GetComponent(/datum/component/conjured_minion)
	if(!comp)
		return TRUE
	var/mob/living/summoner = comp.summoner_ref?.resolve()
	if(!summoner || summoner.z != living_mob.z)
		return TRUE
	if(get_dist(the_target, summoner) > comp.leash_range + 1)
		return FALSE
