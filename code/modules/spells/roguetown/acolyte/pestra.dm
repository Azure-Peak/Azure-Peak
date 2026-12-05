// Diagnose
/obj/effect/proc_holder/spell/invoked/diagnose
	name = "Diagnose"
	desc = "Call upon Pestra's medical wisdom to read the body's humors and hidden ailments at a distance. Reveals a target's condition with perfect clarity. To perceive one's blood content, all you'll need is but an incision."
	mechanics_desc = "Examines a human within 4 tiles and reports their wounds and hidden ailments. It shows exact oxygen loss, toxin damage, blood volume, and bleeding rate; identifies infections and the stages of black rot; and detects reagents. To identify reagent names and exact amounts, the target must have a valid incision. Holy skill does not improve the diagnosis. It costs 5 devotion."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "diagnose"
	releasedrain = 10
	range = 4 // just in case free wants to demolish me for changing that, but 4 range is essential for this skill's functionality
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/magic/diagnose.ogg'
	invocation_type = "none"
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 3 SECONDS
	miracle = TRUE
	devotion_cost = 5

/obj/effect/proc_holder/spell/invoked/diagnose/cast(list/targets, mob/living/user)

	var/skill_level = user.get_skill_level(src.associated_skill)
	var/atom/target = targets[1]

	if(!target || !ishuman(user) || !ishuman(target))
		revert_cast()
		return FALSE

	var/mob/living/carbon/human/human_target = target

	var/is_mid_tier = (skill_level >= SKILL_LEVEL_JOURNEYMAN && skill_level <= SKILL_LEVEL_EXPERT)
	var/is_high_tier = (skill_level >= SKILL_LEVEL_MASTER)

	var/bleed_rate = human_target.get_bleed_rate()

	// miracle/secular use the same proc, the diff is that miracle will always be as if you're capped on medicine, the "cheating" of being a miracle vs secular
	if(miracle)
		is_high_tier = TRUE
	// skill happens as per normal
	human_target.check_for_injuries(user)
	var/list/missing_organs = human_target.get_missing_organs()
	if(length(missing_organs))
		to_chat(user, span_boldwarning("Missing organs: [english_list(missing_organs)]."))
	else
		to_chat(user, span_notice("No missing organs detected."))
	//but from here on out, is where the magic happens...
	//anyway starting from something that diagnosis will now make -very clear- is when someone is rotting to death and needs immediate care, behold:
	if(human_target.has_status_effect(/datum/status_effect/zombie_infection))
		if(is_high_tier)
			to_chat(user, span_necrosis("They are infected and turning into a DEADITE!"))
		else
			to_chat(user, span_necrosis("Their humors rot unnaturally, as their body is quickly decaying."))
		to_chat(user, span_infection("Their rot needs to be burned immediately!"))
		to_chat(user, span_infection("==="))
	if(HAS_TRAIT(human_target, TRAIT_DEADITE)) //IDK what you expected but hey, Pestra's looking out for you!
		to_chat(user, span_necrosis("They are infected and have already turned into a DEADITE!"))
		to_chat(user, span_infection("Their rot needs to be burned to prevent them from spreading their infection!"))
		to_chat(user, span_infection("==="))
	// suffocation levels are also 'free for all', since this is the highest cause of deaths in game right now, medics not knowing that sometimes you gotta get down and dirty with that non-con oxygen kiss.
	//ofc, if you are expert or above, you get the exact number
	if(is_high_tier)
		to_chat(user, span_blue("<i>Suffocation: [human_target.oxyloss]%</i>"))
	else // else you don't and you get those IC hints of how bad it is
		if(human_target.stat >= DEAD)
			to_chat(user, span_purple("No breath passes through their lips; Pestra rest their soul."))
		else
			switch(human_target.oxyloss)
				if(0 to 1)
					to_chat(user, span_notice("Their breath flows true and untroubled."))
				if(1 to 50)
					to_chat(user, span_boldwarning("Their breathing is somewhat impeded; the chest labors lightly."))
				if(50 to 100)
					to_chat(user, span_boldred("They are openly suffocating to death; air is desperately needed!"))
				if(100 to INFINITY)
					to_chat(user, span_purple("No breath passes through their lips; Pestra rest their soul.")) // im a fool, this is better
	// mostly to show a disparity in skill, no-skill seculars will be able to tell when poison has taken a deep root, not early signs
	if(!(is_mid_tier || is_high_tier || miracle))
		switch(human_target.toxloss)
			if(60 to INFINITY)
				to_chat(user, span_necrosis("Cold sweat, pallid skin, and a failing breath... Signs of poisoning."))
	// from here on, this is for below expert, above novice only
	if(is_mid_tier)
		switch(human_target.toxloss)
			if(0 to 1)
				to_chat(user, span_notice("Their humors seem well-balanced; no oddities of note."))
			if(1 to 50)
				to_chat(user, span_boldwarning("A faint pallor and sweat are seen, the body is burdened with mild toxicity."))
			if(50 to 100)
				to_chat(user, span_boldred("Multiple subtle physical distress are seen, the body is crumbling under heavy toxicity."))
			if(100 to INFINITY)
				to_chat(user, span_necrosis("Their body is ravaged under the weight of fatal toxicity; Pestra rest their soul."))
		//very important to let them know that spamming water buckets is not a real medical procedure when someone is bleeding to death
		if(bleed_rate > 10)
			to_chat(user, span_bloody("They are bleeding worryingly faster than the body can recover!"))
		//made it clearer its because of a bacteria infection from unclean tools, rather than someone becoming a deadite
		if (human_target.reagents.has_reagent(/datum/reagent/infection/major))
			to_chat(user, span_boldwarning("Pronounced redness and swelling are visible, with signs of discharge suggesting a severe infection of the humors."))
		else if (human_target.reagents.has_reagent(/datum/reagent/infection))
			to_chat(user, span_warning("Localized redness and warmth are present, consistent with an active infection of the humors."))
		else if (human_target.reagents.has_reagent(/datum/reagent/infection/minor))
			to_chat(user, span_warning("Slight redness and irritation are visible, possibly an early-stage infection of the humors."))
		// for the insideous black rot
		var/datum/status_effect/black_rot/rot = human_target.has_status_effect(/datum/status_effect/black_rot)
		if(rot)
			switch(rot.tier)
				if(1)
					to_chat(user, span_infection("<i>--A faint darkness spreads beneath their skin...</i>"))
				if(2)
					to_chat(user, span_infection("<i>--Their veins run black with corruption. They will surely die if this persists.</i>"))
				if(3)
					to_chat(user, span_necrosis("<i>--Their flesh decays and their bones apparently ache. It looks like their skin is boiling.</i>"))
				if(4)
					to_chat(user, span_necrosis("<i>--The body succumbs to total necrosis from the now beyond obvious Black Rot.</i>"))

	if(is_high_tier) // from here on, it's master and legendary only and raw data, the miracle starts from here too, those cheaters

		var/bleed_percent = max(0.1, round((bleed_rate / BLOOD_VOLUME_NORMAL) * 100, 0.1))
		var/blood_percent = round((human_target.blood_volume / BLOOD_VOLUME_NORMAL) * 100)

		to_chat(user, span_necrosis("<i>Toxicity: [human_target.toxloss]%</i>"))
		to_chat(user, span_bloody("<i>Blood volume: [human_target.blood_volume]u ([blood_percent]%)</i>"))

		if(bleed_rate)
			to_chat(user, span_bloody("<i>Bleeding rate: [bleed_rate]u/sec ([bleed_percent]%/sec)</i>"))

		if (human_target.reagents.has_reagent(/datum/reagent/infection/major))
			to_chat(user, span_boldwarning("A severe infection taints their humors."))
		else if (human_target.reagents.has_reagent(/datum/reagent/infection))
			to_chat(user, span_warning("A notable infection taints their humors."))
		else if (human_target.reagents.has_reagent(/datum/reagent/infection/minor))
			to_chat(user, span_warning("A minor infection taints their humors."))

		var/datum/status_effect/black_rot/rot = human_target.has_status_effect(/datum/status_effect/black_rot)
		if(rot)
			switch(rot.tier)
				if(1)
					to_chat(user, span_infection("I can see the Black Rot in its first stage, 'Creeping'."))
				if(2)
					to_chat(user, span_infection("I can see the Black Rot in its second stage, 'Festering'."))
				if(3)
					to_chat(user, span_necrosis("I can see the Black Rot in its third stage, 'Boiling'."))
				if(4)
					to_chat(user, span_necrosis("I can see the Black Rot in its terminal stage, 'Necrosis'."))

			to_chat(user, span_infection("<i>Drinking Heartblood should delay the inevitable, but excising it is the cure.<i>"))

	var/has_cheele = FALSE
	var/has_incision = FALSE
	var/has_hemostat = FALSE

	for(var/obj/item/bodypart/BP in human_target.bodyparts)

		for(var/datum/wound/W in BP.wounds)
			if(istype(W, /datum/wound/slash/incision))
				has_incision = TRUE
				break

		for(var/obj/item/I in BP.embedded_objects)
			if(istype(I, /obj/item/natural/worms/leech))
				has_cheele = TRUE
			if(istype(I, /obj/item/rogueweapon/surgery/hemostat))
				has_hemostat = TRUE

		if(has_cheele && has_incision && has_hemostat)
			break

	var/list/names = list()
	var/list/names_with_amounts = list()
	var/datum/reagent/top_reagent = null
	var/top_volume = 0
	var/more_than_one = FALSE


	for(var/datum/reagent/R in human_target.reagents.reagent_list)
		if(R.volume > 0 && R.type != /datum/reagent/water && R.type != /datum/reagent/consumable/nutriment)
			names += LOWER_TEXT(R.name)
			names_with_amounts += "[LOWER_TEXT(R.name)] ([round(R.volume, 0.1)]u)"
			if(R.volume > top_volume)
				top_volume = R.volume
				top_reagent = R
	// now that the list has names we can check if we've got more than 1
	more_than_one = names.len > 1
	// the way for babies to check if something's wrong with them on the run, just throw a leech and diagnose! cant be simpler than that
	if(has_cheele)
		if(more_than_one)
			to_chat(user, span_red("The blood-sucking creecher stirs very uncomfortably... more than one foreign substances may be in their blood."))
		else if(names.len)
			to_chat(user, span_red("The blood-sucking creecher stirs uncomfortably... a foreign substance may be in their blood."))
		else
			to_chat(user, span_blue("The blood-sucking creecher seems unbothered and content; hinting a clean blood."))
	// and this is mostly for when you have surgical tools, pestrans with miracles can cheat better (of course why the hell not rolls eyes), it takes an incision only rather than a forceps inside
	if(names.len)
		if(miracle && has_incision)
			to_chat(user, span_necrosis("<b><i>With Pestra's wisdom, I perceive their blood in full detail, revealing [english_list(names_with_amounts)] within.</b></i>"))

		else if(is_high_tier && has_hemostat && !miracle)
			to_chat(user, span_boldwarning("<i>Studying the blood drawn upon the instrument, I easily discern [english_list(names)] within.</i>"))

		else if(is_mid_tier && has_hemostat && more_than_one && !miracle)
			to_chat(user, span_boldwarning("<i>Studying the blood drawn upon the instrument, I can only see heavy traces of [LOWER_TEXT(top_reagent.name)], though other substances may be present.</i>"))

		else if(is_mid_tier && has_hemostat && top_reagent && !miracle)
			to_chat(user, span_boldwarning("<i>Studying the blood drawn upon the instrument, I can only see heavy traces of [LOWER_TEXT(top_reagent.name)] within.</i>"))

	else
		if(miracle && has_incision)
			to_chat(user, span_boldgreen("<i>Even with divine insight, I perceive no foreign substances within their blood.</i>"))
		else if((is_mid_tier || is_high_tier) && has_hemostat && !miracle)
			to_chat(user, span_boldgreen("<i>From the blood drawn upon the instrument, I find no clear trace of any substances in their blood.</i>"))
