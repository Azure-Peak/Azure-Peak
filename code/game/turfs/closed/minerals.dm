/**********************Mineral deposits**************************/

/turf/closed/mineral //wall piece
	name = "rock"
	desc = "Lichens and moss cling to the jagged contours of the rock face. It is slick with moisture and exudes the heavy odors of dirt, minerals, and petrichor."
	icon = 'icons/turf/mining.dmi'
	icon_state = "rock"
	var/smooth_icon = 'icons/turf/smoothrocks.dmi'
	smooth = SMOOTH_MORE|SMOOTH_BORDER
	flags_1 = CHECK_RICOCHET_1
	canSmoothWith = null
	baseturfs = /turf/open/floor/rogue/naturalstone
	opacity = 1
	density = TRUE
//	layer = EDGED_TURF_LAYER
	temperature = TCMB
	var/environment_type = "asteroid"
	var/turf/open/floor/turf_type = /turf/open/floor
	var/obj/item/mineralType = null
	var/obj/item/natural/rock/rockType = null
	var/mob/living/lastminer //for xp gain and luck shenanigans
	var/mineralAmt = 3
	var/spread = 0 //will the seam spread?
	var/spreadChance = 0 //the percentual chance of an ore spreading to the neighbouring tiles
	var/last_act = 0
	var/scan_state = "" //Holder for the image we display when we're pinged by a mining scanner
	var/defer_change = 0
	blade_dulling = DULLING_PICK
	max_integrity = 1000
	break_sound = 'sound/combat/hits/onstone/stonedeath.ogg'
	attacked_sound = list('sound/combat/hits/onrock/onrock (1).ogg', 'sound/combat/hits/onrock/onrock (2).ogg', 'sound/combat/hits/onrock/onrock (3).ogg', 'sound/combat/hits/onrock/onrock (4).ogg')
	neighborlay = "dirtedge"

/turf/closed/mineral/Initialize(mapload)
	if (!canSmoothWith)
		canSmoothWith = list(/turf/closed/mineral, /turf/closed/indestructible)
//	var/matrix/M = new
//	M.Translate(-4, -4)
//	transform = M
	icon = smooth_icon
	. = ..()

/turf/closed/mineral/Destroy()
	. = ..()
	lastminer = null

/turf/closed/mineral/LateInitialize()
	. = ..()
	if (mineralType && mineralAmt && spread && spreadChance)
		for(var/dir in GLOB.cardinals)
			if(prob(spreadChance))
				var/turf/T = get_step(src, dir)
				if(istype(T, /turf/closed/mineral/random))
					Spread(T)
	var/turf/open/transparent/openspace/target = get_step_multiz(src, UP)
	if(istype(target))
		target.ChangeTurf(/turf/open/floor/rogue/naturalstone)

/turf/closed/mineral/get_smooth_underlay_icon(mutable_appearance/underlay_appearance, turf/asking_turf, adjacency_dir)
	if(turf_type)
		underlay_appearance.icon = initial(turf_type.icon)
		underlay_appearance.icon_state = initial(turf_type.icon_state)
		return TRUE
	return ..()

// This is snowflaked bump code for mineral walls. Bumping into walls allows you to mine them, if you have apprentice+ skill.
// My wrists hurt. Let us have this. okay?
/turf/closed/mineral/Bumped(atom/movable/AM)
	. = ..()

	if(!ishuman(AM))
		return
	var/mob/living/carbon/human/user = AM
	var/obj/item = user.get_active_held_item()

	if(istype(user.used_intent, /datum/intent/pick) && (user.get_skill_level(/datum/skill/labor/mining) >= SKILL_LEVEL_APPRENTICE))
		if(!do_after(user, 1 SECONDS, TRUE, src, TRUE, null, TRUE))
			return
		if(!ismineralturf(src))
			return
		attackby(item, user, multiplier = 2)
	if(user.used_intent.type == /datum/intent/drill && (user.get_skill_level(/datum/skill/labor/mining) >= SKILL_LEVEL_APPRENTICE) && (istype(item, /obj/item/rogueweapon/contraption/pick/drill)))
		var/obj/item/rogueweapon/contraption/pick/drill/drillitem = item
		if(drillitem.current_charge < 10)
			to_chat(user, span_notice("Not enough fuel!"))
			return
		if(!do_after(user, 1 SECONDS, TRUE, src, TRUE, null, TRUE))
			return
		if(!ismineralturf(src))
			return
		attackby(drillitem, user, multiplier = 2) //higherimpact
		drillitem.current_charge -= 10

	return

