//arrows ฅ^•ﻌ•^ฅ
#define MIN_ARROW_RANGE		2
#define MAX_ARROW_RANGE		14
#define DAM_FALLOFF_ARROW	0.5
#define MIN_SPLINTER_RANGE	1
#define MAX_SPLINTER_RANGE	5

// Arrows.
	// For the Bows. Ready the archers!
	// Ordered by a one-two cadence; the reloadable item, followed by the projectile
/obj/item/ammo_casing/caseless/rogue/arrow
	name = "arrow"
	desc = "Some devices are so simple in their nature and austere in their scope \
	that they feel as if they've sprung into being without mortal intervention. \
	Consult your gods."
	projectile_type = /obj/projectile/bullet/reusable/arrow
	caliber = "arrow"
	icon = 'icons/roguetown/weapons/ranged/arrows32.dmi'
	icon_state = "arrow"
	force = 10
	dropshrink = 0.6
	possible_item_intents = list(/datum/intent/dagger/cut, /datum/intent/dagger/thrust)
	max_integrity = 10
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_MOUTH
	tumbles_when_thrown = FALSE

/obj/projectile/bullet/reusable/arrow
	name = "arrow"
	damage = 20
	damage_type = BRUTE
	armor_penetration = PEN_NONE
	antibeast_factor = ANTIBEAST_DEFAULT
	icon = 'icons/roguetown/weapons/ranged/arrows32.dmi'
	icon_state = "arrow_proj"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow
	range = 15
	hitsound = 'sound/combat/hits/hi_arrow2.ogg'
	embedchance = 25
	woundclass = BCLASS_PIERCE
	flag = "piercing"
	speed = 0.4
	min_range = MIN_ARROW_RANGE
	max_range = MAX_ARROW_RANGE
	dam_falloff_factor = DAM_FALLOFF_ARROW
	var/trains_ranged_skill = TRUE

/obj/projectile/bullet/reusable/arrow/on_hit(atom/target)
	..()
	if(!trains_ranged_skill)
		return
	var/mob/living/L = firer
	if(!L || !L.mind)
		return
	var/skill_multiplier = 0
	if(isliving(target)) // If the target theyre shooting at is a mob/living
		var/mob/living/T = target
		if(T.stat != DEAD) // If theyre alive
			skill_multiplier = 4
	if(skill_multiplier && can_train_combat_skill(L, /datum/skill/combat/bows, SKILL_LEVEL_EXPERT))
		L.mind.add_sleep_experience(/datum/skill/combat/bows, L.STAINT * skill_multiplier)

/obj/item/ammo_casing/caseless/rogue/arrow/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -10,"sy" = -7,"nx" = 13,"ny" = -7,"wx" = -8,"wy" = -7,"ex" = 5,"ey" = -7,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -80,"eturn" = 81,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/ammo_casing/caseless/rogue/arrow/poison
	name = "poisoned arrow"
	desc = "Bundles of steam straightened dowels are notched at one end and fastened \
	to razor heads on another. Furrels cut into the arrow-head with an intoxicating concoction. \
	within."
	projectile_type = /obj/projectile/bullet/reusable/arrow/poison
	icon_state = "ironarrow_poison"

/obj/projectile/bullet/reusable/arrow/poison
	name = "poisoned arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/iron
	poisontype = /datum/reagent/stampoison
	poisonamount = 2
	slur = 10
	eyeblur = 10
	drowsy = 5
	icon_state = "arrowpoison_proj"

/obj/item/ammo_casing/caseless/rogue/arrow/blunt
	name = "blunt arrow"
	desc = "For when you really need to kill a zad."
	icon_state = "arrow_blunt"
	projectile_type = /obj/projectile/bullet/reusable/arrow/blunt
	force = 5
	possible_item_intents = list(/datum/intent/mace/strike)

/obj/projectile/bullet/reusable/arrow/blunt
	name = "blunt arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/blunt
	damage = 15
	armor_penetration = PEN_NONE
	embedchance = 0
	woundclass = BCLASS_BLUNT

