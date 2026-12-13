/datum/action/cooldown/spell/psydon
	background_icon = 'icons/mob/actions/psydonmiracles.dmi'
	button_icon = 'icons/mob/actions/psydonmiracles.dmi'
	spell_color = PATRON_COLOR_PSYDON //the glow is invisible anyway but it's fine
	glow_intensity = null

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

	spell_flags = SPELL_PSYDON
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z
	required_items = list(/obj/item/clothing/neck/roguetown/psicross) //He is dead so yeah we need something to INVOKE IT

/////////////////////
// T0 - BOOTCHECK	//
/////////////////////

/datum/action/cooldown/spell/psydon/bootcheck
	name = "BOOTCHECK"
	desc = "'Now, where did I put that..?' </br>Checks your boot - or failing that, your surroundings - for something of use.\
	Scales with FORTUNE of the user."
	mechanics_desc = "Every successful cast produces one coin: gold when Fortune is above 10 and stress is negative, silver when Fortune is at least 10 otherwise, and copper below 10. It then has a Fortune + Holy-skill percent chance to produce one additional item selected uniformly from the fixed loot pool. No item quantity or effect scales; the extra-item chance is the only skill/stat scaling. The cooldown is 10 minutes."
	button_icon_state = "BOOTCHECK"
	sound = null

	click_to_activate = FALSE
	cast_range = SPELL_RANGE_ADJACENT
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE

	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocation_type = INVOCATION_NONE
	invocations = null

	charge_required = FALSE
	cooldown_time = 10 MINUTES

	var/static/list/lootpool = list(/obj/item/flowercrown/rosa,
	/obj/item/bouquet/rosa,
	/obj/item/jingle_bells,
	/obj/item/bouquet/salvia,
	/obj/item/bouquet/calendula,
	/obj/item/roguecoin/gold,
	/obj/item/roguecoin/silver,
	/obj/item/roguecoin/copper,
	/obj/item/alch/atropa,
	/obj/item/alch/salvia,
	/obj/item/alch/artemisia,
	/obj/item/alch/rosa,
	/obj/item/rogueweapon/huntingknife/idagger/navaja,
	/obj/item/lockpick,
	/obj/item/reagent_containers/glass/bottle/alchemical/strpot,
	/obj/item/reagent_containers/glass/bottle/alchemical/willpot,
	/obj/item/reagent_containers/glass/bottle/alchemical/conpot,
	/obj/item/reagent_containers/glass/bottle/alchemical/lucpot,
	/obj/item/reagent_containers/glass/bottle/rogue/poison,
	/obj/item/reagent_containers/glass/bottle/rogue/healthpot,
	/obj/item/needle,
	/obj/item/natural/rock,
	/obj/item/natural/bundle/cloth,
	/obj/item/natural/bundle/fibers,
	/obj/item/clothing/suit/roguetown/armor/leather/hide/bikini,
	/obj/item/reagent_containers/glass/bottle/waterskin/milk,
	/obj/item/reagent_containers/food/snacks/rogue/bread,
	/obj/item/reagent_containers/food/snacks/grown/apple,
	/obj/item/natural/worms,
	/obj/item/natural/worms/leech,
	/obj/item/reagent_containers/food/snacks/rogue/psycrossbun,
	/obj/item/clothing/neck/roguetown/psicross,
	/obj/item/clothing/neck/roguetown/psicross/wood,
	/obj/item/rope/chain,
	/obj/item/rope,
	/obj/item/clothing/neck/roguetown/collar,
	/obj/item/natural/dirtclod,
	/obj/item/reagent_containers/glass/cup/wooden,
	/obj/item/natural/glass,
	/obj/item/clothing/shoes/roguetown/sandals,
	/obj/item/alch/transisdust)

/datum/action/cooldown/spell/psydon/bootcheck/cast(atom/cast_on)
	. = ..()
	if(!ishuman(owner))
		return FALSE

	var/mob/living/carbon/human/H = owner
	var/turf/T = get_turf(H)
	if(!T)
		return FALSE

	var/obj/item/found_thing
	if(H.get_stress_amount() < 0 && H.STALUC > 10)
		found_thing = new /obj/item/roguecoin/gold(T)
	else if(H.STALUC >= 10)
		found_thing = new /obj/item/roguecoin/silver(T)
	else
		found_thing = new /obj/item/roguecoin/copper(T)

	to_chat(H, span_info("A coin in my boot? Psydon smiles upon me!"))
	if(!H.put_in_hands(found_thing, FALSE))
		found_thing.forceMove(T)

	if(prob(H.STALUC + H.get_skill_level(associated_skill)))
		var/path = pick(lootpool)
		var/obj/item/extra = new path(T)
		to_chat(H, span_info("Ah, of course! I almost forgot I had this stashed away for a perfect occasion."))
		if(!H.put_in_hands(extra, FALSE))
			extra.forceMove(T)

	return TRUE

/////////////////
// T1 - ENDURE //
/////////////////

/datum/action/cooldown/spell/psydon/endure
	name = "ENDURE"
	desc = "Invoke an envigoring prayer for those who're faltering in willpower. </br>‎	</br>Mends minor wounds, dulls the target's pain, slows their bleeding, and helps to alleviate those who're struggling to breathe. Grievous wounds, such as broken bones and severed arteries, are beyond its reach. The more valuable a caster's psycross is, the more health that is restored unto the target - this is further increased if they have been mortally wounded."
	mechanics_desc = "The target receives a 15-second healing effect starting at 3 power, plus 0.1-0.5 from the target's worn cross. It gains 0.3 power if brute + burn damage is at least 300 and another 0.3 if the target has more than 5 wounds (maximum 4.1). Each effect tick heals oxygen loss by 2.25 x power and heals moderate-or-lower wounds by the same amount; a wound's pain is reduced by power. The target also gains +3 Will for 15 seconds. These values do not scale with Holy skill. The cast has a 30-second cooldown; an Unforgivable target instead reflects the rite, dealing 25 brute damage and 8 fire stacks to the caster."
	button_icon_state = "ENDURE"
	sound = 'sound/magic/ENDVRE.ogg'

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT + 1
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE + 10

	secondary_resource_cost = SPELLCOST_MIRACLE_MINOR

	charge_required = FALSE
	cooldown_time = 30 SECONDS

