/obj/item/reagent_containers/glass/cup
	name = "metal cup"
	desc = "A sturdy cup of metal. Often seen in the hands of warriors, wardens, and other sturdy folk."
	icon = 'modular/Neu_Food/icons/cookware/cup.dmi'
	icon_state = "iron"
	//lefthand_file = 'modular/Neu_Food/icons/food_lefthand.dmi'
	//righthand_file = 'modular/Neu_Food/icons/food_righthand.dmi'
	reagent_flags = OPENCONTAINER
	amount_per_transfer_from_this = 6
	possible_transfer_amounts = list(6)
	dropshrink = 0.8
	w_class = WEIGHT_CLASS_NORMAL
	experimental_inhand = TRUE
	volume = 25
	obj_flags = CAN_BE_HIT
	drinksounds = list('sound/items/drink_cup (1).ogg','sound/items/drink_cup (2).ogg','sound/items/drink_cup (3).ogg','sound/items/drink_cup (4).ogg','sound/items/drink_cup (5).ogg')
	fillsounds = list('sound/items/fillcup.ogg')
	anvilrepair = /datum/skill/craft/blacksmithing
	var/rolling = FALSE
	var/max_dice = 6
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click an appropriate source of liquids while the 'FILL' intent is selected to fill the cup.")
	. += span_info("Some containers have to be manually poured into the cup, instead. This can be done by left-clicking the cup while the container's 'FEED' intent is selected.")

/obj/item/reagent_containers/glass/cup/update_icon(dont_fill=FALSE)
	cut_overlays()
	if(reagents.total_volume > 0)
		var/mutable_appearance/filling = mutable_appearance(icon, "[icon_state]_filling")
		filling.color = mix_color_from_reagents(reagents.reagent_list)
		filling.alpha = mix_alpha_from_reagents(reagents.reagent_list)
		add_overlay(filling)
	if(max_dice)
		var/dice_count = 0
		for(var/obj/item/dice/D in contents)
			dice_count++
		if(dice_count)
			dice_count = min(3, dice_count)
		add_overlay(mutable_appearance(icon, "[icon_state]_dice[dice_count]"))

/obj/item/reagent_containers/glass/cup/attackby(obj/item/I, mob/user)
	if(istype(I, /obj/item/dice) && max_dice)
		if(reagents && reagents.total_volume)
			to_chat(user, span_warning("[src] is full of liquid! You can’t fit dice in there."))
			return TRUE

		if(length(contents) >= max_dice)
			to_chat(user, span_warning("[src] can’t hold more than [max_dice] dice."))
			return TRUE

		I.forceMove(src)
		user.visible_message(
			span_notice("[user] drops [I] into [src]."),
			span_notice("I drop [I] into [src].")
		)
		update_icon()
		return TRUE
	. = ..()

/obj/item/reagent_containers/glass/cup/attack_self(mob/user)
	if(!max_dice)
		return
	if(rolling)
		return
	if(!contents)
		return
	var/list/dice_in_cup = list()
	for(var/obj/item/dice/D in contents)
		dice_in_cup += D

	if(!dice_in_cup.len)
		return

	playsound(src, 'sound/items/cup_dice_roll.ogg', 100, TRUE)
	if(do_after(user, 1.5 SECONDS))
		rolling = TRUE
		user.visible_message(
			span_notice("[user] shakes [src], rolling all the dice inside!"),
			span_notice("I shake [src] and roll the dice inside!")
		)

		var/turf/target_turf = get_step(user.loc, user.dir)
		if(!target_turf)
			target_turf = get_turf(user)

		for(var/obj/item/dice/D in dice_in_cup)
			D.forceMove(get_turf(user))
			D.throw_at(target_turf, 1, 2, user)

		rolling = FALSE
		update_icon()