/obj/item/ammo_casing/caseless/rogue/arrow/stone
	name = "stone arrow"
	desc = "A simple dowel sports lashed flint knapped and honed to a razor edge. Folk \
	wisdom holds that these cut finer than iron heads, but they tend to shatter \
	on impact with armor."
	max_integrity = 5
	projectile_type = /obj/projectile/bullet/reusable/arrow/stone

/obj/projectile/bullet/reusable/arrow/stone
	name = "stone arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/stone
	damage = 30

/obj/item/ammo_casing/caseless/rogue/arrow/stone/poison
	name = "poisoned stone arrow"
	desc = "A simple dowel sports lashed flint honed to a razor edge and knapped \
	with furrels for carrying poison residue."
	projectile_type = /obj/projectile/bullet/reusable/arrow/poison/stone
	icon_state = "arrow_poison"

/obj/projectile/bullet/reusable/arrow/poison/stone
	name = "poisoned stone arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/stone

/obj/item/ammo_casing/caseless/rogue/arrow/bronze
	name = "bronze flight arrow"
	icon_state = "bronzearrow"
	desc = "Bronze, quenched and batonned onto a feathered stick. The stories scribed along its imperfect edge could fill a hundred tomes; lost to antiquity, but remembered through sheer generational instinct."
	max_integrity = 8
	projectile_type = /obj/projectile/bullet/reusable/arrow/bronze

/obj/projectile/bullet/reusable/arrow/bronze
	name = "bronze flight arrow" // Non-existent AP, but strong damage, a high embed chance, and very fast projectiles.
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/bronze // Will have to see how this one plays out - may be a utility pick for chasedowns?
	icon_state = "bronzearrow_proj"
	damage = 50
	armor_penetration = PEN_NONE
	embedchance = 70
	speed = 0.15 // Faster!

/obj/item/ammo_casing/caseless/rogue/arrow/iron
	name = "iron broadhead arrow"
	icon_state = "ironarrow"
	desc = "Bundles of steam straightened dowels are notched at one end and fastened \
	to iron-heads on another. With flight feathers lashed it will fly true to its \
	shooters will."
	projectile_type = /obj/projectile/bullet/reusable/arrow/iron

/obj/projectile/bullet/reusable/arrow/iron
	name = "broadhead arrow" // Broadheads are high damage, low AP. Very high base damage - relies on breaking armor
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/iron // Broadheads check against slash armor instead of piercing.
	damage = 35
	armor_penetration = PEN_LIGHT
	flag = "piercing"
	embedchance = 30

/obj/item/ammo_casing/caseless/rogue/arrow/steel
	name = "steel bodkin arrow"
	icon_state = "steelarrow"
	desc = "Bundles of steam straightened dowels are notched at one end and fastened \
	to steel-heads on another. Crafted for more well-prepared targets."
	projectile_type = /obj/projectile/bullet/reusable/arrow/steel

/obj/projectile/bullet/reusable/arrow/steel
	name = "bodkin arrow" // Bodkins should penetrate essentially any armour in the game with decent perception, as
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/steel // recompense for their very low damage. Better for lower perception characters without
	damage = 25 // enough raw damage to consistently penetrate armour.
	armor_penetration = PEN_HEAVY
	embedchance = 80 // Easy embeds!

/obj/item/ammo_casing/caseless/rogue/arrow/steel/paalloy
	name = "ancient bodkin arrow"
	desc = "An arrow; one end, tipped with a sharpened rod of polished gilbranze - \
	the other, inlaid with feathers. The razor-thin tip resembles a sabot; an alloyed \
	sliver that can punch straight through steel."
	icon_state = "ancientarrow"
	projectile_type = /obj/projectile/bullet/reusable/arrow/steel/paalloy

/obj/projectile/bullet/reusable/arrow/steel/paalloy
	name = "ancient bodkin arrow" // Significantly worse armour-piercing, slightly more damage. Should still penetrate most things.
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/steel/paalloy // Note that it's pretty likely the skeleton using these has a longbow, which penetrates more stuff.
	icon_state = "ancientarrow_proj"
	damage = 30
	armor_penetration = PEN_HEAVY
	embedchance = 60

