/obj/item/reagent_containers/powder
	name = "default powder"
	desc = ""
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "spice"
	item_state = "spice"
	possible_transfer_amounts = list()
	volume = 15
	grid_width = 32
	grid_height = 32
	dropshrink = 0.75

/obj/item/reagent_containers/powder/spice
	name = "spice"
	sellprice = 5
	illegal_drug = TRUE
	smuggling_value = SMUGGLING_PAY_SPICE
	desc = "A ubiquitous narcotic, usually taken in a powdered form."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "spice"
	item_state = "spice"
	possible_transfer_amounts = list()
	volume = 15
	list_reagents = list(/datum/reagent/druqks = 15)
	grind_results = list(/datum/reagent/druqks = 15)
	materia = list(/datum/materia_aspect/air)

/datum/reagent/druqks
	name = "Drukqs"
	description = ""
	color = "#60A584" // rgb: 96, 165, 132
	overdose_threshold = 16
	metabolization_rate = 0.2

/datum/reagent/druqks/overdose_process(mob/living/M)
	M.adjustOrganLoss(ORGAN_SLOT_BRAIN, 2)
	M.adjustToxLoss(3, 0)
	..()
	. = 1

/datum/reagent/druqks/on_mob_life(mob/living/carbon/M)
	M.set_drugginess(30)
	if(prob(5))
		if(M.gender == FEMALE)
			M.emote(pick("twitch_s","giggle"))
		else
			M.emote(pick("twitch_s","chuckle"))
	if(M.reagents.has_reagent(/datum/reagent/starsugar) || M.reagents.has_reagent(/datum/reagent/herozium) || M.reagents.has_reagent(/datum/reagent/moondust_purest))
		if(HAS_TRAIT(M, TRAIT_CRACKHEAD))
			M.reagents.remove_reagent(/datum/reagent/starsugar, 3) // lets Baothans stack it less effectively, but they still can. starsugar + herozium is very, very OP - if it's only available in short bursts it's not as bad. this gives you a short bit of time with it in exchange for a lot of devotion or mammon, so you can use it to reposition quickly but not really in combat.
			M.reagents.remove_reagent(/datum/reagent/herozium, 3)
			M.reagents.remove_reagent(/datum/reagent/moondust_purest, 3)
		else
			M.reagents.remove_reagent(/datum/reagent/starsugar, 6)
			M.reagents.remove_reagent(/datum/reagent/herozium, 6)
			M.reagents.remove_reagent(/datum/reagent/moondust_purest, 6)
	M.sate_addiction(/datum/charflaw/addiction/junkie)
	M.apply_status_effect(/datum/status_effect/buff/druqks)
	..()

/atom/movable/screen/fullscreen/druqks
	icon_state = "spa"
	plane = FLOOR_PLANE
	layer = ABOVE_OPEN_TURF_LAYER
	blend_mode = 0
	show_when_dead = FALSE

/datum/reagent/druqks/overdose_start(mob/living/M)
	M.visible_message(span_warning("Blood runs from [M]'s nose."))

/datum/reagent/druqks/on_mob_metabolize(mob/living/M)
	M.overlay_fullscreen("druqk", /atom/movable/screen/fullscreen/druqks)
	M.set_drugginess(30)
	if(M.client)
		ADD_TRAIT(M, TRAIT_DRUQK, "based")
		SSdroning.area_entered(get_area(M), M.client)
//			if(M.client.screen && M.client.screen.len)
//				var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in M.client.screen
//				PM.backdrop(M.client.mob)

/datum/reagent/druqks/on_mob_end_metabolize(mob/living/M)
	M.clear_fullscreen("druqk")
	M.set_drugginess(0)
	M.remove_status_effect(/datum/status_effect/buff/druqks)
	if(M.client)
		REMOVE_TRAIT(M, TRAIT_DRUQK, "based")
		SSdroning.play_area_sound(get_area(M), M.client)
//		if(M.client.screen && M.client.screen.len)
///			var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in M.client.screen
//			PM.backdrop(M.client.mob)

