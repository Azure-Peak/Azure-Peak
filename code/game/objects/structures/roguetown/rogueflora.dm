#define SEARCHTIME 12 // Standard search cooldown = 1.2 seconds
//newtree

/obj/structure/flora/roguetree
	name = "bedraggled tree"
	desc = "A stunted tree upon which structures loosely resembling faces have formed. Thought to result \
	from the possession of the tree by wayward spirits. Increasingly common in all parts of the world."
	icon = 'icons/roguetown/misc/foliagetall.dmi'
	icon_state = "t1"
	opacity = 1
	density = 1
	max_integrity = 200
	blade_dulling = DULLING_CUT
	pixel_x = -16
	layer = 4.81
	plane = CANOPY_PLANE
	attacked_sound = 'sound/misc/woodhit.ogg'
	destroy_sound = 'sound/misc/woodhit.ogg'
	debris = list(/obj/item/grown/log/tree/stick = 2)
	static_debris = list(/obj/item/grown/log/tree = 1)
	alpha = 200
	var/stump_type = /obj/structure/flora/roguetree/stump

/obj/structure/flora/roguetree/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Most trees can be toppled by hitting them with the 'CUT', 'CHOP', or 'REND' intents on bladed weapons. Nothing chops trees and foliage better, or quicker, than a good old-fashioned axe.")
	if(type == /obj/structure/flora/roguetree)
		. += span_info("Hit it with a blunt weapon to knock acorns loose, which can be used to feed pigs.")

/obj/structure/flora/roguetree/attack_right(mob/user)
	handle_special_items_retrieval(user, src)

/obj/structure/flora/roguetree/attackby(obj/item/I, mob/living/user, params)
	if(type == /obj/structure/flora/roguetree && try_knock(user))
		return TRUE
	return ..()

/obj/structure/flora
	var/acorns_at = 0

/obj/structure/flora/proc/try_knock(mob/living/user)
	var/blade_class = user.used_intent?.blade_class
	if(!isliving(user) || (blade_class != BCLASS_BLUNT && blade_class != BCLASS_SMASH))
		return FALSE
	knock_acorns(user)
	return TRUE

/obj/structure/flora/proc/knock_acorns(mob/living/user)
	user.changeNext_move(CLICK_CD_MELEE)
	user.do_attack_animation(src)
	playsound(src, attacked_sound, 100, TRUE)
	if(world.time < acorns_at)
		to_chat(user, span_warning("There's nothing more falling from [src]."))
		return
	acorns_at = world.time + ACORN_REGROW_TIME
	var/turf/drop_turf = get_turf(user)
	var/least = FLOOR(user.get_skill_level(/datum/skill/labor/farming) / ACORN_LEVELS_PER_ACORN, 1)
	var/amount = rand(least, least + ACORN_KNOCK_SPREAD)
	if(HAS_TRAIT(user, TRAIT_SWINEHERD))
		amount += ACORN_SWINEHERD_BONUS
	if(!amount)
		to_chat(user, span_warning("Nothing falls from [src]."))
		return
	for(var/i in 1 to amount)
		new /obj/item/natural/acorn(drop_turf)
	user.visible_message(span_notice("[user] knocks some acorns loose from [src]."), span_notice("I knock some acorns loose from [src]."))

/obj/structure/flora/roguetree/attacked_by(obj/item/I, mob/living/user)
	var/was_destroyed = obj_destroyed
	. = ..()
	if(.)
		if(!was_destroyed && obj_destroyed)
			record_featured_stat(FEATURED_STATS_TREE_FELLERS, user)
			record_round_statistic(STATS_TREES_CUT)

/obj/structure/flora/roguetree/spark_act()
	fire_act()

/obj/structure/flora/roguetree/Initialize(mapload)
	. = ..()

/*
	if(makevines)
		var/turf/target = get_step_multiz(src, UP)
		if(istype(target, /turf/open/transparent/openspace))
			target.ChangeTurf(/turf/open/floor/rogue/shroud)
			var/makecanopy = FALSE
			for(var/D in GLOB.cardinals)
				if(!makecanopy)
					var/turf/NT = get_step(src, D)
					for(var/obj/structure/flora/roguetree/R in NT)
						if(R.makevines)
							makecanopy = TRUE
							break
			if(makecanopy)
				for(var/D in GLOB.cardinals)
					var/turf/NT = get_step(target, D)
					if(NT)
						if(istype(NT, /turf/open/transparent/openspace) || istype(NT, /turf/open/floor/rogue/shroud))
							NT.ChangeTurf(/turf/closed/wall/shroud)
							for(var/X in GLOB.cardinals)
								var/turf/NA = get_step(NT, X)
								if(NA)
									if(istype(NA, /turf/open/transparent/openspace))
										NA.ChangeTurf(/turf/open/floor/rogue/shroud)
*/

	if(istype(loc, /turf/open/floor/rogue/grass))
		var/turf/T = loc
		T.ChangeTurf(/turf/open/floor/rogue/dirt)

/obj/structure/flora/roguetree/obj_destruction(damage_flag)
	if(stump_type)
		new stump_type(loc)
	playsound(src, 'sound/misc/treefall.ogg', 100, FALSE)
	. = ..()


/obj/structure/flora/roguetree/Initialize(mapload)
	. = ..()
	icon_state = "t[rand(1,16)]"

/obj/structure/flora/roguetree/evil/Initialize(mapload)
	. = ..()
	icon_state = "wv[rand(1,2)]"
	soundloop = new(src, FALSE)
	soundloop.start()

/obj/structure/flora/roguetree/evil/Destroy()
	soundloop.stop()
	if(controller)
		controller.endvines()
		controller.tree = null
	controller = null
	. = ..()

/obj/structure/flora/roguetree/evil
	var/datum/looping_sound/boneloop/soundloop
	var/datum/vine_controller/controller

/obj/structure/flora/roguetree/wise
	name = "sacred tree"
	desc = "A blessed primordial tree, ancient beyond years. Said to be an emanation of the \
	Tree Father himself, whose presence imbues druids with wild energies. It is wildly taboo \
	among Dendorites to fell a tree through which their God is peering."
	icon_state = "mystical"
	max_integrity = 400
	var/activated = FALSE
	var/cooldown = FALSE
	var/druidic = FALSE
	var/retaliation_messages = list(
		"LEAVE FOREST ALONE!",
		"DENDOR PROTECTS!",
		"NATURE'S WRATH!",
		"BEGONE, INTERLOPER!"
	)

/obj/structure/flora/roguetree/wise/Initialize(mapload)
	. = ..()
	icon_state = "mystical"

/obj/structure/flora/roguetree/wise/attackby(obj/item/I, mob/user, params)
	. = ..()
	var/was_destroyed = obj_destroyed
	if(activated && !cooldown)
		retaliate(user)
	if(druidic)
		if(!was_destroyed && obj_destroyed)
			if(iscarbon(user))
				var/mob/living/carbon/c = user
				if(c.patron.type == /datum/patron/divine/dendor) //why would you do this?
					to_chat(c, span_dendor("As the tree topples to the ground, you feel the very forests close inwards and lash out violently, what have you done..."))
					c.add_stress(/datum/stressevent/psycurse)
					to_chat(c, span_userdanger("A divine force smites you for destroying the sacred tree!"))
					explosion(get_turf(c), light_impact_range = 1, flame_range = 1, smoke = FALSE)
					playsound(c, 'sound/magic/churn.ogg', 100, TRUE)
					c.adjust_fire_stacks(30, /datum/status_effect/fire_handler/fire_stacks/divine) //DENDOR SMITES YOU TO DEATH
					c.ignite_mob()
					c.adjustFireLoss(50)
					c.Knockdown(20)
					c.Jitter(20)
					c.Stun(5) //ITS GOING TO HURT, A LOT WHY DID YOU DO THIS?!
				else
					to_chat(c, span_warning("A divine curse strikes you for destroying the sacred tree!"))
					c.adjust_fire_stacks(10, /datum/status_effect/fire_handler/fire_stacks/divine)
					c.adjustFireLoss(50)
					c.ignite_mob()
					c.add_stress(/datum/stressevent/psycurse)

