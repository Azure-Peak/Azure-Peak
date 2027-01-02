// this makes you kinda valid because it's, you know a demon, so it gets to be a bit stronger. cuddle the campfire dog
/mob/living/carbon/human/species/familiar/infernal
	name = "Hellhound"
	desc = "A caniform lesser infernal, the heat it radiates is almost comforting. Though daemon-binding is generally frowned upon, the power it grants is tempting to many."
	summoning_emote = "Flame erupts in the center of the rune, coalescing into a hellish canid!"
	icon_state = "hellhound"
	race = /datum/species/familiar/infernal
	speak_emote = list("growls","crackles")
	tutorial_message = span_notice("As a weaker denizen of the hells, your fire is tame enough to act as a campfire: you can be cooked on, or rested near to aid in recuperation. You also shine with a small amount of light, and flames will not harm you. You can also possess certain objects (weapons, clothing, armor), increasing their power, but also granting YOU the ability to possess whoever wields them...")
	inherent_spell = list(/datum/action/cooldown/spell/incendiary_bite, /datum/action/cooldown/spell/infernal_possession)
	var/healing_range = 1
	var/static/list/acceptable_beds = list(/obj/structure/bed, /obj/structure/flora/roguetree/stump, /obj/item/bedsheet)
	valid_healing_items = list(/obj/item/magic/infernal)
	planar_origin = "infernal"
	voiceclips = list('sound/vo/mobs/vw/idle (1).ogg','sound/vo/mobs/vw/idle (2).ogg','sound/vo/mobs/vw/bark (1).ogg','sound/vo/mobs/vw/bark (2).ogg','sound/vo/mobs/vw/idle (3).ogg')
	voice_desc = "crackling"
	voice_desc_prefix = CUSTOM_PREFIX_HAS_A
	trait_desc = "canid"
	trait_desc_prefix = CUSTOM_PREFIX_HAS_A
	stature_desc = "hellish"
	stature_desc_prefix = CUSTOM_PREFIX_HAS_A
	var/relicbound = FALSE // true for cursed-item familiars, which die when their relic is destroyed!

/datum/species/familiar/infernal
	name = "Infernal"
	id = "infernal"
	inherent_traits = list(
		TRAIT_STEELHEARTED,
		TRAIT_NOFALLDAMAGE1,
		TRAIT_PACIFISM,
		TRAIT_INFINITE_STAMINA,
		TRAIT_NOMOOD,
		TRAIT_NOHUNGER,
		TRAIT_NOPAIN,
		TRAIT_TECHNOPHOBE,
		TRAIT_NODISMEMBER, //Decapping Volfs causes them to bug out, badly, and need admin intervention to fix. Bandaid fix.
		TRAIT_CRITICAL_WEAKNESS, // ...this should prevent them from being literally unkillable, though
		TRAIT_PIERCEIMMUNE, //Prevents weapon dusting and caltrop effects due to them transforming when killed/stepping on shards.
		TRAIT_NOMETABOLISM, // partly to avoid potion jank, mostly because fae need to store reagents inside themselves
		TRAIT_NOFIRE,
		TRAIT_NOBREATH,
		TRAIT_TOXIMMUNE,
		TRAIT_SILVER_WEAK,
		TRAIT_NOWW, // no antag familiars pls
		TRAIT_UNLYCKERABLE,
		TRAIT_ZOMBIE_IMMUNE,
		TRAIT_UNCONVERTIBLE,
		TRAIT_NONAMESTEAL,
		TRAIT_BLOOD_RESISTANCE, // i know, i know, but they genuinely bleed out WAY too fast without it. consider that they have no armor and can't drink water to regen blood
		TRAIT_COMBAT_AWARE // for better infernal backseat gaming. doesn't apply when they possess someone
	)
	origin = "The Hells"
	origin_default = /datum/virtue/origin/unselectable/infernal
	blood_color = "#ff670e" // bright, fiery orange infernal essence

// they get to glow because they're on fire
/mob/living/carbon/human/species/familiar/infernal/Initialize(mapload)
	. = ..()
	src.set_light_range(LIGHT_RANGE_FIRE)
	src.set_light_color(LIGHT_COLOR_FIRE)
	if(src.light_system == STATIC_LIGHT)
		src.update_light()
	weather_immunities += "lava"
	RegisterSignal(src, COMSIG_MOB_POSSESS_OTHER, PROC_REF(handle_possess))
	RegisterSignal(src, COMSIG_MOB_POSSESS_RELEASE_OTHER, PROC_REF(handle_release))