/obj/item/reagent_containers/powder/throw_impact(atom/hit_atom, datum/thrownthing/thrownthing)
	. = ..()
	///if the thrown object's target zone isn't the head
	if(thrownthing.target_zone != BODY_ZONE_PRECISE_NOSE)
		return
	if(iscarbon(hit_atom))
		var/mob/living/carbon/C = hit_atom
		if(canconsume(C, silent = TRUE))
			if(reagents.total_volume)
				playsound(C, 'sound/items/sniff.ogg', 100, FALSE)
				record_round_statistic(STATS_DRUGS_SNORTED)
				reagents.trans_to(C, 1, transfered_by = thrownthing.thrower, method = "swallow")
	qdel(src)

/obj/item/reagent_containers/powder/attack(mob/M, mob/user, def_zone)
	if(!canconsume(M, user))
		return FALSE
	if(M == user)
		M.visible_message(span_notice("[user] sniffs [src]."))
	else
		if(iscarbon(M))
			var/mob/living/carbon/C = M
			var/obj/item/bodypart/CH = C.get_bodypart(BODY_ZONE_HEAD)
			if(!CH)
				to_chat(user, span_warning("[C.p_theyre(TRUE)] missing something."))
			if(!C.can_smell())
				to_chat(user, span_warning("[C.p_theyre(TRUE)] has no nose!"))
			user.visible_message(span_danger("[user] attempts to force [C] to inhale [src]."), \
								span_danger("[user] attempts to force me to inhale [src]!"))
			if(C.cmode)
				if(!CH.grabbedby)
					to_chat(user, span_info("[C.p_they(TRUE)] steals [C.p_their()] face from it."))
					return FALSE
			if(!do_mob(user, M, 10))
				return FALSE

	playsound(M, 'sound/items/sniff.ogg', 100, FALSE)
	record_round_statistic(STATS_DRUGS_SNORTED)

	if(reagents.total_volume)
		reagents.trans_to(M, reagents.total_volume, transfered_by = user, method = "swallow")
		SEND_SIGNAL(M, COMSIG_DRUG_SNIFFED, user)
		record_featured_stat(FEATURED_STATS_CRIMINALS, user)
		record_round_statistic(STATS_DRUGS_SNORTED)
	qdel(src)
	return TRUE

/*
/obj/item/reagent_containers/pill/afterattack(obj/target, mob/user , proximity)
	. = ..()
	if(!proximity)
		return
	if(!dissolvable || !target.is_refillable())
		return
	if(target.is_drainable() && !target.reagents.total_volume)
		to_chat(user, span_warning("[target] is empty! There's nothing to dissolve [src] in."))
		return

	if(target.reagents.holder_full())
		to_chat(user, span_warning("[target] is full."))
		return

	user.visible_message(span_warning("[user] slips something into [target]!"), span_notice("I dissolve [src] in [target]."), null, 2)
	reagents.trans_to(target, reagents.total_volume, transfered_by = user)
	qdel(src)
*/
/obj/item/reagent_containers/powder/flour
	name = "powder"
	desc = ""
	gender = PLURAL
	icon_state = "flour"
	list_reagents = list(/datum/reagent/floure = 1)
	grind_results = list(/datum/reagent/floure = 10)
	volume = 1
	sellprice = 0

/obj/item/reagent_containers/powder/rocknut
	name = "rocknut powder"
	desc = "Coarsely powdered rocknuts, ready to be rolled into a zig or made into azurian pesto!"
	gender = PLURAL
	icon_state = "rocknut"
	volume = 1
	sellprice = 0

/obj/item/reagent_containers/powder/rocknut/Initialize(mapload)
	. = ..()
	var/static/list/slapcraft_recipe_list = list(
		/datum/crafting_recipe/roguetown/cooking/rocknutdry,
		)

	AddElement(
		/datum/element/slapcrafting,\
		slapcraft_recipes = slapcraft_recipe_list,\
		)

/datum/reagent/floure
	name = "flour"
	description = ""
	color = "#FFFFFF" // rgb: 96, 165, 132