/obj/structure/flora/roguetree/wise/Destroy()
	if(druidic)
		launch_omen_event() //its kind of important, man.
		src.visible_message(span_cult("A great rumble fills the air as [src] is felled, the ground shakes as something roars out in anger..."))
		playsound(src, 'sound/misc/otavanlament.ogg', 50, TRUE, -1)
		for(var/mob/M in range(7,src))
			shake_camera(M, 7, 1)
	. = ..()

/obj/structure/flora/roguetree/wise/proc/retaliate(mob/living/target)
	if(cooldown || !istype(target) || !activated)
		return

	cooldown = TRUE
	addtimer(VARSET_CALLBACK(src, cooldown, FALSE), 5 SECONDS)

	var/message = pick(retaliation_messages)
	say(span_danger("[message]"))

	var/atom/throw_target = get_edge_target_turf(src, get_dir(src, target))
	target.throw_at(throw_target, 4, 2)
	target.adjustBruteLoss(8)

/obj/structure/flora/roguetree/wise/examine(mob/user)
	. = ..()
	// clear any pre-exising sound
	SEND_SOUND(usr, sound(null))
	user.playsound_local(src, 'sound/music/tree.ogg', 80, FALSE)
	if(ishuman(user) && druidic)
		var/mob/living/carbon/human/H = user
		if(H.patron.type == /datum/patron/divine/dendor)
			. += skill_check_text("Dendor", TRUE, "The divine tree of Dendor. For untold ages, this tree has stood testament against Aeon's grip itself.")
			. += span_boldwarning("As it is murmured through the Earth itself, etched into your very mind, the Treefather oft communes through few but the most longest lasting trees in the forests...")
			. += span_boldwarning("And although he oft remains restless, maddened and oft in fury towards the ever present defilement of nature, the Treefather's madness holds a hallowed truth;")
			. += span_boldwarning("to stray too far from the wilds into a future of stone coffins and steel artifice, would get us nowhere. For without nature to provide, the lands would not exist that sustain us.")
			. += span_boldwarning("And without the lands to sustain us, we would simply cease to grow and blossum into something greater, lyfe and death alyke are nessessity for true change, it is nature itself.")
		else
			. += skill_check_text("Dendor", FALSE, "My devotion to Dendor is too weak, the whispers of the void remain silent.")

/obj/structure/flora/roguetree/wise/druids
	name = "the Great Tree of Time"
	desc = "A blessed and sacred relic of a primordial tree, ancient beyond years. Said to be an emanation of the \
	Tree Father himself, whose presence imbues druids with wild energies. It is wildly taboo \
	among Dendorites to fell a tree through which their God is peering. But this tree in particular \
	is but a sin beyond measure to fell, a hallowed gift of Dendor himself."
	druidic = TRUE
	activated = TRUE
	max_integrity = 600 //no longer 5000, throws you back with every hit. - 200 over regular


/obj/structure/flora/roguetree/wise/druids/take_damage(damage_amount, damage_type = BRUTE || BURN, damage_flag, sound_effect = TRUE)
	. = ..()
	SEND_GLOBAL_SIGNAL(COMSIG_SACRED_TREE_DAMAGED, src, damage_amount)

/obj/structure/flora/roguetree/burnt
	name = "burnt tree"
	desc = "A burned husk of a tree. It cannot be known how it died, only that it did."
	icon = 'icons/roguetown/misc/96x96.dmi'
	icon_state = "t1"
	stump_type = /obj/structure/flora/roguetree/stump/burnt
	pixel_x = -32

/obj/structure/flora/roguetree/burnt/Initialize(mapload)
	. = ..()
	icon_state = "t[rand(1,4)]"

/obj/structure/flora/roguetree/stump/burnt
	name = "tree stump"
	desc = "This stump is burnt. Maybe someone was trying to get coal the easy way."
	icon_state = "st1"
	icon = 'icons/roguetown/misc/96x96.dmi'
	stump_type = null
	pixel_x = -32

/obj/structure/flora/roguetree/stump/burnt/Initialize(mapload)
	. = ..()
	icon_state = "st[rand(1,2)]"

/obj/structure/flora/roguetree/stump/pine
	name = "pine stump"
	icon_state = "dead4"
	icon = 'icons/obj/flora/pines.dmi'
	static_debris = list(/obj/item/rogueore/coal/charcoal = 1)
	stump_type = null
	pixel_x = -32

/obj/structure/flora/roguetree/stump/pine/Initialize(mapload)
	. = ..()
	icon_state = "dead[rand(4,5)]"

/obj/structure/flora/roguetree/underworld
	name = "screaming tree"
	desc = "Something resembling a tree. It sways in the breeze like so much fabric."
	icon = 'icons/roguetown/misc/foliagetall.dmi'
	icon_state = "screaming1"
	opacity = 1
	density = 1

/obj/structure/flora/roguetree/underworld/Initialize(mapload)
	. = ..()
	icon_state = "screaming[rand(1,3)]"

/obj/structure/flora/roguetree/stump
	name = "tree stump"
	desc = "Someone cut this tree down."
	icon_state = "t1stump"
	opacity = 0
	pass_flags_self = LETPASSTHROW
	max_integrity = 100
	climbable = TRUE
	climb_time = 0
	layer = TABLE_LAYER
	plane = GAME_PLANE
	pass_flags = LETPASSTHROW
	blade_dulling = DULLING_CUT
	// debris = list(/obj/item/grown/log/tree/stick = 1) // Removed for lumberjacking/handcart upgrade PR
	static_debris = list(/obj/item/grown/log/tree/small = 1)
	alpha = 255
	pixel_x = -16
	climb_offset = 14
	stump_type = FALSE

/obj/structure/flora/roguetree/stump/attack_hand(mob/living/user)
	if(Adjacent(user) && user.pulling)
		if(isliving(user.pulling))
			var/mob/living/pushed_mob = user.pulling
			if(pushed_mob.buckled)
				to_chat(user, span_warning("[pushed_mob] is on [pushed_mob.buckled]!"))
				return
			if(user.used_intent.type == INTENT_GRAB)
				if(user.grab_state < GRAB_AGGRESSIVE)
					to_chat(user, span_warning("I need a better grip to do that!"))
					return
				if(user.grab_state >= GRAB_NECK)
					tableheadsmash(user, pushed_mob)
				else
					tablepush(user, pushed_mob)
			if(user.used_intent.type == INTENT_HELP)
				pushed_mob.visible_message(span_notice("[user] begins to place [pushed_mob] onto [src]..."), \
									span_danger("[user] begins to place [pushed_mob] onto [src]..."))
				if(do_after(user, 35, target = pushed_mob))
					tableplace(user, pushed_mob)
				else
					return
			user.stop_pulling()
		else if(user.pulling.pass_flags & PASSTABLE)
			user.Move_Pulled(src)
			if (user.pulling.loc == loc)
				user.visible_message(span_notice("[user] places [user.pulling] onto [src]."),
					span_notice("I place [user.pulling] onto [src]."))
				user.stop_pulling()
	return ..()

