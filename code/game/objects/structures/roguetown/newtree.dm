// Shared by newtree (canopy caps) and newbranch, both of which draw a seasonal leaf overlay
// through base_state. has_leaf_overlay is the "do I have one at all" flag - kept separate from
// base_state itself so the same var isn't used as a boolean before spawn and a sprite-name string
// after (newbranch used to do exactly that). leaf_variant is picked once and reused by every
// later season change, so an individual leaf/branch doesn't reshuffle its shape every time its
// color does.
/obj/structure/flora
	var/has_leaf_overlay = FALSE
	var/base_state
	var/leaf_variant

/// No-op for flora that doesn't carry a leaf overlay (has_leaf_overlay stays FALSE). Overridden by newleaf. SSseason calls this on everything in GLOB.seasonal_flora_objs without needing to know which kind of flora it's touching.
/obj/structure/flora/proc/apply_flora_season(season)
	if(!has_leaf_overlay)
		return
	base_state = "leaf-[season]-[leaf_variant]"
	update_icon()

/// Registers into SSseason's tracking list, and - for anything spawned mid-round rather than at map load - immediately catches it up to the current season instead of leaving it looking like whatever season it happened to default to.
/obj/structure/flora/proc/register_seasonal_flora(mapload)
	GLOB.seasonal_flora_objs |= src
	if(!mapload)
		apply_flora_season(SSseason.get_target_flora_season())

/obj/structure/flora/Destroy()
	GLOB.seasonal_flora_objs -= src
	return ..()

/obj/structure/flora/newtree
	name = "tree"
	desc = "The thick core of a tree."
	icon = 'icons/roguetown/misc/tree.dmi'
	icon_state = "tree1"
	var/tree_type = 1
	blade_dulling = DULLING_CUT
	opacity = 1
	density = 1
	attacked_sound = 'sound/misc/woodhit.ogg'
	destroy_sound = 'sound/misc/woodhit.ogg'
	climbable = FALSE
	static_debris = list(/obj/item/grown/log/tree = 1)
	obj_flags = CAN_BE_HIT | BLOCK_Z_IN_UP | BLOCK_Z_OUT_DOWN
	max_integrity = 400
	//If the tree has been burn beforehand.
	var/burnt = FALSE

/obj/structure/flora/newtree/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Most trees can be toppled by hitting them with the 'CUT', 'CHOP', or 'REND' intents on bladed weapons. Nothing chops trees and foliage better, or quicker, than a good old-fashioned axe.")
	if(!burnt)
		. += span_info("Hitting it with a blunt weapon knocks acorns loose for pigs. Higher farming skills yield much better results.")
	. += span_info("Left-clicking a tree while you're next to it will allow you to climb it. The higher your Climbing skill is, the quicker you can finish climbing up a level. Buckling yourself to an upright chair can help, too.")
	. += span_info("Your Climbing skill determines the tier of wall you can scale, as well. Most people can climb trees and rock walls without trouble, but mossy walls and fortifications can only be surmounted by a few.")
	. += span_info("Press the 'Shift' button and the 'F' key at the same time to look up a level. If there's nothing to stand on - like a branch or unoccupied tile - adjacent to your direction, climbing up might cause you to fall back down.")
	. += span_info("Note that this behavior mostly applies to trees and walls that're only one level tall. Those with higher Climbing skills can 'cling' to higher walls, allowing them to scale multiple levels without falling.")

/obj/structure/flora/newtree/fire_act(added, maxstacks)
	. = ..()
	if(.)
		burnt = TRUE
		if(icon_state != "burnt")
			name = "burnt tree"
			update_icon()

/obj/structure/flora/newtree/attack_right(mob/user)
	if(user.cmode)
		return
	handle_special_items_retrieval(user, src)