/datum/reagent/floure/on_mob_life(mob/living/carbon/M)
	if(prob(30))
		M.confused = max(M.confused+3,0)
	M.emote(pick("cough"))
	..()

/obj/item/reagent_containers/powder/flour/throw_impact(atom/hit_atom, datum/thrownthing/thrownthing)
	new /obj/effect/decal/cleanable/food/flour(get_turf(src))
	..()
	qdel(src)

/datum/chemical_reaction/graintopowder
	name = "Powder Piling"
	id = "powderpiling"
	required_reagents = list(/datum/reagent/floure = 10)

/datum/chemical_reaction/graintopowder/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i = 1, i <= created_volume, i++)
		new /obj/item/reagent_containers/powder/flour(location)

/obj/item/reagent_containers/powder/salt
	name = "salt"
	desc = "A small mound of finely powdered salt; a commodity as valuable as it is essential."
	gender = PLURAL
	icon_state = "salt"
	list_reagents = list(/datum/reagent/consumable/sodiumchloride = 15)
	grind_results = list(/datum/reagent/consumable/sodiumchloride = 15)
	volume = 1

/obj/item/reagent_containers/powder/salt/throw_impact(atom/hit_atom, datum/thrownthing/thrownthing)
	new /obj/effect/decal/cleanable/food/salt(get_turf(src))
	..()
	qdel(src)

/obj/item/reagent_containers/powder/ozium
	name = "ozium"
	smuggling_value = SMUGGLING_PAY_OZIUM
	desc = "A fine powder known to numb the mind and senses. With enough of this, there is \
	no woe great enough to be wholly unbearable."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "ozium"
	possible_transfer_amounts = list()
	volume = 15
	list_reagents = list(/datum/reagent/ozium = 15)
	grind_results = list(/datum/reagent/ozium = 15)
	sellprice = 5
	materia = list(/datum/materia_aspect/air)

/datum/reagent/ozium
	name = "Ozium"
	description = ""
	color = "#a5606f" // rgb: 96, 165, 132
	overdose_threshold = 16
	metabolization_rate = 0.2
	taste_description = "a bitter numbness"

/datum/reagent/ozium/overdose_process(mob/living/M)
	M.adjustToxLoss(3, 0)
	..()
	. = 1

/datum/reagent/ozium/on_mob_life(mob/living/carbon/M)
	sleepless_drug_up(M)
	M.sate_addiction(/datum/charflaw/addiction/junkie)
	M.apply_status_effect(/datum/status_effect/buff/ozium)
	..()

/datum/reagent/ozium/overdose_start(mob/living/M)
	M.playsound_local(M, 'sound/misc/heroin_rush.ogg', 100, FALSE)
	M.visible_message(span_warning("Blood runs from [M]'s nose."))

/datum/reagent/allspice
	name = "allspice"
	description = "A blend of toasted spices, temptingly aromatic to the senses."
	color = "#CE8C33"
	overdose_threshold = 0
	metabolization_rate = 1
	taste_description = "fragrant spiciness"

/datum/reagent/allspice/on_mob_life(mob/living/carbon/M)
	M.apply_status_effect(/datum/status_effect/buff/greatmealbuff)
	return ..()

/obj/item/reagent_containers/powder/moondust
	name = "moondust"
	smuggling_value = SMUGGLING_PAY_MOONDUST
	desc = "A mound of iridescent white powder with an acrid, potent scent that numbs your nostrils."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "moondust"
	possible_transfer_amounts = list()
	volume = 15
	list_reagents = list(/datum/reagent/moondust = 15)
	grind_results = list(/datum/reagent/moondust = 15)
	sellprice = 5
	materia = list(/datum/materia_aspect/air)

/datum/reagent/moondust
	name = "moondust"
	description = ""
	color = "#f9e5fd"
	overdose_threshold = 24
	metabolization_rate = 0.2
	taste_description = "numbness and the moon"