/datum/action/cooldown/spell/psydon/endure/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(isliving(cast_on))
		var/mob/living/target = cast_on
		var/brute = target.getBruteLoss()
		var/burn = target.getFireLoss()
		var/list/wAmount = target.get_wounds()
		var/conditional_buff = FALSE
		var/situational_bonus = 0
		var/psicross_bonus = 0
		var/pp = 0
		var/damtotal = brute + burn
		var/zcross_trigger = FALSE

		if(H.cmode)
			if(H != target)
				H.visible_message(span_blue("[H] fervently recites an orison, invoking the warmth of a dying light."))
				H.say(pick("ENDURE!!","ENDURE!!","ENDURE!!","ENDURE!!","ENDURE!!","COME ON!!","COME ON!!","HANG ON!!","GRIT!!","STAND TALL!!")) // because I miss this! :(
			else
				H.visible_message(span_blue("[H] grits their teeth and recites an orison, invoking the warmth of a dying light."))
		else
			H.visible_message(span_blue("[H] quietly recites an orison, invoking the warmth of a dying light."))

		if(H.patron?.undead_hater && (target.mob_biotypes & MOB_UNDEAD)) // YOU ARE NO LONGER MORTAL. NO LONGER OF HIM. PSYDON WEEPS.
			// We do nothing to avoid meta checking for undead
			target.visible_message(span_info("A strange stirring feeling pours from [target]!"), span_info("Sentimental thoughts drive away my pain..."))
			return TRUE
		if(HAS_TRAIT(target, TRAIT_UNFORGIVABLE)) //ANCIENT ENEMY, I DO NOT FEAR YOU.
			target.visible_message(span_info("[target] stirs for a moment, the miracle is reformed into unmaking flame!"), span_notice("A dull warmth passes through your hollow husk of a body, only to be corrupted and rebuked back at its caster!"))
			playsound(target, 'sound/magic/magic_nulled.ogg', 100, FALSE, -1)
			owner.playsound_local(owner, 'sound/magic/magic_nulled.ogg', 100, FALSE, -1)
			H.adjust_fire_stacks(8, /datum/status_effect/fire_handler/fire_stacks/vheslyn) //Unique violet firestacks, ANCIENT ENEMY
			H.ignite_mob()
			H.adjustBruteLoss(25)
			owner.visible_message(span_warning("[owner] shuddered. Something's very wrong."), span_userdanger("Cold shoots through my spine, yet my body catches aflame. a feeling of ominous dread washes over me."))
			return TRUE

		// Bonuses! Flavour! SOVL!
		for(var/obj/item/clothing/neck/current_item in target.get_equipped_items(TRUE))
			if(current_item.type in list(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy, /obj/item/clothing/neck/roguetown/psicross, /obj/item/clothing/neck/roguetown/psicross/wood, /obj/item/clothing/neck/roguetown/psicross/aalloy, /obj/item/clothing/neck/roguetown/psicross/silver,	/obj/item/clothing/neck/roguetown/psicross/g))
				pp += 1
				if(pp >= 12 & target == owner) // A harmless easter-egg. Only applies on self-cast. You'd have to be pretty deliberate to wear 12 of them.
					target.visible_message(span_danger("[target]'s many psycrosses reverberate with a strange, ephemeral sound..."), span_userdanger("HE must be waking up! I can hear it! I'm ENDURING so much!"))
					playsound(owner, 'sound/magic/PSYDONE.ogg', 100, FALSE)
					sleep(60)
					owner.psydo_nyte()
					owner.playsound_local(owner, 'sound/misc/psydong.ogg', 100, FALSE)
					sleep(20)
					owner.psydo_nyte()
					owner.playsound_local(owner, 'sound/misc/psydong.ogg', 100, FALSE)
					sleep(15)
					owner.psydo_nyte()
					owner.playsound_local(owner, 'sound/misc/psydong.ogg', 100, FALSE)
					sleep(10)
					owner.gib()
					return FALSE

				switch(current_item.type) // Target-based worn Psicross Piety bonus. For fun.
					if(/obj/item/clothing/neck/roguetown/psicross/wood)
						psicross_bonus = 0.1
					if(/obj/item/clothing/neck/roguetown/psicross/aalloy)
						psicross_bonus = 0.2
					if(/obj/item/clothing/neck/roguetown/psicross)
						psicross_bonus = 0.3
					if(/obj/item/clothing/neck/roguetown/psicross/silver)
						psicross_bonus = 0.4
					if(/obj/item/clothing/neck/roguetown/psicross/g) // PURITY AFLOAT.
						psicross_bonus = 0.5
					if(/obj/item/clothing/neck/roguetown/psicross/weeping)
						psicross_bonus = 0.7
					if(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy)
						zcross_trigger = TRUE

		if(damtotal >= 300) // ARE THEY ENDURING MUCH, IN ONE WAY OR ANOTHER?
			situational_bonus += 0.3

		if(wAmount.len > 5)
			situational_bonus += 0.3

		if (situational_bonus > 0)
			conditional_buff = TRUE

		target.visible_message(span_info("A strange stirring feeling pours from [target]!"), span_info("Sentimental thoughts drive away my pain..."))
		var/psyhealing = 3
		psyhealing += psicross_bonus
		if (conditional_buff & !zcross_trigger)
			to_chat(owner, "In <b>ENDURING</b> so much, become <b>EMBOLDENED</b>!")
			psyhealing += situational_bonus

		if (zcross_trigger)
			owner.visible_message(span_warning("[owner] shuddered. Something's very wrong."), span_userdanger("Cold shoots through my spine. Something laughs at me for trying."))
			owner.playsound_local(owner, 'sound/misc/zizo.ogg', 25, FALSE)
			H.adjustBruteLoss(25)
			return FALSE

		target.apply_status_effect(/datum/status_effect/buff/psyhealing, psyhealing)
		target.apply_status_effect(/datum/status_effect/buff/adrenaline_rush/psydon)

		return TRUE

	return FALSE

/////////////////
// T1 - PRAYER //
/////////////////