/obj/structure/flora/newtree/obj_destruction(damage_flag)//this proc is stupidly long for a destruction proc
	var/turf/NT = get_turf(src)
	var/turf/UPNT = get_step_multiz(src, UP)
	set_is_platform(FALSE) //so the logs actually fall when pulled by zfall
	if(burnt)
		damage_flag = "fire"

	for(var/obj/structure/flora/newtree/D in UPNT)//theoretically you'd be able to break trees through a floor but no one is building floors under a tree so this is probably fine
		D.obj_destruction(damage_flag)
	for(var/obj/item/grown/log/tree/I in UPNT)
		UPNT.zFall(I)

	for(var/DI in GLOB.cardinals)
		var/turf/B = get_step(src, DI)
		for(var/obj/structure/flora/newbranch/BRANCH in B)//i straight up can't use locate here, it does not work
			if(BRANCH.dir == DI)
				var/turf/BI = get_step(B, DI)
				for(var/obj/structure/flora/newbranch/bi in BI)//2 tile end branch
					if(bi.dir == DI)
						bi.set_is_platform(FALSE)
						bi.obj_destruction(damage_flag)
					for(var/atom/bio in BI)
						BI.zFall(bio)
				for(var/obj/structure/flora/newleaf/bil in BI)//2 tile end leaf
					bil.obj_destruction(damage_flag)
				BRANCH.set_is_platform(FALSE)
				BRANCH.obj_destruction(damage_flag)
			for(var/atom/BRA in B)//unload a sack of rocks on a branch and stand under it, it'll be funny bro
				B.zFall(BRA)

	for(var/turf/DIA in block(get_step(src, SOUTHWEST), get_step(src, NORTHEAST)))
		for(var/obj/structure/flora/newleaf/LEAF in DIA)
			LEAF.obj_destruction(damage_flag)

	if(!istype(NT, /turf/open/transparent/openspace) && !(locate(/obj/structure/flora/roguetree/stump) in NT))//if i don't add the stump check it spawns however many zlevels it goes up because of src recursion
		new /obj/structure/flora/roguetree/stump(NT)
	playsound(src, 'sound/misc/treefall.ogg', 100, FALSE)
	. = ..()

