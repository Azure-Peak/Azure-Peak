/mob/living/simple_animal/hostile/retaliate/rogue/hyena
	attack_aim = MOB_AIM_LOW
	anatomy_type = /datum/anatomy/quadruped/trash
	threat_point = THREAT_LOW
	icon = 'icons/roguetown/mob/monster/Hyena.dmi'
	name = "hyena"
	desc = "Usually content to leave menfolk alone if well-fed, but something in the wilds turns them hungry, persistent, and vicious."
	icon_state = "yeen"
	icon_living = "yeen"
	icon_dead = "yeend"

	faction = list(FACTION_ORCS, FACTION_WOLFS)
	emote_hear = null
	emote_see = null
	see_in_dark = 9

	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2,
						/obj/item/natural/hide = 2,
						/obj/item/natural/fur = 1)

	health = 100
	maxHealth = 100
	food_type = list(/obj/item/reagent_containers/food/snacks/rogue/meat,
					/obj/item/bodypart,
					/obj/item/organ)

	base_intents = list(/datum/intent/simple/bite)
	attack_sound = list('sound/vo/mobs/vw/attack (1).ogg','sound/vo/mobs/vw/attack (2).ogg','sound/vo/mobs/vw/attack (3).ogg','sound/vo/mobs/vw/attack (4).ogg')
	melee_damage_lower = 15
	melee_damage_upper = 20

	STACON = 7
	STASTR = 7
	STASPD = 13

	simple_detect_bonus = 20
	deaggroprob = 0
	defprob = 35
	food = 0
	dodgetime = 17
	aggressive = 1
//	stat_attack = UNCONSCIOUS
	remains_type = /obj/effect/decal/remains/hyena

	///this mob was updated to new ai
	ai_controller = /datum/ai_controller/volf
	move_base_delay = MOVEMENT_DELAY_SPD_3

/obj/effect/decal/remains/hyena
	name = "remains"
	gender = PLURAL
	icon_state = "bones"
	icon = 'icons/roguetown/mob/monster/Hyena.dmi'

/mob/living/simple_animal/hostile/retaliate/rogue/hyena/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	AddElement(/datum/element/ai_flee_while_injured, 0.75, 0.4)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, food_type)

	gender = MALE
	if(prob(33))
		gender = FEMALE
	ADD_TRAIT(src, TRAIT_CRITICAL_WEAKNESS, TRAIT_GENERIC)
	update_icon()

/mob/living/simple_animal/hostile/retaliate/rogue/hyena/death(gibbed)
	..()
	update_icon()


/mob/living/simple_animal/hostile/retaliate/rogue/hyena/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/vw/aggro (1).ogg','sound/vo/mobs/vw/aggro (2).ogg')
		if("pain")
			return pick('sound/vo/mobs/vw/pain (1).ogg','sound/vo/mobs/vw/pain (2).ogg','sound/vo/mobs/vw/pain (3).ogg')
		if("death")
			return pick('sound/vo/mobs/vw/death (1).ogg','sound/vo/mobs/vw/death (2).ogg','sound/vo/mobs/vw/death (3).ogg','sound/vo/mobs/vw/death (4).ogg','sound/vo/mobs/vw/death (5).ogg')
		if("idle")
			return pick('sound/vo/mobs/vw/idle (1).ogg','sound/vo/mobs/vw/idle (2).ogg','sound/vo/mobs/vw/idle (3).ogg','sound/vo/mobs/vw/idle (4).ogg')
		if("cidle")
			return pick('sound/vo/mobs/vw/bark (1).ogg','sound/vo/mobs/vw/bark (2).ogg','sound/vo/mobs/vw/bark (3).ogg','sound/vo/mobs/vw/bark (4).ogg','sound/vo/mobs/vw/bark (5).ogg','sound/vo/mobs/vw/bark (6).ogg','sound/vo/mobs/vw/bark (7).ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/hyena/taunted(mob/user)
	emote("aggro")
	if(isliving(user))
		var/mob/living/living_user = user
		ai_controller?.force_aggro(living_user)
	return

/mob/living/simple_animal/hostile/retaliate/rogue/hyena/Life()
	..()
	if(pulledby && !tame)
		if(isliving(pulledby))
			var/mob/living/living_pull = pulledby
			ai_controller?.force_aggro(living_pull)
