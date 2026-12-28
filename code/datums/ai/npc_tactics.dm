GLOBAL_LIST_INIT(npc_tactics_tiers, list(
	new /datum/npc_tactics/none,
	new /datum/npc_tactics/basic,
	new /datum/npc_tactics/trained,
	new /datum/npc_tactics/elite,
))

// Datum for determining NPC tactics level
// Generally speaking, skeletons and goblins should be on NONE
// Highwaymen (Apprentice / Jman) goons should be on BASIC. Same for most simple animals.
// Trained is for the average Expert wielder, like drows. Simple animals meant to be a threat, like trolls, should be on trained.
// Elite is for mad-touched treasure hunters or notorious contract boss, actual miniboss. Conjured summons should be on elites.

/datum/npc_tactics
	var/uses_tactics = TRUE
	var/evades = TRUE
	var/tactic_chance_mult = 1
	var/melee_reaction = 3
	var/melee_track_chance = 40
	var/melee_whiff_chance = 8
	var/grab_reaction = 4
	var/ranged_reaction = 4
	var/evade_notice_chance = 65
	var/evade_mistake_chance = 25
	var/telegraph_escapes = 1
	var/spell_reaction = 4
	var/spell_track_chance = 40
	var/spell_aim_error = 20
	var/cast_gap = 4 SECONDS

/datum/npc_tactics/none
	uses_tactics = FALSE
	evades = FALSE
	tactic_chance_mult = 0.5
	melee_reaction = 5
	melee_track_chance = 15
	melee_whiff_chance = 40
	grab_reaction = 12
	ranged_reaction = 6
	evade_notice_chance = 40
	evade_mistake_chance = 50
	telegraph_escapes = 0
	spell_reaction = 8
	spell_track_chance = 15
	spell_aim_error = 35
	cast_gap = 6 SECONDS

/datum/npc_tactics/basic
	tactic_chance_mult = 0.75
	melee_reaction = 4
	melee_track_chance = 25
	melee_whiff_chance = 20
	grab_reaction = 8
	ranged_reaction = 5
	evade_notice_chance = 55
	evade_mistake_chance = 40
	spell_reaction = 6
	spell_track_chance = 25
	spell_aim_error = 25
	cast_gap = 5 SECONDS

/datum/npc_tactics/trained

/datum/npc_tactics/elite
	melee_reaction = 2
	melee_track_chance = 50
	melee_whiff_chance = 5
	grab_reaction = 3
	ranged_reaction = 3
	evade_notice_chance = 75
	evade_mistake_chance = 15
	spell_reaction = 3
	spell_track_chance = 50
	spell_aim_error = 10
	cast_gap = 3 SECONDS

/mob/living/proc/get_npc_tactics()
	return GLOB.npc_tactics_tiers[clamp(npc_tactics, NPC_TACTICS_NONE, NPC_TACTICS_ELITE) + 1]

/mob/living/proc/npc_uses_tactics()
	var/datum/npc_tactics/tactics = get_npc_tactics()
	return tactics.uses_tactics

/mob/living/proc/npc_evades()
	var/datum/npc_tactics/tactics = get_npc_tactics()
	return tactics.evades

/mob/living/proc/npc_tactic_prob(chance)
	var/datum/npc_tactics/tactics = get_npc_tactics()
	return prob(chance * tactics.tactic_chance_mult)