// and that's that, I moved the cooldown refund to earlier to make it to save server load, too, and that's that, what else does this need? let me know
	return TRUE

/obj/effect/proc_holder/spell/invoked/diagnose/secular
	name = "Secular Diagnosis"
	overlay_state = "diagnose"
	desc = "A practiced reading of the body's humors and hidden ailments. Reveals a target's condition, with greater skill granting deeper detail. By embedding a Forceps on your patient, you may even identify substances within the blood; but even the most unskilled physicker can tell from a Cheele or Leech's reactions."
	range = 4 // 2 range doesn't let you see over a meeting table, 4 range is just enough for that, it also falls in line with normal miracle
	associated_skill = /datum/skill/misc/medicine
	miracle = FALSE
	devotion_cost = 0 //Doctors are not clerics
	// cooldown should be 1:1 with the parent skill

/obj/effect/proc_holder/spell/invoked/attach_bodypart
	name = "Bodypart Miracle"
	desc = "Attach all limbs and organs you are holding, and on the same tile as the target."
	mechanics_desc = "Attaches a compatible missing limb or organ from your hands or the target's tile to a human within 2 tiles. Limbs must match the missing body part. Someone who has sworn Necra's Vow can only receive their own original limbs and organs. Successful surgery removes rot or skeletonization from a living target and restores the body. It has a 60-second cooldown; Holy skill does not improve it."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "flextape"
	releasedrain = 30
	chargedrain = 0
	chargetime = 0
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	range = 2
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/gore/flesh_eat_03.ogg'
	invocation_type = "none"
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 60 SECONDS
	miracle = TRUE
	devotion_cost = 20