/datum/action/cooldown/spell/psydon/prayer
	name = "PRAYER"
	desc = "Recite a psalm betwixt huffs, so that your wits do not succumb to more worldly ailments. </br>‎	</br>Provides minor health regeneration while standing still. The more damage that a caster has sustained - and the more valuable that their worn psycross is, the more health that they'll regenerate with each cycle."
	mechanics_desc = "Prayer attempts up to 10 healing pulses, each after a 5-second uninterrupted do_after. Each pulse heals 5 brute and 5 burn, plus extra healing from the target's worn cross: wood +1, alloy +2, standard +4, silver +6, or gold +7. Brute and burn are calculated separately: above 100/150/200/300/350/400 damage, that type gains another 1/2/3/4/7/9 healing. Each pulse costs 15 devotion. Holy skill does not affect the amount; damage and the worn cross do. An Inhumen alloy cross instead makes the rite fail and deals 25 brute damage to the caster."
	button_icon_state = "PRAYER"
	sound = null

	click_to_activate = FALSE
	cast_range = SPELL_RANGE_ADJACENT
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_ORISON

	secondary_resource_cost = SPELLCOST_MIRACLE_MINOR

	invocation_type = INVOCATION_MESSAGE
	invocations = list(span_blue("quietly recites a prayer, steadying their mind."))

	charge_required = FALSE
	cooldown_time = 5 SECONDS

/datum/action/cooldown/spell/psydon/prayer/cast(atom/cast_on) ///Lesser version of 'RESPITE' and 'PERSIST', T1. Self-regenerative.
	. = ..()
	if(!ishuman(cast_on))
		return FALSE

	var/mob/living/carbon/human/H = owner
	to_chat(H, span_info("I take a moment to collect myself..."))

	for(var/i in 1 to 10)
		if(!do_after(H, 50))
			break
		var/brute = H.getBruteLoss()
		var/burn = H.getFireLoss()
		var/conditional_buff = FALSE
		var/zcross_trigger = FALSE
		var/sit_bonus1 = 0
		var/sit_bonus2 = 0
		var/psicross_bonus = 0

		for(var/obj/item/clothing/neck/current_item in H.get_equipped_items(TRUE))
			if(current_item.type in list(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy, /obj/item/clothing/neck/roguetown/psicross, /obj/item/clothing/neck/roguetown/psicross/wood, /obj/item/clothing/neck/roguetown/psicross/aalloy, /obj/item/clothing/neck/roguetown/psicross/silver, /obj/item/clothing/neck/roguetown/psicross/g))
				switch(current_item.type) // Worn Psicross Piety bonus. For fun.
					if(/obj/item/clothing/neck/roguetown/psicross/wood)
						psicross_bonus = -1
					if(/obj/item/clothing/neck/roguetown/psicross/aalloy)
						psicross_bonus = -2
					if(/obj/item/clothing/neck/roguetown/psicross)
						psicross_bonus = -4
					if(/obj/item/clothing/neck/roguetown/psicross/silver)
						psicross_bonus = -6
					if(/obj/item/clothing/neck/roguetown/psicross/g) // PURITY AFLOAT.
						psicross_bonus = -7
					if(/obj/item/clothing/neck/roguetown/psicross/weeping)
						psicross_bonus = -9
					if(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy)
						zcross_trigger = TRUE
		if(zcross_trigger)
			owner.visible_message(span_warning("[owner] shuddered. Something's very wrong."), span_userdanger("Cold shoots through my spine. Something laughs at me for trying."))
			owner.playsound_local(owner, 'sound/misc/zizo.ogg', 25, FALSE)
			H.adjustBruteLoss(25)
			return FALSE

		if(brute > 100) //A supplemental healing bonus, scaling off of how much damage's currently inflicted onto you.
			sit_bonus1 = -1
		if(brute > 150)
			sit_bonus1 = -2
		if(brute > 200)
			sit_bonus1 = -3
		if(brute > 300)
			sit_bonus1 = -4
		if(brute > 350)
			sit_bonus1 = -7
		if(brute > 400)
			sit_bonus1 = -9

		if(burn > 100) //Ditto.
			sit_bonus2 = -1
		if(burn > 150)
			sit_bonus2 = -2
		if(burn > 200)
			sit_bonus2 = -3
		if(burn > 300)
			sit_bonus2 = -4
		if(burn > 350)
			sit_bonus2 = -7
		if(burn > 400)
			sit_bonus2 = -9

		if(sit_bonus1 || sit_bonus2)
			conditional_buff = TRUE

		var/bruthealval = -5 + psicross_bonus + sit_bonus1
		var/burnhealval = -5 + psicross_bonus + sit_bonus2

		playsound(H, 'sound/magic/psydonrespite.ogg', 100, TRUE)
		new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#e4e4e4")
		H.adjustBruteLoss(bruthealval)
		H.adjustFireLoss(burnhealval)
		H.devotion?.update_devotion(-15)
		to_chat(owner, "<font color='purple'>I lose 15 devotion!</font>")
		if(conditional_buff)
			to_chat(owner, span_info("My pain gives way to a sense of furthered clarity before returning again, dulled."))

	to_chat(H, span_warning("My thoughts and sense of quiet escape me."))
	return FALSE

//////////////////
// T2 - RESPITE //
//////////////////

/datum/action/cooldown/spell/psydon/respite
	name = "RESPITE"
	desc = "Gather yourself, so that you may ready yourself for whatever lies next. </br>‎	</br>Provides health regeneration while standing still. The more damage that a caster has sustained - and the more valuable that their worn psycross is, the more health that they'll regenerate with each cycle."
	mechanics_desc = "Respite attempts up to 10 healing pulses, each after a 5-second uninterrupted do_after. Each pulse heals 7 brute and 7 burn, plus extra healing from the target's worn cross: wood +2, alloy +4, standard +5, silver +7, or gold +9. Brute and burn are calculated separately: above 100/150/200/300/350/400 damage, that type gains another 2/4/6/8/10/14 healing. Each pulse costs 25 devotion. Holy skill does not affect the amount; damage and the worn cross do. An Inhumen alloy cross instead makes the rite fail and deals 25 brute damage to the caster."
	button_icon_state = "RESPITE"
	sound = null

	click_to_activate = FALSE
	cast_range = SPELL_RANGE_ADJACENT
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_ORISON

	secondary_resource_cost = SPELLCOST_MIRACLE - 5

	invocation_type = INVOCATION_MESSAGE
	invocations = list(span_blue("quietly recites a lesser psalm, soothing their pains."))

	charge_required = FALSE
	cooldown_time = 5 SECONDS

