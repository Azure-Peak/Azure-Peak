/datum/action/cooldown/spell/xylix
	background_icon = 'icons/mob/actions/xylixmiracles.dmi'
	button_icon = 'icons/mob/actions/xylixmiracles.dmi'
	spell_color = PATRON_COLOR_XYLIX
	sound = null // Xylixians are sneaky

	ignore_armor_penalty = TRUE

	attunement_school = null

	primary_resource_type = SPELL_COST_DEVOTION

	secondary_resource_type = SPELL_COST_STAMINA

	has_visual_effects = FALSE
	spell_impact_intensity = SPELL_IMPACT_NONE
	associated_stat = null
	associated_skill = /datum/skill/magic/holy
	spell_tier = 0

	point_cost = 0

	required_items = list(/obj/item/clothing/neck/roguetown/psicross) // Xylix isn't picky, lets people act like they're other faiths

//////////////////////
//    T0 MIRACES    //
//////////////////////

/datum/action/cooldown/spell/xylix/xylixslip
	name = "Xylixian Slip"
	desc = "Jumps you up to 3 tiles away."
	button_icon_state = "slip"

	click_to_activate = FALSE
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_ORISON
	secondary_resource_cost = SPELLCOST_CANTRIP

	charge_required = FALSE
	cooldown_time = 12 SECONDS

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	required_items = null
	var/leap_dist = 4	//3 tiles (+1 to account for origin tile)
	var/static/list/sounds = list('sound/magic/xylix_slip1.ogg','sound/magic/xylix_slip2.ogg','sound/magic/xylix_slip3.ogg','sound/magic/xylix_slip4.ogg')

/datum/action/cooldown/spell/xylix/xylixslip/cast(atom/cast_on)
	. = ..()
	if(!ishuman(owner))
		return FALSE

	var/mob/living/carbon/human/H = owner

	if(H.IsImmobilized() || !(H.mobility_flags & MOBILITY_STAND))
		return FALSE

	if(H.IsOffBalanced())
		H.visible_message(span_warning("[H] loses their footing!"))
		var/turnangle = (prob(50) ? 270 : 90)
		var/turndir = turn(H.dir, turnangle)
		var/dist = rand(1, 2)
		var/current_turf = get_turf(H)
		var/target_turf = get_ranged_target_turf(current_turf, turndir, dist)
		H.throw_at(target_turf, dist, 1, H, TRUE)
		playsound(H,'sound/magic/xylix_slip_fail.ogg', 100)
		H.Knockdown(10)
		return TRUE
	else
		var/current_turf = get_turf(H)
		var/turf/target_turf = get_ranged_target_turf(current_turf, H.dir, leap_dist)
		H.visible_message(span_warning("[H] slips away!"))
		H.throw_at(target_turf, leap_dist, 1, H, TRUE)
		if(target_turf.landsound)
			playsound(target_turf, target_turf.landsound, 100, FALSE)
		H.emote("jump", forced = TRUE)
		H.OffBalance(8 SECONDS)
		if(prob(50))
			playsound(H, pick(sounds), 100, TRUE)
		return TRUE


/datum/action/cooldown/spell/xylix/ventrilmimic
	name = "Ventriloquism/Mimicry"
	desc = "Allows you to swap between two modes:</br><b>Ventriloquism</b>: Allows one to speak through an object</br><b>Mimicry</b>: Allows one to play a sound on a tile."
	button_icon_state = "ventril"

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_TWO_SCREENS //teehee trickery from as far as the eye can see
	self_cast_possible = FALSE
	allow_cross_z = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_ORISON
	secondary_resource_cost = SPELLCOST_CANTRIP

	charge_required = FALSE
	cooldown_time = 5 SECONDS

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	required_items = null

	default_maptext_x = 5
	modes = list(
		list("name" = "Ventriloquism", "tag" = "VOICE", "icon" = "ventril"),
		list("name" = "Mimicry", "tag" = "SOUND", "icon" = "mimicry"),
	)

	var/list/soundpick = list(
		"Angry Skeleton" = 'sound/vo/mobs/skel/skeleton_scream (1).ogg',
		"Armor Break" = 'sound/combat/armor_degrade1.ogg',
		"Attack Swing" = 'sound/combat/wooshes/bladed/wooshlarge (1).ogg',
		"Attention Whistle" = 'sound/vo/attn.ogg',
		"Bell" = 'sound/misc/bell.ogg',
		"Bell Jingle" = 'sound/items/jinglebell1.ogg',
		"Broken Door" = 'sound/combat/hits/onwood/destroywalldoor.ogg',
		"Clap" = 'sound/vo/clap (1).ogg',
		"Clear Throat" = 'sound/vo/female/gen/clearthroat.ogg',
		"Defending" = 'sound/combat/clash_initiate.ogg',
		"Door Unlock" = 'sound/foley/doors/woodlock.ogg',
		"Explosion" = 'sound/magic/fireball.ogg',
		"Glass Shatter" = 'sound/combat/hits/onglass/glassbreak (2).ogg',
		"Goblin Jabber" = 'sound/vo/male/goblin/giggle (2).ogg',
		"Guard Houndstone" = 'sound/misc/garrisonscom.ogg',
		"GULP" = 'sound/vo/gulp.ogg',
		"Hallelujah" = 'sound/magic/hallelujah.ogg',
		"Howl" = 'sound/vo/mobs/wwolf/howl (1).ogg',
		"Jumping" = 'sound/vo/male/gen/jump.ogg',
		"Large Creecher Jump" = 'sound/vo/mobs/wwolf/jump (1).ogg',
		"Lockpick Click" = 'sound/items/pickbad.ogg',
		"Message" = 'sound/magic/message.ogg',
		"Psst" = 'sound/vo/psst.ogg',
		"Rat Chitter/SCOM" = 'sound/vo/mobs/rat/rat_life.ogg',
		"Relief" = 'sound/ddrelief.ogg',
		"Scream - Agony" = 'sound/vo/male/old/scream.ogg',
		"Scream - Rage" = 'sound/vo/female/gen/rage (1).ogg',
		"Skeleton Laugh" = 'sound/vo/mobs/skel/skeleton_laugh.ogg',
		"Snap Finger" = 'sound/foley/finger-snap.ogg',
		"Spider Chitter" = 'sound/vo/mobs/spider/idle (1).ogg',
		"Stress" = 'sound/ddstress.ogg',
		"Vicious Mockery" = 'sound/magic/mockery.ogg',
		"Volf Snarl" = 'sound/vo/mobs/vw/idle (1).ogg',
		"Volf Whistle" = 'sound/vo/wolfwhistle2.ogg',
	)