/obj/item/reagent_containers/glass/cup/afterattack(atom/target, mob/user, proximity)
	if(!proximity)
		return ..()

	if(istype(target, /obj/item/dice) && max_dice)
		if(reagents && reagents.total_volume)
			to_chat(user, span_warning("[src] is full of liquid! You can’t scoop dice into it."))
			return

		var/turf/T = get_turf(target)
		var/list/scooped = list()
		for(var/obj/item/dice/D in T)
			if(length(contents) >= max_dice)
				break
			D.forceMove(src)
			scooped += D

		if(scooped.len)
			user.visible_message(
				span_notice("[user] scoops up [english_list(scooped)] with [src]."),
				span_notice("I scoop up [english_list(scooped)] with [src].")
			)
		update_icon()
		return TRUE

	return ..()

/obj/item/reagent_containers/glass/cup/examine()
	. = ..()
	if (max_dice)
		var/dice_count = 0
		for(var/obj/item/dice/D in contents)
			dice_count++
		if(dice_count)
			. += span_info("There [dice_count > 1 ? "are" : "is"] [dice_count] [dice_count > 1 ? "dice" : "die"] inside the cup.")

/obj/item/reagent_containers/glass/cup/onfill(obj/target, mob/user, silent = FALSE)
	..()
	if(max_dice && contents)
		for(var/obj/item/dice/D in contents)
			user.visible_message(
				span_notice("[user] accidentally spills [D] from [src] while filling it!"),
				span_notice("I accidentally spill [D] from [src] while filling it!")
			)
			D.forceMove(get_turf(user))
			update_icon()


/obj/item/reagent_containers/glass/cup/wooden
	name = "wooden cup"
	desc = "This cup whispers tales of drunken battles and feasts."
	resistance_flags = FLAMMABLE
	icon_state = "wooden"
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	anvilrepair = null
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/steel
	name = "goblet"
	desc = "A steel goblet, its surface adorned with intricate carvings."
	icon_state = "steel"
	force = 10
	throwforce = 15

/obj/item/reagent_containers/glass/cup/glass
	name = "glass"
	desc = "A tall glass, offering a clear glimpse into the tastes of those who can afford it."
	icon_state = "glassgoblet"
	force = 10
	throwforce = 20 //Did you ever get a glass chucked at your head, before? It hurts!

/obj/item/reagent_containers/glass/cup/glass/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum, do_splash = TRUE)
	playsound(loc, 'sound/combat/hits/onglass/glassbreak (4).ogg', 100)
	shatter(get_turf(src))
	..()

/obj/item/reagent_containers/glass/cup/glass/proc/shatter(turf/T)
	if(istransparentturf(T))
		shatter(GET_TURF_BELOW(T))
		return
	new /obj/item/natural/glass_shard(get_turf(T))
	new /obj/effect/decal/cleanable/debris/glassy(get_turf(T))
	qdel(src)

/obj/item/reagent_containers/glass/cup/glass/small
	name = "small glass"
	desc = "A short glass, abating the sorrows of royalty - one shot at a time."
	icon_state = "glasscup"
	dropshrink = 1
	dropshrink = 0.85

/obj/item/reagent_containers/glass/cup/glass/flute
	name = "glass flute"
	desc = "A tall glass with a narrower chamber, delighted by those who wish to savor the finer things in lyfe."
	icon_state = "glassflute"
	force = 10
	throwforce = 20 //Did you ever get a glass chucked at your head, before? It hurts!
	volume = 15

/obj/item/reagent_containers/glass/cup/aalloymug
	name = "decrepit mug"
	desc = "Rotted metal, coiled into a cup. Here, adventurers of centuries-past would laugh and legendize; but now, nothing but empty chairs and empty tables remain."
	color = "#bb9696"
	icon_state = "amug"
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/aalloygob
	name = "decrepit goblet"
	desc = "Rotted metal, coiled into a hooked vessel. To think that this was once a nobleman's goblet; yet, it has endured far longer than their now-withered bloodline."
	color = "#bb9696"
	icon_state = "agoblet"
	force = 10
	throwforce = 15

/obj/item/reagent_containers/glass/cup/bronzemug
	name = "bronze mug"
	desc = "Froth spills over the rim, and a clinking amongst other tankards causes its fizzling tithe to splash across the table. Oh, such a nite of revelry!"
	icon_state = "bronzemug"
	force = 7
	throwforce = 13