/mob/living/carbon/human/species/familiar/infernal/proc/handle_possess(datum/self, dsoul, mob/living/carbon/human/vessel)
	ADD_TRAIT(vessel, TRAIT_NOPAIN, TRAIT_POSSESSED_ITEM)
	ADD_TRAIT(vessel, TRAIT_DEATHLESS, TRAIT_POSSESSED_ITEM) // if this gets obnoxious it can b removed but it's meant to give an incentive to allow it
	ADD_TRAIT(vessel, TRAIT_SILVER_WEAK, TRAIT_POSSESSED_ITEM) // and here's the big downside (besides you not being in control ofc)

/mob/living/carbon/human/species/familiar/infernal/proc/handle_release(datum/self, dsoul, mob/living/carbon/human/vessel, dying)
	REMOVE_TRAIT(vessel, TRAIT_NOPAIN, TRAIT_POSSESSED_ITEM)
	REMOVE_TRAIT(vessel, TRAIT_DEATHLESS, TRAIT_POSSESSED_ITEM)
	REMOVE_TRAIT(vessel, TRAIT_SILVER_WEAK, TRAIT_POSSESSED_ITEM)

/mob/living/carbon/human/species/familiar/infernal/is_aligned_leyline(obj/structure/leyline/ley)
	return istype(ley, /obj/structure/leyline/normal/decap)

// in case it wasn't obvious enough that this is license for people to be mad at you
// update 2026-04-16: it wasn't obvious enough STILL. have some role-specific prodding to do some conflict
// update 2026-08-02: maybe the role-specific text is enough actually
/mob/living/carbon/human/species/familiar/infernal/get_villain_text(mob/examiner)
	if(HAS_TRAIT(examiner, TRAIT_CLERGY))
		return span_notice("Vile Archdevil-spawn! Binding such things is forbidden! Brook not daemonbinders!")
	if(HAS_TRAIT(examiner, TRAIT_INQUISITION))
		return span_notice("Summoning daemons to kill is one thing. Bringing one to Psydonia in full is blatant disrespect of His sacrifice! Brook not daemonbinders!")
	return ..()

/mob/living/carbon/human/species/familiar/infernal/Life()
	. = ..()
	if(!isturf(loc))
		return // no campfire healing people in an orb or whatever
	var/list/hearers_in_range = get_hearers_in_LOS(healing_range, src, RECURSIVE_CONTENTS_CLIENT_MOBS)
	for(var/mob/living/carbon/human/human in hearers_in_range)
		if(human == src)
			return // don't get to benefit from your own aura
		var/distance = get_dist(src, human)
		if(distance > healing_range || HAS_TRAIT(human, TRAIT_NOREGEN) || HAS_TRAIT(human, TRAIT_IRONMAN))
			continue
		if(!human.has_status_effect(/datum/status_effect/buff/campfire_stamina))
			to_chat(human, span_info("The warmth of [src.name]'s flames comforts me, affording me a short rest. I would need to lie down on a bed to get a better rest."))
		human.apply_status_effect(/datum/status_effect/buff/campfire_stamina)
		human.add_stress(/datum/stressevent/campfire)
		if(human.resting && !human.cmode)
			var/valid_bed = FALSE
			var/turf/T = get_turf(human)
			for(var/obj/O in T.contents)
				for(var/path in acceptable_beds)
					if(ispath(O.type, path))
						valid_bed = TRUE
						break
				if(valid_bed)
					break
			if(valid_bed)
				if(!human.has_status_effect(/datum/status_effect/buff/campfire))
					to_chat(human, span_info("Settling in near [src.name]'s warmth lifts the burdens of the week."))
				human.apply_status_effect(/datum/status_effect/buff/campfire)

/mob/living/carbon/human/species/familiar/infernal/attackby(obj/item/I, mob/living/user, params)
	var/datum/skill/craft/cooking/cs = user?.get_skill_level(/datum/skill/craft/cooking)
	var/cooktime_divisor = get_skill_speed_divisor(cs)
	if(istype(I, /obj/item/reagent_containers/food/snacks))
		if(istype(I, /obj/item/reagent_containers/food/snacks/rogue/egg))
			to_chat(user, "<span class='warning'>I wouldn't be able to cook this over the fire...</span>")
			return FALSE
		var/obj/item/A = user.get_inactive_held_item()
		if(A)
			var/foundstab = FALSE
			for(var/X in A.possible_item_intents)
				var/datum/intent/D = new X
				if(D.blade_class in GLOB.stab_bclasses)
					foundstab = TRUE
					break
			if(foundstab)
				var/prob2spoil = 33
				if(cs)
					prob2spoil = 1
				var/already_rolled = FALSE
				user.visible_message("<span class='notice'>[user] starts to cook [I] over [src.name]'s flame...</span>")
				for(var/i in 1 to 6)
					if(do_after(user, 30 / cooktime_divisor, target = src))
						var/obj/item/reagent_containers/food/snacks/S = I
						var/obj/item/C
						if(prob(prob2spoil) && !already_rolled)
							user.visible_message("<span class='warning'>[user] burns [S].</span>")
							if(user.client?.prefs.showrolls)
								to_chat(user, "<span class='warning'>Critfail... [prob2spoil]%.</span>")
							C = S.cooking(1000, 1000, null)
						else
							already_rolled = TRUE
							C = S.cooking(S.cooktime/4, S.cooktime/4, src)
						if(C)
							user.dropItemToGround(S, TRUE)
							qdel(S)
							C.forceMove(get_turf(user))
							user.put_in_hands(C)
							break
					else
						break
	. = ..()