/turf/closed/mineral/attackby(obj/item/I, mob/user, params, multiplier)
	if (!user.IsAdvancedToolUser())
		to_chat(usr, span_warning("I don't have the dexterity to do this!"))
		return
	lastminer = user
	..()
	if(turf_flags & TURF_UNBREAKABLE)
		return
	if(istype(I, /obj/item/rogueweapon/pick)||istype(I, /obj/item/rogueweapon/contraption/pick/drill))
		if(!isliving(user))
			return

		var/mob/living/L = user
		user.doing = FALSE
		if(istype(I, /obj/item/rogueweapon/contraption/pick/drill)&& L.used_intent.type == /datum/intent/drill)
			var/obj/item/rogueweapon/contraption/pick/drill/drillitem = I
			// we're holding a drill and on drill intent
			if (drillitem.current_charge < 1)
				to_chat(user, span_warning("Not enough fuel."))
				drillitem.ungrip(user)
				return
			while(density && user.Adjacent(src))
				if((L.energy > 0) && (do_after(user, CLICK_CD_RANGE, TRUE, src))&&(drillitem.current_charge > 2))
					..()
					drillitem.current_charge -= 1
					user.stamina_add(-10)//not using up as much stamina for a drill, instead using up charges
					if (drillitem.current_charge < 1)
						drillitem.ungrip(user, "it ran out of fuel")
					var/olddam = turf_integrity
					if(turf_integrity && turf_integrity > 10)
						if(turf_integrity < olddam)
							if(prob(50))
								if(user.Adjacent(src))
									var/obj/item/natural/stone/S = new(src)
									S.forceMove(get_turf(user))
						if(!density)
							break
				else
					break
		else
			// Makes more sense for the check since they always
			// become an open tile afterwards
			while(density && user.Adjacent(src))
				if((L.energy > 0) && (do_after(user, CLICK_CD_MELEE, TRUE, src)))
					..()
					var/olddam = turf_integrity
					if(turf_integrity && turf_integrity > 10)
						if(turf_integrity < olddam)
							if(prob(50))
								if(user.Adjacent(src))
									var/obj/item/natural/stone/S = new(src)
									S.forceMove(get_turf(user))
						if(!density)
							break
				else
					break

/turf/closed/mineral/attacked_by(obj/item/I, mob/living/user, multiplier)
	var/obj/item/rogueweapon/pick/pick = I
	if(istype(pick) && !mineralType)
		multiplier = (multiplier || 1) * pick.plain_rock_multiplier
	return ..(I, user, multiplier)

/turf/closed/mineral/attack_right(mob/user)
	var/obj/item = user.get_active_held_item()
	if(istype(user.used_intent, /datum/intent/pick) && (user.get_skill_level(/datum/skill/labor/mining) >= SKILL_LEVEL_APPRENTICE))
		if(do_after(user, 2 SECONDS, TRUE, src))
			if(!ismineralturf(src))
				return
			src.attackby(item, user, multiplier = 4)
			user.stamina_add(25)
	if(user.used_intent.type == /datum/intent/drill && (user.get_skill_level(/datum/skill/craft/engineering) >= SKILL_LEVEL_APPRENTICE) && (istype(item, /obj/item/rogueweapon/contraption/pick/drill)))
		var/obj/item/rogueweapon/contraption/pick/drill/drillitem = item
		if(drillitem.current_charge < 10)
			to_chat(user, span_notice("Not enough fuel!"))
			return
		if(do_after(user, 1.5 SECONDS, TRUE, src))
			if(!ismineralturf(src))
				return
			src.attackby(drillitem, user, multiplier = 5) //higherimpact
			user.stamina_add(5) //less stamina
			drillitem.current_charge -= 10
	..()

