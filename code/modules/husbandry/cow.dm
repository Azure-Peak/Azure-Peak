
/mob/living/simple_animal/hostile/retaliate/rogue/cow
	icon = 'icons/roguetown/mob/monster/cow.dmi'
	name = "pied cow"
	desc = "A breed of cattle local to Azuria, known for its ability to produce a lot of milk. When they get too old, they are often fattened up for slaughter. Known for their spotted black and white patch. Cows are usually dehorned to make it easier to distinguish."
	icon_state = "piedcow"
	icon_living = "piedcow"
	icon_dead = "piedcow_dead"
	icon_gib = "cow_gib"
	gender = FEMALE
	livestock_profile = /datum/livestock_profile/cattle/pied
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	blood_toll_bucket = STATS_KILLED_LIVESTOCK
	emote_hear = list("brays.")
	emote_see = list("shakes its head.", "chews her cud.")
	speak_chance = 1
	see_in_dark = 6
	animal_species = /mob/living/simple_animal/hostile/retaliate/rogue/bull
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1, /obj/item/alch/sinew = 2, /obj/item/natural/bone = 2, /obj/item/alch/viscera = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1,
						/obj/item/natural/hide=1, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 3, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2,
						/obj/item/natural/hide=2, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 4, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
	base_intents = list(/datum/intent/simple/headbutt)
	health = 80
	maxHealth = 80
	food_type = list(/obj/item/reagent_containers/food/snacks/grown/wheat,/obj/item/reagent_containers/food/snacks/grown/oat,/obj/item/reagent_containers/food/snacks/grown/maize,/obj/item/natural/hay)
	tame_chance = 25
	bonus_tame_chance = 15
	footstep_type = FOOTSTEP_MOB_SHOE
	pooptype = /obj/item/natural/poo/cow
	faction = list(FACTION_COWS)
	attack_verb_continuous = "headbutts"
	attack_verb_simple = "headbutt"
	melee_damage_lower = 10
	melee_damage_upper = 25
	STASPD = 2
	STACON = 20
	STASTR = 12
	childtype = list(/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet = 50, /mob/living/simple_animal/hostile/retaliate/rogue/cow/bullet = 50)
	remains_type = /obj/effect/decal/remains/cow

//new ai, old ai off
	ai_controller = /datum/ai_controller/generic
	move_base_delay = MOVEMENT_DELAY_SLOW

/obj/effect/decal/remains/cow
	name = "remains"
	gender = PLURAL
	icon_state = "bones"
	icon = 'icons/roguetown/mob/monster/cow.dmi'

/mob/living/simple_animal/hostile/retaliate/rogue/cow/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/cow/aggro (1).ogg','sound/vo/mobs/cow/aggro (2).ogg','sound/vo/mobs/cow/aggro (3).ogg')
		if("pain")
			return pick('sound/vo/mobs/cow/pain (1).ogg','sound/vo/mobs/cow/pain (2).ogg')
		if("death")
			return pick('sound/vo/mobs/cow/death (1).ogg','sound/vo/mobs/cow/death (2).ogg')
		if("idle")
			return pick('sound/vo/mobs/cow/idle (1).ogg','sound/vo/mobs/cow/idle (2).ogg','sound/vo/mobs/cow/idle (3).ogg','sound/vo/mobs/cow/idle (4).ogg','sound/vo/mobs/cow/idle (5).ogg')


/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet
	name = "pied calf"
	plural_name = "pied calves"
	icon_state = "piedlet"
	icon_living = "piedlet"
	icon_dead = "piedlet_dead"
	icon_gib = "cowlet_gib"
	animal_species = null
	base_intents = list(/datum/intent/simple/headbutt)
	health = 20
	pass_flags = PASSTABLE | PASSMOB
	mob_size = MOB_SIZE_SMALL
	maxHealth = 20
	melee_damage_lower = 1
	melee_damage_upper = 6
	STACON = 5
	STASTR = 5
	STASPD = 5
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/cow