/obj/effect/proc_holder/spell/invoked/attach_bodypart/cast(list/targets, mob/living/user)
	if(!targets || !targets.len)
		to_chat(user, span_warning("No target found!"))
		revert_cast()
		return FALSE
	var/mob/living/target = targets[1]
	if(!ishuman(target))
		to_chat(user, span_warning("The spell can only be cast on humans!"))
		revert_cast()
		return FALSE

	var/mob/living/carbon/human/human_target = target
	var/same_owner = FALSE
	var/attached_count = 0
	if(human_target.has_status_effect(/datum/status_effect/buff/necras_vow))
		same_owner = TRUE
		to_chat(user, span_warning("This one has pledged a vow to Necra. Only their own limbs will be accepted."))

	// Get missing limbs first
	var/list/missing_limbs = human_target.get_missing_limbs()

	// Search caster's hands and free-standing items on the target's turf
	var/turf/target_turf = get_turf(human_target)
	var/list/search_items = list()
	if(user)
		search_items += user.held_items
	search_items += target_turf.contents

	// Try to attach limbs
	for(var/obj/item/bodypart/limb in search_items)
		if(!(limb.body_zone in missing_limbs))
			continue

		// Skip if limb is already attached to someone
		if(limb.owner && limb.owner != human_target)
			continue

		// Necra vow check
		if(same_owner && limb.original_owner && limb.original_owner != human_target)
			to_chat(user, span_warning("Limb [limb] doesn't belong to target due to Necra vow!"))
			continue

		// Check if target already has this limb
		if(human_target.get_bodypart(limb.body_zone))
			continue

		// Try to attach the limb
		if(limb.attach_limb(human_target))
			human_target.visible_message(
				span_info("\The [limb] attaches itself to [human_target]!"),
				span_notice("\The [limb] attaches itself to me!")
			)
			attached_count++
			to_chat(user, span_green("Successfully attached [limb]"))
			missing_limbs -= limb.body_zone
		else
			to_chat(user, span_warning("Failed to attach [limb]"))

	// Now handle organs
	var/list/missing_organs = list(
		ORGAN_SLOT_EARS,
		ORGAN_SLOT_EYES,
		ORGAN_SLOT_TONGUE,
		ORGAN_SLOT_HEART,
		ORGAN_SLOT_LUNGS,
		ORGAN_SLOT_LIVER,
		ORGAN_SLOT_STOMACH,
		ORGAN_SLOT_APPENDIX,
		ORGAN_SLOT_GUTS,
	)

	// Remove organs that are already present
	for(var/organ_slot in missing_organs)
		if(human_target.getorganslot(organ_slot))
			missing_organs -= organ_slot

	// Try to attach organs from the same sources
	for(var/obj/item/organ/organ in search_items)
		if(!(organ.slot in missing_organs))
			continue

		// Skip if organ is already in someone
		if(organ.owner && organ.owner != human_target)
			continue

		// Necra vow check for organs
		if(same_owner && organ.owner && organ.owner != human_target)
			continue

		// Check if target already has this organ
		if(human_target.getorganslot(organ.slot))
			continue

		// Try to insert the organ
		if(organ.Insert(human_target))
			human_target.visible_message(
				span_info("\The [organ] attaches itself to [human_target]!"),
				span_notice("\The [organ] attaches itself to me!")
			)
			attached_count++
			to_chat(user, span_green("Successfully attached [organ]"))
			missing_organs -= organ.slot
		else
			to_chat(user, span_warning("Failed to attach [organ]"))

	if(attached_count > 0)
		if(!(human_target.mob_biotypes & MOB_UNDEAD))
			for(var/obj/item/bodypart/limb in human_target.bodyparts)
				limb.rotted = FALSE
				limb.skeletonized = FALSE
		human_target.update_body()
	else
		to_chat(user, span_warning("No body parts were attached."))

	return TRUE