/datum/action/cooldown/spell/psydon/respite/cast(mob/living/carbon/human/user) // Greater version of 'PRAYER', T2. Requires the 'Devotee' virtue to unlock, if not playing as an Orthodoxist or Missionary.
	. = ..()
	if(!ishuman(user))
		return FALSE

	var/mob/living/carbon/human/H = user
	to_chat(H, span_info("I take a moment to collect myself..."))

	for(var/i in 1 to 10)
		if(!do_after(H, 50))
			break
		var/brute = H.getBruteLoss()
		var/burn = H.getFireLoss()
		var/conditional_buff = FALSE
		var/zcross_trigger = FALSE
		var/sit_bonus1 = 0
		var/sit_bonus2 = 0
		var/psicross_bonus = 0

		for(var/obj/item/clothing/neck/current_item in H.get_equipped_items(TRUE))
			if(current_item.type in list(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy, /obj/item/clothing/neck/roguetown/psicross, /obj/item/clothing/neck/roguetown/psicross/wood, /obj/item/clothing/neck/roguetown/psicross/aalloy, /obj/item/clothing/neck/roguetown/psicross/silver, /obj/item/clothing/neck/roguetown/psicross/g))
				switch(current_item.type) // Worn Psicross Piety bonus. For fun.
					if(/obj/item/clothing/neck/roguetown/psicross/wood)
						psicross_bonus = -2
					if(/obj/item/clothing/neck/roguetown/psicross/aalloy)
						psicross_bonus = -4
					if(/obj/item/clothing/neck/roguetown/psicross)
						psicross_bonus = -5
					if(/obj/item/clothing/neck/roguetown/psicross/silver)
						psicross_bonus = -7
					if(/obj/item/clothing/neck/roguetown/psicross/g) // PURITY AFLOAT.
						psicross_bonus = -9
					if(/obj/item/clothing/neck/roguetown/psicross/weeping)
						psicross_bonus = -11
					if(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy)
						zcross_trigger = TRUE
		if(zcross_trigger)
			user.visible_message(span_warning("[user] shuddered. Something's very wrong."), span_userdanger("Cold shoots through my spine. Something laughs at me for trying."))
			user.playsound_local(user, 'sound/misc/zizo.ogg', 25, FALSE)
			user.adjustBruteLoss(25)
			return FALSE

		if(brute > 100)
			sit_bonus1 = -2
		if(brute > 150)
			sit_bonus1 = -4
		if(brute > 200)
			sit_bonus1 = -6
		if(brute > 300)
			sit_bonus1 = -8
		if(brute > 350)
			sit_bonus1 = -10
		if(brute > 400)
			sit_bonus1 = -14

		if(burn > 100)
			sit_bonus2 = -2
		if(burn > 150)
			sit_bonus2 = -4
		if(burn > 200)
			sit_bonus2 = -6
		if(burn > 300)
			sit_bonus2 = -8
		if(burn > 350)
			sit_bonus2 = -10
		if(burn > 400)
			sit_bonus2 = -14

		if(sit_bonus1 || sit_bonus2)
			conditional_buff = TRUE

		var/bruthealval = -7 + psicross_bonus + sit_bonus1
		var/burnhealval = -7 + psicross_bonus + sit_bonus2

		playsound(H, 'sound/magic/psydonrespite.ogg', 100, TRUE)
		new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#e4e4e4")
		H.adjustBruteLoss(bruthealval)
		H.adjustFireLoss(burnhealval)
		H.devotion?.update_devotion(-25)
		to_chat(user, "<font color='purple'>I lose 25 devotion!</font>")
		if(conditional_buff)
			to_chat(user, span_info("My pain gives way to a sense of furthered clarity before returning again, dulled."))

	to_chat(H, span_warning("My thoughts and sense of quiet escape me."))
	return FALSE

//////////////////
// T3 - PERSIST //
//////////////////

/datum/action/cooldown/spell/psydon/persist
	name = "PERSIST"
	desc = "Gather yourself, so that you may ready yourself for whatever lies next. </br>‎	</br>Provides health regeneration while standing still. The more damage that a caster has sustained - and the more valuable that their worn psycross is, the more health that they'll regenerate with each cycle."
	mechanics_desc = "Persist attempts up to 10 healing pulses, each after a 5-second uninterrupted do_after. Each pulse heals 14 brute and 14 burn, plus extra healing from the target's worn cross: wood +2, alloy +4, standard +5, silver +7, or gold +9. Brute and burn are calculated separately: above 100/150/200/300/350/400 damage, that type gains another 2/4/6/8/10/14 healing. Each pulse costs 50 devotion. Holy skill does not affect the amount; damage and the worn cross do. An Inhumen alloy cross instead makes the rite fail and deals 25 brute damage to the caster."
	button_icon_state = "PERSIST"
	sound = null

	click_to_activate = FALSE
	cast_range = SPELL_RANGE_ADJACENT
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_ORISON

	secondary_resource_cost = SPELLCOST_MIRACLE

	invocation_type = INVOCATION_MESSAGE
	invocations = list(span_blue("quietly recites a greater psalm, soothing their pains."))

	charge_required = FALSE
	cooldown_time = 5 MINUTES

