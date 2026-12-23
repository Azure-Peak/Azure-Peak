/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock
	name = "Aftershock"
	desc = "Slam your weapon into the ground and send the quake to the aimed spot. After a moment, the earth there erupts in a 3x3 area, smashing everyone caught in it. \
		Builds 1 momentum on hit. At 3+ momentum: consumes 3 to double damage. Can be deflected by Defend stance."
	button_icon_state = "tremor"
	sound = null
	invocations = list("Concute!")
	telegraph_sound = list('sound/combat/ground_smash_start.ogg')
	primary_resource_cost = SPELLCOST_SB_MACEBEARER

	click_to_activate = TRUE
	self_cast_possible = FALSE
	cast_range = 6
	charge_required = TRUE
	charge_time = CHARGETIME_POKE
	hold_drain = 0
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	charge_sound = 'sound/magic/charging.ogg'

	damage = 30
	empowered_mult = 2
	windup_time = TELEGRAPH_DODGEABLE
	sweep_step = 0
	detonate_sound = null
	momentum_on_hit = 1
	momentum_on_surge = 1
	var/blast_radius = 1
	var/turf/locked_turf

/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock/cast(atom/cast_on)
	var/turf/T = get_turf(cast_on)
	if(!T || T.density || T.z != owner.z)
		to_chat(owner, span_warning("I can't send the quake there!"))
		return FALSE
	locked_turf = T
	. = ..()
	if(!.)
		return
	blade_class = BCLASS_BLUNT
	var/obj/item/weapon = get_strike_weapon(owner)
	if(weapon)
		owner.visible_message(span_warning("[owner] slams [owner.p_their()] [weapon.name] into the ground!"))

/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock/get_pattern_origin(mob/living/H)
	return locked_turf || ..()

/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock/get_pattern_offsets()
	. = list()
	for(var/x in -blast_radius to blast_radius)
		for(var/y in -blast_radius to blast_radius)
			. += list(list(x, y))

/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock/get_sweep_bands()
	return list(get_pattern_offsets())

/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock/get_impact_turfs(atom/center)
	. = list()
	var/turf/origin = get_turf(center)
	if(!origin)
		return
	for(var/list/off in get_pattern_offsets())
		var/turf/T = locate(origin.x + off[1], origin.y + off[2], origin.z)
		if(!T || T.density || path_blocked(origin, T))
			continue
		. += T

/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock/on_impact(mob/living/carbon/human/H, facing, atom/movable/visual)
	var/turf/center = get_pattern_origin(H)
	if(!center)
		return
	play_impact(center, facing, get_pattern_turfs(H, facing))
	center.visible_message(span_danger("The ground erupts!"))
