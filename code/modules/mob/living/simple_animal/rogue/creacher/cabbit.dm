/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit	//Technically mudcrab subtype, it's a rabbit though. Shrimpler that way.
	name = "cabbit"
	desc = "A cabbit, a particular favorite of local fauna; both as a pet and as a tasty meal."
	icon = 'icons/roguetown/mob/cabbit.dmi'
	icon_state = "cabbit"
	icon_living = "cabbit"
	icon_dead = "cabbit_dead"
	remains_type = /obj/effect/decal/remains/cabbit
	speak = list("Meow!", "Chk!", "Purr!", "Chrr!")
	speak_emote = list("chirrups", "meows")
	faction = list(FACTION_CABBITS)	//Snowflake code
	emote_hear = list("meows.", "clucks.")
	emote_see = list("brings their ears alert.", "scratches their ear with a hindleg.")
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 2)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 3, 
							/obj/item/alch/sinew = 1,
							/obj/item/alch/bone = 1,
							/obj/item/natural/fur/rabbit = 1,
							/obj/item/natural/rabbitsfoot = 0)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 4, 
							/obj/item/alch/sinew = 1,
							/obj/item/alch/bone = 1,
							/obj/item/natural/fur/rabbit = 1,
							/obj/item/natural/rabbitsfoot = 1)	//Rare rabbits foot for luck charm.

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/rabbit/rabbit_alert.ogg')
		if("pain")
			return pick('sound/vo/mobs/rabbit/rabbit_pain1.ogg', 'sound/vo/mobs/rabbit/rabbit_pain2.ogg')
		if("death")
			return pick('sound/vo/mobs/rabbit/rabbit_death.ogg')

/obj/effect/decal/remains/cabbit
	name = "remains"
	desc = "This pile of indistinct bones was once an adorable cabbit. The realm's endearment earned it no respite from the grave."
	gender = PLURAL
	icon = 'icons/roguetown/mob/cabbit.dmi'
	icon_state = "cabbit_remains"

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/death(gibbed)
	. = ..()
	if(!QDELETED(src) && !gibbed)
		src.AddComponent(/datum/component/deadite_animal_reanimation)

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit
	var/becomes_livestock = TRUE
	tame_chance = 25
	bonus_tame_chance = 15

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tamed(mob/user)
	if(!becomes_livestock || stat == DEAD)
		return ..()
	var/pen_type = prob(50) ? /mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame : /mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/male
	var/mob/living/simple_animal/pen_cabbit = new pen_type(loc)
	pen_cabbit.tamed(user)
	qdel(src)

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame
	name = "cabbit doe"
	gender = FEMALE
	tame = TRUE
	pet_passive = TRUE
	becomes_livestock = FALSE
	tame_chance = 0
	bonus_tame_chance = 0
	livestock_profile = /datum/livestock_profile/cabbit
	food_type = CABBIT_DIET
	ai_controller = /datum/ai_controller/generic
	animal_species = /mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/male
	childtype = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/kit = 50,
		/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/kit/male = 50,
	)
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 1)
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 1,
		/obj/item/natural/bone = 1,
	)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 2,
		/obj/item/natural/bone = 1,
	)

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/ai_retaliate)
	ai_controller?.set_blackboard_key(BB_BASIC_FOODS, typecacheof(food_type))
	if(!adult_growth && prob(CABBIT_FUR_CHANCE))
		butcher_results[/obj/item/natural/fur/rabbit] = 1
		perfect_butcher_results[/obj/item/natural/fur/rabbit] = 1

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/male
	name = "cabbit buck"
	gender = MALE

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/kit
	name = "cabbit kit"
	desc = "A young cabbit, not yet grown."
	health = CABBIT_KIT_HEALTH
	maxHealth = CABBIT_KIT_HEALTH
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 1)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit = 1)

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/kit/Initialize(mapload)
	. = ..()
	var/matrix/small = matrix()
	small.Scale(CABBIT_KIT_SCALE)
	transform = small

/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/kit/male
	gender = MALE
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/male