/datum/action/cooldown/spell/psydon/persist/cast(mob/living/carbon/human/user) // Greater version of 'PRAYER' and 'RESPITE', T4. Inherently restricted to the Absolver, but potentially(?) achievable as a Missionary with the 'Devotee' virtue.
	. = ..()
	if(!ishuman(user))
		return FALSE

	var/mob/living/carbon/human/H = user
	to_chat(H, span_info("I take a moment to collect myself..."))

	for(var/i in 1 to 10)
		if(!do_after(H, 50))
			break
		var/brute = H.getBruteLoss()
		var/burn = H.getFireLoss()
		var/conditional_buff = FALSE
		var/zcross_trigger = FALSE
		var/sit_bonus1 = 0
		var/sit_bonus2 = 0
		var/psicross_bonus = 0

		for(var/obj/item/clothing/neck/current_item in H.get_equipped_items(TRUE))
			if(current_item.type in list(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy, /obj/item/clothing/neck/roguetown/psicross, /obj/item/clothing/neck/roguetown/psicross/wood, /obj/item/clothing/neck/roguetown/psicross/aalloy, /obj/item/clothing/neck/roguetown/psicross/silver, /obj/item/clothing/neck/roguetown/psicross/g))
				switch(current_item.type) // Worn Psicross Piety bonus. For fun.
					if(/obj/item/clothing/neck/roguetown/psicross/wood)
						psicross_bonus = -2
					if(/obj/item/clothing/neck/roguetown/psicross/aalloy)
						psicross_bonus = -4
					if(/obj/item/clothing/neck/roguetown/psicross)
						psicross_bonus = -5
					if(/obj/item/clothing/neck/roguetown/psicross/silver)
						psicross_bonus = -7
					if(/obj/item/clothing/neck/roguetown/psicross/g) // PURITY AFLOAT.
						psicross_bonus = -9
					if(/obj/item/clothing/neck/roguetown/psicross/weeping)
						psicross_bonus = -11
					if(/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy)
						zcross_trigger = TRUE
		if(zcross_trigger)
			user.visible_message(span_warning("[user] shuddered. Something's very wrong."), span_userdanger("Cold shoots through my spine. Something laughs at me for trying."))
			user.playsound_local(user, 'sound/misc/zizo.ogg', 25, FALSE)
			user.adjustBruteLoss(25)
			return FALSE

		if(brute > 100)
			sit_bonus1 = -2
		if(brute > 150)
			sit_bonus1 = -4
		if(brute > 200)
			sit_bonus1 = -6
		if(brute > 300)
			sit_bonus1 = -8
		if(brute > 350)
			sit_bonus1 = -10
		if(brute > 400)
			sit_bonus1 = -14

		if(burn > 100)
			sit_bonus2 = -2
		if(burn > 150)
			sit_bonus2 = -4
		if(burn > 200)
			sit_bonus2 = -6
		if(burn > 300)
			sit_bonus2 = -8
		if(burn > 350)
			sit_bonus2 = -10
		if(burn > 400)
			sit_bonus2 = -14

		if(sit_bonus1 || sit_bonus2)
			conditional_buff = TRUE

		var/bruthealval = -14 + psicross_bonus + sit_bonus1
		var/burnhealval = -14 + psicross_bonus + sit_bonus2

		playsound(H, 'sound/magic/psydonrespite.ogg', 100, TRUE)
		new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#e4e4e4")
		H.adjustBruteLoss(bruthealval)
		H.adjustFireLoss(burnhealval)
		user.devotion?.update_devotion(-50)
		to_chat(user, "<font color='purple'>I lose 50 devotion!</font>")
		if(conditional_buff)
			to_chat(user, span_info("My pain gives way to a sense of furthered clarity before returning again, dulled."))

	to_chat(H, span_warning("My thoughts and sense of quiet escape me!"))
	return FALSE

//

/datum/action/cooldown/spell/psydon/lux
	source_aspect = /datum/magic_aspect/pseudo/psydonite
	click_to_activate = TRUE
	cast_range = 3
	self_cast_possible = FALSE
	required_items = null
	charge_required = TRUE
	channel_cast = TRUE
	charge_swingdelay_type = SWINGDELAY_CANCEL
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z | SPELL_REQUIRES_NO_MOVE
	cooldown_time = 30 SECONDS

/datum/action/cooldown/spell/psydon/lux/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return
	if(!(locate(/obj/item/flashlight/flare/torch/lantern/psycenser) in owner.held_items))
		if(feedback)
			owner.balloon_alert(owner, "I need the Golgatha in hand!")
		return FALSE

/datum/action/cooldown/spell/psydon/lux/do_after_checks(mob/owner, atom/cast_on)
	. = ..()
	if(. && world.time >= next_hold_shake)
		var/mob/living/L = owner
		L.do_jitter_animation(100)
		next_hold_shake = world.time + 1.4 SECONDS

/datum/action/cooldown/spell/psydon/lux/weep
	name = "WEEP"
	button_icon_state = "WEEP" //Absolver-exclusive. Classified as 'lux-magicka', rather than a traditional miracle. Same line of thought as the Naledians.
	desc = "Lesser lux-magicka. Endure the wounds of another, for their sake. </br>‎	</br>Siphons away lesser injuries, such as gashes and fractures, from the target. In exchange, any siphoned injuries are subsequently imposed onto you. If the target has lost any blood, they will be fully replenished through your own veins. </br>‎	</br>Requires the Golgatha in hand and a brief channel, during which I must stand still; being struck or moving will interrupt the miracle."
	sound = 'sound/magic/psydonbleeds.ogg'
	primary_resource_cost = 80
	secondary_resource_cost = 33
	charge_time = 3 SECONDS