// the fuck did you expect
/mob/living/carbon/human/species/familiar/fire_act(added,max_stacks)
	return

//  called when we're a cursed item, and we're in item form, and our relic is destroyed (not just broken, as in like. deleted completely)
/mob/living/carbon/human/species/familiar/infernal/proc/relic_destroyed()
	forceMove(get_turf(src)) // come out of the relic if we were in one...
	visible_message("[src], [src.p_their()] relic-form destroyed, is banished from whence [src.p_they()] came!")
	emote("agony")
	qdel(src)

// this gets called on non-relicbounds as well, to handle signal unregistering
/mob/living/carbon/human/species/familiar/infernal/proc/relic_unpossess(datum/component/possessed_item/source)
	var/obj/item/relic = source.parent
	if(relicbound)
		if(!relic) // very obviously should not happen but in case the relic gets deleted AS IT IS BEING DEPOSSESSED, we should handle it
			relic_destroyed()
			return
		if(ismob(relic.loc))
			var/mob/holder = relic.loc
			holder.dropItemToGround(relic, TRUE, FALSE)
		relic.forceMove(src)
		visible_message(span_warning("[relic] reveals [src.p_their()] true form: [src]!"))
	UnregisterSignal(relic, list(COMSIG_ITEM_ATTACK_OBJ_PRE, COMSIG_PARENT_EXAMINE)) // avoids a runtime that'd otherwise need override=TRUE

// called on a parent item being examined, regardless of whether we're relicbound!
/mob/living/carbon/human/species/familiar/infernal/proc/relic_examine(datum/source, mob/user, list/examine_list)
	var/datum/component/possessed_item/P = source.GetComponent(/datum/component/possessed_item)
	if(user.job == "Absolver")
		examine_list += span_red("This object bears an infernal curse. It could be [(relicbound || P?.ephemeral)?"destroyed":"cleansed"] with the shard of SYON.")
	if(user.job == "Bishop")
		examine_list += span_red("This object bears an infernal curse. It could be [(relicbound || P?.ephemeral)?"destroyed":"cleansed"] with my holy staff, or a Book of the Ten.")

// called when an item we're inside is attacked: we use this to go OUGH I'M A DEMON AND I HAVE JUST BEEN EXPOSED TO THE COMET THAT KILLS DEMONS and die immediately
// notable difference: relicbound demons QDEL when their relic is destroyed, everyone else just dies normalstyle and gets put in a vestige (which can then be stolen back by its summoner)
/mob/living/carbon/human/species/familiar/infernal/proc/handle_attackby(obj/source, obj/item/I, mob/user)
	if(!isitem(source))
		return
	var/datum/component/possessed_item/P = source.GetComponent(/datum/component/possessed_item)
	if(!P)
		return
	var/blesstype = BLESSING_NONE
	if(istype(I, /obj/item/flashlight/flare/torch/lantern/psycenser)) // absolver can destroy cursed items
		var/obj/item/flashlight/flare/torch/lantern/psycenser/golgatha = I
		if(golgatha.on)
			blesstype = BLESSING_PSYDONIAN
	if(user.job == "Bishop" && (istype(I,/obj/item/rogueweapon/woodstaff/aries) || istype(I,/obj/item/book/rogue/bibble))) // bishop, too, can destroy cursed items
		blesstype = BLESSING_TENNITE
	if(!blesstype)
		return
	user.visible_message(span_warning("[user] holds \the [I] over [source]..."))
	playsound(user, 'sound/magic/censercharging.ogg', 100)
	if(!move_after(user, 5 SECONDS, target = source))
		return
	var/message = (blesstype == BLESSING_PSYDONIAN) ? "The shard of SYON flares violently, purging the infernal curse!" : "A flash of divine power descends onto [source], purging the infernal curse!"
	message += (relicbound || P.ephemeral) ? " It crumbles into dust..." : " A vestige of the daemon's power falls away, inert..."
	user.visible_message(span_blue(message))
	playsound(user, 'sound/magic/holyshield.ogg', 100)
	new /obj/effect/temp_visual/censer_dust(get_turf(source))
	P.spirit.forceMove(get_turf(source))
	if(relicbound) // only reason this can't be a global proc - well ok it COULD be but we'd have to check P.spirit.relicbound and idrw2 do that
		relic_destroyed()
	else
		P.spirit.death(FALSE) // go to vestige if you got purged. not unrevivable, but you don't get to live either
	if(P.ephemeral)
		QDEL_NULL(source)
	else
		QDEL_NULL(P)
	return COMPONENT_CANCEL_ATTACK_CHAIN // we're done, we did the thing