/mob/living/simple_animal/hostile/retaliate/rogue/cow/simple_limb_hit(zone)
	if(!zone)
		return ""
	switch(zone)
		if(BODY_ZONE_PRECISE_R_EYE)
			return "head"
		if(BODY_ZONE_PRECISE_L_EYE)
			return "head"
		if(BODY_ZONE_PRECISE_NOSE)
			return "snout"
		if(BODY_ZONE_PRECISE_MOUTH)
			return "snout"
		if(BODY_ZONE_PRECISE_SKULL)
			return "head"
		if(BODY_ZONE_PRECISE_EARS)
			return "head"
		if(BODY_ZONE_PRECISE_NECK)
			return "neck"
		if(BODY_ZONE_PRECISE_L_HAND)
			return "foreleg"
		if(BODY_ZONE_PRECISE_R_HAND)
			return "foreleg"
		if(BODY_ZONE_PRECISE_L_FOOT)
			return "leg"
		if(BODY_ZONE_PRECISE_R_FOOT)
			return "leg"
		if(BODY_ZONE_PRECISE_STOMACH)
			return "stomach"
		if(BODY_ZONE_HEAD)
			return "head"
		if(BODY_ZONE_R_LEG)
			return "leg"
		if(BODY_ZONE_L_LEG)
			return "leg"
		if(BODY_ZONE_R_ARM)
			return "foreleg"
		if(BODY_ZONE_L_ARM)
			return "foreleg"

	return ..()

/mob/living/simple_animal/hostile/retaliate/rogue/bull
	icon = 'icons/roguetown/mob/monster/cow.dmi'
	name = "pied bull"
	mob_size = MOB_SIZE_LARGE
	desc = "A breed of cattle local to Azuria, known for its ability to produce a lot of milk. When they get too old, they are often fattened up for slaughter. Known for their spotted black and white patch."
	icon_state = "piedbull"
	icon_living = "piedbull"
	icon_dead = "piedbull_dead"
	icon_gib = "bull_gib"
	gender = MALE
	livestock_profile = /datum/livestock_profile/cattle/pied
	emote_hear = list("chews.")
	emote_see = list("shakes his head.", "chews his cud.")
	speak_chance = 1
	see_in_dark = 6
	base_intents = list(/datum/intent/simple/headbutt)
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1, /obj/item/alch/sinew = 2, /obj/item/natural/bone = 2, /obj/item/alch/viscera = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1,
						/obj/item/natural/hide=1, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 3, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2,
						/obj/item/natural/hide=2, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 4, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
	faction = list(FACTION_COWS)
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	attack_verb_continuous = "headbutts"
	attack_verb_simple = "headbutt"
	health = 150
	maxHealth = 150
	melee_damage_lower = 25
	melee_damage_upper = 50
	environment_smash = ENVIRONMENT_SMASH_NONE
	food_type = list(/obj/item/reagent_containers/food/snacks/grown/wheat,/obj/item/reagent_containers/food/snacks/grown/oat,/obj/item/reagent_containers/food/snacks/grown/maize,/obj/item/natural/hay)
	footstep_type = FOOTSTEP_MOB_SHOE
	pooptype = /obj/item/natural/poo/cow
	STACON = 20
	STASTR = 12
	STASPD = 2
	remains_type = /obj/effect/decal/remains/cow

	//new ai, old ai off
	ai_controller = /datum/ai_controller/generic
	move_base_delay = MOVEMENT_DELAY_SLOW

/mob/living/simple_animal/hostile/retaliate/rogue/bull/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/cow/aggro (1).ogg','sound/vo/mobs/cow/aggro (2).ogg','sound/vo/mobs/cow/aggro (3).ogg')
		if("pain")
			return pick('sound/vo/mobs/cow/pain (1).ogg','sound/vo/mobs/cow/pain (2).ogg')
		if("death")
			return pick('sound/vo/mobs/cow/death (1).ogg','sound/vo/mobs/cow/death (2).ogg')
		if("idle")
			return pick('sound/vo/mobs/cow/idle (1).ogg','sound/vo/mobs/cow/idle (2).ogg','sound/vo/mobs/cow/idle (3).ogg','sound/vo/mobs/cow/idle (4).ogg','sound/vo/mobs/cow/idle (5).ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/bull/taunted(mob/user)
	emote("aggro")
	ai_controller?.force_aggro(user)
	return

/mob/living/simple_animal/hostile/retaliate/bull/simple_limb_hit(zone)
	if(!zone)
		return ""
	switch(zone)
		if(BODY_ZONE_PRECISE_R_EYE)
			return "head"
		if(BODY_ZONE_PRECISE_L_EYE)
			return "head"
		if(BODY_ZONE_PRECISE_NOSE)
			return "snout"
		if(BODY_ZONE_PRECISE_MOUTH)
			return "snout"
		if(BODY_ZONE_PRECISE_SKULL)
			return "head"
		if(BODY_ZONE_PRECISE_EARS)
			return "head"
		if(BODY_ZONE_PRECISE_NECK)
			return "neck"
		if(BODY_ZONE_PRECISE_L_HAND)
			return "foreleg"
		if(BODY_ZONE_PRECISE_R_HAND)
			return "foreleg"
		if(BODY_ZONE_PRECISE_L_FOOT)
			return "leg"
		if(BODY_ZONE_PRECISE_R_FOOT)
			return "leg"
		if(BODY_ZONE_PRECISE_STOMACH)
			return "stomach"
		if(BODY_ZONE_HEAD)
			return "head"
		if(BODY_ZONE_R_LEG)
			return "leg"
		if(BODY_ZONE_L_LEG)
			return "leg"
		if(BODY_ZONE_R_ARM)
			return "foreleg"
		if(BODY_ZONE_L_ARM)
			return "foreleg"
	return ..()

/mob/living/simple_animal/hostile/retaliate/rogue/bull/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/ai_retaliate)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, typecacheof(food_type))

