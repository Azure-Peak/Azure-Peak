/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/ifrit
	name = "Fire Cone"
	desc = "Breathe a cone of fire at a target."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "fire_cone"
	cooldown_time = 25 SECONDS
	use_chance = 70
	npc_max_range = 3
	damage = SPELL_DMG(30)
	cone_range = 3

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/ifrit/matriarch
	npc_max_range = 5
	damage = SPELL_DMG(55)
	cone_range = 5
	scorch_stacks = 2

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/fire_wheel
	name = "Fire Wheel"
	desc = "Breathe flames in all directions."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "fire_wheel"
	cooldown_time = 65 SECONDS
	use_chance = 40
	npc_max_range = 8
	self_targetable = TRUE
	require_target_in_pattern = FALSE
	track_target = FALSE
	freeze_cast = TRUE
	windup_time = TELEGRAPH_AREA_DENIAL
	sweep_by_ring = TRUE
	sweep_step = 1
	damage = SPELL_DMG(45)
	cone_range = 8

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/fire_wheel/cone_rings()
	var/list/rings = list()
	for(var/d in 1 to cone_range)
		rings += list(list(
			list(0, d), list(d, d), list(d, 0), list(d, -d),
			list(0, -d), list(-d, -d), list(-d, 0), list(-d, d),
		))
	return rings
