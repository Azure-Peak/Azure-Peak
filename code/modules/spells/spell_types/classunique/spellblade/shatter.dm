/datum/action/cooldown/spell/telegraphed_strike/spellblade/shatter
	name = "Shatter"
	desc = "Wind up a blow, then strike a line across in front of you, hurling those struck back a tile. Hits for 40 damage \
		The strike will not go through walls, but it will damage any structure in its path. \
		At 3+ momentum: consumes 3 to double damage. Builds momentum on a multi-target hit. Can be deflected by Riposte."
	button_icon_state = "shatter"
	invocations = list("Frange!")
	primary_resource_cost = SPELLCOST_SB_MACEBEARER
	damage = 40
	empowered_mult = 2
	windup_time = TELEGRAPH_DODGEABLE
	sweep_step = 0
	push_dist = 1
	sound = null
	detonate_sound = null
	momentum_on_hit = 0
	momentum_on_surge = 1
	var/line_width = 3

/datum/action/cooldown/spell/telegraphed_strike/spellblade/shatter/get_pattern_offsets()
	var/half = round((line_width - 1) / 2)
	var/list/offsets = list()
	for(var/i in -half to half)
		offsets += list(list(i, 1))
	return offsets