/obj/effect/proc_holder/spell/invoked/infestation
	name = "Infestation"
	desc = "Causes a swarm of bugs to surround your target, bites them and causes sickness. Infecting targets gives you charges to use other spells."
	mechanics_desc = "A swarm of bugs attacks a target within 7 tiles and makes them sick. The resulting infestation powers Pestilent Blade against that target and can earn charges for Rebirth. Holy skill does not improve the infestation."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "infestation0"
	releasedrain = 50
	chargetime = 1 SECONDS
	recharge_time = 20 SECONDS
	range = 8
	warnie = "spellwarning"
	movement_interrupt = FALSE
	no_early_release = FALSE
	devotion_cost = 50 // attack miracle
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	sound = 'sound/magic/whiteflame.ogg'
	chargedloop = /datum/looping_sound/fliesloop
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = FALSE
	miracle = TRUE
	invocation_type = "shout"
	invocations = list("Rot, take them.")
	var/datum/component/infestation_charges/charge_component

/obj/effect/proc_holder/spell/invoked/infestation/on_gain(mob/living/user)
	// Note: there is no logic to remove the component yet, this should be fine
	. = ..()
	if(overlay_state && !hide_charge_effect)
		var/obj/effect/R = new /obj/effect/spell_rune
		R.icon = action_icon
		R.icon_state = "infestation10"
		mob_charge_effect = R
	if(user && !charge_component)
		// Sanity check
		var/datum/component/existing_component = user.GetComponent(/datum/component/infestation_charges)
		if(existing_component)
			charge_component = existing_component
			charge_component.parent_spell = src
		else
			charge_component = user.AddComponent(/datum/component/infestation_charges, src)

/obj/effect/proc_holder/spell/invoked/infestation/proc/update_charge_overlay(charge_count)
	overlay_state = "infestation[charge_count]"
	update_icon()
	action.build_all_button_icons(force = TRUE)
	action.desc = "[desc]\n<span class='notice'>Charges = [charge_count]</span>"