/datum/action/cooldown/spell/xylix/ventrilmimic/cast(atom/cast_on)
	. = ..()

	var/mob/living/carbon/human/H = owner
	if(current_mode == 1)
		return cast_ventriloquism(cast_on, H)
	else
		return cast_mimicry(cast_on, H)

/datum/action/cooldown/spell/xylix/ventrilmimic/proc/cast_ventriloquism(atom/target, mob/user)
	if(!isobj(target) || !user?.client)
		return FALSE
	var/obj/target_object = target
	var/input_message = input(user, "What shall [target_object] say?", src) as null|text
	if(isnull(input_message))
		return FALSE
	target_object.say(sanitize(input_message), language = /datum/language/common)
	return TRUE

/datum/action/cooldown/spell/xylix/ventrilmimic/proc/cast_mimicry(atom/target, mob/living/user)
	var/turf/T = get_turf(target)
	if(!T || !user?.client)
		return FALSE
	var/pickedsound = tgui_input_list(user, "Choose a sound, my wise bureaucrat.", "Mimic Sound", soundpick)
	if(!pickedsound)
		return FALSE
	new /obj/effect/temp_visual/soundping(T)
	playsound(T, soundpick[pickedsound], 100)
	return TRUE

//////////////////////
//    T1 MIRACES    //  May look plain, they get Vicious Mockery but it's not in xylix.dm
//////////////////////

/datum/action/cooldown/spell/xylix/encore
	name = "Encore!"
	desc = "Casting this spell causes you to immediately stand (kip up) from being knocked down. This spell has a special activation that if used while unconcious or in critical condition, you are stood up, and your blood is restored up to 100%. (This causes the cooldown to greatly increase, and your wounds are not healed)"
	button_icon_state = "encore"

	click_to_activate = FALSE
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR
	secondary_resource_cost = SPELLCOST_SINGLE_CC

	invocations = "Encore!"
	invocation_type = INVOCATION_SHOUT

	cast_while_unconscious = TRUE // scary...
	cast_while_immobile = TRUE

	charge_required = FALSE
	cooldown_time = 90 SECONDS

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

/datum/action/cooldown/spell/xylix/encore/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE
	if(H.stat == SOFT_CRIT || H.stat == UNCONSCIOUS)
		H.visible_message(span_xylix("[H] kips up somehow despite the odds!"))
		H.blood_volume = min((H.blood_volume + 500), BLOOD_VOLUME_NORMAL)
		H.adjustOxyLoss(-100)
		if(H.IsImmobilized()) // In case you cast it right after you are knocked from something like a charge
			H.SetImmobilized(0, ignore_canstun = TRUE)
		if(H.IsKnockdown())
			H.SetKnockdown(0, ignore_canstun = TRUE)
		H.set_resting(FALSE)
		H.apply_status_effect(/datum/status_effect/buff/adrenaline_rush)
		playsound(H, 'sound/combat/wooshes/blunt/wooshmed (1).ogg', 100)
		playsound(H, 'sound/magic/encore.ogg', 50)
		cooldown_time = 10 MINUTES
		return TRUE
	if(H.resting == TRUE || H.IsKnockdown())
		if(H.IsImmobilized())
			H.SetImmobilized(0, ignore_canstun = TRUE)
		if(H.IsKnockdown())
			H.SetKnockdown(0, ignore_canstun = TRUE)
		H.visible_message(span_xylix("[H] kips up in a fancy display!"))
		H.set_resting(FALSE)
		playsound(H, 'sound/combat/wooshes/blunt/wooshmed (1).ogg', 100)
		playsound(H, 'sound/magic/encoresimple.ogg', 50)
		cooldown_time = 90 SECONDS
		return TRUE
	if(H.stat == DEAD)
		to_chat(H, span_xylix("... sadly my story is over for now. Perhaps next time?"))
		return FALSE
	else
		to_chat(H, span_xylix("Tis not time for my encore yet!"))
		return FALSE

//////////////////////
//    T2 MIRACES    //
//////////////////////

/datum/action/cooldown/spell/xylix/mastersillusion
	name = "Set Decoy"
	desc = "Creates a body double of yourself and makes you invisible, after a delay your clone explodes into smoke."
	button_icon_state = "disguise"

	click_to_activate = FALSE
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_MINOR
	secondary_resource_cost = SPELLCOST_CANTRIP

	charge_required = FALSE
	cooldown_time = 30 SECONDS

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/firstcast = TRUE