/turf/closed/mineral/turf_destruction(damage_flag)
	if(!(istype(src, /turf/closed)))
		return
	if(damage_flag == "blunt")
		var/obj/item/explo_mineral = mineralType
		var/explo_mineral_amount = mineralAmt
		var/obj/item/natural/rock/explo_rock = rockType
		ScrapeAway()
		var/turf/T = get_turf(src)
		if(T)
			GLOB.mined_resource_loc |= T
		queue_smooth_neighbors(src)
		new /obj/item/natural/stone(src)
		if(prob(30))
			new /obj/item/natural/stone(src)
		if (explo_mineral && (explo_mineral_amount > 0))
			if(prob(33)) //chance to spawn ore directly
				new explo_mineral(src)
			if(explo_rock)
				if(prob(23))
					new explo_rock(src)
			SSblackbox.record_feedback("tally", "ore_mined", explo_mineral_amount, explo_mineral)
		else
			return
	else
		if(lastminer.goodluck(2) && mineralType)
	//		to_chat(lastminer, span_notice("Bonus ducks!"))
			new mineralType(src)
		gets_drilled(lastminer)
		queue_smooth_neighbors(src)
	..()

/turf/closed/mineral/proc/gets_drilled(mob/living/user, triggered_by_explosion = FALSE, give_exp = TRUE)
	new /obj/item/natural/stone(src)
	var/autodestroy = FALSE
	var/weak_hp = FALSE
	if(!isnull(user))
		var/held = user.get_active_held_item()
		if(istype(held, /obj/item/rogueweapon/pick))
			var/obj/item/rogueweapon/pick/P = held
			autodestroy = P.auto_boulder
			if(P.weak_boulders)
				weak_hp = 20
	if(prob(30))
		new /obj/item/natural/stone(src)
	if (mineralType && (mineralAmt > 0))
		if(prob(33)) //chance to spawn ore directly
			new mineralType(src)
		if(rockType) //always spawn at least 1 rock
			new rockType(src, autodestroy, weak_hp)
			if(prob(23))
				new rockType(src, autodestroy, weak_hp)
		SSblackbox.record_feedback("tally", "ore_mined", mineralAmt, mineralType)
	else if(user?.goodluck(2))
		var/newthing = pickweight(list(/obj/item/natural/rock/salt = 2, /obj/item/natural/rock/iron = 1, /obj/item/natural/rock/coal = 2))
//		to_chat(user, "<span class='notice'>Bonus ducks!</span>")
		new newthing(src, autodestroy, weak_hp)
	var/flags = NONE
	if(defer_change) // TODO: make the defer change var a var for any changeturf flag
		flags = CHANGETURF_DEFER_CHANGE
	ScrapeAway(null, flags)
	addtimer(CALLBACK(src, PROC_REF(AfterChange)), 1, TIMER_UNIQUE)

/turf/closed/mineral/attack_animal(mob/living/simple_animal/user)
	if(user.melee_damage_upper && attacked_sound)
		playsound(src, attacked_sound, 100, FALSE)
	if((user.environment_smash & ENVIRONMENT_SMASH_WALLS) || (user.environment_smash & ENVIRONMENT_SMASH_RWALLS))
		gets_drilled(user)
	..()

/turf/closed/mineral/acid_melt()
	ScrapeAway()

/turf/closed/mineral/ex_act(severity, target)
	..()
	switch(severity)
		if(3)
			if (prob(75))
				gets_drilled(null, triggered_by_explosion = TRUE)
		if(2)
			if (prob(90))
				gets_drilled(null, triggered_by_explosion = TRUE)
		if(1)
			gets_drilled(null, triggered_by_explosion = TRUE)
	return

/turf/closed/mineral/Spread(turf/T)
	T.ChangeTurf(type)