/obj/effect/proc_holder/spell/invoked/infestation/cast(list/targets, mob/living/user)
	var/atom/target = targets[1]
	if(isliving(target))
		var/mob/living/carbon/M = target
		if(spell_guard_check(M, TRUE))
			M.visible_message(span_warning("[M] wards off the pestilent vermin!"))
			return TRUE
		M.visible_message(span_warning("[M] is surrounded by a cloud of pestilent vermin!"), span_notice("You surround [M] in a cloud of pestilent vermin!"))
		M.apply_status_effect(/datum/status_effect/buff/infestation/) //apply debuff
		SEND_SIGNAL(src, COMSIG_INFESTATION_CHARGE_ADD, 10)
		if(!M.mind)
			M.visible_message(span_necrosis("The infestation contaminates [M] with a rapidly spreading disease."))
		return TRUE
	if(SSchimeric_tech.get_node_status("INFESTATION_ROT_SNACKS") && istype(target, /obj/item/reagent_containers/food/snacks))
		var/obj/item/reagent_containers/food/snacks/snack = target
		if(snack.eat_effect == /datum/status_effect/debuff/rotfood)
			revert_cast()
			return FALSE

		var/total_charge = 5
		var/rotted_count = 1
		var/search_count = SSchimeric_tech.get_infestation_food_rot_count()
		snack.become_rotten()

		var/list/potential_snacks = range(1, snack.loc)
		var/list/valid_snacks = list()
		for(var/atom/A in potential_snacks)
			if(!istype(A, /obj/item/reagent_containers/food/snacks))
				continue
			var/obj/item/reagent_containers/food/snacks/S = A
			if(S == snack)
				continue
			if(S.eat_effect == /datum/status_effect/debuff/rotfood)
				continue
			valid_snacks += S
		for(var/obj/item/reagent_containers/food/snacks/extra_snack in valid_snacks)
			if(rotted_count >= search_count)
				break
			extra_snack.become_rotten()
			total_charge += 5
			rotted_count++
		if(rotted_count <= 1)
			snack.visible_message(span_warning("[snack] is swarmed by vermin and rapidly rots!"))
		else
			snack.visible_message(span_warning("Some food is swarmed by vermin and rapidly rots!"))
		SEND_SIGNAL(src, COMSIG_INFESTATION_CHARGE_ADD, total_charge)
		return TRUE
	revert_cast()
	return FALSE

/datum/status_effect/buff/infestation
	id = "infestation"
	alert_type = /atom/movable/screen/alert/status_effect/buff/infestation
	duration = 10 SECONDS
	effectedstats = list(STATKEY_CON = -2)
	var/static/mutable_appearance/rotten = mutable_appearance('icons/roguetown/mob/rotten.dmi', "rotten")
	var/extended_duration = FALSE
	var/next_spread = 0 // see I learned my lesson! :>
	var/death_burst_done = FALSE

/datum/status_effect/buff/infestation/on_apply()
	. = ..()
	var/mob/living/target = owner
	if(owner.stat == DEAD) // infinite corpse miasma explosions are cool but not the scope here, soz!
		qdel(src)
	to_chat(owner, span_danger("I am suddenly surrounded by a cloud of bugs!"))
	target.Jitter(20)
	target.add_overlay(rotten)
	target.update_vision_cone()
	if(!target.mind)
		target.change_stat(STATKEY_SPD, -5) // rot take them
	next_spread = world.time + 5 SECONDS

/datum/status_effect/buff/infestation/on_remove()
	var/mob/living/target = owner
	if(owner.stat == DEAD)
		return
	target.cut_overlay(rotten)
	target.update_vision_cone()
	if(!target.mind)
		target.change_stat(STATKEY_SPD, 5) // rot take them
	. = ..()

/datum/status_effect/buff/infestation/tick()
	var/mob/living/target = owner
	var/mob/living/carbon/C = target
	if(!extended_duration && !target.mind) // 30 seconds on npc so we don't need to worry too much about upkeep and can focus on healing friends
		duration += 20 SECONDS
		extended_duration = TRUE
	if(!target.mind) // technically speaking we're just turning the brain rot into actual body rot, rotception
		target.adjustToxLoss(3)
		target.adjustBruteLoss(1)
		target.adjustOxyLoss(2)
		if(!target.getToxLoss())
			target.adjustBruteLoss(3)
		if(!target.getOxyLoss())
			target.adjustBruteLoss(2)

		if(world.time >= next_spread && !(HAS_TRAIT(target,TRAIT_NOBREATH)))
			next_spread = world.time + 5 SECONDS

			if(prob(15)) // I don't want this to be guaranteed or else it'll make pve boring
				target.emote(pick("gag","cough","breathgasp"))
				var/turf/open/T = get_turf(target)
				if(istype(T))
					T.pollute_turf(/datum/pollutant/rot, 5)

				for(var/mob/living/carbon/M in range(2, target))
					if(M == target || M.has_status_effect(/datum/status_effect/buff/infestation) || M.mind)
						continue
					if(!HAS_TRAIT(target,TRAIT_NOBREATH) && !target.mind)
						M.visible_message(span_necrosis("[M] is engulfed by a cloud of pestilence!"), span_danger("The infestation spreads to me!"))
						M.apply_status_effect(/datum/status_effect/buff/infestation)

		if(target.stat == DEAD && !death_burst_done)
			death_burst_done = TRUE
			target.visible_message(span_userdanger("[target]'s corpse ruptures into a horrific cloud of rotting miasma!"))
			var/turf/open/DT = get_turf(target)
			if(istype(DT))
				DT.pollute_turf(/datum/pollutant/rot, 15)

			for(var/mob/living/carbon/M in range(5, target))
				if(M == target)
					continue
				if(M.has_status_effect(/datum/status_effect/buff/infestation))
					continue
				if(!HAS_TRAIT(M,TRAIT_NOBREATH) && !M.mind)
					M.visible_message(span_necrosis("[target] is contaminated by [M]!"), span_danger("The plague-ridden miasma descends upon me!"))
					M.apply_status_effect(/datum/status_effect/buff/infestation)
	else // i mean at least we got pestilent blade or something idk
		target.adjustBruteLoss(2)
	var/prompt = pick(1,2,3)
	var/message = pick(
		"Ticks on my skin start to engorge with blood!",
		"Flies are laying eggs in my open wounds!",
		"Something crawled in my ear!",
		"There are too many bugs to count!",
		"They're trying to get under my skin!",
		"Make it stop!",
		"Millipede legs tickle the back of my ear!",
		"Fire ants bite at my feet!",
		"A wasp sting right on the nose!",
		"Cockroaches scurry across my neck!",
		"Maggots slimily wriggle along my body!",
		"Beetles crawl over my mouth!",
		"Fleas bite my ankles!",
		"Gnats buzz around my face!",
		"Lice suck my blood!",
		"Crickets chirp in my ears!",
		"Earwigs crawl into my ears!")
	if(prompt == 1 && iscarbon(C))
		C.add_nausea(pick(10,20))
		to_chat(target, span_warning(message))