/obj/structure/flora/roguetree/stump/CanPass(atom/movable/mover, turf/target)
	if(istype(mover) && (mover.pass_flags & PASSTABLE))
		return TRUE
	if(isliving(mover))
		var/mob/living/M = mover
		if(M.movement_type & FLYING)
			return TRUE
	if(mover.throwing)
		return TRUE
	if(has_table_surface(get_turf(mover)))
		return TRUE
	return !density

/obj/structure/flora/roguetree/stump/CanAStarPass(ID, dir, caller)
	. = ..()
	if(ismovableatom(caller))
		var/atom/movable/mover = caller
		. ||= (mover.pass_flags & PASSTABLE)

/obj/structure/flora/roguetree/stump/proc/tableplace(mob/living/user, mob/living/pushed_mob)
	pushed_mob.forceMove(loc)
	pushed_mob.set_resting(TRUE, TRUE)
	pushed_mob.visible_message(span_notice("[user] places [pushed_mob] onto [src]."), \
								span_notice("[user] places [pushed_mob] onto [src]."))
	log_combat(user, pushed_mob, "places", null, "onto [src]")

/obj/structure/flora/roguetree/stump/proc/tablepush(mob/living/user, mob/living/pushed_mob)
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		to_chat(user, span_danger("Throwing [pushed_mob] onto the table might hurt them!"))
		return
	if(HAS_TRAIT(user, TRAIT_DEADITE)) //Deadites are too stupid to do this.
		to_chat(user, span_warning("...what?"))
		return
	var/added_passtable = FALSE
	if(!(pushed_mob.pass_flags & PASSTABLE))
		added_passtable = TRUE
		pushed_mob.pass_flags |= PASSTABLE
	pushed_mob.Move(src.loc)
	if(added_passtable)
		pushed_mob.pass_flags &= ~PASSTABLE
	if(pushed_mob.loc != loc) //Something prevented the tabling
		return
	pushed_mob.Knockdown(30)
	pushed_mob.apply_damage(10, BRUTE)
	pushed_mob.apply_damage(40, STAMINA)
	if(user.mind?.martial_art.smashes_tables && user.mind?.martial_art.can_use(user))
		deconstruct(FALSE)
	playsound(pushed_mob, "sound/effects/tableslam.ogg", 90, TRUE)
	pushed_mob.visible_message(span_danger("[user] slams [pushed_mob] onto \the [src]!"), \
								span_danger("[user] slams you onto \the [src]!"))
	log_combat(user, pushed_mob, "tabled", null, "onto [src]")

/obj/structure/flora/roguetree/stump/proc/tableheadsmash(mob/living/user, mob/living/pushed_mob)
	pushed_mob.Knockdown(30)
	pushed_mob.apply_damage(40, BRUTE, BODY_ZONE_HEAD)
	pushed_mob.apply_damage(60, STAMINA)
	take_damage(50)
	playsound(pushed_mob, "sound/effects/tableheadsmash.ogg", 90, TRUE)
	pushed_mob.visible_message(span_danger("[user] smashes [pushed_mob]'s head against \the [src]!"),
								span_danger("[user] smashes your head against \the [src]"))
	log_combat(user, pushed_mob, "head slammed", null, "against [src]")

/obj/structure/flora/roguetree/stump/attackby(obj/item/I, mob/living/user, params)
	if(!(user.cmode || istype(user.used_intent, /datum/intent/axe/chop)))
		if(!(I.item_flags & ABSTRACT))
			if(user.transferItemToLoc(I, drop_location(), silent = FALSE))
				var/list/click_params = params2list(params)
				//Center the icon where the user clicked.
				if(!click_params || !click_params["icon-x"] || !click_params["icon-y"])
					return
				//Clamp it so that the icon never moves more than 16 pixels in either direction (thus leaving the table turf)
				I.pixel_x = initial(I.pixel_x) += CLAMP(text2num(click_params["icon-x"]) - 16, -(world.icon_size/2), world.icon_size/2) + pixel_x
				I.pixel_y = initial(I.pixel_y) += CLAMP(text2num(click_params["icon-y"]) - 16, -(world.icon_size/2), world.icon_size/2) + pixel_y
				return 1
	return ..()

/obj/structure/flora/roguetree/stump/ongive(mob/user, params)
	var/obj/item/I = user.get_active_held_item()
	if(I)
		if(!(I.item_flags & ABSTRACT))
			if(user.transferItemToLoc(I, drop_location(), silent = FALSE))
				var/list/click_params = params2list(params)
				//Center the icon where the user clicked.
				if(!click_params || !click_params["icon-x"] || !click_params["icon-y"])
					return
				//Clamp it so that the icon never moves more than 16 pixels in either direction (thus leaving the table turf)
				I.pixel_x = initial(I.pixel_x) += CLAMP(text2num(click_params["icon-x"]) - 16, -(world.icon_size/2), world.icon_size/2) + pixel_x
				I.pixel_y = initial(I.pixel_y) += CLAMP(text2num(click_params["icon-y"]) - 16, -(world.icon_size/2), world.icon_size/2)
				return 1

/obj/structure/flora/roguetree/stump/Initialize(mapload)
	. = ..()
	icon_state = "t[rand(1,4)]stump"

/obj/structure/flora/roguetree/stump/log
	name = "ancient log"
	desc = "The rotten remains of a tree that suffered nature's cruelty ages ago."
	icon_state = "log1"
	opacity = 0
	max_integrity = 200
	blade_dulling = DULLING_CUT
	static_debris = list(/obj/item/grown/log/tree = 1)
	climb_offset = 14
	stump_type = FALSE
	hidingspot = TRUE
	var/mob/living/hiddenguy = null // So we can find them with fixed eye search

/obj/structure/flora/roguetree/stump/log/Initialize(mapload)
	. = ..()
	icon_state = "log[rand(1,2)]"

/obj/structure/flora/roguetree/stump/log/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Some structures can be used as hiding places. Toggle the 'SNEAK' button on your HUD, then click the structure to hide in it. You can stop hiding by clicking the structure again, or by moving out of it.")

/obj/structure/flora/roguetree/stump/log/attack_hand(mob/user)
	if(isliving(user))
		if(user.m_intent == MOVE_INTENT_SNEAK)
			hideinside(user)
			return

/obj/structure/flora/roguetree/stump/log/proc/hideinside(mob/living/user)
	var/sneak_level = user.get_skill_level(/datum/skill/misc/sneaking) || 0
	var/sneaktime = max(10, 50 - (sneak_level * 10)) // Hard caps at 1 second at Expert and above.
	if(user.loc == src)
		unhide(user)
		return
	if(occupied)
		to_chat(user, span_warning("Someone is already hiding inside [src]!"))
		return
	if(!do_after(user, sneaktime, target = src))
		return
	user.forceMove(src)
	occupied = TRUE
	hiddenguy = user
	to_chat(user, span_warning("I hide inside [src]!"))

/obj/structure/flora/roguetree/stump/log/proc/unhide(mob/living/user)
	var/turf/T = get_turf(src)
	if(!T) return
	user.forceMove(T)
	occupied = FALSE
	hiddenguy = null
	to_chat(user, span_warning("I come out from inside [src]!"))

/obj/structure/flora/roguetree/stump/log/relaymove(mob/user)
	if(user.loc == src)
		unhide(user)

//newbushes

/obj/structure/flora/roguegrass
	name = "grass"
	desc = "Green, soft, and lively."
	icon = 'icons/roguetown/misc/foliage.dmi'
	icon_state = "grass1"
	attacked_sound = "plantcross"
	destroy_sound = "plantcross"
	max_integrity = 2
	blade_dulling = DULLING_CUT
	debris = list(/obj/item/natural/fibers = 1)
	var/static/list/reap_tools = typecacheof(list(
		/obj/item/rogueweapon/sickle,
		/obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle,
	))