/datum/reagent/moondust/overdose_process(mob/living/M)
	M.adjustToxLoss(3, 0)
	..()
	. = 1

/datum/reagent/moondust/on_mob_metabolize(mob/living/M)
	M.flash_fullscreen("whiteflash")
	animate(M.client, pixel_y = 1, time = 1, loop = -1, flags = ANIMATION_RELATIVE)
	animate(pixel_y = -1, time = 1, flags = ANIMATION_RELATIVE)

/datum/reagent/moondust/on_mob_end_metabolize(mob/living/M)
	animate(M.client)

/datum/reagent/moondust/on_mob_life(mob/living/carbon/M)
	narcolepsy_drug_up(M)
	M.sate_addiction(/datum/charflaw/addiction/junkie)
	M.apply_status_effect(/datum/status_effect/buff/moondust)
	if(prob(10))
		M.flash_fullscreen("whiteflash")
	..()

/datum/reagent/moondust/overdose_start(mob/living/M)
	M.playsound_local(M, 'sound/misc/heroin_rush.ogg', 100, FALSE)
	M.visible_message(span_warning("Blood runs from [M]'s nose."))

/obj/item/reagent_containers/powder/moondust_purest
	name = "moondust"
	smuggling_value = SMUGGLING_PAY_MOONDUST_PUREST
	desc = "A spectacularly glittering pile of flaky, iridescent powder! This is a remarkably pure sample - \
	more valuable than gold to any addict, and highly sought after!"
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "moondust_purest"
	possible_transfer_amounts = list()
	volume = 18
	list_reagents = list(/datum/reagent/moondust_purest = 18)
	grind_results = list(/datum/reagent/moondust_purest = 15)
	materia = list(/datum/materia_aspect/air, /datum/materia_aspect/lunar)

/datum/reagent/moondust_purest
	name = "Purest Moondust"
	description = ""
	color = "#e7ade9"
	overdose_threshold = 20
	metabolization_rate = 0.2
	taste_description = "sheer, unadulterated energy"

/datum/reagent/moondust_purest/overdose_process(mob/living/M)
	M.adjustToxLoss(3, 0)
	..()
	. = 1

/datum/reagent/moondust_purest/on_mob_metabolize(mob/living/M)
	M.playsound_local(M, 'sound/ravein/small/hello_my_friend.ogg', 100, FALSE)
	M.flash_fullscreen("whiteflash")
	animate(M.client, pixel_y = 1, time = 1, loop = -1, flags = ANIMATION_RELATIVE)
	animate(pixel_y = -1, time = 1, flags = ANIMATION_RELATIVE)

/datum/reagent/moondust_purest/on_mob_end_metabolize(mob/living/M)
	animate(M.client)

/datum/reagent/moondust_purest/on_mob_life(mob/living/carbon/M)
	narcolepsy_drug_up(M)
	if(M.reagents.has_reagent(/datum/reagent/moondust))
		if(!HAS_TRAIT(M, TRAIT_CRACKHEAD))
			M.Sleeping(40, 0)
	if(M.reagents.has_reagent(/datum/reagent/herozium) || M.reagents.has_reagent(/datum/reagent/druqks) || M.reagents.has_reagent(/datum/reagent/starsugar))
		if(HAS_TRAIT(M, TRAIT_CRACKHEAD))
			M.reagents.remove_reagent(/datum/reagent/starsugar, 3) // lets Baothans stack it less effectively, but they still can. starsugar + herozium is very, very OP - if it's only available in short bursts it's not as bad. this gives you a short bit of time with it in exchange for a lot of devotion or mammon, so you can use it to reposition quickly but not really in combat.
			M.reagents.remove_reagent(/datum/reagent/druqks, 3)
			M.reagents.remove_reagent(/datum/reagent/herozium, 3)
		else
			M.reagents.remove_reagent(/datum/reagent/starsugar, 6)
			M.reagents.remove_reagent(/datum/reagent/druqks, 6)
			M.reagents.remove_reagent(/datum/reagent/herozium, 6)
	M.sate_addiction(/datum/charflaw/addiction/junkie)
	M.apply_status_effect(/datum/status_effect/buff/moondust_purest)
	if(prob(20))
		M.flash_fullscreen("whiteflash")
	..()

