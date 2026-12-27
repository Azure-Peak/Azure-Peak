/datum/action/cooldown/spell/projectile/deepone_spit/volley
	name = "Spit Volley"
	desc = "Spits a fan of stones at a distant foe."
	button_icon_state = "spit_volley"
	use_chance = 70
	cooldown_time = 12 SECONDS
	lockout_time = 3 SECONDS
	npc_min_range = 2
	npc_max_range = 9
	cast_range = 10
	charge_time = TELEGRAPH_HIGH_IMPACT
	required_zones = null
	projectiles_per_fire = 4
	var/spread_step = 12

/datum/action/cooldown/spell/projectile/deepone_spit/volley/fire_projectile(atom/target)
	var/mob/living/simple_animal/hostile/boss/deep_duke/duke = owner
	projectiles_per_fire = initial(projectiles_per_fire) + (istype(duke) ? duke.phase : 0)
	return ..()

/datum/action/cooldown/spell/projectile/deepone_spit/volley/ready_projectile(obj/projectile/to_fire, atom/target, mob/user, iteration)
	. = ..()
	var/base_angle = to_fire.Angle
	if(isnull(base_angle))
		base_angle = Get_Angle(user, target)
	to_fire.Angle = base_angle + (iteration - (projectiles_per_fire + 1) / 2) * spread_step

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/elemental_slam/tidal_wave
	name = "Tidal Wave"
	desc = "Swells and releases a wave that rolls outward in every direction."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "tidal_wave"
	cooldown_time = 30 SECONDS
	npc_max_range = 3
	use_chance = 50
	self_targetable = TRUE

	windup_time = TELEGRAPH_AREA_DENIAL
	track_target = FALSE
	telegraph_type = /obj/effect/temp_visual/telegraph/primordial/water
	telegraph_sound = list('sound/misc/undertow.ogg')
	sweep_step = 5
	recovery_time = 2 SECONDS
	recovery_status = /datum/status_effect/debuff/vulnerable
	recovery_slowdown = CHARGING_SLOWDOWN_MEDIUM

	damage = 35
	structure_damage = 35
	exposed_on_hit = 0
	knockdown_on_hit = 2 SECONDS
	band_sound = list('sound/foley/waterenter.ogg')
	var/wave_range = 3

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/elemental_slam/tidal_wave/get_pattern_offsets()
	. = list()
	for(var/list/band in get_sweep_bands())
		. += band

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/elemental_slam/tidal_wave/get_sweep_bands()
	. = list()
	for(var/ring in 1 to wave_range)
		var/list/band = list()
		for(var/x in -ring to ring)
			for(var/y in -ring to ring)
				if(max(abs(x), abs(y)) == ring)
					band += list(list(x, y))
		. += list(band)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/whirlpool
	name = "Whirlpool"
	desc = "Opens a swirling vortex beneath a distant foe and floods the ground."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "whirlpool"
	cooldown_time = 25 SECONDS
	npc_min_range = 2
	npc_max_range = 7
	cast_range = 7
	use_chance = 50

	windup_time = TELEGRAPH_AREA_DENIAL
	telegraph_type = /obj/effect/temp_visual/telegraph/primordial/water
	telegraph_sound = list('sound/misc/undertow.ogg')
	blast_radius = 1
	damage = 30
	blade_class = BCLASS_BLUNT
	strike_armor_pen = PEN_NONE
	strike_sound = 'sound/foley/waterenter.ogg'
	detonate_sound = null
	var/victim_slowdown = 5 SECONDS
	var/flood_duration = 10 SECONDS
	var/list/flooded

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/whirlpool/on_pattern_turf(turf/T, mob/living/H, facing)
	LAZYADD(flooded, T)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/whirlpool/on_hit_target(mob/living/H, mob/living/L, facing)
	to_chat(L, span_danger("The whirlpool's currents slice into me!"))
	L.apply_slowdown(victim_slowdown)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/whirlpool/on_strike_complete(mob/living/H, hit_count, deflected)
	. = ..()
	if(length(flooded))
		new /obj/effect/deluge(flooded[1], flooded, flood_duration)
	flooded = null

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/quake/coral
	name = "Coral Eruption"
	desc = "Coral violently erupts from the ground under a distant foe."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "coral_eruption"
	cooldown_time = 30 SECONDS
	required_zones = null
	telegraph_type = /obj/effect/temp_visual/telegraph/primordial/water
	damage = 40
	structure_damage = 0
	damage_structures = FALSE
	blade_class = BCLASS_CUT
	victim_slowdown = 0
	rubble_type = /obj/structure/coral_formation
	rubble_duration = 25 SECONDS
	rubble_count = 4

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/quake/coral/can_use(atom/target)
	var/mob/living/simple_animal/hostile/boss/deep_duke/duke = owner
	return ..() && (!istype(duke) || duke.phase >= 1)

/datum/action/cooldown/spell/deep_call
	name = "Call of the Deep"
	desc = "Calls Deep Ones to the Duke's side."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "deep_call"
	panel = null
	use_chance = 100
	cooldown_time = 45 SECONDS
	npc_max_range = 24
	npc_requires_los = FALSE

	click_to_activate = FALSE
	retrigger_after_cooldown = FALSE
	self_cast_possible = TRUE
	invocations = list()
	invocation_type = INVOCATION_NONE
	sound = 'sound/misc/undertow.ogg'
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_SAME_Z
	associated_stat = null
	has_visual_effects = FALSE
	glow_intensity = 0
	spell_impact_intensity = SPELL_IMPACT_NONE
	blocked_by_antimagic = FALSE
	charge_required = FALSE

/datum/action/cooldown/spell/deep_call/can_cast_spell(feedback = TRUE)
	return ..() && istype(owner, /mob/living/simple_animal/hostile/boss/deep_duke)

/datum/action/cooldown/spell/deep_call/can_use(atom/target)
	var/mob/living/simple_animal/hostile/boss/deep_duke/duke = owner
	return ..() && duke.phase >= 2 && length(duke.get_living_minions()) < duke.max_minions

/datum/action/cooldown/spell/deep_call/cast(atom/cast_on)
	. = ..()
	var/mob/living/simple_animal/hostile/boss/deep_duke/duke = owner
	duke.visible_message(span_boldwarning("[duke] calls forth the power of the depths!"))
	duke.summon_minions(duke.phase)
	return TRUE