/obj/item/ammo_casing/caseless/rogue/arrow/iron/aalloy
	name = "decrepit broadhead arrow"
	desc = "An arrow; one end, tipped with flattened and rotted metal - the other, \
	inlaid with decayed feathers. The alloy's decrepity forces it to burst into \
	shrapnel upon impact, shredding flesh."
	icon_state = "ancientarrow"
	projectile_type = /obj/projectile/bullet/reusable/arrow/iron/aalloy
	color = "#bb9696"

/obj/projectile/bullet/reusable/arrow/iron/aalloy
	name = "decrepit broadhead arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/iron/aalloy
	icon_state = "ancientarrow_proj"
	damage = 35
	armor_penetration = PEN_LIGHT
	flag = "piercing"

/obj/item/ammo_casing/caseless/rogue/arrow/silver
	name = "silver arrow"
	icon_state = "silvarrow"
	desc = "A masterworked arrow; boswellia wood, lovingly carved into a javelin \
	that has been fitted with a spearhead of silver. It is expensive, yet unrivaled \
	in power - pray that you have the will to see its aim unfettered-and-true."
	projectile_type = /obj/projectile/bullet/reusable/arrow/silver
	is_silver = TRUE
	is_lesser_silver = TRUE //Still technically usable by cursed individuals, if they load it quickly enough. Would this be the Zizoid equivalent of using depleted uranium rounds?

/obj/projectile/bullet/reusable/arrow/silver
	name = "silver arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/silver
	damage = 60 //The rarest, but most powerful arrow subtype. Intended to be incredibly scarce, in practice - a 'silver bullet', to the most literal extent.
	armor_penetration = PEN_HEAVY
	embedchance = 100
	is_silver_proj = TRUE

/obj/item/ammo_casing/caseless/rogue/arrow/blacksteel
	name = "blacksteel arrow"
	icon_state = "blacksteelarrow"
	desc = "A magnificent arrow of blacksteel. It shreds flesh, pierces armor, and \
	always lands where one aims; perfect, yet marred by a prohibitively high cost."
	projectile_type = /obj/projectile/bullet/reusable/arrow/blacksteel

/obj/projectile/bullet/reusable/arrow/blacksteel
	name = "blacksteel arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/blacksteel
	damage = 50
	armor_penetration = PEN_HEAVY
	icon_state = "blacksteelarrow_proj"
	embedchance = 80

/obj/item/ammo_casing/caseless/rogue/arrow/water
	name = "water arrow"
	desc = "An arrow with its tip containing a glass ampule filled with water. It will shatter on impact, useful for taking out pesky lights."
	projectile_type = /obj/projectile/bullet/arrow/water
	possible_item_intents = list(/datum/intent/mace/strike)
	caliber = "arrow"
	icon_state = "arrow_water"
	force = 0

/obj/projectile/bullet/arrow/water
	name = "water arrow"
	desc = "An arrow with its tip containing a glass ampoule filled with water. It will shatter on impact, useful for taking out pesky lights."
	damage = 0
	damage_type = BRUTE
	icon = 'icons/roguetown/weapons/ranged/arrows32.dmi'
	icon_state = "arrowwater_proj"
	range = 15
	hitsound = 'sound/blank.ogg'
	embedchance = 0
	woundclass = BCLASS_BLUNT
	flag = "piercing"

/obj/projectile/bullet/arrow/water/on_hit(target)
	. = ..()
	if(ismob(target))
		var/mob/living/M = target
		for(var/obj/O in M.contents) //Checks for light sources in the mob's inventory.
			O.extinguish() //Extinguishes light sources on the mob you hit with the arrow.
	var/turf/T = get_turf(target)
	for(var/obj/O in T)
		O.extinguish()

// Elemental Arrows.
	// In essence, magically(?) or alchemically(?)-enchanted arrows that deal special status effects.