/datum/reagent/moondust_purest/overdose_start(mob/living/M)
	M.playsound_local(M, 'sound/misc/heroin_rush.ogg', 100, FALSE)
	M.visible_message(span_warning("Blood runs from [M]'s nose."))


/obj/item/reagent_containers/powder/starsugar
	name = "starsugar"
	sellprice = 15
	illegal_drug = TRUE
	desc = "A powerful stimulant. Brings you closer to feeling as She does. Taboo and illegal in many places."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "starsugar"
	item_state = "starsugar"
	possible_transfer_amounts = list()
	volume = 15
	list_reagents = list(/datum/reagent/starsugar = 15, /datum/reagent/consumable/nutriment = 24) // monster and newports diet
	grind_results = list(/datum/reagent/starsugar = 15)
	materia = list(/datum/materia_aspect/air)

/datum/reagent/starsugar
	name = "starsugar"
	description = ""
	color = "#e47cdf"
	overdose_threshold = 20
	metabolization_rate = 0.5

/datum/reagent/starsugar/on_mob_metabolize(mob/living/L)
	..()
	L.playsound_local(L, 'sound/ravein/small/hello_my_friend.ogg', 100, FALSE)
	L.flash_fullscreen("whiteflash")
	animate(L.client, pixel_y = 1, time = 1, loop = -1, flags = ANIMATION_RELATIVE)
	animate(pixel_y = -1, time = 1, flags = ANIMATION_RELATIVE)

/datum/reagent/starsugar/on_mob_end_metabolize(mob/living/L)
	L.remove_status_effect(/datum/status_effect/buff/starsugar)
	L.remove_movespeed_modifier(type)
	animate(L.client)
	..()

/datum/reagent/starsugar/on_mob_life(mob/living/carbon/M)
	var/high_message = pick("You feel hyper.", "You feel like you need to go faster.", "You feel like you can run the world.")
	if(prob(5))
		to_chat(M, "<span class='notice'>[high_message]</span>")
	M.AdjustStun(-40, FALSE)
	M.AdjustKnockdown(-40, FALSE)
	M.AdjustUnconscious(-40, FALSE)
	M.AdjustParalyzed(-40, FALSE)
	M.AdjustImmobilized(-40, FALSE)
	M.adjustStaminaLoss(-2, 0)
	M.Jitter(2)
	if(M.reagents.has_reagent(/datum/reagent/herozium) || M.reagents.has_reagent(/datum/reagent/druqks) || M.reagents.has_reagent(/datum/reagent/moondust_purest))
		if(HAS_TRAIT(M, TRAIT_CRACKHEAD))
			M.reagents.remove_reagent(/datum/reagent/herozium, 3) // lets Baothans stack it less effectively, but they still can. starsugar + herozium is very, very OP - if it's only available in short bursts it's not as bad. this gives you a short bit of time with it in exchange for a lot of devotion or, so you can use it to reposition quickly but not really in combat.
			M.reagents.remove_reagent(/datum/reagent/druqks, 3)
			M.reagents.remove_reagent(/datum/reagent/moondust_purest, 3)
		else
			M.reagents.remove_reagent(/datum/reagent/herozium, 6)
			M.reagents.remove_reagent(/datum/reagent/druqks, 6)
			M.reagents.remove_reagent(/datum/reagent/moondust_purest, 6)
	if(prob(5))
		M.emote(pick("twitch", "shiver", "sniff"))
	narcolepsy_drug_up(M)
	M.sate_addiction(/datum/charflaw/addiction/junkie)
	M.apply_status_effect(/datum/status_effect/buff/starsugar)
	if(prob(20))
		M.flash_fullscreen("whiteflash")
	..()
	..()
	. = 1