/mob/living/simple_animal/hostile/retaliate/rogue/cow/bullet
	name = "pied calf"
	plural_name = "pied calves"
	gender = MALE
	icon_state = "piedlet"
	icon_living = "piedlet"
	icon_dead = "piedlet_dead"
	icon_gib = "cowlet_gib"
	animal_species = null
	base_intents = list(/datum/intent/simple/headbutt)
	health = 20
	maxHealth = 20
	pass_flags = PASSTABLE | PASSMOB
	mob_size = MOB_SIZE_SMALL
	melee_damage_lower = 1
	melee_damage_upper = 6
	STACON = 5
	STASTR = 5
	STASPD = 5
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/bull

/mob/living/simple_animal/hostile/retaliate/rogue/cow/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/ai_retaliate)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, typecacheof(food_type))

/mob/living/simple_animal/hostile/retaliate/rogue/cow/red
	name = "red cow"
	desc = "A breed of cattle from Aavnr, known for their hardiness and the delicious meat they produce. They're larger and produce more delicious and firm meat, but produce very little milk. Cows are usually dehorned to make it easier to distinguish."
	icon_state = "redcow"
	icon_living = "redcow"
	icon_dead = "redcow_dead"
	livestock_profile = /datum/livestock_profile/cattle/red
	health = 100
	maxHealth = 100
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2, /obj/item/alch/sinew = 2, /obj/item/natural/bone = 2, /obj/item/alch/viscera = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 3,
						/obj/item/natural/hide=1, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 3, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 4,
						/obj/item/natural/hide=2, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 4, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
	childtype = list(/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet/red = 50, /mob/living/simple_animal/hostile/retaliate/rogue/cow/bullet/red = 50)

/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet/red
	name = "red calf"
	plural_name = "red calves"
	desc = "A breed of cattle from Aavnr, known for their hardiness and the delicious meat they produce. They're larger and produce more delicious and firm meat, but produce very little milk."
	icon_state = "redlet"
	icon_living = "redlet"
	icon_dead = "redlet_dead"
	livestock_profile = /datum/livestock_profile/cattle/red
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/cow/red

/mob/living/simple_animal/hostile/retaliate/rogue/cow/bullet/red
	name = "red calf"
	plural_name = "red calves"
	desc = "A breed of cattle from Aavnr, known for their hardiness and the delicious meat they produce. They're larger and produce more delicious and firm meat, but produce very little milk."
	icon_state = "redlet"
	icon_living = "redlet"
	icon_dead = "redlet_dead"
	livestock_profile = /datum/livestock_profile/cattle/red
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/bull/red

/mob/living/simple_animal/hostile/retaliate/rogue/bull/red
	name = "red bull"
	desc = "A breed of cattle from Aavnr, known for their hardiness and the delicious meat they produce. They're larger and produce more delicious and firm meat, but produce very little milk."
	icon_state = "redbull"
	icon_living = "redbull"
	icon_dead = "redbull_dead"
	livestock_profile = /datum/livestock_profile/cattle/red
	health = 180
	maxHealth = 180
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2, /obj/item/alch/sinew = 2, /obj/item/natural/bone = 2, /obj/item/alch/viscera = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 3,
						/obj/item/natural/hide=1, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 3, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 4,
						/obj/item/natural/hide=2, /obj/item/natural/bone = 2, /obj/item/alch/sinew = 4, /obj/item/alch/bone = 1, /obj/item/alch/viscera = 2)