/mob/living/carbon/human/species/familiar/infernal/ashcoiler
	name = "Ashcoiler"
	desc = "This long-bodied snake coils slowly, like a heated rope. Its breath carries a faint scent of burnt herbs. Though daemon-binding is generally frowned upon, the power it grants is tempting to many."
	summoning_emote = "Dust rises and circles before coiling into a gray-scaled creature that radiates dry, residual warmth."
	icon_state = "ashcoiler"
	speak_emote = list("hisses", "rasps")
	voiceclips = list('sound/vo/mobs/snake/hiss.ogg')
	voice_desc = "hissing"
	voice_desc_prefix = CUSTOM_PREFIX_HAS_A
	trait_desc = "smold'ring"
	trait_desc_prefix = CUSTOM_PREFIX_HAS_A
	stature_desc = "serpent"
	stature_desc_prefix = CUSTOM_PREFIX_HAS_A

/mob/living/carbon/human/species/familiar/infernal/emberdrake
	name = "Emberdrake"
	desc = "Tiny and warm to the touch, this drake's wingbeats stir old memories. Runes flicker behind it like afterimages. Though daemon-binding is generally frowned upon, the power it grants is tempting to many."
	summoning_emote = "A hush falls as glowing ash collects into a fluttering emberdrake."
	icon_state = "emberdrake"
	speak_emote = list("crackles")
	voice_desc = "crackling"
	voice_desc_prefix = CUSTOM_PREFIX_HAS_A
	trait_desc = "infernal"
	trait_desc_prefix = CUSTOM_PREFIX_HAS_AN
	stature_desc = "drake"
	stature_desc_prefix = CUSTOM_PREFIX_HAS_A

/mob/living/carbon/human/species/familiar/infernal/armour
	name = "Infernal Armour"
	desc = "A suit of accursed armour, its host long swallowed by infernal flames yet the form remains, restless and ready to serve yet another master."
	summoning_emote = "A loud thud rings across as long dormant armour flashes with unlyfe."
	icon_state = "infernal_armour"
	speak_emote = list("crackles")
	voiceclips = list('sound/effects/hood_ignite.ogg')
	voice_desc = "crackling"
	voice_desc_prefix = CUSTOM_PREFIX_HAS_A
	trait_desc = "hellish"
	trait_desc_prefix = CUSTOM_PREFIX_HAS_A
	stature_desc = "armor"
	stature_desc_prefix = CUSTOM_PREFIX_HAS_A

/mob/living/carbon/human/species/familiar/infernal/sword
	name = "Infernal Blade"
	desc = "A sword once belonging to a hero lost in pits of the underworld upon his demise. It is said to feed upon souls of those who touch it - willing or not."
	summoning_emote = "A blade raises from the deepest pits, singing against the wind."
	icon_state = "infernal_blade"
	speak_emote = list("sings")
	voiceclips = list('sound/magic/woundheal.ogg', 'sound/magic/chime.ogg') // they're meant to 'sing'.
	voice_desc = "ariose"
	voice_desc_prefix = CUSTOM_PREFIX_HAS_AN
	trait_desc = "infernal"
	trait_desc_prefix = CUSTOM_PREFIX_HAS_AN
	stature_desc = "blade"
	stature_desc_prefix = CUSTOM_PREFIX_HAS_A

/mob/living/carbon/human/proc/toggle_infernal_armor()
	set name = "Toggle Infernal Armor Visual"
	set category = "RoleUnique.Possessed Item"

	if(overlays_standing[BODY_FRONT_FRONT_FRONT_LAYER])
		remove_overlay(BODY_FRONT_FRONT_FRONT_LAYER)
		visible_message(span_warning("[src]'s infernal armor retracts and vanishes."))
	else
		visible_message(span_warning("[src] deploys a carapace of infernal armor!"))
		overlays_standing[BODY_FRONT_FRONT_FRONT_LAYER] = mutable_appearance('icons/roguetown/mob/familiars.dmi', "infernal_armour", BODY_FRONT_FRONT_FRONT_LAYER)
		apply_overlay(BODY_FRONT_FRONT_FRONT_LAYER)

/mob/living/carbon/human/proc/remove_infernal_armor()
	if(overlays_standing[BODY_FRONT_FRONT_FRONT_LAYER])
		remove_overlay(BODY_FRONT_FRONT_FRONT_LAYER)
		visible_message(span_warning("[src]'s infernal armor retracts and vanishes."))