/obj/structure/flora/roguegrass/get_mechanics_examine(mob/user)
	. = ..()
	if(type == /obj/structure/flora/roguegrass)
		. += span_info("Harvesting grass with a sickle or scythe will have a chance of yielding hayseeds, based on your farming skills.")
	. += span_info("Grass, bushes, and most kinds of foliage can be sliced away by hitting them with the 'CUT', 'CHOP', or 'REND' intents on bladed weapons. Using a torch or lamptern on foliage can burn it away, as well.")
	. += span_info("Left-clicking a bush allows you to forage through it. Most common bushes are rife with thorns, fibers, and jackberries; others can hold unique herbs and flowers, perfect for alchemists and bleeding hearts alike.")
	. += span_info("Moving through foliage has a chance to attract an ambush. The farther you're away from civilization, the more dangerous that these ambushes can become. Most ambushes can be avoided by toggling the 'SNEAK' button on your HUD, before moving through the foliage.")
	. += span_info("Some structures can be used as hiding places. Toggle the 'SNEAK' button on your HUD, then click the structure to hide in it. You can stop hiding by clicking the structure again, or by moving out of it.")

/obj/structure/flora/roguegrass/spark_act()
	fire_act()

/obj/structure/flora/roguegrass/Initialize(mapload)
	update_icon()
	AddComponent(/datum/component/roguegrass)
	. = ..()

/obj/structure/flora/roguegrass/update_icon()
	icon_state = "grass[rand(1, 6)]"

/obj/structure/flora/roguegrass/proc/graze()
	if(type != /obj/structure/flora/roguegrass || !isturf(loc))
		return FALSE
	new /obj/structure/flora/grass_stubble(loc)
	qdel(src)
	return TRUE

/obj/structure/flora/roguegrass/attackby(obj/item/I, mob/living/user, params)
	if(type != /obj/structure/flora/roguegrass || !reap_tools[I.type] || !isliving(user))
		return ..()
	user.changeNext_move(CLICK_CD_MELEE)
	playsound(src, destroy_sound, 100, TRUE)
	reap_grass(user, list(loc))
	return TRUE

/proc/reap_grass(mob/living/user, list/turfs)
	var/reaped = 0
	var/found_seed = FALSE
	for(var/turf/tile in turfs)
		for(var/obj/structure/flora/roguegrass/grass in tile)
			if(!grass.graze())
				continue
			reaped++
			new /obj/item/natural/hay(tile)
			if(prob(user.get_skill_level(/datum/skill/labor/farming) * HAY_SEED_CHANCE_PER_SKILL))
				new /obj/item/seeds/hay(tile)
				found_seed = TRUE
	if(found_seed)
		to_chat(user, span_notice("I find some hayseed."))
	return reaped

/obj/structure/flora/roguegrass/obj_destruction(damage_flag)
	if(type == /obj/structure/flora/roguegrass && damage_flag != "fire" && damage_flag != "acid" && isturf(loc))
		new /obj/structure/flora/grass_stubble(loc)
	return ..()

/obj/structure/flora/grass_stubble
	name = "short grass"
	desc = "Grass that has been grazed or cut short. It will grow back in a dae or so."
	icon = 'icons/roguetown/misc/foliage.dmi'
	icon_state = "grass7"
	attacked_sound = "plantcross"
	destroy_sound = "plantcross"
	max_integrity = 5
	var/regrows_at = 0
	var/origin_turf_type
	var/regrowing = FALSE

/obj/structure/flora/grass_stubble/Initialize(mapload)
	. = ..()
	if(. == INITIALIZE_HINT_QDEL)
		return
	icon_state = pick("grass7", "grass8")
	regrows_at = world.time + GRASS_REGROW_TIME
	origin_turf_type = loc?.type
	SSgrass_regrowth.stubble_queue += src

/obj/structure/flora/grass_stubble/Destroy()
	if(!regrowing)
		SSgrass_regrowth.stubble_queue -= src
	return ..()

/obj/structure/flora/grass_stubble/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Grazing animals and cutting tools can cut down grass. The grass will grow back after a day.")

/obj/structure/flora/grass_stubble/proc/regrow()
	regrowing = TRUE
	var/turf/here = loc
	if(isturf(here) && here.type == origin_turf_type && !(locate(/obj/structure/flora/roguegrass) in here) && !(locate(/obj/structure/soil) in here))
		new /obj/structure/flora/roguegrass(here)
	qdel(src)

/obj/structure/flora/roguegrass/water
	name = "grass"
	desc = "This grass is sodden and muddy."
	icon_state = "swampgrass"
	max_integrity = 5

/obj/structure/flora/roguegrass/water/reeds
	name = "reeds"
	desc = "This plant thrives in water, and shelters dangers."
	icon_state = "reeds"
	opacity = 1
	max_integrity = 10
	layer = 4.1
	blade_dulling = DULLING_CUT

/obj/structure/flora/roguegrass/water/update_icon()
	dir = pick(GLOB.cardinals)

/datum/component/roguegrass/Initialize(mapload)
	RegisterSignal(parent, list(COMSIG_MOVABLE_CROSSED), PROC_REF(Crossed))

/datum/component/roguegrass/proc/Crossed(datum/source, atom/movable/AM)
	var/atom/A = parent

	if(isliving(AM))
		var/mob/living/L = AM
		if(L.is_flying()) //you won't rustle things if you're flying above them
			return
		if(L.m_intent == MOVE_INTENT_SNEAK)
			return
		else
			if(L.m_intent == MOVE_INTENT_RUN || !(HAS_TRAIT(L, TRAIT_AZURENATIVE) || HAS_TRAIT(L, TRAIT_NOPVE) || (HAS_TRAIT(L, TRAIT_BOGWALKER) && istype(get_area(L), /area/rogue/outdoors/bog))))
				playsound(A.loc, "plantcross", 100, FALSE, -1)
				var/oldx = A.pixel_x
				animate(A, pixel_x = oldx+1, time = 0.5)
				animate(pixel_x = oldx-1, time = 0.5)
				animate(pixel_x = oldx, time = 0.5)
				L.consider_ambush()
	return


/obj/structure/flora/roguegrass/bush
	name = "bush"
	desc = "A bush. It's crawling with spiders, but maybe there’s something useful inside..."
	icon_state = "bush2"
	layer = ABOVE_ALL_MOB_LAYER
	var/res_replenish
	blade_dulling = DULLING_CUT
	max_integrity = 35
	climbable = FALSE
	dir = SOUTH
	debris = list(/obj/item/natural/fibers = 1, /obj/item/grown/log/tree/stick = 1)
	hidingspot = TRUE
	var/mob/living/hiddenguy = null // So we can find them with fixed eye search
	var/list/looty = list()
	var/bushtype
	var/bush_base_state
	var/bush_season_suffix = ""

/obj/structure/flora/roguegrass/bush/Initialize(mapload)
	if(prob(88) && isnull(bushtype))
		bushtype = pickweight(list(/obj/item/reagent_containers/food/snacks/grown/berries/rogue=5,
					/obj/item/reagent_containers/food/snacks/grown/berries/rogue/poison=3,
					/obj/item/reagent_containers/food/snacks/grown/rogue/pipeweed=1))
	loot_replenish()
	pixel_x += rand(-3,3)
	. = ..()
	register_seasonal_flora(mapload)