/atom/movable/screen/alert/status_effect/buff/infestation
	name = "Infestation"
	desc = "Pestilent vermin bite and chew at my skin."
	icon_state = "debuff"

// Cure rot
/obj/effect/proc_holder/spell/invoked/cure_rot
	name = "Cure Rot"
	desc = "Invoke Pestra's will though a Psycross to cast out rot from people or regrow their flesh."
	mechanics_desc = "Requires a cross within 5 tiles and removes rot from the targeted living or zombified body. A heavily rotted zombie can be left permanently rotted rather than restored to normal. A Pestra devotee holding a black rose can instead grant Pestra's Blessing once. Successful casts can also teach the black-rose bed Miracle."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "rot"
	releasedrain = 90
	chargedrain = 0
	chargetime = 50
	range = 1
	warnie = "sydwarning"
	no_early_release = TRUE
	movement_interrupt = TRUE
	chargedloop = /datum/looping_sound/invokeholy
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	sound = 'sound/magic/revive.ogg'
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 2 MINUTES
	miracle = TRUE
	devotion_cost = 30
	/// Amount of PQ gained for curing zombos
	var/unzombification_pq = PQ_GAIN_UNZOMBIFY
	var/is_lethal = TRUE

/obj/effect/proc_holder/spell/invoked/cure_rot/priest
	desc = "Burn out the rot by Astrata's will."
	is_lethal = FALSE

/obj/effect/proc_holder/spell/invoked/cure_rot/cast(list/targets, mob/living/user)
	var/stinky = FALSE
	if(isliving(targets[1]))
		var/mob/living/target = targets[1]

		var/obj/item/black_rose/rose = user.get_active_held_item()
		// Check if the user is holding a black rose and the target follows Pestra.
		if(istype(rose) && target.patron?.type == /datum/patron/divine/pestra)
			// If the target is a Pestran and we are holding the rose, implant the component.
			var/time_elapsed = STATION_TIME_PASSED() / (1 MINUTES)
			if(time_elapsed < 45)
				var/time_left = 45 - time_elapsed
				to_chat(user, span_smallred("Pestra's rot is still preparing to bloom. Wait another [round(time_left, 0.1)] minutes."))
				revert_cast()
			if(!target.GetComponent(/datum/component/infestation_black_rot))
				target.AddComponent(/datum/component/infestation_black_rot)
				ADD_TRAIT(target, TRAIT_PESTRAS_BLESSING, TRAIT_MIRACLE)
				target.visible_message(span_notice("[user] gently presses the [rose] against [target]'s flesh. The rose dissolves, leaving a black mark."), \
										span_userdanger("The rose fuses with my flesh, granting me the trait of Pestra's protection."))
				qdel(rose)
				return TRUE
			else
				to_chat(user, span_warning("[target] is already infused with Pestra's black blessing."))
				revert_cast()
				return FALSE
		if(!target.mind.has_spell(/datum/action/cooldown/spell/summon_bed/pestra) && target.patron?.type == /datum/patron/divine/pestra && target.get_skill_level(/datum/skill/magic/holy) >= 1 && SSchimeric_tech.get_node_status("BLACK_ROSE"))
			target.visible_message(span_green("[target]'s body seems to jitter for a moment, their eyes flash with black rot momentarily."), span_green("Thanks to your affinity to Pestra, you can now create black rose petal beds."))
			target.mind.AddSpell(new /datum/action/cooldown/spell/summon_bed/pestra)

		if(GLOB.tod == "night")
			to_chat(user, span_warning("Let there be light."))
		for(var/obj/structure/fluff/psycross/S in oview(5, user))
			S.AOE_flash(user, range = 8)

		var/datum/antagonist/zombie/was_zombie = target.mind?.has_antag_datum(/datum/antagonist/zombie)
		if(target.stat == DEAD || was_zombie)	//Checks if the target is a dead rotted corpse
			var/datum/component/rot/rot = target.GetComponent(/datum/component/rot)
			if(rot && rot.amount && rot.amount >= 5 MINUTES)	//Fail-safe to make sure the dead person has at least rotted for ~5 min.
				stinky = TRUE

		if(remove_rot(target = target, user = user, method = "prayer",
			success_message = "The rot leaves [target]'s body!",
			fail_message = "Nothing happens.", lethal = is_lethal))
			target.visible_message(span_notice("The rot leaves [target]'s body!"), span_green("I feel the rot leave my body!"))
			target.remove_status_effect(/datum/status_effect/debuff/rotted_zombie)	//Removes the rotted-zombie debuff if they have it.
			if(stinky)
				target.apply_status_effect(/datum/status_effect/debuff/rotted)	//Perma debuff, needs cure
			return TRUE
		else //Attempt failed, no rot
			target.visible_message(span_warning("The rot fails to leave [target]'s body!"), span_warning("I feel no different..."))
			return FALSE
	revert_cast()
	return FALSE