/obj/item/ammo_casing/caseless/rogue/arrow/elemental
	name = "elemental arrow" //ELEMENTAL ARROWS - Created by coating iron broadheads with a runic tincture flask.
	desc = "An iron broadhead arrow coated with an alchemical tincture." //Non-reusable (use /obj/projectile/bullet/arrow/, not /reusable/).
	caliber = "arrow" //Reduced damage compared to iron broadhead, same weight, with on_hit rider effects.
	antibeast_factor = ANTIBEAST_DEFAULT
	ammo_weight = 1
	possible_item_intents = list(/datum/intent/dagger/cut, /datum/intent/dagger/thrust)

/obj/projectile/bullet/arrow/elemental
	name = "elemental arrow"
	damage = 40
	damage_type = BRUTE
	armor_penetration = PEN_LIGHT
	flag = "slash"
	icon = 'icons/roguetown/weapons/ranged/arrows32.dmi'
	icon_state = "arrowpyro_proj"
	range = 15
	embedchance = 15
	woundclass = BCLASS_PIERCE
	speed = 1.25
	min_range = MIN_ARROW_RANGE
	max_range = MAX_ARROW_RANGE
	dam_falloff_factor = DAM_FALLOFF_ARROW

/obj/item/ammo_casing/caseless/rogue/arrow/elemental/fire
	name = "fire arrow"
	desc = "An iron broadhead drenched in a flammable tincture. It smolders faintly."
	projectile_type = /obj/projectile/bullet/arrow/elemental/fire
	icon_state = "arrow_pyro"

/obj/projectile/bullet/arrow/elemental/fire
	name = "fire arrow"
	icon_state = "arrowpyro_proj"
	damage = 50
	woundclass = BCLASS_BURN
	damage_type = BURN

/obj/projectile/bullet/arrow/elemental/fire/on_hit(atom/target, blocked = FALSE)
	..()
	var/turf/epicenter = get_turf(target)
	if(epicenter)
		new /obj/effect/temp_visual/explosion(epicenter)
		playsound(epicenter, pick('sound/misc/explode/incendiary (1).ogg', 'sound/misc/explode/incendiary (2).ogg'), 100, TRUE, 4)
	if(!ismob(target) || blocked >= 100)
		return
	var/mob/living/M = target
	apply_scorch_stack(M, 3, def_zone)

/obj/item/ammo_casing/caseless/rogue/arrow/elemental/frost
	name = "frost arrow"
	desc = "An iron broadhead coated in a chilling solution. Rime clings to the shaft."
	projectile_type = /obj/projectile/bullet/arrow/elemental/frost
	icon_state = "arrow_frost"

/obj/projectile/bullet/arrow/elemental/frost
	name = "frost arrow"
	icon_state = "arrowfrost_proj"

/obj/projectile/bullet/arrow/elemental/frost/on_hit(atom/target)
	..()
	if(!ismob(target))
		return
	var/mob/living/M = target
	apply_frost_stack(M, 2)
	to_chat(M, span_danger("A biting cold seeps into my flesh!"))

/obj/item/ammo_casing/caseless/rogue/arrow/elemental/thunder
	name = "thunder arrow"
	desc = "An iron broadhead laced with a crackling runic solution. The arrowhead thrums with violent energy. Briefly staggers the target on impact."
	projectile_type = /obj/projectile/bullet/arrow/elemental/thunder
	icon_state = "arrow_thunder"

/obj/projectile/bullet/arrow/elemental/thunder
	name = "thunder arrow"
	damage = 30
	damage_type = BURN
	flag = "fire"
	woundclass = BCLASS_BURN
	icon_state = "arrowthunder_proj"

/obj/projectile/bullet/arrow/elemental/thunder/on_hit(atom/target)
	..()
	if(!ismob(target))
		return
	var/mob/living/M = target
	M.electrocute_act(1, src, 1, SHOCK_NOSTUN)
	M.apply_slowdown(1 SECONDS)
	to_chat(M, span_danger("Arcyne thunder sears through my body!"))

/obj/item/ammo_casing/caseless/rogue/arrow/elemental/kinetic
	name = "kinetic arrow"
	desc = "An iron broadhead infused with a volatile kinetic solution. The air around it warps faintly."
	projectile_type = /obj/projectile/bullet/arrow/elemental/kinetic
	icon_state = "arrow_kinetic"