/obj/structure/flora/roguegrass/bush/proc/refresh_bush_icon()
	icon_state = "[bush_base_state][bush_season_suffix]"

// Fall uses the plain (unsuffixed) sprites, Spring reuses the summer sprites (no separate spring art), Winter gets its own.
/obj/structure/flora/roguegrass/bush/apply_flora_season(season)
	var/target_suffix
	switch(season)
		if(FLORA_SEASON_WINTER)
			target_suffix = FLORA_SEASON_WINTER
		if(FLORA_SEASON_SPRING, FLORA_SEASON_SUMMER)
			target_suffix = FLORA_SEASON_SUMMER
		else
			target_suffix = ""
	if(bush_season_suffix == target_suffix)
		return
	bush_season_suffix = target_suffix
	refresh_bush_icon()

/obj/structure/flora/roguegrass/bush/proc/loot_replenish()
	if(bushtype)
		looty += bushtype
	if(prob(66))
		looty += /obj/item/natural/thorn
	looty += /obj/item/natural/fibers


/obj/structure/flora/roguegrass/bush/Crossed(atom/movable/AM)
	..()
	if(isliving(AM))
		var/mob/living/L = AM
		var/thorn_inmune = FALSE
		if(HAS_TRAIT(L, TRAIT_KNEESTINGER_IMMUNITY) || HAS_TRAIT(L, TRAIT_AZURENATIVE))
			thorn_inmune = TRUE
		if (!thorn_inmune && !(L.movement_type & (FLYING|FLOATING)) && !(L.is_jumping) && !(L.pulledby))
			L.apply_slowdown(1 SECONDS)
		if(!thorn_inmune && L.m_intent == MOVE_INTENT_RUN && (L.mobility_flags & MOBILITY_STAND))
			if(!ishuman(L))
				to_chat(L, span_warning("I'm cut on a thorn!"))
				L.apply_damage(5, BRUTE)

			else
				var/mob/living/carbon/human/H = L
				if(prob(20))
					if(!HAS_TRAIT(src, TRAIT_PIERCEIMMUNE))
//						H.throw_alert("embeddedobject", /atom/movable/screen/alert/embeddedobject)
						var/obj/item/bodypart/BP = pick(H.bodyparts)
						var/obj/item/natural/thorn/TH = new(src.loc)
						BP.add_embedded_object(TH, silent = TRUE)
						BP.receive_damage(10)
						to_chat(H, span_danger("\A [TH] impales my [BP.name]!"))
				else
					var/obj/item/bodypart/BP = pick(H.bodyparts)
					to_chat(H, span_warning("A thorn [pick("slices","cuts","nicks")] my [BP.name]."))
					BP.receive_damage(10)

