/obj/effect/temp_visual/sand_burst
	name = "sand burst"
	icon = 'icons/effects/sand_burst.dmi'
	icon_state = "dust"
	duration = 0.5 SECONDS

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow
	name = "Burrow"
	desc = "Burrows underground and erupts behind its quarry."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "burrow"
	cooldown_time = 15 SECONDS
	use_chance = 60
	npc_min_range = 0
	npc_max_range = 7
	windup_time = TELEGRAPH_ULTIMATE
	telegraph_type = /obj/effect/temp_visual/telegraph/marker
	strike_sound = null
	detonate_sound = null
	hit_sound = list('sound/combat/hits/punch/punch (1).ogg')
	damage = 15
	blade_class = BCLASS_BITE
	blast_radius = 1

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/can_use(atom/target)
	. = ..()
	if(!.)
		return
	var/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/worm = owner
	return istype(worm) && !worm.burrowed && worm.can_burrow() && worm.can_burrow(get_turf(target))

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/cast(atom/cast_on)
	var/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/worm = owner
	if(!istype(worm) || worm.burrowed || !worm.can_burrow())
		return FALSE
	. = ..(worm.get_flank_turf(cast_on))
	if(.)
		worm.burrow(get_strike_duration())

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/strike(mob/living/H, facing, list/indicator, atom/cast_on)
	var/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/worm = H
	if(istype(worm))
		worm.emerge(locked_turf)
	return ..()

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/on_pattern_turf(turf/T, mob/living/H, facing)
	new /obj/effect/temp_visual/sand_burst(T)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/stalker
	cooldown_time = 12 SECONDS
	damage = 30

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/elder
	cooldown_time = 25 SECONDS
	damage = 45

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/sandworm_slam
	name = "Slam"
	desc = "Rears up and slams down on whatever is in front of it."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "sandworm_slam"
	cooldown_time = 12 SECONDS
	use_chance = 60
	npc_max_range = 1
	windup_time = TELEGRAPH_DODGEABLE
	telegraph_sound = list('sound/combat/shieldraise.ogg')
	strike_sound = null
	detonate_sound = null
	hit_sound = list('sound/combat/hits/punch/punch (1).ogg')
	damage = 25
	blade_class = BCLASS_BLUNT
	knockdown_on_hit = 3 SECONDS

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/sandworm_slam/get_pattern_offsets()
	return list(list(-1, 1), list(0, 1), list(1, 1))

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/sandworm_slam/on_pattern_turf(turf/T, mob/living/H, facing)
	new /obj/effect/temp_visual/sand_burst(T)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/deepone_pounce/sandworm_charge
	name = "Charge"
	desc = "Coils back and charges, bowling over the first thing in its way."
	button_icon_state = "sandworm_charge"
	cooldown_time = 14 SECONDS
	npc_max_range = 6
	windup_time = TELEGRAPH_DODGEABLE
	telegraph_sound = list('sound/combat/shieldraise.ogg')
	pounce_damage = 30
	launch_text = "charges forward"
	wall_text = "slams into the wall"

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/deepone_pounce/sandworm_charge/pounce_hit(mob/living/hound, mob/living/victim)
	victim.visible_message(span_userdanger("[hound] slams full force into [victim]!"))
	victim.apply_status_effect(/datum/status_effect/debuff/vulnerable, 4 SECONDS)
	arcyne_strike(hound, victim, null, pounce_damage, BODY_ZONE_CHEST, BCLASS_BLUNT, spell_name = name, skip_animation = TRUE, exact_zone = TRUE)
	playsound(victim, 'sound/combat/hits/blunt/metalblunt (1).ogg', 75, TRUE)
