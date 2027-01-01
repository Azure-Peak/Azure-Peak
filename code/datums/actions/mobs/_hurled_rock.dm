// Base type for stone throwing abilities for trolls
/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/hurled_rock
	abstract_type = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/hurled_rock
	blade_class = BCLASS_BLUNT
	strike_armor_pen = PEN_NONE
	impact_delay = 4
	detonate_sound = null
	vuln_on_hit = 6 SECONDS
	/// Visual lobbed at the marked turf. Purely cosmetic.
	var/rock_type
	var/list/impact_sound
	var/fragment_count = 0
	var/fragment_damage = 15
	var/fragment_range = 3

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/hurled_rock/do_blade_animation(mob/living/H, facing)
	if(!rock_type || !locked_turf)
		return
	var/obj/effect/temp_visual/rock = new rock_type(get_turf(H))
	animate(rock, pixel_x = (locked_turf.x - H.x) * 32, pixel_y = (locked_turf.y - H.y) * 32, time = impact_delay)
	return rock

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/hurled_rock/on_impact(mob/living/H, facing, atom/movable/visual)
	if(!QDELETED(visual))
		visual.forceMove(locked_turf)
		visual.pixel_x = 0
		visual.pixel_y = 0
	if(length(impact_sound))
		playsound(locked_turf, impact_sound, 100, TRUE, 5)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/hurled_rock/on_strike_complete(mob/living/H, hit_count, deflected)
	. = ..()
	if(!fragment_count || !locked_turf || QDELETED(H) || H.stat != CONSCIOUS)
		return
	playsound(locked_turf, 'sound/combat/hits/onstone/stonedeath.ogg', 100, TRUE, 5)
	var/spacing = 360 / fragment_count
	for(var/i in 1 to fragment_count)
		var/obj/projectile/stone_fragment/fragment = new(locked_turf)
		fragment.damage = fragment_damage
		fragment.range = fragment_range
		fragment.firer = H
		fragment.permutated = struck_mobs.Copy()
		fragment.fire(i * spacing + rand(-15, 15))

/obj/projectile/stone_fragment
	name = "stone fragment"
	icon = 'icons/obj/magic_projectiles.dmi'
	icon_state = "stone"
	damage = 15
	nodamage = FALSE
	damage_type = BRUTE
	woundclass = BCLASS_BLUNT
	flag = "blunt"
	range = 3
	speed = MAGE_PROJ_SLOW
	guard_deflectable = TRUE
	hitsound = 'sound/combat/hits/onstone/wallhit.ogg'
	hitsound_wall = 'sound/combat/hits/onstone/wallhit2.ogg'

/obj/projectile/stone_fragment/prehit(atom/target)
	var/mob/living/thrower = firer
	if(isliving(target) && isliving(thrower) && thrower.faction_check_mob(target))
		return FALSE
	return ..()