/obj/structure/flora/roguegrass/bush/attack_hand(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		user.changeNext_move(CLICK_CD_INTENTCAP)
		playsound(src.loc, "plantcross", 50, FALSE, -1)
		if(user.m_intent == MOVE_INTENT_SNEAK)
			hideinside(user)
			return
		if(do_after(L, SEARCHTIME, target = src))
			if(!looty.len && (world.time > res_replenish))
				loot_replenish()
			if(looty.len)
				if(looty.len == 1)
					res_replenish = world.time + 8 MINUTES
				var/obj/item/B = pick_n_take(looty)
				if(B)
					var/double_output = (HAS_TRAIT(user, TRAIT_ALCHEMY_EXPERT) && user.get_skill_level(/datum/skill/craft/alchemy) >= SKILL_LEVEL_JOURNEYMAN)
					if(double_output)
						var/obj/item/C = new B.type(user.loc)
						user.put_in_hands(C)
					B = new B(user.loc)
					user.put_in_hands(B)
					user.visible_message("<span class='notice'>[user] finds [double_output ? "two of " : ""][B] in [src].</span>")
					return
			user.visible_message(span_warning("[user] searches through [src]."))
			if(looty.len)
				attack_hand(user)
			if(!looty.len)
				to_chat(user, span_warning("Picked clean... I should try later."))

/obj/structure/flora/roguegrass/bush/proc/hideinside(mob/living/user)
	var/sneak_level = user.get_skill_level(/datum/skill/misc/sneaking) || 0
	var/sneaktime = max(10, 50 - (sneak_level * 10)) // Hard caps at 1 second at Expert and above.
	if(user.loc == src)
		unhide(user)
		return
	if(occupied)
		to_chat(user, span_warning("Someone is already hiding in [src]!"))
		return
	if(!do_after(user, sneaktime, target = src))
		return
	user.forceMove(src)
	occupied = TRUE
	hiddenguy = user
	to_chat(user, span_warning("I hide in [src]!"))

/obj/structure/flora/roguegrass/bush/proc/unhide(mob/living/user)
	var/turf/T = get_turf(src)
	if(!T) return
	user.forceMove(T)
	occupied = FALSE
	hiddenguy = null
	to_chat(user, span_warning("I come out from [src]!"))

/obj/structure/flora/roguegrass/bush/relaymove(mob/user)
	if(user.loc == src)
		unhide(user)

/obj/structure/flora/roguegrass/bush/update_icon()
	bush_base_state = "bush[rand(2, 4)]"
	refresh_bush_icon()

/obj/structure/flora/roguegrass/bush/CanAStarPass(ID, travel_dir, caller)
	if(occupied)
		return FALSE
	return TRUE

/obj/structure/flora/roguegrass/bush/CanPass(atom/movable/mover, turf/target)
	if(occupied)
		return 0
	if(istype(mover) && (mover.pass_flags & PASSGRILLE))
		return 1
	return 1

/obj/structure/flora/roguegrass/bush/onkick(mob/user)
	to_chat(user, span_warning("I kick [src]!"))
	playsound(src.loc, "plantcross", 50, FALSE, -1)
	if(prob(33))
		new /obj/item/grown/log/tree/stick(get_turf(src))
	if(occupied && hiddenguy)
		to_chat(hiddenguy, span_danger("Someone kicks the bush you are hiding in!"))
		unhide(hiddenguy)

/obj/structure/flora/roguegrass/bush/westleach
	name = "westleach bush"
	desc = "Large, red leaves peek out of it with an alluring aroma."
	icon_state = "bush1"
	bush_base_state = "bush1"

/obj/structure/flora/roguegrass/bush/westleach/update_icon()
	return

/obj/structure/flora/roguegrass/bush/westleach/loot_replenish()
	. = ..()
	if(prob(50))
		looty += /obj/item/reagent_containers/food/snacks/grown/rogue/pipeweed

/obj/structure/flora/roguegrass/bush/westleach/Initialize(mapload)
	bushtype = /obj/item/reagent_containers/food/snacks/grown/rogue/pipeweed
	return ..()

/obj/structure/flora/roguegrass/bush/wall
	name = "great bush"
	desc = "A bush. This one’s roots are thick enough to block the way."
	opacity = TRUE
	density = TRUE
	climbable = FALSE
	icon_state = "bushwall1"
	max_integrity = 150
	debris = list(/obj/item/natural/fibers = 1, /obj/item/grown/log/tree/stick = 1, /obj/item/natural/thorn = 1)
	attacked_sound = 'sound/misc/woodhit.ogg'

/obj/structure/flora/roguegrass/bush/wall/Initialize(mapload)
	. = ..()
	bush_base_state = "bushwall[pick(1,2)]"
	refresh_bush_icon()

/obj/structure/flora/roguegrass/bush/wall/update_icon()
	return

/obj/structure/flora/roguegrass/bush/wall/CanAStarPass(ID, travel_dir, caller)
	if(occupied)
		return FALSE
	if(ismovableatom(caller))
		var/atom/movable/mover = caller
		if(mover.pass_flags & PASSGRILLE)
			return TRUE
	return !density

/obj/structure/flora/roguegrass/bush/wall/CanPass(atom/movable/mover, turf/target)
	if(istype(mover) && (mover.pass_flags & PASSGRILLE))
		return TRUE
	return !density

/obj/structure/flora/roguegrass/bush/wall/tall
	icon = 'icons/roguetown/misc/foliagetall.dmi'
	icon_state = "tallbush1"
	opacity = 1
	pixel_x = -16
	debris = null
	static_debris = null

/obj/structure/flora/roguegrass/bush/wall/tall/Initialize(mapload)
	. = ..()
	bush_base_state = "tallbush[pick(1,2)]"
	refresh_bush_icon()

/obj/structure/flora/rogueshroom
	name = "mushroom"
	desc = "Mushrooms are the only happy beings in this land."
	icon = 'icons/roguetown/misc/foliagetall.dmi'
	icon_state = "mush1"
	opacity = 0
	density = 0
	max_integrity = 120
	blade_dulling = DULLING_CUT
	pixel_x = -16
	layer = 4.81
	attacked_sound = 'sound/misc/woodhit.ogg'
	destroy_sound = 'sound/misc/treefall.ogg'
	static_debris = list( /obj/item/grown/log/tree/small = 1)
	layer = ABOVE_ALL_MOB_LAYER
	plane = CANOPY_PLANE
	dir = SOUTH
	var/random_mush_zone = TRUE

/obj/structure/flora/rogueshroom/attack_right(mob/user)
	handle_special_items_retrieval(user, src)

/obj/structure/flora/rogueshroom/Initialize(mapload)
	. = ..()
	if(random_mush_zone)
		icon_state = "mush[rand(1,5)]"
	if(icon_state == "mush5")
		static_debris = list(/obj/item/natural/thorn=1, /obj/item/grown/log/tree/small = 1)
	pixel_x += rand(8,-8)
	var/static/list/loc_connections = list(COMSIG_ATOM_EXIT = PROC_REF(on_exit))
	AddElement(/datum/element/connect_loc, loc_connections)

/obj/structure/flora/rogueshroom/CanPass(atom/movable/mover, turf/target)
	if(istype(mover) && (mover.pass_flags & PASSGRILLE))
		return 1
	if(get_dir(loc, target) == dir)
		return 0
	return 1

/obj/structure/flora/rogueshroom/CanAStarPass(ID, travel_dir, caller)
	if(ismovableatom(caller))
		var/atom/movable/mover = caller
		if(mover.pass_flags & PASSGRILLE)
			return TRUE
	if(travel_dir == dir)
		return FALSE // just don't even try, not even if you can climb it
	return ..()

/obj/structure/flora/rogueshroom/proc/on_exit(datum/source, atom/movable/leaving, atom/new_location)
	SIGNAL_HANDLER
	if(get_dir(leaving.loc, new_location) == dir)
		leaving.Bump(src)
		return COMPONENT_ATOM_BLOCK_EXIT

/obj/structure/flora/rogueshroom/fire_act(added, maxstacks)
	if(added <= 5)
		return
	return ..()

/obj/structure/flora/rogueshroom/obj_destruction(damage_flag)
	new /obj/structure/flora/shroomstump(loc, initial(icon_state), icon)
	. = ..()


/obj/structure/flora/shroomstump
	name = "shroom stump"
	desc = "It was a very happy shroom. Not anymore."
	icon_state = "mush1stump"
	opacity = 0
	max_integrity = 100
	climbable = TRUE
	climb_time = 0
	density = TRUE
	icon = 'icons/roguetown/misc/foliagetall.dmi'
	plane = GAME_PLANE
	layer = TABLE_LAYER
	blade_dulling = DULLING_CUT
	static_debris = null
	debris = null
	alpha = 255
	pixel_x = -16
	climb_offset = 14
	attacked_sound = 'sound/misc/woodhit.ogg'
	destroy_sound = 'sound/misc/treefall.ogg'

/obj/structure/flora/shroomstump/Initialize(mapload, new_icon_state, new_icon)
	. = ..()
	if(new_icon)
		icon = new_icon
	if(new_icon_state)
		icon_state = "[new_icon_state]stump"

/obj/structure/roguerock
	name = "rock"
	desc = "A rock protruding from the ground."
	icon_state = "rock1"
	icon = 'icons/roguetown/misc/foliage.dmi'
	opacity = 0
	max_integrity = 50
	climbable = TRUE
	climb_time = 30
	density = TRUE
	layer = TABLE_LAYER
	blade_dulling = DULLING_BASH
	static_debris = null
	debris = null
	alpha = 255
	climb_offset = 14
	destroy_sound = 'sound/foley/smash_rock.ogg'
	attacked_sound = 'sound/foley/hit_rock.ogg'
	static_debris = list(/obj/item/natural/stone = 1)

/obj/structure/roguerock/Initialize(mapload)
	. = ..()
	icon_state = "rock[rand(1,4)]"

//Thorn bush

/obj/structure/flora/roguegrass/thorn_bush
	name = "thorn bush"
	desc = "A thorny bush. Watch your step!"
	icon_state = "thornbush"
	layer = ABOVE_ALL_MOB_LAYER
	blade_dulling = DULLING_CUT
	max_integrity = 35
	climbable = FALSE
	dir = SOUTH
	debris = list(/obj/item/natural/thorn = 3, /obj/item/grown/log/tree/stick = 1)

/obj/structure/flora/roguegrass/thorn_bush/update_icon()
	icon_state = "thornbush"
//WIP

// fyrituis bush -- STONEKEEP PORT
/obj/structure/flora/roguegrass/pyroclasticflowers
	name = "odd group of flowers"
	desc = "A cluster of dangerously combustible flowers."
	icon_state = "pyroflower1"
	layer = ABOVE_ALL_MOB_LAYER
	max_integrity = 1
	climbable = FALSE
	dir = SOUTH
	debris = list(/obj/item/natural/fibers = 1)
	max_integrity = 9999 // From base 1. So antag don't get to destroy it easily :).
	var/list/looty = list()
	var/bushtype
	var/res_replenish

/obj/structure/flora/roguegrass/pyroclasticflowers/update_icon()
	icon_state = "pyroflower[rand(1,3)]"

/obj/structure/flora/roguegrass/pyroclasticflowers/Initialize(mapload)
	. = ..()
	if(prob(88))
		bushtype = pickweight(list(/obj/item/reagent_containers/food/snacks/grown/rogue/fyritius = 1))
	loot_replenish2()
	pixel_x += rand(-3,3)

/obj/structure/flora/roguegrass/pyroclasticflowers/proc/loot_replenish2()
	if(bushtype)
		looty += bushtype
	if(prob(66))
		looty += /obj/item/reagent_containers/food/snacks/grown/rogue/fyritius

// pyroflower cluster looting
/obj/structure/flora/roguegrass/pyroclasticflowers/attack_hand(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		user.changeNext_move(CLICK_CD_INTENTCAP)
		playsound(src.loc, "plantcross", 80, FALSE, -1)
		if(do_after(L, SEARCHTIME, target = src))
			if(!looty.len && (world.time > res_replenish))
				loot_replenish2()
			if(looty.len)
				if(looty.len == 1)
					res_replenish = world.time + 8 MINUTES
				var/obj/item/B = pick_n_take(looty)
				if(B)
					B = new B(user.loc)
					user.put_in_hands(B)
					user.visible_message("<span class='notice'>[user] finds [B] in [src].</span>")
					return
			user.visible_message("<span class='warning'>[user] searches through [src].</span>")
			if(looty.len)
				attack_hand(user)
			if(!looty.len)
				to_chat(user, "<span class='warning'>Picked clean... I should try later.</span>")

// swarmpweed bush -- STONEKEEP PORT
/obj/structure/flora/roguegrass/swampweed
	name = "bunch of swampweed"
	desc = "A green root known to, when smoked, elicit a strong euphoric response. A common alternative to alcohol \
	for those who wish to escape their woes, or to simply have an enjoyable evening."
	icon_state = "swampweed1"
	layer = ABOVE_ALL_MOB_LAYER
	max_integrity = 1
	climbable = FALSE
	dir = SOUTH
	debris = list(/obj/item/natural/fibers = 1)
	var/list/looty = list()
	var/bushtype
	var/res_replenish

/obj/structure/flora/roguegrass/swampweed/Initialize(mapload)
	. = ..()
	icon_state = "swampweed[rand(1,3)]"
	if(prob(88))
		bushtype = pickweight(list(/obj/item/reagent_containers/food/snacks/grown/rogue/swampweed = 1))
	loot_replenish3()
	pixel_x += rand(-3,3)

/obj/structure/flora/roguegrass/swampweed/proc/loot_replenish3()
	if(bushtype)
		looty += bushtype
	if(prob(66))
		looty += /obj/item/reagent_containers/food/snacks/grown/rogue/swampweed

/obj/structure/flora/roguegrass/swampweed/attack_hand(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		user.changeNext_move(CLICK_CD_INTENTCAP)
		playsound(src.loc, "plantcross", 80, FALSE, -1)
		if(do_after(L, SEARCHTIME, target = src))
			if(!looty.len && (world.time > res_replenish))
				loot_replenish3()
			if(looty.len)
				if(looty.len == 1)
					res_replenish = world.time + 8 MINUTES
				var/obj/item/B = pick_n_take(looty)
				if(B)
					B = new B(user.loc)
					user.put_in_hands(B)
					var/bonus_chance = 0
					if(user.mind)
						var/alch_level = user.get_skill_level(/datum/skill/craft/alchemy)
						var/farm_level = user.get_skill_level(/datum/skill/labor/farming)
						var/alch_chance = (alch_level / 6) * 100
						var/farm_chance = (farm_level / 6) * 66
						if(HAS_TRAIT(user, TRAIT_ALCHEMY_EXPERT) && alch_level >= SKILL_LEVEL_JOURNEYMAN)
							alch_chance *= 2
						bonus_chance = max(bonus_chance, alch_chance, farm_chance)
					var/got_bonus = FALSE
					if(prob(bonus_chance))
						var/obj/item/C = new B.type(user.loc)
						user.put_in_hands(C)
						got_bonus = TRUE
					user.visible_message(span_notice("[user] harvests [got_bonus ? "two " : ""][B.name] from [src] bush."))
					return
			user.visible_message("<span class='warning'>[user] searches through [src].</span>")
			if(looty.len)
				attack_hand(user)
			if(!looty.len)
				to_chat(user, "<span class='warning'>Picked clean... I should try later.</span>")

/obj/structure/flora/roguegrass/pumpkin
	name = "bunch of wild pumpkins"
	desc = "Wild pumpkins overgrown with vines."
	icon_state = "pumpkin1"
	max_integrity = 1
	climbable = FALSE
	dir = SOUTH
	debris = list(/obj/item/natural/fibers = 2)
	var/list/looty = list(/obj/item/seeds/pumpkin, /obj/item/natural/fibers)

/obj/structure/flora/roguegrass/pumpkin/Initialize(mapload)
	. = ..()
	icon_state = "pumpkin[rand(1,2)]"
	if(prob(78))
		looty += /obj/item/natural/fibers
	if(prob(32))
		looty += /obj/item/seeds/pumpkin
	if(prob(24))
		looty += /obj/item/natural/fibers
	if(prob(5))
		looty += /obj/item/natural/shellplant/pumpkin
	pixel_x += rand(-3,3)
	pixel_y += rand(0,6)

/obj/structure/flora/roguegrass/pumpkin/attack_hand(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		user.changeNext_move(CLICK_CD_INTENTCAP)
		playsound(src.loc, "plantcross", 80, FALSE, -1)
		if(do_after(L, SEARCHTIME, target = src))
			if(looty.len)
				var/obj/item/B = pick_n_take(looty)
				if(B)
					B = new B(user.loc)
					user.put_in_hands(B)
					user.visible_message("<span class='notice'>[user] finds [B] in [src].</span>")
					if(!looty.len)
						to_chat(user, "<span class='warning'>There is nothing else to find.</span>")
						qdel(src)
					return
			user.visible_message("<span class='warning'>[user] searches through [src].</span>")
			if(looty.len)
				attack_hand(user)

// cute underdark mushrooms from dreamkeep
// now with some scary mushrooms to rectify sins against pixelart

/obj/structure/flora/rogueshroom/happy
	name = "corpse fungus"
	icon_state = "scarymush"
	icon = 'icons/roguetown/misc/foliagemushroom48x64.dmi'
	desc = "This mushroom looks alive and thinking, giving you mush to think about."
	random_mush_zone = FALSE
	max_integrity = 240
	pixel_x = -8
	var/mush_light_range = 3
	var/mush_light_power = 3
	var/mush_light_color = "#850707"
	var/int_req = 14
	var/trait_required = TRAIT_WOODSMAN
	var/special_examine = "Upon closer inspection, the pulsing rhythm of its cap matches a humen heartbeat. You recall these grow atop corpses, mimicing the cadence of that specific person."
	var/list/abyssal_screams = list(
		'sound/mobs/abyssal/abyssal_attack.ogg',
		'sound/mobs/abyssal/abyssal_attack2.ogg',
		'sound/mobs/abyssal/abyssal_aggro.ogg',
		'sound/mobs/abyssal/abyssal_pain.ogg',
		'sound/mobs/abyssal/abyssal_teleport.ogg',
		'sound/misc/murderbeast.ogg'
	)
	static_debris = list(/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 1)
	var/rare_mush_bonus_drop = /obj/item/reagent_containers/powder/ozium
	var/mush_animate = TRUE
	var/mush_scream = TRUE

/obj/structure/flora/rogueshroom/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Most shroomtrees can be toppled by hitting them with the 'CUT', 'CHOP', or 'REND' intents on bladed weapons. Nothing chops trees and foliage better, or quicker, than a good old-fashioned axe.")

/obj/structure/flora/rogueshroom/happy/Initialize(mapload)
	. = ..()
	if(mush_animate)
		animate(src, icon_state = "[icon_state]animated", delay = rand(1, 100), loop = -1, time = 10)

/obj/structure/flora/rogueshroom/happy/take_damage(damage_amount, damage_type, damage_flag, sound_effect, attack_dir)
	. = ..()
	if(damage_amount > 0 && mush_scream)
		playsound(src, pick(abyssal_screams), 80, FALSE)

/obj/structure/flora/rogueshroom/happy/obj_destruction(damage_flag)
	playsound(src, pick(abyssal_screams), 100, FALSE)
	if(prob(7) && rare_mush_bonus_drop)
		new rare_mush_bonus_drop(loc)
	. = ..()

/obj/structure/flora/rogueshroom/happy/examine(mob/user)
	. = ..()

	var/can_special = FALSE
	if(user?.client?.holder || istype(user, /mob/dead/observer/admin))
		can_special = TRUE

	else if(HAS_TRAIT(user, TRAIT_WOODSMAN))
		can_special = TRUE
	else if(istype(user, /mob/living))
		if(int_req && hasvar(user, "STAINT") && user:STAINT >= int_req)
			can_special = TRUE

	if(can_special)
		. += span_infection("\n[special_examine]")

/obj/structure/flora/rogueshroom/happy/white
	name = "marrow-cap"
	icon_state = "scarymush1"
	desc = "You swear these mushrooms weren't so vile, it's as if Baotha herself lifted the veil."
	mush_light_range = 4
	mush_light_power = 2
	mush_light_color = "#e2e2e2"
	int_req = 0
	special_examine = "You recall the gathering of wildsmasters recently. It hasn't been long, but these mushrooms were always believed to be happy and colorful. The spores of this one are rumoured to be the cause, it's like... they collectively made a decision to stop fooling humenkind."
	static_debris = list(/obj/item/natural/fibers = 1,
							/obj/item/grown/log/tree/small = 1,
							/obj/item/reagent_containers/food/snacks/rogue/mushroom = 2)
	rare_mush_bonus_drop = /mob/living/simple_animal/hostile/rogue/mirespider_lurker/mushroom
	mush_animate = FALSE

/obj/structure/flora/rogueshroom/happy/fat
	name = "canker stool"
	icon_state = "scarymush2"
	desc = "A pale mushroom with weeping sores. You feel strangely watched."
	mush_light_range = 0
	mush_light_power = 0
	mush_light_color = null
	int_req = 20
	max_integrity = 480
	special_examine = "To the world of academics, it appears as if this mushroom has many eyes, one in each sore. Yet, upon dissection, it is as if the eyes have melted away."
	static_debris = list(/obj/item/grown/log/tree = 1, /obj/item/reagent_containers/food/snacks/rogue/mushroom = 1)
	rare_mush_bonus_drop = /obj/item/rogueore/iron
	mush_animate = TRUE

/obj/structure/flora/rogueshroom/happy/angel
	name = "grieving angel"
	icon_state = "angelmush"
	desc = "Each of these mushrooms is believed to have sprouted out of angel tears in the long past."
	mush_light_range = 3
	mush_light_power = 3
	mush_light_color = "#e2e2e2"
	int_req = 10
	special_examine = "This mushroom has an identical appearance to a highly murderous mushroom, called the weeping angel, but luckily that one isn't native to Azure."
	static_debris = null
	rare_mush_bonus_drop = /obj/item/reagent_containers/food/snacks/rogue/mushroom
	mush_animate = FALSE

/obj/structure/flora/rogueshroom/happy/random

/obj/structure/flora/rogueshroom/happy/random/Initialize(mapload)
	. = ..()
	var/list/mushroom_types = list(
		/obj/structure/flora/rogueshroom/happy		= 249,
		/obj/structure/flora/rogueshroom/happy/white = 249,
		/obj/structure/flora/rogueshroom/happy/fat	= 249,
		/obj/structure/flora/rogueshroom/happy/angel = 249,
		/obj/structure/flora/rogueshroom/happy/metal = 1,
	)
	var/mushroom_type = pickweight(mushroom_types)
	new mushroom_type(loc)
	qdel(src)

/obj/structure/flora/rogueshroom/happy/New(loc)
	..()
	if(mush_light_power > 0)
		set_light(mush_light_range, mush_light_range, mush_light_power, l_color = mush_light_color)

/obj/structure/flora/rogueshroom/happy/metal
	name = "metallic mushroom"
	icon_state = "metal"
	icon = 'icons/roguetown/misc/foliagemushroom60x64.dmi'
	desc = "An incomprehensible metal mushroom. It has a strange sheen. It seems nigh indestructible, but stubbornness can fell anything."
	max_integrity = 3250
	pixel_x = -14
	blade_dulling = DULLING_PICK
	special_examine = "Huh, strange."
	mush_light_range = 0
	mush_light_power = 0
	mush_light_color = null
	int_req = 20
	mush_animate = FALSE
	static_debris = list(/obj/item/rogueore/lithmyc = 1)
	mush_scream = FALSE

/obj/structure/flora/mushroomcluster
	name = "mushroom cluster"
	desc = "A cluster of mushrooms native to the underdark."
	icon = 'icons/roguetown/misc/foliage.dmi'
	icon_state = "mushroomcluster"
	density = TRUE

/obj/structure/flora/mushroomcluster/cute
	desc = "A large cluster of mushrooms with a strange glow."
	icon_state = "mushroomcluster_old"

/obj/structure/flora/mushroomcluster/New(loc)
	..()
	set_light(1.5, 1.5, 1.5, l_color ="#5D3FD3")

/obj/structure/flora/tinymushrooms
	name = "small mushroom cluster"
	desc = "A cluster of tiny mushrooms native to the underdark."
	icon = 'icons/roguetown/misc/foliage.dmi'
	icon_state = "tinymushrooms"

/obj/structure/flora/tinymushrooms/cute
	desc = "A cluster of tiny mushrooms that are growing in a suspicious circle shape."
	icon_state = "tinymushrooms_old"

/obj/structure/flora/roguetree/pine
	name = "pine tree"
	icon_state = "pine1"
	desc = "A mighty conifer tree, standing proud. A familiar sight in cold and mountainous climates, \
	and highly sought after for their resin."
	icon = 'icons/obj/flora/pines.dmi'
	pixel_w = -24
	density = 0
	max_integrity = 100
	static_debris = list(/obj/item/grown/log/tree = 2)
	stump_type = null

/obj/structure/flora/roguetree/pine/Initialize(mapload)
	. = ..()
	icon_state = "pine[rand(1, 4)]"

/obj/structure/flora/roguetree/pine/burn()
	new /obj/structure/flora/roguetree/pine/dead(get_turf(src))
	qdel(src)

/obj/structure/flora/roguetree/pine/dead
	name = "burnt pine tree"
	desc = "Charred bark and ashen needles."
	icon_state = "dead1"
	max_integrity = 50
	static_debris = list(/obj/item/rogueore/coal/charcoal = 1)
	resistance_flags = FIRE_PROOF
	stump_type = /obj/structure/flora/roguetree/stump/pine

/obj/structure/flora/roguetree/pine/dead/Initialize(mapload)
	. = ..()
	icon_state = "dead[rand(1, 3)]"

/obj/structure/flora/roguetree/dead
	name = "dead tree"
	desc = "A weathered dead tree, long stripped of life."
	icon = 'icons/obj/flora/deadtrees.dmi'
	icon_state = "tree_1"
	max_integrity = 50
	static_debris = list(/obj/item/grown/log/tree = 2)
	stump_type = /obj/structure/flora/roguetree/stump

/obj/structure/flora/roguetree/dead/Initialize(mapload)
	. = ..()
	icon_state = "tree_[rand(1, 6)]"

/obj/structure/flora/roguetree/jungle
	name = "jungle tree"
	icon = 'icons/obj/flora/jungletrees.dmi'
	icon_state = "tree1"
	pixel_x = -48
	pixel_y = -20
	max_integrity = 100
	static_debris = list(/obj/item/grown/log/tree = 2)
	stump_type = /obj/structure/flora/roguetree/stump

/obj/structure/flora/roguetree/jungle/Initialize(mapload)
	. = ..()
	icon_state = "tree[rand(1, 6)]"

/obj/structure/flora/roguetree/jungle/small
	name = "small jungle tree"
	icon = 'icons/obj/flora/jungletreesmall.dmi'
	pixel_x = -32
	pixel_y = 0
	static_debris = list(/obj/item/grown/log/tree = 1)
	stump_type = /obj/structure/flora/roguetree/stump

#undef SEARCHTIME