/turf/closed/mineral/random
	///if this isn't empty, swaps to one of them via pickweight
	var/list/mineralSpawnChanceList = list()
	///the chance to swap to something useful
	var/mineralChance = 13
	var/display_icon_state = "rock"

/turf/closed/mineral/random/Initialize(mapload)

	mineralSpawnChanceList = typelist("mineralSpawnChanceList", mineralSpawnChanceList)

	if (display_icon_state)
		icon_state = display_icon_state
	. = ..()
	if (prob(mineralChance))
		var/path = pickweight(mineralSpawnChanceList)
		var/turf/T = ChangeTurf(path,null,CHANGETURF_IGNORE_AIR)

		if(ismineralturf(T))
			var/turf/closed/mineral/M = T
			M.mineralAmt = rand(1, 5)
			M.environment_type = src.environment_type
			M.turf_type = src.turf_type
			M.baseturfs = src.baseturfs
			src = M
			M.levelupdate()

/turf/closed/mineral/random/rogue
//	layer = ABOVE_MOB_LAYER
	name = "rock"
	desc = "Lichens and moss cling to the jagged contours of the rock face. It is slick with moisture and exudes the heavy odors of dirt, minerals, and petrichor."
	icon = 'icons/turf/roguewall.dmi'
	icon_state = "minrandbad"
	smooth = SMOOTH_TRUE | SMOOTH_MORE
	smooth_icon = 'icons/turf/walls/cwall.dmi'
	wallclimb = TRUE
	canSmoothWith = list(/turf/closed/mineral/random/rogue, /turf/closed/mineral/rogue)
	turf_type = /turf/open/floor/rogue/naturalstone
	above_floor = /turf/open/floor/rogue/naturalstone
	baseturfs = /turf/open/floor/rogue/naturalstone
	mineralSpawnChanceList = list(
		/turf/closed/mineral/rogue/salt = 5,
		/turf/closed/mineral/rogue/iron = 15,
		/turf/closed/mineral/rogue/copper = 10,
		/turf/closed/mineral/rogue/tin = 7,
		/turf/closed/mineral/rogue/coal = 25)
	mineralChance = 23


/turf/closed/mineral/random/rogue/med
	icon_state = "minrandmed"
	mineralChance = 10
	mineralSpawnChanceList = list(
		/turf/closed/mineral/rogue/salt = 5,
		/turf/closed/mineral/rogue/gold = 3,
		/turf/closed/mineral/rogue/silver = 2,
		/turf/closed/mineral/rogue/iron = 33,
		/turf/closed/mineral/rogue/elementalmote = 15,
		/turf/closed/mineral/rogue/cinnabar = 15,
		/turf/closed/mineral/rogue/copper = 15,
		/turf/closed/mineral/rogue/tin = 10,
		/turf/closed/mineral/rogue/coal = 14,
		/turf/closed/mineral/rogue/gem = 1)

/turf/closed/mineral/random/rogue/high
	icon_state = "minrandhigh"
	mineralChance = 33
	mineralSpawnChanceList = list(
		/turf/closed/mineral/rogue/elementalmote = 15,
		/turf/closed/mineral/rogue/cinnabar = 15,
		/turf/closed/mineral/rogue/salt = 5,
		/turf/closed/mineral/rogue/gold = 9,
		/turf/closed/mineral/rogue/silver = 5,
		/turf/closed/mineral/rogue/iron = 33,
		/turf/closed/mineral/rogue/copper = 20,
		/turf/closed/mineral/rogue/tin = 14,
		/turf/closed/mineral/rogue/coal = 19,
		/turf/closed/mineral/rogue/gem = 3)