/datum/action/cooldown/spell/xylix/mastersillusion/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/user = owner
	if(firstcast)
		to_chat(user, span_italics("...Oh, oh, thy visage is so grand! Let us prepare it for tricks!"))
		firstcast = FALSE
		name = "Master's Illusion"
		to_chat(user, "There we are... Perfect.")
		return FALSE
	var/turf/T = get_turf(user)
	var/saved_alpha = user.alpha
	user.alpha = 255
	var/mob/living/simple_animal/hostile/rogue/xylixdouble/double = new(T, user)
	double.appearance = user.appearance
	double.name = user.name
	double.summoner = user.name
	user.alpha = saved_alpha
	animate(user, alpha = 0, time = 0 SECONDS, easing = EASE_IN)
	user.mob_timers[MT_INVISIBILITY] = world.time + 7 SECONDS
	addtimer(CALLBACK(user, TYPE_PROC_REF(/mob/living/carbon/human, update_sneak_invis), TRUE), 7 SECONDS)
	addtimer(CALLBACK(user, TYPE_PROC_REF(/atom/movable, visible_message), span_warning("[user] fades back into view."), span_notice("You become visible again.")), 7 SECONDS)
	return TRUE

/mob/living/simple_animal/hostile/rogue/xylixdouble
	name = "Xylixian Double - You shouldnt be seeing this."
	desc = ""
	gender = NEUTER
	mob_biotypes = MOB_HUMANOID
	maxHealth = 20
	health = 20
	canparry = TRUE
	d_intent = INTENT_PARRY
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	del_on_death = TRUE
	loot = list(/obj/item/explosive/impact/smoke/bomb/decoy)
	ai_controller = /datum/ai_controller/rat/undead/summoned // what did xylix mean by this?


/obj/item/explosive/impact/smoke/bomb/decoy/Initialize(mapload)
	. = ..()
	playsound(loc, 'sound/magic/decoylaugh.ogg', 50)
	return INITIALIZE_HINT_LATELOAD

/obj/item/explosive/impact/smoke/bomb/decoy/LateInitialize()
	detonate()

/mob/living/simple_animal/hostile/rogue/xylixdouble/Initialize(mapload, mob/living/carbon/human/copycat)
	. = ..()
	addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/simple_animal, death), TRUE), 7 SECONDS)


/datum/action/cooldown/spell/xylix/tarot
	name = "Tarot Reading"
	desc = "Choose between a Boon and a Woe. Based on your choice, provides the target a blessing based off of their patron (EVEN heretics!)."
	button_icon_state = "tarot"

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR
	secondary_resource_cost = SPELLCOST_UTILITY_BUFF

	charge_swingdelay_type = SWINGDELAY_PENALTY
	charge_required = TRUE
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_time = 1 SECONDS
	cooldown_time = 90 SECONDS

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	default_maptext_x = 5
	modes = list(
		list("name" = "Boon", "tag" = "BOON", "icon" = "boon"),
		list("name" = "Woe", "tag" = "WOE", "icon" = "woe"),
	)

/datum/action/cooldown/spell/xylix/tarot/cast(atom/cast_on)
	. = ..()

	var/mob/living/carbon/human/H = owner
	if(current_mode == 1)
		return cast_boon(cast_on, H)
	else
		return cast_woe(cast_on, H)