/obj/effect/proc_holder/spell/invoked/cure_rot/cast_check(skipcharge, mob/user = usr)
	if(!..())
		return FALSE
	var/found = null
	for(var/obj/structure/fluff/psycross/S in oview(5, user))
		found = S
	if(!found)
		to_chat(user, span_warning("I need a holy cross."))
		revert_cast()
		return FALSE
	return TRUE

/obj/effect/proc_holder/spell/invoked/pestra_leech
	name = "Leeching Purge"
	desc = "Manifest leeches inside of target, causing them to puke them out while restoring some blood and curing minor poisoning."
	mechanics_desc = "Targets a conscious person within 4 tiles who is not in Combat Mode. It makes them vomit, removes 30 toxin damage, restores up to 30 blood volume, and drops a leech where they stand. Each Holy-skill level gives a further 10% chance to drop a second leech. It cannot treat someone in Combat Mode."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "leech"
	releasedrain = 30
	chargedrain = 0
	chargetime = 0
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	range = 4
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/gore/flesh_eat_03.ogg'
	invocation_type = "none"
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 60 SECONDS
	miracle = TRUE
	devotion_cost = 30

/obj/effect/proc_holder/spell/invoked/pestra_leech/cast(list/targets, mob/living/user)
	if(iscarbon(targets[1]))
		var/mob/living/carbon/C = targets[1]
		if(C.cmode)
			to_chat(user, span_warning("They're too tense for the delicate arts!"))
			revert_cast()
			return FALSE
		C.vomit()
		C.adjustToxLoss(-30)
		if(C.blood_volume < BLOOD_VOLUME_NORMAL)
			C.blood_volume = min(C.blood_volume+30, BLOOD_VOLUME_NORMAL)
		C.visible_message(span_warning("[C] expels some leeches out of them!"), span_warning("Something roils within me!"))
		new /obj/item/natural/worms/leech(get_turf(C))
		if(prob( (user.get_skill_level(/datum/skill/magic/holy) * 10) ))
			new /obj/item/natural/worms/leech(get_turf(C))
		return TRUE
	revert_cast()
	return FALSE

/obj/effect/proc_holder/spell/invoked/pestra_heal
	name = "Rebirth"
	desc = "A greater heal, more effective on targets affected by some form of greater rot. Requires infestation charges to cast."
	mechanics_desc = "Consumes one infestation charge and gives the target healing over time, starting at 5 healing each tick. Fortify increases this healing by 30%. The target also receives Pestra's Care, a longer-lasting restorative effect that is stronger when they have greater rot. Devoted Psydonites and Vheslynites cannot receive Rebirth."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "heal"
	releasedrain = 30
	chargedrain = 0
	chargetime = 0.6 SECONDS
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	range = 7
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/magic/heal.ogg'
	invocations = list("Pestra! Let them be reborn!")
	invocation_type = "shout"
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 10 SECONDS
	miracle = TRUE
	// Greater heal, but requires a resource to cast.
	devotion_cost = 45
	var/datum/component/infestation_charges/charge_component

/obj/effect/proc_holder/spell/invoked/pestra_heal/cast_check(skipcharge, mob/user = usr)
	if(!..())
		return FALSE
	if(!charge_component)
		charge_component = user.GetComponent(/datum/component/infestation_charges)
	// Check again just in case the component got deleted somehow!
	if(!charge_component || charge_component.get_charges() < 1)
		to_chat(user, span_warning("I need at least one infestation charge to cast this spell!"))
		update_charges(0)
		return FALSE
	return TRUE