//begin actual mineral turfs
/turf/closed/mineral/rogue
//	layer = ABOVE_MOB_LAYER
	name = "rock"
	desc = "Lichens and moss cling to the jagged contours of the rock face. It is slick with moisture and exudes the heavy odors of dirt, minerals, and petrichor."
	icon = 'icons/turf/roguewall.dmi'
	icon_state = "rockyash"
	smooth = SMOOTH_TRUE | SMOOTH_MORE
	smooth_icon = 'icons/turf/walls/cwall.dmi'
	wallclimb = TRUE
	canSmoothWith = list(/turf/closed/mineral/random/rogue, /turf/closed/mineral/rogue)
	turf_type = /turf/open/floor/rogue/naturalstone
	baseturfs = /turf/open/floor/rogue/naturalstone
	mineralAmt = 1
	above_floor = /turf/open/floor/rogue/naturalstone
	mineralType = null
	rockType = null
	spreadChance = 0
	spread = 0

/turf/closed/mineral/rogue/gold
	icon_state = "mingold"
	mineralType = /obj/item/rogueore/gold
	rockType = /obj/item/natural/rock/gold
	spreadChance = 5
	spread = 1

/turf/closed/mineral/rogue/silver
	icon_state = "mingold"
	mineralType = /obj/item/rogueore/silver
	rockType = /obj/item/natural/rock/silver
	spreadChance = 5
	spread = 1

/turf/closed/mineral/rogue/salt
	icon_state = "mingold"
	mineralType = /obj/item/reagent_containers/powder/salt
	rockType = /obj/item/natural/rock/salt
	spreadChance = 33
	spread = 15

/turf/closed/mineral/rogue/iron
	icon_state = "mingold"
	mineralType = /obj/item/rogueore/iron
	rockType = /obj/item/natural/rock/iron
	spreadChance = 23
	spread = 5

/turf/closed/mineral/rogue/copper
	icon_state = "mingold"
	mineralType = /obj/item/rogueore/copper
	rockType = /obj/item/natural/rock/copper
	spreadChance = 27
	spread = 8

/turf/closed/mineral/rogue/tin
	icon_state = "mingold"
	mineralType = /obj/item/rogueore/tin
	rockType = /obj/item/natural/rock/tin
	spreadChance = 15
	spread = 5

/turf/closed/mineral/rogue/coal
	icon_state = "mingold"
	mineralType = /obj/item/rogueore/coal
	rockType = /obj/item/natural/rock/coal
	spreadChance = 33
	spread = 11

/turf/closed/mineral/rogue/elementalmote //chance for elemental motes to drop, low, like with cinnabar
	icon_state = "mingold"
	mineralType = /obj/item/magic/elemental/mote
	rockType = /obj/item/natural/rock/elementalmote
	spreadChance = 23
	spread = 5

/turf/closed/mineral/rogue/cinnabar
	icon_state = "mingold"
	mineralType = /obj/item/rogueore/cinnabar
	rockType = /obj/item/natural/rock/cinnabar
	spreadChance = 23
	spread = 5

/turf/closed/mineral/rogue/gem
	icon_state = "mingold"
	mineralType = /obj/item/roguegem/random
	rockType = /obj/item/natural/rock/gem
	spreadChance = 3
	spread = 2

/turf/closed/mineral/rogue/bedrock
	name = "bedrock"
	desc = "Lichens and moss cling to the jagged contours of the barren rock face. It is slick with moisture and exudes the heavy odors of dirt, rock and ancient metals compacted into nigh-indestructible rock."
	icon_state = "rockyashbed"
//	smooth_icon = 'icons/turf/walls/hardrock.dmi'
	color = "#9b9b9b"
	max_integrity = 10000000
	damage_deflection = 99999999
	above_floor = /turf/closed/mineral/rogue/bedrock

/turf/closed/mineral/rogue/bedrock/attackby(obj/item/I, mob/user, params, multiplier)
	to_chat(user, span_warning("TOO HARD!"))
	return FALSE

/turf/closed/mineral/rogue/bedrock/TerraformTurf(path, new_baseturf, flags, defer_change = FALSE, ignore_air = FALSE)
	return

/turf/closed/mineral/rogue/bedrock/acid_act(acidpwr, acid_volume, acid_id)
	return 0

/turf/closed/mineral/rogue/bedrock/Melt()
	to_be_destroyed = FALSE
	return src