/datum/action/cooldown/spell/psydon/lux/weep/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner

	if(!ishuman(cast_on))
		to_chat(user, span_warning("Their Lux cannot be interacted with."))
		return FALSE

	var/mob/living/carbon/human/H = cast_on

	if(!H.key && !H.get_ghost(FALSE, TRUE))
		to_chat(user, span_warning("[H] is irreversibly gone... There's nothing we can do to bring them back anymore!"))
		user.emote("cry")

	if(HAS_TRAIT(H, TRAIT_UNFORGIVABLE)) //ANCIENT ENEMY, I DO NOT FEAR YOU.
		H.visible_message(span_info("[H] stirs for a moment, the miracle is reformed into unmaking flame!"), span_notice("A dull warmth passes through your hollow husk of a body, only to be corrupted and rebuked back at its caster!"))
		playsound(H, 'sound/magic/magic_nulled.ogg', 100, FALSE, -1)
		user.playsound_local(user, 'sound/magic/magic_nulled.ogg', 100, FALSE, -1)
		user.adjust_fire_stacks(15, /datum/status_effect/fire_handler/fire_stacks/vheslyn) //Unique violet firestacks, ANCIENT ENEMY
		user.Knockdown(10)
		user.Jitter(30)
		user.ignite_mob()
		if(!HAS_TRAIT(user, TRAIT_NOPAIN))
			user.emote("agony")
		if(!HAS_TRAIT(user, TRAIT_NOMOOD))
			user.freak_out()
		to_chat(user, span_userdanger("I recoil as I'm violently SMITED by profane flame as I attempt to purify their lux by the merging of-.. wait, where's THEIR LUX?!"))
		return FALSE

	if(H.stat == DEAD || HAS_TRAIT(H, TRAIT_DEADITE))
		to_chat(user, span_warning("[H]'s Lux is extinguished... What can I do?!"))
		user.emote("cry")
		return FALSE

	if(!ishuman(user))
		return FALSE

	var/mob/living/carbon/human/C_target = H
	var/mob/living/carbon/human/C_caster = user
	var/list/tw_List = C_target.get_wounds()
	var/list/BPs_to_check = list()

	H.visible_message(span_blue("[user] connects their Lux with [H]'s own."))
	if(HAS_TRAIT(H, TRAIT_NOHEAL))
		H.visible_message(span_artery("--But their Lux is forcefully repelled for some reason!"))
		H.playsound_local(H, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return FALSE

	if(user.cmode)
		user.say(pick("RESPITE FOR THY WOUNDS!", "BLEED STANDING!", "I BLEED SO YOU MAY ENDURE!", "PERSIST AGAINST THE PAIN!","LET YOUR WOUNDS WEEP NO MORE!","THIS IS OUR TRIAL!"))
		if(HAS_TRAIT(user, TRAIT_IRONMAN))
			user.electrocute_act(10, user)
	else
		user.say(pick("Psydon endures, so we must!","May your wounds weep no more!","Psydon provides respite for thy wounds!","I shall endure for you!","Allfather, let me bleed in their stead!"))
		if(HAS_TRAIT(user, TRAIT_IRONMAN))
			user.adjustFireLoss(25)

	// CMODE FATIGUE TRANSFER
	if(H.has_status_effect(/datum/status_effect/debuff/critwounded))
		user.apply_status_effect(/datum/status_effect/debuff/critwounded)
		H.remove_status_effect(/datum/status_effect/debuff/critwounded)
		to_chat(H, span_blue("I feel the daze of being critically wounded lift from my body."))
		if(!user.has_status_effect(/datum/status_effect/debuff/critwounded))
			to_chat(user, span_artery("I feel myself clouded with dizziness and fatigue as I connect my lux with [H]'s'."))

	// WOUND TRANSFER
	for(var/datum/wound/targetwound in tw_List)
		if(istype(targetwound, /datum/wound/dismemberment))
			continue
		if(istype(targetwound, /datum/wound/facial))
			continue
		if(istype(targetwound, /datum/wound/fracture/head))
			continue
		if(istype(targetwound, /datum/wound/fracture/neck))
			continue
		if(istype(targetwound, /datum/wound/cbt/permanent))
			continue
		if(!targetwound.bodypart_owner)
			continue

		var/obj/item/bodypart/c_BP = C_caster.get_bodypart(targetwound.bodypart_owner.body_zone)
		if(!c_BP)
			continue

		var/wound_type = translate_wound_for_target(targetwound, C_caster)

		if(!wound_type)
			continue

		var/datum/wound/newwound = new wound_type()

		targetwound.copy_to(newwound)

		// preserve non-bleeding treatment states BEFORE application
		if(targetwound.is_clotted() || targetwound.is_sewn())
			newwound.set_bleed_rate(0)

		newwound = c_BP.add_wound(newwound)

		if(!newwound)
			c_BP.receive_damage(targetwound.whp)

			if(!(c_BP in BPs_to_check))
				LAZYADD(BPs_to_check, c_BP)

		if((HAS_TRAIT(C_caster, TRAIT_NOPAIN) || HAS_TRAIT(C_caster, TRAIT_NOPAINSTUN)) && HAS_TRAIT(C_caster, TRAIT_BLOODLOSS_IMMUNE) && HAS_TRAIT(C_caster, TRAIT_IRONMAN))
			if(!(c_BP in BPs_to_check))
				c_BP.receive_damage(targetwound.whp)
				LAZYADD(BPs_to_check, c_BP)

		var/obj/item/bodypart/t_BP = C_target.get_bodypart(targetwound.bodypart_owner.body_zone)

		if(t_BP)
			t_BP.remove_wound(targetwound.type)

	if(length(BPs_to_check))
		var/stuntime = 0

		for(var/obj/item/bodypart/c_BP in BPs_to_check)

			if(c_BP.get_damage() >= c_BP.max_damage)

				if(istype(c_BP, /obj/item/bodypart/head) || !c_BP.dismember(skip_checks = TRUE))
					stuntime += 5 SECONDS

		if(stuntime)
			C_caster.Knockdown(stuntime)
			C_caster.apply_status_effect(/datum/status_effect/debuff/exposed, stuntime)
			C_caster.emote("pain")

	var/mob/living/carbon/human/C = user

	// DAMAGE TRANSFER
	var/brute_transfer = H.getBruteLoss() * 0.25
	var/burn_transfer = H.getFireLoss() * 0.25
	var/tox_transfer = H.getToxLoss() * 0.25
	var/oxy_transfer = H.getOxyLoss()
	var/clone_transfer = H.getCloneLoss()

	H.adjustBruteLoss(-brute_transfer)
	H.adjustFireLoss(-burn_transfer)
	H.adjustToxLoss(-tox_transfer)
	H.adjustOxyLoss(-oxy_transfer)
	H.adjustCloneLoss(-clone_transfer)

	C.adjustBruteLoss(brute_transfer)
	C.adjustFireLoss(burn_transfer)
	C.adjustToxLoss(tox_transfer)
	C.adjustOxyLoss(oxy_transfer)
	C.adjustCloneLoss(clone_transfer)

	// BLOOD TRANSFER
	var/blood_needed = max(0, BLOOD_VOLUME_NORMAL - H.blood_volume)

	if(blood_needed)
		if(NOBLOOD in C.dna?.species?.species_traits)
			H.blood_volume = min(BLOOD_VOLUME_NORMAL, H.blood_volume + round(BLOOD_VOLUME_NORMAL * 0.5))
			C.adjustFireLoss(round(blood_needed / 4))
		else
			var/transfer_cap = round(C.blood_volume * 0.5)
			var/transferred = min(blood_needed, transfer_cap)

			if(transferred > 0)
				H.blood_volume += transferred
				C.blood_volume -= transferred

	// VISUALS
	user.visible_message(span_danger("[user] purifies [H]'s wounds!"))

	playsound(get_turf(user), 'sound/magic/psydonbleeds.ogg', 50, TRUE)

	new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#487e97")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#487e97")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#487e97")

	new /obj/effect/temp_visual/psyheal_rogue(get_turf(user), "#487e97")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(user), "#487e97")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(user), "#487e97")

	to_chat(user, span_notice("You purify their Lux with the merging of theirs and your own, for a mote."))
	to_chat(H, span_info("You feel a gentle stirring sensation pour over your Lux, stealing your wounds."))

	return TRUE