/obj/item/reagent_containers/glass/cup/bronzegob
	name = "bronze goblet"
	desc = "Drink deeply, my champion."
	icon_state = "bronzegoblet"
	force = 13
	throwforce = 17

/obj/item/reagent_containers/glass/cup/silver
	name = "silver goblet"
	desc = "A silver goblet, its surface adorned with intricate carvings and runes."
	icon_state = "silver"
	last_used = 0
	is_silver = TRUE
	is_lesser_silver = TRUE
	force = 10
	throwforce = 15

/obj/item/reagent_containers/glass/cup/silver/pewter //ugly but better than the alternatives
	name = "pewter goblet"
	desc = "A pewter goblet, blessed with an alluring shine. Though tin with a sprinkling of silver isn't \
	particularly valuable on its own, most peasants and foreign noblemen tend to be none-the-wiser."
	is_silver = FALSE
	is_lesser_silver = FALSE

/obj/item/reagent_containers/glass/cup/silver/small
	name = "silver cup"
	desc = "A silver cup, its surface adorned with intricate carvings and runes."
	icon_state = "scup"
	is_silver = TRUE
	is_lesser_silver = TRUE
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/golden
	name = "golden goblet"
	desc = "Adorned with gemstones, this goblet radiates opulence and grandeur."
	icon_state = "golden"
	force = 10
	throwforce = 15

/obj/item/reagent_containers/glass/cup/golden/small
	name = "golden cup"
	desc = "Adorned with gemstones, this cup glimmers with lesser opulence and grandeur."
	icon_state = "gcup"
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/mug
	name = "ceramic mug"
	desc = "A classic clay mug. often associated with fatherhood."
	icon_state = "claymugbaked"
	icon = 'modular/Neu_Food/icons/cookware/cup.dmi'
	force = 5
	throwforce = 10
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/reagent_containers/glass/cup/golden/poison
	name = "golden goblet"
	desc = "Adorned with gemstones, this goblet radiates opulence and grandeur."
	icon_state = "golden"
	list_reagents = list(/datum/reagent/toxin/killersice = 1, /datum/reagent/consumable/ethanol/elfred = 20)
	force = 10
	throwforce = 15

/obj/item/reagent_containers/glass/cup/skull
	name = "skull goblet"
	desc = "The hollow eye sockets tell me of forgotten, dark rituals."
	icon_state = "skull"
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/ceramic
	name = "teacup"
	desc = "A tea cup made out of ceramic. Used to serve tea."
	dropshrink = 0.7
	icon_state = "cup"
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/ceramic/examine()
	. = ..()
	. += span_info("It can be brushed with a dye brush to glaze it.")

/obj/item/reagent_containers/glass/cup/ceramic/attackby(obj/item/I, mob/living/carbon/human/user)
	. = ..()
	if(istype(I, /obj/item/dye_brush))
		if(reagents.total_volume)
			to_chat(user, span_notice("I can't glaze the cup while it has liquid in it."))
			return
		if(do_after(user, 2 SECONDS, target = src))
			to_chat(user, span_notice("I glaze the cup with the dye brush."))
			new /obj/item/reagent_containers/glass/cup/ceramic/fancy(get_turf(src))
			qdel(src)
		return

/obj/item/reagent_containers/glass/cup/ceramic/fancy
	name = "fancy teacup"
	desc = "A fancy tea cup made out of ceramic. Used to serve tea."
	icon_state = "cup_fancy"
	force = 5
	throwforce = 10

/obj/item/reagent_containers/glass/cup/carved
	name = "carved cup"
	desc = "You shouldn't be seeing this."
	dropshrink = 1
	icon_state = "agoblet"
	force = 7
	throwforce = 12
	has_item_quality = TRUE

/obj/item/reagent_containers/glass/cup/carved/jade
	name = "jade cup"
	desc = "A simple cup carved out of jade."
	dropshrink = 1
	icon_state = "cup_jade"