/obj/effect/proc_holder/spell/invoked/pestra_heal/cast(list/targets, mob/living/user)
	. = ..()
	if(isliving(targets[1]))
		var/charge_count
		if(!charge_component)
			to_chat(user, span_warning("Oopsie woopsie, seems the infestation gear somehow got lost... Make a bug report!"))
			revert_cast()
			return FALSE
		charge_count = charge_component.get_charges()
		if(charge_count < 1)
			to_chat(user, span_warning("I need at least one infestation charge to cast this spell!"))
			update_charges(charge_count)
			revert_cast()
			return FALSE
		var/mob/living/target = targets[1]
		if(HAS_TRAIT(target, TRAIT_PSYDONITE))
			target.visible_message(span_info("[target] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
			playsound(target, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			user.playsound_local(user, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			return TRUE
		if(HAS_TRAIT(target, TRAIT_UNFORGIVABLE)) //Vhelsynites aren't affected
			target.visible_message(span_info("[target] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth passes through your hollow husk of a body, only to fade as quickly as it arrived."))
			playsound(target, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			user.playsound_local(user, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			return TRUE
		// Keep in mind this is 7.5 per tick with fortify!
		// Double the power of miracle
		var/healing = 5
		target.visible_message(span_info("Skittering ghostly bugs envelop [target]!"), span_notice("Ethereal bugs knit my flesh back together with their mandibles!"))
		target.apply_status_effect(/datum/status_effect/buff/healing, healing)
		// 225 healing but slowly released across 10 minutes, can't be refreshed.
		target.apply_status_effect(/datum/status_effect/buff/pestra_care)
		remove_infestation_charges(user, 10)
		// We just reduced it by 1 so we can assume that we might not have enough charges to cast again.
		update_charges(charge_count - 1)
		return TRUE
	revert_cast()
	return FALSE

/obj/effect/proc_holder/spell/invoked/pestra_heal/proc/update_charges(charge_count)
	if(charge_count > 0)
		overlay_state = "heal"
	else
		overlay_state = "heal_disabled"
	update_icon()
	if(action)
		action.build_all_button_icons(force = TRUE)

/obj/effect/proc_holder/spell/invoked/divine_rebirth
	name = "Divine Rebirth"
	desc = "A miraculous heal that can restore even the most grievous wounds, including missing limbs. But it requires being at maximum infestation capacity. No force can resist this miracle."
	mechanics_desc = "Requires a full supply of infestation charges and costs 250 devotion. It applies a powerful healing effect over time that can mend even severe wounds and missing limbs, and anti-magic does not stop it. The Miracle has a cooldown before it can be used again. It can affect devoted Psydonites."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "heal_ascended"
	releasedrain = 50
	chargedrain = 0
	chargetime = 2 SECONDS
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	range = 7
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/magic/ahh2.ogg'
	invocations = list("O SWARM MOTHER, CONSUME AND CLEANSE!!!")
	invocation_type = "shout"
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = FALSE
	// Doesn't matter in the slightest, as the cooldown of this is handled by the component, not the spell.
	recharge_time = 999 MINUTES
	miracle = TRUE
	devotion_cost = 250
	chargedloop = /datum/looping_sound/invokeholy

// Given this is Pestra's true T4 spell, and it is limited in availability and gated heavily behind tech, this heal does affect Psydonites.
// You can't resist Pestra's most divine gift.
/obj/effect/proc_holder/spell/invoked/divine_rebirth/cast(list/targets, mob/living/user)
	. = ..()
	if(isliving(targets[1]))
		var/mob/living/target = targets[1]
		target.visible_message(span_info("An ethereal, mushroom infested arm caresses [target]!"), span_notice("I feel a caring touch!"))
		target.apply_status_effect(/datum/status_effect/buff/divine_rebirth_healing)
		SEND_SIGNAL(user, COMSIG_DIVINE_REBIRTH_CAST, target)
		return TRUE
	revert_cast()
	return FALSE

/obj/effect/proc_holder/spell/invoked/pestilent_blade
	name = "Pestilent Blade"
	desc = "Enchant your blade with Pestra's power, consuming one infestation charge to make your next strike against an infested target more potent. Negligible effect if the target isn't infested..."
	mechanics_desc = "Requires an infestation charge and a weapon in your active hand. It consumes one charge to empower the weapon's next strike. The strike is much more potent against an infested target and has little effect against anyone who is not infested. Holy skill does not improve it."
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "blade"
	releasedrain = 20
	chargedrain = 0
	chargetime = 1 SECONDS
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	range = 1 // Self-target
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/magic/slimesquish.ogg'
	invocations = list("Pestra, bless this blade!")
	invocation_type = "whisper"
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 30 SECONDS
	miracle = TRUE
	devotion_cost = 25
	var/datum/component/infestation_charges/charge_component

/obj/effect/proc_holder/spell/invoked/pestilent_blade/cast_check(skipcharge, mob/user = usr)
	if(!..())
		return FALSE

	if(!charge_component)
		charge_component = user.GetComponent(/datum/component/infestation_charges)

	if(!charge_component || charge_component.get_charges() < 1)
		to_chat(user, span_warning("I need at least one infestation charge to enchant my blade!"))
		return FALSE

	var/obj/item/held_item = user.get_active_held_item()
	if(!held_item || !isitem(held_item))
		to_chat(user, span_warning("I need to be holding a weapon to enchant it!"))
		return FALSE
	return TRUE

/obj/effect/proc_holder/spell/invoked/pestilent_blade/cast(list/targets, mob/living/user)
	var/obj/item/weapon = user.get_active_held_item()
	if(!weapon || !isitem(weapon))
		to_chat(user, span_warning("I must hold a weapon to enchant it!"))
		revert_cast()
		return FALSE

	if(!charge_component || charge_component.get_charges() < 1)
		to_chat(user, span_warning("The infestation charges have been depleted!"))
		revert_cast()
		return FALSE

	if(weapon.AddComponent(/datum/component/pestilent_blade_enchant))
		remove_infestation_charges(user, 10)
		to_chat(user, span_infection("I feel pestilence flow into my [weapon.name]!"))
		weapon.visible_message(span_infection("[weapon] glows with a sickly green light!"))
		return TRUE

	revert_cast()
	return FALSE