/obj/projectile/bullet/arrow/elemental/kinetic
	name = "kinetic arrow"
	damage = 35
	icon_state = "arrowkinetic_proj"

/obj/projectile/bullet/arrow/elemental/kinetic/on_hit(atom/target)
	..()
	if(!ismob(target))
		return
	var/mob/living/M = target
	var/throw_dir = get_dir(src, target)
	var/atom/throw_target = get_edge_target_turf(M, throw_dir)
	M.safe_throw_at(throw_target, 2, 1)
	to_chat(M, span_danger("A kinetic blast sends me flying!"))

/obj/item/ammo_casing/caseless/rogue/arrow/elemental/splinter
	name = "splinter arrow"
	desc = "An iron broadhead coated in a gold-tinted tincture that causes the head to fragment into shards on release. Its fletching has been removed to save on feather."
	projectile_type = /obj/projectile/bullet/arrow/elemental/splinter
	icon_state = "arrow_splinter"
	pellets = 3
	variance = 25

/obj/projectile/bullet/arrow/elemental/splinter
	name = "splinter arrow"
	damage = 25
	icon_state = "arrowsplinter_proj"
	embedchance = 40
	min_range = MIN_SPLINTER_RANGE
	max_range = MAX_SPLINTER_RANGE

// Abyssal Arrows.
	// Variants of the Arrow that're specifically tied to Abyssor.
/obj/projectile/bullet/reusable/arrow/iron/paint
	name = "painted arrow"
	ammo_type = null
	icon_state = "paint_arrow_proj"
	damage = 10
	armor_penetration = PEN_LIGHT
	flag = "piercing"
	/// Track if this projectile was primed by the paint bow when shot
	var/primed = FALSE
	embedchance = 0

/obj/item/ammo_casing/caseless/rogue/arrow/iron/paint
	name = "dream shard"
	icon_state = "paint_arrow"
	desc = "A painted arrow, it almost doesn't seem real, if not for the fact it reflects with iridescent light."
	projectile_type = /obj/projectile/bullet/reusable/arrow/iron/paint/shard
	item_flags = DROPDEL

/obj/item/ammo_casing/caseless/rogue/arrow/iron/paint/coat
	name = "shielding paint"
	desc = "A glob of paint held together by an unseen force, it clings to flesh."
	projectile_type = /obj/projectile/bullet/reusable/arrow/iron/paint/coat

/obj/item/ammo_casing/caseless/rogue/arrow/iron/paint/grasp
	name = "abyssal tendril"
	desc = "A grasping appendage from the depths, its form shimmers and wavers in the light."
	projectile_type = /obj/projectile/bullet/reusable/arrow/iron/paint/grasp

/obj/projectile/bullet/reusable/arrow/iron/paint/shard/on_hit(atom/target, blocked = 0, piercing_hit = FALSE)
	// If not primed, or if it didn't hit a living mob, act like a standard arrow
	if(!primed || !isliving(target))
		return ..()

	var/mob/living/living_target = target
	var/mob/living/caster = firer

	living_target.adjustBruteLoss(10)
	living_target.apply_status_effect(/datum/status_effect/debuff/ink_leak, caster)
	return ..()

/obj/projectile/bullet/reusable/arrow/iron/paint/coat
	name = "shielding paint"
	nodamage = TRUE
	embedchance = 0

/obj/projectile/bullet/reusable/arrow/iron/paint/coat/on_hit(atom/target, blocked = 0, piercing_hit = FALSE)
	var/mob/living/carbon/human/H = target
	// If not primed, or if it didn't hit a living ally, or they have skin armor/ward already, act like a standard arrow
	if(!primed || !ishuman(target) || H.skin_armor || !HAS_TRAIT(target, TRAIT_INK_AFFINITY))
		return ..()

	var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/paint/ward = new /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/paint(H)
	H.skin_armor = ward
	ward.setup_ward(H)
	ward.set_duration(30 SECONDS) // shouldn't be impossible to wait out but mostly you just want to whack them

	H.visible_message(span_notice("[H] is coated in protective - but fragile - ink!"))

