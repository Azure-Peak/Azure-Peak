/datum/action/cooldown/mob_cooldown/fire_breath
	name = "Fire Breath"
	button_icon = 'icons/obj/magic.dmi'
	button_icon_state = "fireball"
	desc = "Breathe a line of flames towards the target."
	cooldown_time = 20 SECONDS
	shared_cooldown = "mob_special"
	lockout_time = 3 SECONDS
	panel = null

	// AI settings
	use_chance = 70
	npc_min_range = 0
	npc_max_range = 6
	npc_requires_los = TRUE

	/// Range of the fire
	var/fire_range = 6
	/// Sound played on fire cast
	var/fire_sound = 'sound/magic/fireball.ogg'
	/// Delay between turfs
	var/fire_delay = 0.25 SECONDS
	/// Cast windup
	var/cast_time = 1.5 SECONDS
	var/explode_sound = list('sound/misc/explode/incendiary (1).ogg','sound/misc/explode/incendiary (2).ogg')

/datum/action/cooldown/mob_cooldown/fire_breath/Activate(atom/target_atom)
	if(!target_atom || target_atom == owner)
		target_atom = get_step(owner, owner.dir)
	StartCooldown()
	owner.visible_message(span_alert("[owner] inhales deeply, warmth emanating from their form."))
	addtimer(CALLBACK(src, PROC_REF(attack_sequence), target_atom), cast_time)
	return TRUE

/datum/action/cooldown/mob_cooldown/fire_breath/proc/attack_sequence(atom/target)
	if(QDELETED(owner) || owner.stat == DEAD)
		return
	playsound(owner.loc, fire_sound, 100, TRUE)
	fire_line(target)

/datum/action/cooldown/mob_cooldown/fire_breath/proc/fire_line(atom/target, offset = 0)
	if(isnull(target) || QDELETED(owner))
		return
	var/turf/target_turf = get_ranged_target_turf_direct(owner, target, fire_range, offset)
	var/list/turfs = getline(owner, target_turf) - get_turf(owner)
	INVOKE_ASYNC(src, PROC_REF(progressive_fire_line), turfs)

/datum/action/cooldown/mob_cooldown/fire_breath/proc/progressive_fire_line(list/burn_turfs)
	if(QDELETED(owner) || owner.stat == DEAD)
		return
	var/list/hit_list = list(owner)
	for(var/turf/target_turf in burn_turfs)
		if(target_turf.is_blocked_turf(exclude_mobs = TRUE))
			explosion(target_turf, -1, 0, 4, 0, 0, flame_range = 1, soundin = explode_sound)
			return
		burn_turf(target_turf, hit_list, owner)
		sleep(fire_delay)

/datum/action/cooldown/mob_cooldown/fire_breath/proc/burn_turf(turf/fire_turf, list/hit_list, mob/living/source)
	var/obj/effect/hotspot/fire_hotspot = new /obj/effect/hotspot(fire_turf)

	for(var/mob/living/barbecued in fire_turf.contents)
		if(barbecued in hit_list)
			continue
		hit_list |= barbecued
		on_burn_mob(barbecued, source)

	return fire_hotspot

/datum/action/cooldown/mob_cooldown/fire_breath/proc/on_burn_mob(mob/living/barbecued, mob/living/source)
	to_chat(barbecued, span_userdanger("You are burned by [source]'s fire breath!"))
	barbecued.fire_act(4, 8)
	barbecued.apply_damage(10, BURN)

/datum/action/cooldown/mob_cooldown/fire_breath/cone
	name = "Fire Cone"
	desc = "Breathe several lines of fire directed at a target."
	cooldown_time = 25 SECONDS
	var/list/angles = list(-20, 0, 20)

/datum/action/cooldown/mob_cooldown/fire_breath/cone/attack_sequence(atom/target)
	if(QDELETED(owner) || owner.stat == DEAD)
		return
	playsound(owner.loc, fire_sound, 100, TRUE)
	for(var/offset in angles)
		fire_line(target, offset)

/datum/action/cooldown/mob_cooldown/fire_breath/cone/ifrit
	fire_range = 3
	cooldown_time = 25 SECONDS

/datum/action/cooldown/mob_cooldown/fire_breath/mass_fire
	name = "Fire Wheel"
	button_icon = 'icons/effects/fire.dmi'
	button_icon_state = "light"
	desc = "Breathe flames in all directions."
	cooldown_time = 65 SECONDS
	fire_range = 8
	npc_min_range = 0
	npc_max_range = 8
	self_targetable = TRUE
	use_chance = 40

	var/sectors = 8
	var/breath_delay = 4.5 SECONDS
	var/total_spins = 2

/datum/action/cooldown/mob_cooldown/fire_breath/mass_fire/Activate(atom/target_atom)
	target_atom = get_step(owner, owner.dir)
	return ..()

/datum/action/cooldown/mob_cooldown/fire_breath/mass_fire/attack_sequence(atom/target)
	var/queued_spins = 0
	for(var/i in 1 to total_spins)
		var/delay = queued_spins * breath_delay
		queued_spins++
		addtimer(CALLBACK(src, PROC_REF(fire_spin), target, queued_spins), delay)

/datum/action/cooldown/mob_cooldown/fire_breath/mass_fire/proc/fire_spin(target, spin_count)
	if(QDELETED(owner) || owner.stat == DEAD)
		return
	playsound(owner.loc, 'sound/magic/meteorstorm.ogg', 100, TRUE)
	var/angle_increment = 360 / sectors
	var/additional_offset = spin_count * angle_increment / 2
	for(var/i in 1 to sectors)
		fire_line(target, (angle_increment * i) + additional_offset)
