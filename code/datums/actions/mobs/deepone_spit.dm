/datum/action/cooldown/spell/projectile/deepone_spit
	name = "Spit"
	desc = "Spits a stone at a distant foe."
	button_icon = 'icons/mob/actions/dungeon_mob_actions.dmi'
	button_icon_state = "spit"
	panel = null
	use_chance = 80
	shared_cooldown = "mob_special"
	lockout_time = 2 SECONDS
	cooldown_time = 5 SECONDS
	npc_min_range = 1
	npc_max_range = 8
	cast_range = 9
	required_zones = list(BODY_ZONE_HEAD)

	click_to_activate = TRUE
	retrigger_after_cooldown = FALSE
	self_cast_possible = FALSE
	invocations = list()
	invocation_type = INVOCATION_NONE
	sound = 'sound/combat/wooshes/punch/punchwoosh (1).ogg'
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_SAME_Z
	associated_stat = null
	has_visual_effects = FALSE
	glow_intensity = 0
	spell_impact_intensity = SPELL_IMPACT_NONE
	blocked_by_antimagic = FALSE

	charge_required = TRUE
	charge_time = TELEGRAPH_DODGEABLE
	charge_sound = null
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	freeze_cast = FALSE

	projectile_type = /obj/projectile/bullet/reusable/deepone