/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/paint
	name = "painted ward"
	desc = "A thick coating of shielding paint. Looks protective, but fragile."
	break_sound = 'sound/magic/slimesquish.ogg'	// it's paint
	armor = ARMOR_INDESTRUCTIBLE				// nearly total protection from everything...
	max_integrity = 1							// but only blocks 1 attack
	ward_color = "#5c0099"

/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/paint/obj_break(damage_flag)
	if(obj_broken)
		return
	obj_broken = TRUE
	if(ward_owner)
		ward_owner.visible_message(span_yellow("<i>[ward_owner]'s painted coating fades away!</i>"))
	if(break_sound)
		playsound(get_turf(src), break_sound, 120, TRUE)
	addtimer(CALLBACK(src, PROC_REF(shatter_delete)), 0)

/obj/projectile/bullet/reusable/arrow/iron/paint/grasp
	name = "abyssal tendril"
	nodamage = TRUE
	embedchance = 0

/obj/projectile/bullet/reusable/arrow/iron/paint/grasp/on_hit(atom/target, blocked = 0, piercing_hit = FALSE)
	// If not primed, or if it didn't hit a living mob, or they don't have paint affinity, act like a standard arrow
	if(!primed || !isliving(target) || !HAS_TRAIT(target, TRAIT_INK_AFFINITY))
		return ..()

	var/mob/living/living_target = target
	var/mob/living/caster = firer

	var/target_turf = get_step(caster, get_dir(caster, target))
	if(!istype(target_turf, /turf/open) || living_target.can_zFall(target_turf))
		target_turf = get_turf(caster) // fallback: don't put people in walls, or throw them off cliffs
		living_target.set_resting(TRUE, TRUE)
	playsound(get_turf(living_target), 'sound/foley/footsteps/FTWAT_1.ogg', 100)
	playsound(target_turf, 'sound/foley/footsteps/FTWAT_1.ogg', 100)
	living_target.visible_message(span_warning("[living_target] is pulled to [caster] by a shimmering tendril!"), span_warning("I'm grabbed by a shimmering tendril!")) // do this before move so the yanking isn't silent for those near the original location. also out the caster in case they're trying to be sneaky about this
	living_target.forceMove(target_turf)
	return ..()

//Rope Arrows.
	//For when you need to get somewhere quickly, but can't exactly afford the Legendary Athletics DLC pack.
/obj/item/ammo_casing/caseless/rogue/arrow/rope
	name = "rope arrow"
	desc = "An arrow with a rope attached to it, made to drop the rope down when fired upwards onto solid flooring."
	projectile_type = /obj/projectile/bullet/arrow/rope
	icon_state = "arrow_rope"
	icon = 'icons/roguetown/weapons/ranged/arrows32.dmi'

/obj/projectile/bullet/arrow/rope
	name = "rope arrow"
	icon_state = "arrowrope_proj"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/rope
	icon = 'icons/roguetown/weapons/ranged/arrows32.dmi'

/obj/projectile/bullet/arrow/rope/on_hit(atom/target)
	..()
	if(!isturf(target) || !starting) //starting is the starting turf of a projectile
		return
	var/turf/hit_turf = target //the turf we actually hit
	var/turf/source_projection = locate(starting.x, starting.y, hit_turf.z) //we want to get the z level of where the arrow struck in the very likely case we fired it up
	var/turf/open_space = get_step(hit_turf, get_cardinal_dir(hit_turf, source_projection)) //we move the tile we struck adjacent to the tile from where we fired it from - esentially moving it a tile towards us
	if(!istype(open_space, /turf/open/transparent/openspace))
		return
	var/turf/below_turf = GET_TURF_BELOW(open_space)
	if(!below_turf || locate(/obj/structure/rope_ladder) in below_turf)
		return
	var/obj/structure/rope_ladder/rope = new(below_turf)
	rope.climb_target = hit_turf

#undef MIN_ARROW_RANGE
#undef MAX_ARROW_RANGE
#undef DAM_FALLOFF_ARROW
#undef MIN_SPLINTER_RANGE
#undef MAX_SPLINTER_RANGE