/obj/structure/flora/newtree/attack_hand(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		if(L.stat != CONSCIOUS || L.incapacitated() || !(L.mobility_flags & MOBILITY_STAND))
			return
		var/turf/target = get_step_multiz(user, UP)
		if(!istype(target, /turf/open/transparent/openspace))
			to_chat(user, span_warning("I can't climb here."))
			return
		if(!L.can_zTravel(target, UP))
			to_chat(user, span_warning("I can't climb there."))
			return
		var/used_time = L.get_tree_climb_time()
		var/exp_to_gain = 0
		if(L.mind)
			if(HAS_TRAIT(L, TRAIT_WOODWALKER))
				exp_to_gain = L.STAINT
			else
				exp_to_gain = L.STAINT/2
		if(!L.start_climb())
			return
		playsound(user, 'sound/foley/climb.ogg', 100, TRUE)
		user.visible_message(span_warning("[user] starts to climb [src]."), span_warning("I start to climb [src]..."))
		var/climbed = do_after(L, used_time, target = src, extra_checks = L.climb_check_callback())
		L.end_climb()
		if(climbed)
			var/pulling = user.pulling
			if(ismob(pulling))
				user.pulling.forceMove(target)
			user.forceMove(target)
			user.start_pulling(pulling,supress_message = TRUE)
			playsound(user, 'sound/foley/climb.ogg', 100, TRUE)
			if(L.mind) // idk just following whats going on above
				L.mind.add_sleep_experience(/datum/skill/misc/climbing, exp_to_gain, FALSE)

/mob/living/proc/get_tree_climb_time(use_furniture = TRUE)
	if(!mind)
		return 3 SECONDS
	var/climbing_skill = get_skill_level(/datum/skill/misc/climbing)
	if(use_furniture)
		var/obj/structure/table/table = locate() in loc
		var/obj/structure/chair/chair = locate() in loc
		if(table || chair)
			climbing_skill++
	var/minimum_time = 3 SECONDS
	if(HAS_TRAIT(src, TRAIT_WOODWALKER))
		minimum_time = 1.5 SECONDS
	return max(70 - climbing_skill * 10 - STASPD * 3, minimum_time)

/obj/structure/flora/newtree/attacked_by(obj/item/I, mob/living/user)
	var/was_destroyed = obj_destroyed
	. = ..()
	if(.)
		if(!was_destroyed && obj_destroyed)
			record_featured_stat(FEATURED_STATS_TREE_FELLERS, user)
			record_round_statistic(STATS_TREES_CUT)

/obj/structure/flora/newtree/update_icon_state()
	icon_state = burnt ? "burnt" : ""

/obj/structure/flora/newtree/update_overlays()
	. = ..()
	if(burnt)
		return
	if(has_leaf_overlay)
		. += mutable_appearance(icon, "[base_state]")
	var/mutable_appearance/M = mutable_appearance(icon, "tree[tree_type]")
	M.dir = dir
	. += M

/obj/structure/flora/newtree/Initialize(mapload)
	. = ..()
	tree_type = rand(1,2)
	dir = pick(GLOB.cardinals)
	SStreesetup.initialize_me |= src
	build_trees(mapload)
	update_icon()
	if(istype(loc, /turf/open/floor/rogue/grass))
		var/turf/T = loc
		T.ChangeTurf(/turf/open/floor/rogue/dirt)

// Grows a canopy cap directly above, if there's room for one - this is the "leafy top" of a tree,
// a second newtree instance layered on top rather than part of the trunk itself.
/obj/structure/flora/newtree/proc/build_trees(mapload)
	var/turf/target = get_step_multiz(src, UP)
	if(istype(target, /turf/open/transparent/openspace))
		var/obj/structure/flora/newtree/T = new(target)
		T.has_leaf_overlay = TRUE
		T.leaf_variant = rand(1,2)
		T.base_state = "leaf-[FLORA_SEASON_SPRING]-[T.leaf_variant]"
		T.update_icon()
		T.register_seasonal_flora(mapload)

/obj/structure/flora/newtree/proc/build_branches()
	if(istype(get_turf(src), /turf/open/floor) && prob(90)) // We only want branches in the upper layers
		return
	for(var/D in GLOB.cardinals)
		var/turf/NT = get_step(src, D)
		if(istype(NT, /turf/open/transparent/openspace))
			var/turf/NB = get_step(NT, D)
			if(istype(NB, /turf/open/transparent/openspace) && prob(50))//make an ending branch
				if(prob(50))
					if(!locate(/obj/structure) in NB)
						var/obj/structure/flora/newbranch/T = new(NB)
						T.dir = D
					if(!locate(/obj/structure) in NT)
						var/obj/structure/flora/newbranch/connector/TC = new(NT)
						TC.dir = D
				else
					if(!locate(/obj/structure) in NB)
						new /obj/structure/flora/newleaf(NB)
					if(!locate(/obj/structure) in NT)
						var/obj/structure/flora/newbranch/TC = new(NT)
						TC.dir = D
			else
				if(!locate(/obj/structure) in NT)
					var/obj/structure/flora/newbranch/TC = new(NT)
					TC.dir = D
		else
			if(prob(70))
				if(isopenturf(NT))
					if(!istype(loc, /turf/open/transparent/openspace)) //must be lowest
						if(!locate(/obj/structure) in NT)
							var/obj/structure/flora/newbranch/leafless/T = new(NT)
							T.dir = D


/obj/structure/flora/newtree/proc/build_leafs()
	for(var/D in GLOB.diagonals)
		var/turf/NT = get_step(src, D)
		if(istype(NT, /turf/open/transparent/openspace))
			if(!locate(/obj/structure) in NT)
				var/obj/structure/flora/newleaf/corner/T = new(NT)
				T.dir = D

#define ZTAG_UP "up"
#define ZTAG_TOP "top"

/obj/structure/flora/newtree/attackby(obj/item/I, mob/user, params)
	if(!burnt && try_knock(user))
		return TRUE
	if(user.mind && ishuman(user) && I)
		var/mob/living/L = user
		if(L.used_intent && L.used_intent.blade_class == BCLASS_CHOP && I.force_dynamic >= 25)
			var/list/goobers
			var/turf/Tsource = get_turf(src)
			var/turf/Tzup = get_step_multiz(Tsource, UP)
			var/turf/Tztop
			if(Tzup)
				Tztop = get_step_multiz(Tzup, UP)
			if(Tzup)
				goobers = list()
				for(var/mob/living/carbon/human/H in get_hearers_in_range(2, Tzup, RECURSIVE_CONTENTS_CLIENT_MOBS))
					if(!H || !ishuman(H))
						continue
					goobers[H] = ZTAG_UP
			if(Tztop)
				for(var/mob/living/carbon/human/H in get_hearers_in_range(2, Tztop, RECURSIVE_CONTENTS_CLIENT_MOBS))
					if(!H || !ishuman(H))
						continue
					goobers[H] = ZTAG_TOP

			if(length(goobers))
				for(var/mob/living/carbon/human/H in goobers)
					var/worn_ac = H.highest_ac_worn(FALSE, FALSE)
					if(HAS_TRAIT(H, TRAIT_WOODWALKER) && worn_ac > 0)
						var/turf/T = get_turf(H)
						var/tossed = FALSE
						for(var/leaf in T.contents)
							if(istype(leaf, /obj/structure/flora/newleaf))
								toss_a_guy(H)
								tossed = TRUE
								to_chat(user, span_nicegreen("The tree stirs! Someone is up there!"))
								break
						if(tossed)
							continue
					if(HAS_TRAIT(H, TRAIT_WOODWALKER) && worn_ac < ARMOR_CLASS_MEDIUM)
						continue
					if(goobers[H] == ZTAG_TOP)
						if(worn_ac <= ARMOR_CLASS_MEDIUM && prob(30 + (10 * (H.STALUC - 10))))
							continue
						toss_a_guy(H)
						to_chat(user, span_nicegreen("The tree stirs! Someone is up there!"))
					if(goobers[H] == ZTAG_UP)
						if(worn_ac == ARMOR_CLASS_HEAVY)
							if(prob(10))
								continue
							if(prob(30))
								toss_a_guy(H)
								to_chat(user, span_nicegreen("The tree stirs! Someone is up there!"))
							else
								H.Immobilize(2 SECONDS)
								H.OffBalance(3 SECONDS)
								to_chat(user, span_nicegreen("The tree stirs! Someone is up there!"))
						if(worn_ac == ARMOR_CLASS_MEDIUM)
							if(prob(40))
								continue
							if(prob(10))
								toss_a_guy(H)
								to_chat(user, span_nicegreen("The tree stirs! Someone is up there!"))
							else
								H.Immobilize(1 SECONDS)
								H.OffBalance(1 SECONDS)
								to_chat(user, span_nicegreen("The tree stirs! Someone is up there!"))
	. = ..()

#undef ZTAG_UP
#undef ZTAG_TOP

/obj/structure/flora/newtree/proc/toss_a_guy(mob/living/carbon/human/H)
	H.Knockdown(2 SECONDS)
	H.Stun(2 SECONDS)
	var/dir = pick(GLOB.alldirs)
	var/range = rand(2, 3)
	var/turf/T_throw = get_ranged_target_turf(H, dir, range)
	H.safe_throw_at(T_throw, range, 1, H, force = MOVE_FORCE_EXTREMELY_STRONG)
	to_chat(H, span_boldwarning("THE TREE SHIFTS UNDERNEATH! I LOST MY BALANCE!"))

///BRANCHES

/obj/structure/flora/newbranch
	name = "branch"
	desc = "A branch of a tree. It looks stable enough to walk on, and could \
	alternately make for good firewood."
	icon = 'icons/roguetown/misc/tree.dmi'
	icon_state = "branch-end1"
	attacked_sound = 'sound/misc/woodhit.ogg'
//	var/tree_type = 1
	has_leaf_overlay = TRUE
	obj_flags = CAN_BE_HIT | BLOCK_Z_OUT_DOWN
	plane = FLOOR_PLANE
	static_debris = list(/obj/item/grown/log/tree/stick = 1)
	density = FALSE
	max_integrity = 30

/obj/structure/flora/newbranch/update_icon_state()
	icon_state = ""

/obj/structure/flora/newbranch/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click a nearby branch with an empty hand to climb onto it. Climbing skill, Speed, and Woodwalker work as they do when climbing a tree.")

/obj/structure/flora/newbranch/attack_hand(mob/user)
	. = ..()
	if(. || !isliving(user))
		return
	var/mob/living/climber = user
	if(climber.stat != CONSCIOUS || climber.incapacitated() || !(climber.mobility_flags & MOBILITY_STAND))
		return
	if(!isturf(loc) || climber.loc == loc || !climber.Adjacent(src))
		return
	if(!climber.start_climb())
		return
	if(climber.m_intent != MOVE_INTENT_SNEAK)
		playsound(climber, 'sound/foley/climb.ogg', 100, TRUE)
		climber.visible_message(span_warning("[climber] starts climbing onto [src]."), span_warning("I start climbing onto [src]..."))
	var/climbed = do_after(climber,
		climber.get_tree_climb_time(use_furniture = FALSE), target = src,
		extra_checks = climber.climb_check_callback())
	climber.end_climb()
	if(!climbed || QDELETED(src) || !climber.Adjacent(src))
		return
	if(!climber.Move(get_turf(src)))
		return
	if(climber.m_intent != MOVE_INTENT_SNEAK)
		playsound(climber, 'sound/foley/climb.ogg', 100, TRUE)
		climber.visible_message(span_notice("[climber] climbs onto [src]."), span_notice("I climb onto [src]."))
	if(climber.mind)
		var/experience = HAS_TRAIT(climber, TRAIT_WOODWALKER) ? climber.STAINT : climber.STAINT / 2
		climber.mind.add_sleep_experience(/datum/skill/misc/climbing, experience, FALSE)
	return TRUE

/obj/structure/flora/newbranch/update_overlays()
	. = ..()
	var/mutable_appearance/M
	if(has_leaf_overlay)
		M = mutable_appearance(icon, "[base_state]")
		M.dir = pick(GLOB.cardinals)
		. += M
	M = mutable_appearance(icon, "branch-end[rand(1,2)]")
	M.dir = dir
	. += M

/obj/structure/flora/newbranch/Initialize(mapload)
	. = ..()
	if(has_leaf_overlay)
		AddComponent(/datum/component/squeak, list('sound/foley/plantcross1.ogg','sound/foley/plantcross2.ogg','sound/foley/plantcross3.ogg','sound/foley/plantcross4.ogg'), 100)
		leaf_variant = rand(1,2)
		base_state = "leaf-[FLORA_SEASON_SPRING]-[leaf_variant]"
		register_seasonal_flora(mapload)
	update_icon()

/obj/structure/flora/newbranch/connector
	icon_state = "branch-extend"

/obj/structure/flora/newbranch/connector/update_icon_state()
	icon_state = ""

/obj/structure/flora/newbranch/connector/update_overlays()
	. = ..()
	var/mutable_appearance/M
	if(has_leaf_overlay)
		M = mutable_appearance(icon, "[base_state]")
		M.dir = pick(GLOB.cardinals)
		. += M
	M = mutable_appearance(icon, "branch-extend")
	M.dir = dir
	. += M

/obj/structure/flora/newbranch/leafless
	has_leaf_overlay = FALSE

/obj/structure/flora/newbranch/leafless/update_icon_state()
	icon_state = ""

/obj/structure/flora/newbranch/leafless/update_overlays()
	. = ..()
	var/mutable_appearance/M = mutable_appearance(icon, "branch-end[rand(1,2)]")
	M.dir = dir
	. += M

/// LEAF


/obj/structure/flora/newleaf/corner
	icon = 'icons/roguetown/misc/tree.dmi'
	icon_state = "cornerleaf-spring-1"

/obj/structure/flora/newleaf/corner/refresh_leaf_icon()
	icon_state = "cornerleaf-[leaf_season]-[leaf_variant]"
	update_icon()

/obj/structure/flora/newleaf/corner/summer
	leaf_season = FLORA_SEASON_SUMMER

/obj/structure/flora/newleaf/corner/fall
	leaf_season = FLORA_SEASON_FALL

/obj/structure/flora/newleaf/corner/winter
	leaf_season = FLORA_SEASON_WINTER

/obj/structure/flora/newleaf
	name = "leaves"
	desc = "You can see straight through this thicket of leaves to the ground. You'd have to possess a particular talent to walk over this without falling through."
	icon = 'icons/roguetown/misc/tree.dmi'
	icon_state = "leaf-spring-1"
	density = FALSE
	max_integrity = 10
	var/leaf_season = FLORA_SEASON_SPRING

/obj/structure/flora/newleaf/attack_hand(mob/user)
	. = ..()
	if(!. && isopenspace(loc))
		return loc.attack_hand(user)

/obj/structure/flora/newleaf/proc/refresh_leaf_icon()
	icon_state = "leaf-[leaf_season]-[leaf_variant]"
	update_icon()

/obj/structure/flora/newleaf/apply_flora_season(season)
	if(leaf_season == season)
		return
	leaf_season = season
	refresh_leaf_icon()

/obj/structure/flora/newleaf/Initialize(mapload)
	. = ..()
	leaf_variant = rand(1,2)
	refresh_leaf_icon()
	register_seasonal_flora(mapload)

/obj/structure/flora/newleaf/summer
	leaf_season = FLORA_SEASON_SUMMER

/obj/structure/flora/newleaf/fall
	leaf_season = FLORA_SEASON_FALL

/obj/structure/flora/newleaf/winter
	leaf_season = FLORA_SEASON_WINTER
