/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher
	anatomy_type = /datum/anatomy/orb
	threat_point = 55
	natural_wdef = SIMPLEMOB_NATURAL_WDEF_STRONG
	boss_class = BOSS_CLASS_WATCHER
	icon = 'icons/mob/summonable/32x32.dmi'
	name = "infernal watcher"
	icon_state = "watcher"
	icon_living = "watcher"
	desc = "A vast floating orb of what looks like coalesced magma, or perhaps molten metal. Its sole eye does not blink, \
	nor break its gaze from its targets."
	summon_primer = "You are an infernal watcher, a creature of lava and rock. You have watched over the chaos of the infernal plane long enough that it has been pointless to keep count."
	summon_tier = 3
	icon_dead = "vvd"
	gender = MALE
	emote_hear = null
	emote_see = null
	speak_chance = 1
	see_in_dark = 6
	base_intents = list(/datum/intent/simple/watcher_slam, /datum/intent/simple/magma_lash)
	butcher_results = list()
	death_loot = list(/obj/item/magic/infernal/core = 1)
	faction = list(FACTION_INFERNAL)
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	health = 600
	maxHealth = 600
	melee_damage_lower = 20
	melee_damage_upper = 30
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES
	simple_detect_bonus = 20
	food_type = list()
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	STACON = 13
	STASTR = 12
	STASPD = 8
	STAINT = 14
	simple_detect_bonus = 20
	deaggroprob = 0
	canparry = TRUE
	food = 0
	attack_sound = list('sound/misc/lava_death.ogg')
	dodgetime = 30
	aggressive = 1
	ai_controller = /datum/ai_controller/infernal/caster
	move_base_delay = MOVEMENT_DELAY_SPD_10

/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher/Initialize(mapload)
	. = ..()
	var/datum/action/cooldown/spell/projectile/fireball/mob_ability/watcher/great/eyefire = new(src)
	eyefire.Grant(src)
	var/datum/action/cooldown/spell/projectile/spitfire/mob_ability/spit = new(src)
	spit.Grant(src)
	var/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse/pulse = new(src)
	pulse.Grant(src)

/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher/death(gibbed)
	..()
	update_icon()
	spill_embedded_objects()
	qdel(src)