//

/datum/action/cooldown/spell/psydon/lux/absolve
	name = "ABSOLVE"
	button_icon_state = "ABSOLVE" //Absolver-exclusive. Classified as 'lux-magicka', rather than a traditional miracle. Same line of thought as the Naledians.
	desc = "Greater lux-magicka. Exchange your vitality for the sake of another. </br>‎	</br>Siphons away all injuries - be it physical damage, blood loss, or dismemberment - from the target, completely healing them. In exchange, all siphoned injuries are subsequently inflicted unto you. Using this on a target who's dead will fully resurrect them, albeit at the cost of your own lyfe. </br>‎	</br>Requires the Golgatha in hand and a channel, during which I must stand still; being struck or moving will interrupt the miracle."
	sound = 'sound/magic/psyabsolution.ogg'
	primary_resource_cost = 100
	secondary_resource_cost = 50
	charge_time = 5 SECONDS
	/// Whether the caster agreed to trade their lyfe for a dead target this cast
	var/reviving = FALSE

/datum/action/cooldown/spell/psydon/lux/absolve/before_cast(atom/cast_on)
	reviving = FALSE
	var/mob/living/carbon/human/H = cast_on
	var/mob/living/carbon/human/C = owner
	if(!istype(H) || !istype(C))
		to_chat(owner, span_warning("ABSOLUTION is for those who walk in HIS image!"))
		return SPELL_CANCEL_CAST
	if(get_dist(C, H) > cast_range)
		return ..()

	// CONSEQUENCE WARNING CHECKS

	var/will_die = FALSE
	var/will_lose_limbs = FALSE

	// Resurrection costs your life.
	if(H.stat >= DEAD)
		will_die = TRUE

	// Limb restoration costs your limbs.
	var/list/warning_zones = list(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)

	for(var/zone in warning_zones)
		if(!H.get_bodypart(zone))
			if(C.get_bodypart(zone))
				will_lose_limbs = TRUE
				break

	if(will_die || will_lose_limbs)

		var/list/messages = list()

		if(will_die)
			messages += span_userdanger("THIS TARGET IS DEAD. ABSOLUTION WILL CLAIM YOUR LIFE.")

		if(will_lose_limbs)
			messages += span_userdanger("THIS TARGET IS MISSING LIMBS. YOU WILL SACRIFICE YOUR OWN LIMBS.")

		messages += ""
		messages += "Continue?"

		if(alert(C, messages.Join("\n"), "ABSOLUTION WARNING", "YES", "NO") != "YES")
			return SPELL_CANCEL_CAST

	H.visible_message(span_red("[C] <i>dangerously</i> connects their Lux with [H]'s own."))

	if(HAS_TRAIT(H, TRAIT_NOHEAL))
		H.visible_message(span_artery("--But their Lux is forcefully repelled for some reason!"))
		H.playsound_local(H, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return SPELL_CANCEL_CAST

	if(H.stat >= DEAD)
		if(!H.key && !H.get_ghost(FALSE, TRUE))
			to_chat(C, span_warning("[H] is irreversibly gone... there's nothing we can do to bring them back anymore!"))
			C.emote("cry")
			return SPELL_CANCEL_CAST
		if(!H.check_revive(C))
			return SPELL_CANCEL_CAST
		if(alert(C,"REACH OUT AND PULL?","THERE'S NO LUX IN THERE","YES","NO") != "YES")
			return SPELL_CANCEL_CAST
		C.visible_message(span_danger("[C] grabs [H] by the wrists, attempting to ABSOLVE them!"))
		C.emote("whimper")
		if(alert(H,"They want to ABSOLVE you. Will you let them?","ABSOLUTION","I accept!","I refuse..") != "I accept!")
			return SPELL_CANCEL_CAST
		reviving = TRUE

	return ..()

/datum/action/cooldown/spell/psydon/lux/absolve/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = cast_on
	var/mob/living/carbon/human/C = owner
	var/mob/living/user = owner
	if(!istype(H) || !istype(C))
		return FALSE

	// REVIVE PATH
	if(H.stat >= DEAD)
		if(!reviving)
			to_chat(C, span_warning("[H]'s Lux slipped away before I could reach it..."))
			return FALSE
		H.apply_status_effect(/datum/status_effect/buff/psyvived)
		C.say("MY LYFE FOR YOURS! LYVE, AS DOES HE!", forced=TRUE, language=/datum/language/common)
		C.visible_message(span_danger("[C] suddenly collapses, as the last of their lux is siphoned into [H]'s chest!")) //Originally "[C] suddenly falls down on the ground... DEAD and PSY-DONE!".
		C.death()
		H.revive(full_heal=TRUE, admin_revive=FALSE)
		H.adjustOxyLoss(-H.getOxyLoss())
		H.grab_ghost(force=TRUE)
		H.emote("breathgasp")
		H.Jitter(100)
		H.update_body()
		record_round_statistic(STATS_LUX_REVIVALS)
		ADD_TRAIT(H, TRAIT_IWASREVIVED, "[type]")
		H.apply_status_effect(/datum/status_effect/buff/psyvived)
		C.apply_status_effect(/datum/status_effect/buff/psyvived)
		H.visible_message(span_notice("[H] is ABSOLVED!"))
		H.mind.remove_antag_datum(/datum/antagonist/zombie)
		H.remove_status_effect(/datum/status_effect/debuff/rotted_zombie)
		H.apply_status_effect(/datum/status_effect/debuff/revived)
		if(HAS_TRAIT(H, TRAIT_IRONMAN))
			H.apply_status_effect(/datum/status_effect/debuff/integrity_rig, 11 MINUTES)
			H.visible_message(span_danger("[H] is looking on the verge of exploding again! Their core may need an extra whack from a hammer."))
		return TRUE

	if(user.cmode)
		user.say(pick("BE ABSOLVED!","I'LL BLEED IN YOUR STEAD!","YOUR TIME IS NOT NOW!","I SHALL WEEP IN YOUR STEAD!","ENDURE, AS HE DOES!","PERSIST, AS HE DOES!"))
		if(HAS_TRAIT(user, TRAIT_IRONMAN))
			user.electrocute_act(10, user)
	else
		user.say(pick("Live, as he does!","Be healed in His name!","May your injuries be mine to bear!","I absolve you of your wounds!","Be absolved!"))
		if(HAS_TRAIT(user, TRAIT_IRONMAN))
			user.adjustFireLoss(25)

	// LIMB TRANSFER
	var/list/zones = list(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)

	for(var/zone in zones)
		var/obj/item/bodypart/tBP = H.get_bodypart(zone)

		if(!tBP)
			H.regenerate_limb(zone)
			var/obj/item/bodypart/cBP = C.get_bodypart(zone)
			if(cBP)
				cBP.dismember()
				if(HAS_TRAIT(H, TRAIT_IRONMAN)) // im just assuming constructs can't use any other limbs than their own, so instead of delimbing, eat an integrity
					var/obj/item/bodypart/daChest = H.get_bodypart(BODY_ZONE_CHEST)
					daChest.add_wound(/datum/wound/integrity/chest)
				else
					qdel(cBP)

	// WOUND TRANSFER
	var/list/wounds = H.get_wounds()

	for(var/datum/wound/W in wounds)
		if(!W.bodypart_owner)
			continue

		var/obj/item/bodypart/cBP = C.get_bodypart(W.bodypart_owner.body_zone)
		if(!cBP)
			continue

		var/new_type = translate_wound_for_target(W, C)

		if(!new_type)
			continue

		var/datum/wound/newW = new new_type()

		W.copy_to(newW)

		if(W.is_clotted() || W.is_sewn())
			newW.set_bleed_rate(0)

		newW = cBP.add_wound(newW)

		if(!newW)
			cBP.receive_damage(W.whp)

		var/obj/item/bodypart/tBP = H.get_bodypart(W.bodypart_owner.body_zone)

		if(tBP)
			tBP.remove_wound(W.type)

	// CMODE FATIGUE TRANSFER
	if(H.has_status_effect(/datum/status_effect/debuff/critwounded))
		C.apply_status_effect(/datum/status_effect/debuff/critwounded)
		H.remove_status_effect(/datum/status_effect/debuff/critwounded)
		to_chat(H, span_blue("I feel the daze of being critically wounded lift from my body."))
		if(!user.has_status_effect(/datum/status_effect/debuff/critwounded))
			to_chat(user, span_artery("I feel myself clouded with dizziness and fatigue as I connect my lux with [H]'s'."))

	// DAMAGE TRANSFER
	var/brute_transfer = H.getBruteLoss()
	var/burn_transfer = H.getFireLoss()
	var/tox_transfer = H.getToxLoss()
	var/oxy_transfer = H.getOxyLoss()
	var/clone_transfer = H.getCloneLoss()

	H.adjustBruteLoss(-brute_transfer)
	H.adjustFireLoss(-burn_transfer)
	H.adjustToxLoss(-tox_transfer)
	H.adjustOxyLoss(-oxy_transfer)
	H.adjustCloneLoss(-clone_transfer)

	C.adjustBruteLoss(brute_transfer)
	C.adjustFireLoss(burn_transfer)
	C.adjustToxLoss(tox_transfer)
	C.adjustOxyLoss(oxy_transfer)
	C.adjustCloneLoss(clone_transfer)

	// BLOOD TRANSFER
	var/blood_needed = max(0, BLOOD_VOLUME_NORMAL - H.blood_volume)

	if(blood_needed)
		if(NOBLOOD in C.dna?.species?.species_traits)
			H.blood_volume = BLOOD_VOLUME_NORMAL
			C.adjustFireLoss(round(blood_needed / 4))
		else
			var/transferred = min(blood_needed, C.blood_volume)

			if(transferred > 0)
				H.blood_volume += transferred
				C.blood_volume -= transferred

			if(H.blood_volume < BLOOD_VOLUME_NORMAL)
				var/remaining = BLOOD_VOLUME_NORMAL - H.blood_volume

				H.blood_volume += remaining
				C.blood_volume -= remaining

			if(C.blood_volume <= 0)
				C.blood_volume = BLOOD_VOLUME_SURVIVE

	H.remove_CC()
	H.update_stat()

	// VISUALS
	C.visible_message(span_danger("[C] absolves [H]'s suffering!"))

	new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#aa1717")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#aa1717")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(H), "#aa1717")

	new /obj/effect/temp_visual/psyheal_rogue(get_turf(C), "#aa1717")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(C), "#aa1717")
	new /obj/effect/temp_visual/psyheal_rogue(get_turf(C), "#aa1717")

	to_chat(C, span_warning("You take [H]'s suffering upon yourself!"))
	to_chat(H, span_notice("[C] absolves you of your injuries!"))

	return TRUE