/datum/reagent/starsugar/overdose_process(mob/living/M)
	M.playsound_local(M, 'sound/misc/heroin_rush.ogg', 100, FALSE)
	M.visible_message(span_warning("Blood runs from [M]'s nose."))
	if((M.mobility_flags & MOBILITY_MOVE) && !ismovableatom(M.loc))
		for(var/i in 1 to 4)
			step(M, pick(GLOB.cardinals))
	if(prob(20))
		M.emote("laugh")
	if(prob(15))
		M.visible_message("<span class='danger'>[M]'s face turns pale and sweaty!</span>")
		M.drop_all_held_items()
	..()
	M.adjustToxLoss(4, 0)
	. = 1

/obj/item/reagent_containers/food/snacks/skysugarbase
	name = "panacea of skysugar"
	illegal_drug = TRUE
	desc = "A combination of perplexingly diverse ingredients, that - when specifically boiled in fat - merges together to create an \
	alchemically pure substance. South of Azuria's border, it's known as 'skysugar'; a Pestran heresy, rumored to've originally been \
	brewed to cure that which even a quicksilver poultice couldn't mend. Despite its fruity aroma, it probably shouldn't be nibbled at."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "lux_impure_combo"
	w_class = WEIGHT_CLASS_SMALL
	faretype = FARE_IMPOVERISHED
	rotprocess = SHELFLIFE_DECENT
	eat_effect = /datum/status_effect/debuff/uncookedfood
	tastes = list("a horrifically bad idea" = 1, "slightly fruity aftertaste" = 1)
	bitesize = 2
	list_reagents = list(/datum/reagent/toxin/killersice = 1, /datum/reagent/starsugar = 8, /datum/reagent/water = 7, /datum/reagent/consumable/nutriment = 3) //Feeling a little.. under the weather?
	sellprice = 23

/obj/item/reagent_containers/food/snacks/skysugarslab
	dish_type = DISH_MEAT
	name = "skysugar slab"
	illegal_drug = TRUE
	desc = "A crystalline brick that radiates with an almost-ethereal hue, yet to be broken up at an alchemical lab. They call \
	it 'luchtblauw' in Old Azurian; alchemically purified starsugar, to a ninth-of-a-hundreth dram. Born of a Pestran heresy, this \
	mysterious substance is both ludicrously potent and condemned by the Church. Even so, it's worth its weight in gold; and in the \
	hands of a yeoman willing to 'break bad', it can be sold to an amoral Merchant or Bathmatron for a hefty sum."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "lux_slab"
	w_class = WEIGHT_CLASS_SMALL
	gender = PLURAL
	bitesize = 7
	faretype = FARE_IMPOVERISHED //Have you ever tried eating a solid chunk of soul-meth, before?
	tastes = list("a slightly less bad idea" = 1, "shards of fruit-tinged glass" = 1)
	list_reagents = list(/datum/reagent/starsugar = 16, /datum/reagent/water = 6, /datum/reagent/consumable/nutriment = 6)
	grind_results = list(/datum/reagent/starsugar = 98) //Add a custom reagent if you wish. I think that'd be pretty cool.
	sellprice = 137
	drop_sound = 'sound/foley/dropsound/glass_drop.ogg'

/obj/item/reagent_containers/powder/starsugar/skysugar
	name = "skysugar"
	illegal_drug = TRUE
	smuggling_value = SMUGGLING_PAY_SKYSUGAR
	desc = "A crystalline powder that radiates with an almost-ethereal hue, and feels deathly cold to the touch. They call \
	it 'luchtblauw' in Old Azurian; alchemically purified starsugar, to a ninth-of-a-hundreth dram. Born of a Pestran heresy, this \
	mysterious substance is both ludicrously potent and condemned by the Church. Even so, it's worth its weight in gold; and in the \
	hands of a yeoman willing to 'break bad', it can be sold to an amoral Merchant or Bathmatron for a hefty sum."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "lux_powder"
	item_state = "lux_powder"
	possible_transfer_amounts = list()
	volume = 38
	list_reagents = list(/datum/reagent/starsugar = 38, /datum/reagent/consumable/nutriment = 38) //Yeah, psyence!
	grind_results = list(/datum/reagent/starsugar = 38)
	sellprice = 123 //Tight, tight, tight! Blue, red, green; whatever, man, just bring me more!
	drop_sound = 'sound/foley/dropsound/glass_drop.ogg'