/datum/action/cooldown/spell/xylix/tarot/proc/cast_boon(atom/cast_on, mob/living/user)
	var/mob/living/carbon/human/H = owner
	var/mob/living/carbon/target = cast_on
	if(!isliving(target))
		return FALSE
	if(spell_guard_check(target, TRUE)) // Reflected onto the caster
		to_chat(target, span_xylix("... and with a flash of their wits, their fate was in their own hands..."))
		to_chat(H, span_xylix("... but they would not listen. Not everyone wishes to know their fate..."))
		H.apply_status_effect(/datum/status_effect/buff/xylix/xylix_boon)
		playsound(H, 'sound/magic/mockery.ogg', 100)
		return TRUE
	// No Buffs/Debuffs for the funky gods/godless/literal demons. Even Xylix isn't that crazy.
	if(ispath(target.patron.associated_faith, /datum/faith/godless))
		to_chat(target, span_xylix("... yet, there was no story to tell. For one who has no faith cannot be read..."))
		playsound(target, 'sound/magic/mockery.ogg', 100)
		return TRUE
	if(ispath(target.patron.associated_faith, /datum/faith/accelerationism))
		to_chat(target, span_xylix("... and their story was done. Some sae it was the greatest play ever known to humen kynd, other say that it was the worst story ever told. Thank the gods it's finally over... the curtains opened again, one final act. Encore."))
		playsound(target, 'sound/magic/mockery.ogg', 100)
		return TRUE
	if(ispath(target.patron.associated_faith, /datum/faith/mossmother))
		to_chat(target, span_xylix("... and he saw something peaking through... Who WAS this stranger and why were they here? This was not their story to interrupt- but you know what they say about unpaid debts..."))
		playsound(target, 'sound/magic/mockery.ogg', 100)
		return TRUE
	// Insert joke here about YandereDev here or something
	switch(target.patron.type)
		if(/datum/patron/divine/undivided)
			to_chat(target, span_xylix("... and the troupe came together. Everyone working in tandem. Every part of the play had its actors, the show was brilliant ..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/undivided_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/astrata)
			to_chat(target, span_xylix("... and despite her tyranny, she inspired hope for a brighter future. Boy was it blinding..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/astrata_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/noc)
			to_chat(target, span_xylix("... and he looked to the stars, infinite possibility, a landscape to shape for the fools below to look up to and ponder."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/noc_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/abyssor)
			to_chat(target, span_xylix("... The visions inspired artists across the relm, new inspiration driven by thyngs seen in their dreams. It was beautiful, it was horrifying..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/abyssor_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/dendor)
			to_chat(target, span_xylix("... the dirt beneath their feet, the breeze between the trees. The beauty in Nature was one to behold, limitless inspiration ..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/dendor_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/ravox)
			to_chat(target, span_xylix("... and it was a creative use of punishment. A lesson learned, with the harshness dulled to a blunt. An ending that everyone could agree with..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/ravox_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/eora)
			to_chat(target, span_xylix("... and she stopped the blade from striking down, flesh somehow stopping steel. She bled, but her act inspired an alternate solution, one of peace..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/eora_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/xylix)
			to_chat(target, span_xylix("... and we laughed, and we sang. We danced and pranced. We spoke of our homes stories, about brighter futures that we could make happen..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/xylix_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/necra)
			to_chat(target, span_xylix("... could not believe it, she agreed! The finale had yet to come... and the show must go on."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/necra_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/malum)
			to_chat(target, span_xylix("... he worked into the night, inspiration took him. He did not sleep for two daes, and when it was done? It was beautiful."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/malum_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/pestra)
			to_chat(target, span_xylix("... but we always got humors mixed up with humors. They do always say laughter is the best medicine! ..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/pestra_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/old_god)
			to_chat(target, span_xylix("... and he was happy, the sacrifice meant that the rest could live on, and they did..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/psydon_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/zizo)
			to_chat(target, span_xylix("... they knew that atropy happened without change, and oh was change coming, for better or for worse."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/zizo_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/graggar)
			to_chat(target, span_xylix("... it was almost inspiring. A bit of a faux pas but everyone is a critique... truelee an inspired view on freedom."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/graggar_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/matthios)
			to_chat(target, span_xylix("... he always had a sweet spot for them. A trick so good that even he smiled at it behind his mask. What a heist..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/matthios_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/baotha)
			to_chat(target, span_xylix("... always got along with her, those creecher comforts were a great blessing. What great parties we had..."))
			target.apply_status_effect(/datum/status_effect/buff/xylix/baotha_boon)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		else
			return FALSE
	return TRUE

/datum/action/cooldown/spell/xylix/tarot/proc/cast_woe(atom/cast_on, mob/living/user)
	var/mob/living/carbon/human/H = owner
	var/mob/living/carbon/target = cast_on
	if(!isliving(target))
		return FALSE
	if(spell_guard_check(target, TRUE)) // Reflected onto the caster
		to_chat(target, span_xylix("... squinted upon the cards being laid infront of them. They saw it, they saw the trick... It was never their fortune, it was an elaborate lie..."))
		to_chat(H, span_xylix("... smiled, the smile they always gave when they were caught. Not every trick lands, and this one definitely did not. What a poor poor fool they were..."))
		H.apply_status_effect(/datum/status_effect/debuff/xylix/xylix_woe)
		playsound(H, 'sound/magic/mockery.ogg', 100)
		return TRUE
	// No buffs/debuffs for the funky gods/godless/literal demons. Even Xylix isn't that crazy.
	if(ispath(target.patron.associated_faith, /datum/faith/godless))
		to_chat(target, span_xylix("... yet, there was no story to tell. For one who has no faith cannot be read..."))
		playsound(target, 'sound/magic/mockery.ogg', 100)
		return TRUE
	if(ispath(target.patron.associated_faith, /datum/faith/accelerationism))
		to_chat(target, span_xylix("... and their story was done. Some sae it was the greatest play ever known to humen kynd, other say that it was the worst story ever told. Thank the gods it's finally over... the curtains opened again, one final act. Encore."))
		playsound(target, 'sound/magic/mockery.ogg', 100)
		return TRUE
	if(ispath(target.patron.associated_faith, /datum/faith/mossmother))
		to_chat(target, span_xylix("... and he saw something peaking through... Who WAS this stranger and why were they here? This was not their story to interrupt- but you know what they say about unpaid debts..."))
		playsound(target, 'sound/magic/mockery.ogg', 100)
		return TRUE
	// help
	switch(target.patron.type)
		if(/datum/patron/divine/undivided)
			to_chat(target, span_xylix("... but they drifted apart. Everyone knows that eventually a circus ends and everyone has to go home, even the carnies running it. Nothing lasts forever ..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/undivided_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/astrata)
			to_chat(target, span_xylix("... blinded by her own light, her vengance and anger drove them awae..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/astrata_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/noc)
			to_chat(target, span_xylix("... he kept that sky under lock and key, for the Nocmos was his to shape not others. Then that fool snuck in that star..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/noc_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/abyssor)
			to_chat(target, span_xylix("... and it lead them into a depression. Ever yerning for sleep so they could gleam something new... and they slept... and they slept... and they slept..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/abyssor_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/dendor)
			to_chat(target, span_xylix("... was driven to madness, a wyld rage that blinded them. Nature was being replaced, and their home taken, a story as old as time..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/dendor_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/ravox)
			to_chat(target, span_xylix("... and he watched in horror of the monster he himself created. Misinterpreted guidance instead leading to blind rage..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/ravox_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/eora)
			to_chat(target, span_xylix("... it blinded her. Loves one blindspot. To think that someone could even fake compassion? How unbelieveable - it wounded her..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/eora_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/xylix)
			to_chat(target, span_xylix("... it was all gone. I was stupid, I said what I should not have, I did not hold my tongue. It wasn't funny, it did not land. Now it is all gone..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/xylix_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/necra)
			to_chat(target, span_xylix("... then the curtain drew, the final act was done. The people chanted 'ENCORE ENCORE', but the curtains never opened again..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/necra_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/malum)
			to_chat(target, span_xylix("... but it never looked right. There was something missing, it could never be perfect. So he threw it awae, again and again... it never was perfect."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/malum_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/divine/pestra)
			to_chat(target, span_xylix("... and yet this white lie lead to more. when the truth was needed the most, they were horridly misdiagnosed..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/pestra_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/old_god)
			to_chat(target, span_xylix("... that damned machine..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/psydon_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/zizo)
			to_chat(target, span_xylix("... yet they clinged to their waes, too focused on tomorrow while not realizing what they were doing today..."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/zizo_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/graggar)
			to_chat(target, span_xylix("... but his followers need for violence blinded them to the freedom. Were they truely unbound? Or simply bound not by chains, but by a new addiction to violence."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/graggar_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/matthios)
			to_chat(target, span_xylix("... they claimed they were free, they aren't. Equivalent exchange is a fickle bastard. Their freedom was false, for every debt of theirs had to be repaid."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/matthios_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		if(/datum/patron/inhumen/baotha)
			to_chat(target, span_xylix("... to see her so low, to kick her while she was down... There were other waes, things could have gone differently, fate twisted another way... oh well."))
			target.apply_status_effect(/datum/status_effect/debuff/xylix/baotha_woe)
			playsound(target, 'sound/magic/mockery.ogg', 100)
		else
			return FALSE
	return TRUE


//////////////////////
//    T3 MIRACES    //
//////////////////////

/datum/action/cooldown/spell/touch/xylix/parlor_trick
	name = "Parlor Trick"
	desc = "Take the form of objects to make fools of them. R-Click to destroy, left click to copy objects. Use to take a form."
	button_icon_state = "parlor"
	background_icon = 'icons/mob/actions/xylixmiracles.dmi'
	button_icon = 'icons/mob/actions/xylixmiracles.dmi'

	draw_message = span_notice("Oh what, oh what, oh what shall I be?")
	drop_message = span_notice("Awae it goes.")

	ignore_armor_penalty = TRUE
	click_to_activate = FALSE
	self_cast_possible = TRUE
	charge_required = FALSE

	hand_path = /obj/item/melee/touch_attack/parlor_trick
	can_cast_on_self = TRUE
	infinite_use = TRUE
	primary_resource_type = SPELL_COST_DEVOTION
	primary_resource_cost = SPELLCOST_MIRACLE_ORISON
	secondary_resource_type = SPELL_COST_STAMINA
	secondary_resource_cost = SPELLCOST_CANTRIP

	has_visual_effects = FALSE
	spell_impact_intensity = SPELL_IMPACT_NONE
	associated_stat = null
	associated_skill = /datum/skill/magic/holy
	spell_tier = 0
	point_cost = 0
	required_items = null // Xylix isn't picky, lets people act like they're other faiths


	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	cooldown_time = 1 SECONDS

/obj/item/melee/touch_attack/parlor_trick
	name = "parlor trick"
	icon = 'icons/mob/roguehudgrabs.dmi'
	icon_state = "pulling"
	icon_state = "grabbing_greyscale"
	color = "#FFFFFF"
	slot_flags = ITEM_SLOT_BELT
	throwforce = 5
	throw_speed = 3
	throw_range = 5
	w_class = WEIGHT_CLASS_SMALL
	var/can_use = 1
	var/obj/effect/dummy/parlor_trick/active_dummy = null
	var/saved_appearance = null

/obj/item/melee/touch_attack/parlor_trick/afterattack()
	return

/obj/item/melee/touch_attack/parlor_trick/Initialize(mapload)
	. = ..()
	var/obj/item/clothing/mask/cigarette/rollie/zig = /obj/item/clothing/mask/cigarette/rollie
	saved_appearance = initial(zig.appearance)

/obj/item/melee/touch_attack/parlor_trick/dropped()
	..()
	disrupt()

/obj/item/melee/touch_attack/parlor_trick/equipped()
	..()
	disrupt()

/obj/item/melee/touch_attack/parlor_trick/attack_self(mob/user)
	if (isturf(user.loc) || istype(user.loc, /obj/structure) || active_dummy)
		toggle(user)
	else
		to_chat(user, span_warning("You can't use [src] while inside something!"))

/obj/item/melee/touch_attack/parlor_trick/attack_obj(obj/item/interacting_with, mob/living/user, list/modifiers)
	make_copy(interacting_with, user)

/obj/item/melee/touch_attack/parlor_trick/attack_right(mob/user)
	qdel(src)

/obj/item/melee/touch_attack/parlor_trick/proc/make_copy(atom/target, mob/user)
	playsound(get_turf(src), 'sound/magic/decoylaugh.ogg', 20, TRUE, -6)
	to_chat(user, span_notice("Copied [target]."))
	var/obj/temp = new /obj()
	temp.appearance = target.appearance
	temp.layer = initial(target.layer)
	saved_appearance = temp.appearance

/obj/item/melee/touch_attack/parlor_trick/proc/check_sprite(atom/target)
	return icon_exists(target.icon, target.icon_state)

/obj/item/melee/touch_attack/parlor_trick/proc/toggle(mob/user)
	if(!can_use || !saved_appearance)
		return
	if(active_dummy)
		eject_all()
		playsound(get_turf(src), 'sound/magic/decoylaugh.ogg', 20, TRUE, -6)
		qdel(active_dummy)
		active_dummy = null
		to_chat(user, span_notice("You deactivate \the [src]."))
		new /obj/effect/temp_visual/gravpush(get_turf(src))
	else
		playsound(get_turf(src), 'sound/magic/decoylaugh.ogg', 20, TRUE, -6)
		var/obj/effect/dummy/parlor_trick/C = new/obj/effect/dummy/parlor_trick(user.drop_location())
		C.activate(user, saved_appearance, src)
		to_chat(user, span_notice("You activate \the [src]."))
		new /obj/effect/temp_visual/gravpush(get_turf(src))

/obj/item/melee/touch_attack/parlor_trick/proc/disrupt(delete_dummy = 1)
	if(active_dummy)
		for(var/mob/M in active_dummy)
			to_chat(M, span_danger("Your parlor trick wanes!"))
		new /obj/effect/temp_visual/gravpush(loc)
		eject_all()
		if(delete_dummy)
			qdel(active_dummy)
		active_dummy = null
		can_use = FALSE
		addtimer(VARSET_CALLBACK(src, can_use, TRUE), 5 SECONDS)

/obj/item/melee/touch_attack/parlor_trick/proc/eject_all()
	for(var/atom/movable/A in active_dummy)
		A.forceMove(active_dummy.loc)
		if(ismob(A))
			var/mob/M = A
			M.reset_perspective(null)

/obj/effect/dummy/parlor_trick
	name = ""
	desc = ""
	density = FALSE
	var/can_move = 0
	var/obj/item/melee/touch_attack/parlor_trick/master = null

/obj/effect/dummy/parlor_trick/proc/activate(mob/M, saved_appearance, obj/item/melee/touch_attack/parlor_trick/C)
	appearance = saved_appearance
	if(istype(M.buckled, /obj/vehicle))
		var/obj/vehicle/V = M.buckled
		V.unbuckle_mob(M, force = TRUE)
	M.forceMove(src)
	master = C
	master.active_dummy = src


/obj/effect/dummy/parlor_trick/Destroy()
	if(master)
		master.disrupt(0)
		master = null
	return ..()

/obj/effect/dummy/parlor_trick/attackby()
	master.disrupt()

/obj/effect/dummy/parlor_trick/attack_hand()
	master.disrupt()

//////////////////////
//    T4 MIRACES    //
//////////////////////

/datum/action/cooldown/spell/xylix/abscond
	name = "Abscond"
	desc = "Disappear in a flash of smoke! (With a range of 4 tiles)"
	button_icon_state = "abscond"

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_AURA
	self_cast_possible = TRUE
	allow_cross_z = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_LEGENDARY
	secondary_resource_cost = SPELLCOST_TELEPORT

	invocations = null
	invocation_type = null

	charge_required = FALSE
	cooldown_time = 60 SECONDS

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_CASTABLE_WITHOUT_INVOCATION

	var/area_of_effect = 1
	var/max_range = 4
	var/turf/destination_turf
	var/turf/user_turf
	var/mutable_appearance/tile_effect
	var/mutable_appearance/target_effect
	var/datum/looping_sound/invokeshadow/shadowloop
	var/static/list/sounds = list('sound/magic/xylix_slip1.ogg','sound/magic/xylix_slip2.ogg','sound/magic/xylix_slip3.ogg','sound/magic/xylix_slip4.ogg')
	var/doing_cast = 0

/datum/action/cooldown/spell/xylix/abscond/proc/reset(silent = FALSE)
	if(tile_effect && destination_turf)
		destination_turf.cut_overlay(tile_effect)
		qdel(tile_effect)
		destination_turf = null
	if(user_turf && target_effect)
		user_turf.cut_overlay(target_effect)
		qdel(target_effect)
		user_turf = null

/datum/action/cooldown/spell/xylix/abscond/proc/check_path(turf/Tu, turf/Tt)
	if(!Tu || !Tt)
		return FALSE

	var/turf/last_step
	var/list/visited_turfs = list()
	last_step = Tu
	while(last_step.z != Tt.z)
		if(last_step in visited_turfs)
			return FALSE
		visited_turfs += last_step
		var/turf/next_level = get_step_multiz(last_step, (last_step.z > Tt.z) ? DOWN : UP)
		if(!next_level || next_level.z == last_step.z)
			return FALSE
		last_step = next_level

	while(last_step != Tt)
		var/last_dir = get_dir(last_step, Tt)
		if(!last_dir)
			return FALSE
		var/turf/Tstep = get_step(last_step, last_dir)
		if(!Tstep || Tstep.density)
			return FALSE
		var/list/contents = Tstep.GetAllContents()
		for(var/obj/structure/bars/B in contents)
			return FALSE
		var/list/cont = Tstep.GetAllContents(/obj/structure/roguewindow)
		for(var/obj/structure/roguewindow/W in cont)
			if(!W.climbable)
				return FALSE
		last_step = Tstep
	return TRUE

/datum/action/cooldown/spell/xylix/abscond/proc/tp(mob/user)
	if(!destination_turf || !user_turf || !do_teleport(user, destination_turf, no_effects=TRUE))
		reset(silent = TRUE)
		return FALSE
	log_admin("[user.real_name]([key_name(user)] Shadowstepped from X:[user_turf.x] Y:[user_turf.y] Z:[user_turf.z] to X:[destination_turf.x] Y:[destination_turf.y] Z:[destination_turf.z] in area: [get_area(destination_turf)]")
	if(user.m_intent == MOVE_INTENT_SNEAK)
		playsound(user_turf, pick(sounds), 20, TRUE)
		playsound(destination_turf, pick(sounds), 20, TRUE)
	else
		playsound(user_turf, pick(sounds), 100, TRUE)
		playsound(destination_turf, pick(sounds), 100, TRUE)
	reset(silent = TRUE)
	return TRUE

/datum/action/cooldown/spell/xylix/abscond/cast(atom/cast_on)
	. = ..()
	var/mob/user = owner
	var/turf/O = get_turf(user)
	var/turf/T = get_turf(cast_on)
	if(!O || !T)
		return FALSE
	var/target_distance = max(abs(T.x - O.x), abs(T.y - O.y))
	if(istransparentturf(T))
		to_chat(user, span_info("I cannot slip there!"))
		return FALSE
	if(target_distance > max_range)
		to_chat(user, span_info("I cannot slip there! It's too far."))
		return FALSE
	if(T.density)
		to_chat(user, span_info("I cannot slip there! It's a wall."))
		return FALSE
	if(!check_path(O, T))
		to_chat(user, span_info("The path is blocked!"))
		return FALSE
	if(target_distance < 2 && user.z == T.z)
		to_chat(user, span_info("Too close!"))
		return FALSE

	to_chat(user, span_info("I begin to slip away!"))
	lockon(T, user)
	if(!do_after(user, 3 SECONDS))
		reset(silent = TRUE)
		return FALSE
	var/datum/effect_system/smoke_spread/S = new /datum/effect_system/smoke_spread/fast
	S.set_up(1, O)
	S.start()
	return tp(user)

/datum/action/cooldown/spell/xylix/abscond/proc/lockon(turf/T, mob/user)
	reset(silent = TRUE)
	if(user.m_intent == MOVE_INTENT_SNEAK)
		playsound(T, 'sound/magic/shadowstep_destination.ogg', 20, FALSE, 5)
	else
		playsound(T, 'sound/magic/shadowstep_destination.ogg', 100, FALSE, 5)
	tile_effect = mutable_appearance(icon = 'icons/effects/effects.dmi', icon_state = "mist", layer = 18)
	target_effect = mutable_appearance(icon = 'icons/effects/effects.dmi', icon_state = "mist", layer = 18)
	user_turf = get_turf(user)
	destination_turf = T
	user_turf.add_overlay(target_effect)
	destination_turf.add_overlay(tile_effect)

//////////////////////////////////////////////////////////
//    STATUS EFFECT SECTION - BEWARE ALL YE WHO ENTER   //
//////////////////////////////////////////////////////////

//START OF THE STATUS EFFECTS FOR ALL OF THE CARDS, we really need seperate spell files for each patron spells but something something scope.

/datum/status_effect/buff/xylix
	duration = 5 MINUTES

/atom/movable/screen/alert/status_effect/buff/xylix
	name = "Xylix Buffs - If you see this something is broken :)"
	desc = ""
	icon = 'icons/mob/screen_alert_xylix.dmi'
	icon_state = null

// Tarot boons
/datum/status_effect/buff/xylix/undivided_boon
	id = "undivided tarot boon"
	effectedstats = list(STATKEY_LCK = 3)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/undivided_boon

/atom/movable/screen/alert/status_effect/buff/xylix/undivided_boon
	name = "The Emperor - Upright"
	icon_state = "undividedbuff"

/datum/status_effect/buff/xylix/astrata_boon
	id = "astrata tarot boon"
	effectedstats = list(STATKEY_WIL = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/astrata_boon

/atom/movable/screen/alert/status_effect/buff/xylix/astrata_boon
	name = "The Sun - Upright"
	icon_state = "astratabuff"

/datum/status_effect/buff/xylix/noc_boon
	id = "noc tarot boon"
	effectedstats = list(STATKEY_INT = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/noc_boon

/atom/movable/screen/alert/status_effect/buff/xylix/noc_boon
	name = "The Hermit - Upright"
	icon_state = "nocbuff"

/datum/status_effect/buff/xylix/abyssor_boon
	id = "abyssor tarot boon"
	effectedstats = list(STATKEY_PER = 1, STATKEY_INT = 1, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/abyssor_boon

/atom/movable/screen/alert/status_effect/buff/xylix/abyssor_boon
	name = "The Moon - Upright"
	icon_state = "abyssorbuff"

/datum/status_effect/buff/xylix/dendor_boon
	id = "dendor tarot boon"
	effectedstats = list(STATKEY_SPD = 1, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/dendor_boon

/atom/movable/screen/alert/status_effect/buff/xylix/dendor_boon
	name = "The Empress - Upright"
	icon_state = "dendorbuff"

/datum/status_effect/buff/xylix/ravox_boon
	id = "ravox tarot boon"
	effectedstats = list(STATKEY_STR = 1, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/ravox_boon

/atom/movable/screen/alert/status_effect/buff/xylix/ravox_boon
	name = "Temperance - Upright"
	icon_state = "ravoxbuff"

/datum/status_effect/buff/xylix/eora_boon
	id = "eora tarot boon"
	effectedstats = list(STATKEY_CON = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/eora_boon

/atom/movable/screen/alert/status_effect/buff/xylix/eora_boon
	name = "The Star - Upright"
	icon_state = "eorabuff"

/datum/status_effect/buff/xylix/xylix_boon
	id = "xylix tarot boon"
	effectedstats = list(STATKEY_LCK = 3)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/xylix_boon

/atom/movable/screen/alert/status_effect/buff/xylix/xylix_boon
	name = "The Wheel of Fortune - Upright"
	icon_state = "xylixbuff"

/datum/status_effect/buff/xylix/necra_boon
	id = "necra tarot boon"
	effectedstats = list(STATKEY_WIL = 1, STATKEY_CON = 1, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/necra_boon

/atom/movable/screen/alert/status_effect/buff/xylix/necra_boon
	name = "The Chariot - Upright"
	icon_state = "necrabuff"

/datum/status_effect/buff/xylix/malum_boon
	id = "malum tarot boon"
	effectedstats = list(STATKEY_PER = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/malum_boon

/atom/movable/screen/alert/status_effect/buff/xylix/malum_boon
	name = "The World - Upright"
	icon_state = "malumbuff"

/datum/status_effect/buff/xylix/pestra_boon
	id = "pestra tarot boon"
	effectedstats = list(STATKEY_WIL = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/pestra_boon

/atom/movable/screen/alert/status_effect/buff/xylix/pestra_boon
	name = "The Hierophant - Upright"
	icon_state = "pestrabuff"

/datum/status_effect/buff/xylix/psydon_boon
	id = "psydon tarot boon"
	effectedstats = list(STATKEY_CON = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/psydon_boon

/atom/movable/screen/alert/status_effect/buff/xylix/psydon_boon
	name = "The Hanged Man - Upright"
	icon_state = "psydonbuff"

/datum/status_effect/buff/xylix/zizo_boon
	id = "zizo tarot boon"
	effectedstats = list(STATKEY_INT = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/zizo_boon

/atom/movable/screen/alert/status_effect/buff/xylix/zizo_boon
	name = "The Hanged Man - Upright"
	icon_state = "zizobuff"

/datum/status_effect/buff/xylix/graggar_boon
	id = "graggar tarot boon"
	effectedstats = list(STATKEY_STR = 1, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/graggar_boon

/atom/movable/screen/alert/status_effect/buff/xylix/graggar_boon
	name = "The Devil - Reversed"
	icon_state = "graggarbuff"

/datum/status_effect/buff/xylix/matthios_boon
	id = "matthios tarot boon"
	effectedstats = list(STATKEY_SPD = 1, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/matthios_boon

/atom/movable/screen/alert/status_effect/buff/xylix/matthios_boon
	name = "The Magician - Upright"
	icon_state = "matthiosbuff"

/datum/status_effect/buff/xylix/baotha_boon
	id = "baotha tarot boon"
	effectedstats = list(STATKEY_WIL = 2, STATKEY_LCK = 1)
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix/baotha_boon

/atom/movable/screen/alert/status_effect/buff/xylix/baotha_boon
	name = "The Fool - Upright"
	icon_state = "baothabuff"

// Tarot woes
/datum/status_effect/debuff/xylix
	duration = 2 MINUTES

/atom/movable/screen/alert/status_effect/debuff/xylix
	name = "Xylix Debuffs - If you see this something is broken :)"
	desc = ""
	icon = 'icons/mob/screen_alert_xylix.dmi'
	icon_state = null

/datum/status_effect/debuff/xylix/undivided_woe
	id = "undivided tarot woe"
	effectedstats = list(STATKEY_LCK = -3)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/undivided_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/undivided_woe
	name = "The High Priestess - Reversed"
	icon_state = "undivideddebuff"

/datum/status_effect/debuff/xylix/astrata_woe
	id = "astrata tarot woe"
	effectedstats = list(STATKEY_PER = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/astrata_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/astrata_woe
	name = "The Sun - Reversed"
	icon_state = "astratadebuff"

/datum/status_effect/debuff/xylix/noc_woe
	id = "noc tarot woe"
	effectedstats = list(STATKEY_INT = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/noc_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/noc_woe
	name = "The Star - Reversed"
	icon_state = "nocdebuff"

/datum/status_effect/debuff/xylix/abyssor_woe
	id = "abyssor tarot woe"
	effectedstats = list(STATKEY_WIL = -1, STATKEY_CON = -1, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/abyssor_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/abyssor_woe
	name = "The Hermit - Reversed"
	icon_state = "abyssordebuff"

/datum/status_effect/debuff/xylix/dendor_woe
	id = "dendor tarot woe"
	effectedstats = list(STATKEY_PER = -1, STATKEY_INT = -1, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/dendor_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/dendor_woe
	name = "The Tower - Upright"
	icon_state = "dendordebuff"

/datum/status_effect/debuff/xylix/ravox_woe
	id = "ravox tarot woe"
	effectedstats = list(STATKEY_STR = -1, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/ravox_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/ravox_woe
	name = "Judgement - Reversed"
	icon_state = "ravoxdebuff"

/datum/status_effect/debuff/xylix/eora_woe
	id = "eora tarot woe"
	effectedstats = list(STATKEY_PER = -1, STATKEY_CON = -1, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/eora_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/eora_woe
	name = "The Lovers - Reversed"
	icon_state = "eoradebuff"

/datum/status_effect/debuff/xylix/xylix_woe
	id = "xylix tarot woe"
	effectedstats = list(STATKEY_LCK = -3)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/xylix_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/xylix_woe
	name = "The Wheel of Fortune - Reversed"
	icon_state = "xylixdebuff"

/datum/status_effect/debuff/xylix/necra_woe
	id = "necra tarot woe"
	effectedstats = list(STATKEY_CON = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/necra_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/necra_woe
	name = "Death - Upright"
	icon_state = "necradebuff"

/datum/status_effect/debuff/xylix/malum_woe
	id = "malum tarot woe"
	effectedstats = list(STATKEY_PER = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/malum_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/malum_woe
	name = "The World - Reversed"
	icon_state = "malumdebuff"

/datum/status_effect/debuff/xylix/pestra_woe
	id = "pestra tarot woe"
	effectedstats = list(STATKEY_WIL = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/pestra_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/pestra_woe
	name = "The Moon - Reversed"
	icon_state = "pestradebuff"

/datum/status_effect/debuff/xylix/psydon_woe
	id = "psydon tarot woe"
	effectedstats = list(STATKEY_CON = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/psydon_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/psydon_woe
	name = "The Hanged Man - Reversed"
	icon_state = "psydondebuff"

/datum/status_effect/debuff/xylix/zizo_woe
	id = "zizo tarot woe"
	effectedstats = list(STATKEY_INT = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/zizo_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/zizo_woe
	name = "Death - Reversed"
	icon_state = "zizodebuff"

/datum/status_effect/debuff/xylix/graggar_woe
	id = "graggar tarot woe"
	effectedstats = list(STATKEY_STR = -1, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/graggar_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/graggar_woe
	name = "The Devil - Upright"
	icon_state = "graggardebuff"

/datum/status_effect/debuff/xylix/matthios_woe
	id = "matthios tarot woe"
	effectedstats = list(STATKEY_SPD = -1, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/matthios_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/matthios_woe
	name = "The Magician - Reversed"
	icon_state = "matthiosdebuff"

/datum/status_effect/debuff/xylix/baotha_woe
	id = "baotha tarot woe"
	effectedstats = list(STATKEY_WIL = -2, STATKEY_LCK = -1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/xylix/baotha_woe

/atom/movable/screen/alert/status_effect/debuff/xylix/baotha_woe
	name = "The Empress - Reversed"
	icon_state = "baothadebuff"

//END OF THE STATUS EFFECTS :)