/proc/translate_wound_for_target(datum/wound/W, mob/living/carbon/human/recipient)
	if(!W || !recipient)
		return null
	var/is_construct = HAS_TRAIT(recipient, TRAIT_IRONMAN)
	switch(W.type)
		if(/datum/wound/artery)
			return is_construct ? /datum/wound/integrity : W.type
		if(/datum/wound/artery/chest)
			return is_construct ? /datum/wound/integrity/chest : W.type
		if(/datum/wound/artery/neck)
			return is_construct ? /datum/wound/integrity/neck : W.type
		if(/datum/wound/integrity)
			return is_construct ? W.type : /datum/wound/artery
		if(/datum/wound/integrity/chest)
			return is_construct ? W.type : /datum/wound/artery/chest
		if(/datum/wound/integrity/neck)
			return is_construct ? W.type : /datum/wound/artery/neck

	return W.type

// UNUSED DIALOGUE: PRAYER, RESPITE, PERSIST
// ("#..our father above, hallowed be thy name..","#..thy kingdom come, thy will be done..","#..I fear no evil, for thou art with me..")
// ("#..with every broken bone, I swore I lyved..","#..thou shalt ward me within the valleys o' evil..","#..the fires of Syon, everburning with thine vigor..")
// ("#..in Psydon's glory, all malaises shall melt away..","#..thine holy spirit lies within all our hearts, weeping forevermore..","#..thou shalt know all, for enduring begets enlightenment..")