/datum/reagent/herozium
	name = "herozium"
	description = ""
	reagent_state = LIQUID
	color = "#ff6207"
	overdose_threshold = 20
	metabolization_rate = 0.5

/obj/item/reagent_containers/powder/herozium
	name = "herozium"
	sellprice = 15
	illegal_drug = TRUE
	smuggling_value = SMUGGLING_PAY_HEROZIUM
	desc = "Sweet unfeeling. Do you like to hurt other people? Outright banned and controlled in most regions."
	icon = 'icons/roguetown/items/produce.dmi'
	icon_state = "herozium"
	item_state = "herozium"
	possible_transfer_amounts = list()
	volume = 15
	list_reagents = list(/datum/reagent/herozium = 15)
	grind_results = list(/datum/reagent/herozium = 15)
	materia = list(/datum/materia_aspect/air)

/atom/movable/screen/fullscreen/herozium
	icon = 'icons/roguetown/maniac/fullscreen_wakeup.dmi'
	icon_state = "wake_up"
	plane = FLOOR_PLANE
	layer = ABOVE_OPEN_TURF_LAYER
	blend_mode = 0
	show_when_dead = FALSE


/datum/reagent/herozium/on_mob_life(mob/living/carbon/M)
	M.jitteriness = 0
	M.confused = 0
	M.disgust = 0
	M.set_drugginess(30)
	M.overlay_fullscreen("herozium", /atom/movable/screen/fullscreen/herozium)
	M.apply_status_effect(/datum/status_effect/buff/herozium)
	if(M.reagents.has_reagent(/datum/reagent/ozium))
		if(!HAS_TRAIT(M, TRAIT_CRACKHEAD))
			M.Sleeping(80, 0)
	if(M.reagents.has_reagent(/datum/reagent/starsugar) || M.reagents.has_reagent(/datum/reagent/druqks) || M.reagents.has_reagent(/datum/reagent/moondust_purest))
		if(HAS_TRAIT(M, TRAIT_CRACKHEAD))
			M.reagents.remove_reagent(/datum/reagent/starsugar, 3) // lets Baothans stack it less effectively, but they still can. starsugar + herozium is very, very OP - if it's only available in short bursts it's not as bad. this gives you a short bit of time with it in exchange for a lot of devotion or mammon, so you can use it to reposition quickly but not really in combat.
			M.reagents.remove_reagent(/datum/reagent/druqks, 3)
			M.reagents.remove_reagent(/datum/reagent/moondust_purest, 3)
		else
			M.reagents.remove_reagent(/datum/reagent/starsugar, 6)
			M.reagents.remove_reagent(/datum/reagent/druqks, 6)
			M.reagents.remove_reagent(/datum/reagent/moondust_purest, 6)
	if(prob(15))
		M.playsound_local(M, 'sound/misc/heroin_rush.ogg', 100, FALSE)
	M.sate_addiction(/datum/charflaw/addiction/junkie)
	..()
	. = 1


/datum/reagent/herozium/on_mob_end_metabolize(mob/living/M)
	M.clear_fullscreen("herozium")
	M.set_drugginess(0)
	M.remove_status_effect(/datum/status_effect/buff/herozium)
	if(M.client)
		SSdroning.play_area_sound(get_area(M), M.client)

/datum/reagent/herozium/overdose_process(mob/living/M)
	if(prob(30))
		var/reaction = rand(1,3)
		switch(reaction)
			if(1)
				M.emote("gag")
				M.adjustToxLoss(2, 50)
			if(2)
				M.emote("snore")
				M.Dizzy(25)
			if(3)
				M.emote("yawn")
				M.adjustToxLoss(4, 30)
	M.adjustOxyLoss(4, 0)
	..()
	. = 1