/obj/item/reagent_containers/glass/cup/carved/turq
	name = "cerulite cup"
	desc = "A simple cup carved out of cerulite."
	dropshrink = 1
	icon_state = "cup_turq"

/obj/item/reagent_containers/glass/cup/carved/amber
	name = "amber cup"
	desc = "A simple cup carved out of amber."
	dropshrink = 1
	icon_state = "cup_amber"

/obj/item/reagent_containers/glass/cup/carved/coral
	name = "heartstone cup"
	desc = "A simple cup carved out of heartstone."
	dropshrink = 1
	icon_state = "cup_coral"

/obj/item/reagent_containers/glass/cup/carved/onyxa
	name = "onyxa cup"
	desc = "A simple cup carved out of onyxa."
	dropshrink = 1
	icon_state = "cup_onyxa"

/obj/item/reagent_containers/glass/cup/carved/porcelain
	name = "porcelain cup"
	desc = "A simple cup made out of porcelain."
	dropshrink = 1
	icon_state = "cup_porcelain"
	sellprice = 5
/obj/item/reagent_containers/glass/cup/carved/shell
	name = "shell cup"
	desc = "A simple cup carved out of shell."
	dropshrink = 1
	icon_state = "cup_shell"

/obj/item/reagent_containers/glass/cup/carved/opal
	name = "opal cup"
	desc = "A simple cup carved out of opal."
	dropshrink = 1
	icon_state = "cup_opal"

/obj/item/reagent_containers/glass/cup/carved/rose
	name = "rosestone cup"
	desc = "A simple cup carved out of rosestone."
	dropshrink = 1
	icon_state = "cup_rose"

/obj/item/reagent_containers/glass/cup/carved/jadefancy
	name = "fancy jade cup"
	desc = "A fancy cup carved out of jade."
	dropshrink = 1
	icon_state = "fancycup_jade"

/obj/item/reagent_containers/glass/cup/carved/turqfancy
	name = "fancy cerulite cup"
	desc = "A fancy cup carved out of cerulite."
	dropshrink = 1
	icon_state = "fancycup_turq"

/obj/item/reagent_containers/glass/cup/carved/opalfancy
	name = "fancy opal cup"
	desc = "A fancy cup carved out of opal."
	dropshrink = 1
	icon_state = "fancycup_opal"

/obj/item/reagent_containers/glass/cup/carved/coralfancy
	name = "fancy heartstone cup"
	desc = "A fancy cup carved out of heartstone."
	dropshrink = 1
	icon_state = "fancycup_coral"

/obj/item/reagent_containers/glass/cup/carved/amberfancy
	name = "fancy amber cup"
	desc = "A fancy cup carved out of amber."
	dropshrink = 1
	icon_state = "fancycup_amber"

/obj/item/reagent_containers/glass/cup/carved/shellfancy
	name = "fancy shell cup"
	desc = "A fancy cup carved out of shell."
	dropshrink = 1
	icon_state = "fancycup_shell"

/obj/item/reagent_containers/glass/cup/carved/rosefancy
	name = "fancy rosestone cup"
	desc = "A fancy cup carved out of rosestone."
	dropshrink = 1
	icon_state = "fancycup_rose"

/obj/item/reagent_containers/glass/cup/carved/onyxafancy
	name = "fancy onyxa cup"
	desc = "A fancy cup carved out of onyxa."
	dropshrink = 1
	icon_state = "fancycup_onyxa"

/obj/item/reagent_containers/glass/cup/carved/porcelainfancy
	name = "fancy porcelain goblet"
	desc = "A fancy goblet made out of porcelain."
	dropshrink = 1
	icon_state = "fancycup_porcelain"

/obj/item/reagent_containers/glass/cup/steel/apprentice
	name = "apprentice goblet"
	desc = "A goblet used by apprentices in the magical academy to learn about alchemy and procedures"
	reagent_flags = OPENCONTAINER | IDENTIFIABLE
	amount_per_transfer_from_this = 5
	possible_transfer_amounts = list(5, 10)
	volume = 60
